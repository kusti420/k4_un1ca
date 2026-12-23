#!/usr/bin/env bash
# Run the actual undo click handler, edit completion, JSON row validation and
# write path with a delayed save and an AtomicFile that silently drops a rename.
set -euo pipefail
src=$1
tmp=$2
{
cat <<'JAVA'
package com.android.systemui.samsung.quicksetting.shoal;
import java.io.*;
import java.util.*;
import com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore.Owner;
import java.nio.charset.StandardCharsets;
class NotesLossReplay {
    static class Log { static void w(Object... x) {} }
    static class ShoalQs { static String TAG; }
    static class ShoalMediaDock { static void guarded(Runnable r) { r.run(); } }
    static class HapticFeedbackConstants { static int CONFIRM; }
    static class View {
        java.util.function.Consumer<View> click;
        int confirmed;
        void setOnClickListener(java.util.function.Consumer<View> action) { click=action; }
        void performHapticFeedback(int type) { confirmed++; }
    }
    static class SystemClock { static long uptimeMillis() { return 10000; } }
    interface Done { void done(boolean ok); }
    Done callback;
    int attempts;
    NotesLossReplay store=this, main=this;
    Runnable undoTimeout;
    void removeCallbacks(Runnable t) {}
    void postDelayed(Runnable t,long ms) {}
    void insert(Owner user,ShoalNotes.Note n,Done d) { attempts++; callback=d; }
    void render() {}
    Owner owner=new Owner(0,0,0);
    boolean released,locked;
    long pendingAt;
    ShoalNotes.Note pending;
JAVA
page="$src/ShoalNotesPage.java"
sed -n '/^    private boolean undoFailed;/p
        /^    private ShoalNotes.Note restoring;/p
        /^    private void restore(/,/^    }$/p' "$page"
cat <<'JAVA'
    View bind() {
        View undo=new View();
JAVA
sed -n '/^            ShoalNotes.Note removed = pending;/p
        /^            undo.setOnClickListener/,/^            }));/p' "$page"
cat <<'JAVA'
        return undo;
    }
    File fixture;
    File file(Owner user) { return fixture; }
    boolean discard;
    class AtomicFile {
        AtomicFile(File f) {}
        FileOutputStream startWrite() throws Exception { return new FileOutputStream(fixture+".new"); }
        void finishWrite(FileOutputStream s) throws Exception {
            s.close();
            if(!discard && !new File(fixture+".new").renameTo(fixture)) throw new IOException();
        }
        byte[] readFully() throws Exception { return java.nio.file.Files.readAllBytes(fixture.toPath()); }
        void failWrite(FileOutputStream s) { throw new AssertionError("failWrite after finishWrite"); }
    }
    String encode(List<ShoalNotes.Note> list) { return "new bytes"; }
    // Fixtures model parser output. Exercise decode's decisions, not Android's JSON parser.
    static class JSONObject {
        final Object text;
        final long id;
        JSONObject(Object text,long id) { this.text=text; this.id=id; }
        Object opt(String k) { return "id".equals(k)?Long.valueOf(id):text; }
        long optLong(String k,long fallback) { return "id".equals(k)?id:fallback; }
        int optInt(String k,int fallback) { return fallback; }
        String optString(String k,String fallback) { return text==null?fallback:text.toString(); }
        boolean optBoolean(String k,boolean fallback) { return fallback; }
    }
    static class JSONArray {
        final String mode;
        JSONArray(String mode) { this.mode=mode; }
        int length() { return mode.equals("[]")?0:2; }
        JSONObject optJSONObject(int i) {
            if(i==0) return new JSONObject("private",4);
            switch(mode) {
                case "non-object": return null;
                case "missing": return new JSONObject(null,5);
                case "blank": return new JSONObject(" ",5);
                case "wrong type": return new JSONObject(9,5);
                case "duplicate": return new JSONObject("another",4);
                default: return new JSONObject("another",5);
            }
        }
    }
JAVA
sed -n '/^    private boolean write(/,/^    }$/p
        /^    private void writeFile(/,/^    }$/p
        /^    static List<ShoalNotes.Note> decode(/,/^    }$/p' "$src/ShoalNotesStore.java"
cat <<'JAVA'
    public static void main(String[] args) throws Exception {
        NotesLossReplay p=new NotesLossReplay();
        List<String> errors=new ArrayList<>();
        p.fixture=new File(args[0]);
        java.nio.file.Files.writeString(p.fixture.toPath(),"old bytes");
        p.discard=true;
        if(p.write(p.owner,List.of())) errors.add("silent rename reported success");
        p.discard=false;
        if(!p.write(p.owner,List.of())) errors.add("durable write refused");
        if(decode("valid").size()!=2 || !decode("[]").isEmpty()) errors.add("valid list lost");
        for(String mode:List.of("", "non-object","missing","blank","wrong type","duplicate")) {
            try { decode(mode); errors.add("accepted "+mode); } catch(Exception expected) {}
        }
        ShoalNotes.Note n=new ShoalNotes.Note(1,"owner",false,0,false,1,1);
        p.pending=n;
        View undo=p.bind();
        undo.click.accept(undo);
        if(undo.confirmed!=0) errors.add("early confirmation");
        p.callback.done(false);
        if(p.pending!=n || p.pendingAt!=10000) errors.add("failed undo discarded");
        if(!errors.isEmpty()) throw new AssertionError(errors);
        undo.click.accept(undo);
        undo.click.accept(undo);
        if(p.attempts!=2) throw new AssertionError("duplicate restore");
        p.callback.done(true);
        if(undo.confirmed!=1 || p.pending!=null) throw new AssertionError("retry failed");
        p.pending=n;
        undo.click.accept(undo);
        ShoalNotes.Note newer=new ShoalNotes.Note(2,"new",false,0,false,1,1);
        p.pending=newer;
        p.callback.done(false);
        undo.click.accept(undo);
        if(p.pending!=newer || p.attempts!=3) throw new AssertionError("stale undo");
        p.pending=n;
        undo.click.accept(undo);
        p.pending=null;
        p.locked=true;
        p.callback.done(false);
        if(p.pending!=null) throw new AssertionError("undo restored after lock");
    }
}
JAVA
} >"$tmp/NotesLossReplay.java"
javac -cp "$tmp" -d "$tmp" "$tmp/NotesLossReplay.java"
java -cp "$tmp" com.android.systemui.samsung.quicksetting.shoal.NotesLossReplay "$tmp/atomic"
