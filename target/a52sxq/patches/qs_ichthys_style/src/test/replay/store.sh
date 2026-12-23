#!/usr/bin/env bash
# Run the store's actual read and edit paths with synchronous handlers and simulated I/O.
set -euo pipefail
src="$(dirname "$0")/../../com/android/systemui/samsung/quicksetting/shoal"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
python3 -B "$(dirname "$0")/notes-merge.py"
bash "$(dirname "$0")/notes-owner.sh" "$src" "$tmp"
{
cat <<'JAVA'
package com.android.systemui.samsung.quicksetting.shoal;
import java.io.*;
import java.util.*;
import com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore.Owner;
import java.nio.charset.StandardCharsets;
class StoreReplay {
    boolean ready;
    int writes;
    String mode;
    File fixture;
    static class Log { static void w(Object... args) {} static void e(Object... args) {} }
    static class ShoalQs { static final String TAG = ""; }
    static class ShoalMediaDock { static void guarded(Runnable r) { r.run(); } }
    static class Looper { static Looper getMainLooper() { return new Looper(); } }
    static class Handler { Handler(Looper... ignored) {} boolean defer; Runnable next; void post(Runnable r) { if(defer) next=r; else r.run(); } void postDelayed(Runnable r, long delay) {} void removeCallbacks(Runnable r) {} }
    Handler main = new Handler(), bg = main;
    class UserManager { boolean isUserUnlocked(int id) { return id==user && !mode.equals("locked"); } }
    StoreReplay context = this;
    UserManager getSystemService(Class<?> c) { return new UserManager(); }
    int user;
    long serial;
    static Owner currentUser(StoreReplay c) { return c.user<0?Owner.NONE:new Owner(c.user,c.serial,0); }
    int handle(int id) { return id; }
    File file(Owner user) { return fixture; }
    class AtomicFile {
        AtomicFile(File f) {}
        byte[] readFully() throws IOException {
            if (mode.equals("io")) throw new IOException();
            return mode.equals("utf") ? new byte[]{(byte)0xff} : new byte[1];
        }
    }
    List<ShoalNotes.Note> decode(String raw) throws IOException {
        if (mode.equals("invalid")) throw new IOException();
        return Collections.emptyList();
    }
    Owner cachedUser=Owner.NONE;
    boolean cachedReady;
    List<ShoalNotes.Note> notes=Collections.emptyList();
    interface Listener { void onNotes(Owner user, List<ShoalNotes.Note> n, boolean ready); }
    java.util.concurrent.CopyOnWriteArrayList<Listener> listeners=new java.util.concurrent.CopyOnWriteArrayList<>();
    boolean write(Owner user, List<ShoalNotes.Note> n) { writes++; return !mode.equals("writefail"); }
JAVA
sed -n '/^    interface Done {/,/^    void insert(/{ /^    void insert(/!p; }
        /^    void addListener(/,/^    }$/p
        /^    private void publish(/,/^    }$/p
        /^    private boolean unlocked(Owner user)/,/^    }$/p
        /^    private List<ShoalNotes.Note> read(Owner user)/,/^    }$/p' "$src/ShoalNotesStore.java"
# On the pre-submission API replay the old store path so baseline runs reach the tap assertions.
if ! grep -q '^    void submit(' "$src/ShoalNotesStore.java"; then
    echo '    void submit(Owner user, Transform t, Done done) { edit(user, t, done); }'
fi
cat <<'JAVA'
    static class View { void performHapticFeedback(int type) {} }
    static class HapticFeedbackConstants { static int CONFIRM; }
    long clock = 42, clipStamp, dismissedStamp;
    boolean showing = true;
    StoreReplay getContext() { return this; }
    boolean locked, lockedSaved, released, undoFailed;
    void dropFocus() {}
    String visible;
    void load() { visible = drafts.active.text; }
    void sync() {}
    void render() {}
    StoreReplay composer = this;
    class Editor {
        List<ShoalNotes.Note> notes = new ArrayList<>();
        boolean unreadable, delay;
        ArrayDeque<Runnable> workers = new ArrayDeque<>(), completions = new ArrayDeque<>();
        void submit(Owner user, Transform transform, Done done) {
            edit(user, transform, done);
        }
        void edit(Owner user, Transform transform, Done done) {
            submit(user, transform, done, null);
        }
        void submit(Owner user, Transform transform, Done done, Runnable committed) {
            if (delay) {
                workers.add(() -> {
                    List<ShoalNotes.Note> next = unreadable ? null : transform.apply(notes);
                    if (next != null) {
                        notes = next;
                        if (committed != null) committed.run();
                    }
                    completions.add(() -> done.done(next != null));
                });
                return;
            }
            last = unreadable ? null : transform.apply(notes);
            refused = last == null;
            callback = done;
        }
        List<ShoalNotes.Note> last;
JAVA
sed -n '/^    void insert(Owner/,/^    }$/p' "$src/ShoalNotesStore.java"
cat <<'JAVA'
        void remove(Owner user, long id, Done d) { callback = d; }
    }
    boolean refused;
    Editor store = new Editor();
    Done callback;
    void persist(Object drafts) {} // keeping the draft: notes-draft.py
    Runnable undoTimeout;
    long pendingAt;
    ShoalNotes.Note pending;
    static class SystemClock { static long uptimeMillis() { return 1; } }
JAVA
page="$src/ShoalNotesPage.java"
if grep -Fq "remove a note first" "$page"; then echo "Misleading deletion advice" >&2; exit 1; fi
sed -n '/^    private static final class Draft {/,/^    private Owner owner =/p
        /^        private boolean focused, tintOpen,/p
        /^    private String clip,/p
        /^    private void pinClip(View v)/,/^    }$/p
        /^        private void commit(View v)/,/^        }$/p
        /^    private void remove(ShoalNotes.Note n)/,/^    }$/p' "$page" | sed 's/ShoalNotesPage/StoreReplay/g;s/ShoalNotesStore.currentUser/currentUser/g;s/System.currentTimeMillis()/(store.delay ? clock += 100 : clock)/g'
cat <<'JAVA'
    static class ClipDescription {
        static final String EXTRA_IS_SENSITIVE="", MIMETYPE_TEXT_PLAIN="";
        ClipDescription getExtras(){return null;}
        boolean getBoolean(String k,boolean b){return false;}
        boolean hasMimeType(String t){return true;}
        long getTimestamp(){return 10;}
    }
    static class ClipData {
        int getItemCount(){return 1;}
        ClipData getItemAt(int i){return this;}
        String coerceToText(Object c){return "submitted";}
    }
    static class ClipboardManager {
        ClipDescription getPrimaryClipDescription(){return new ClipDescription();}
        ClipData getPrimaryClip(){return new ClipData();}
        ClipboardManager getSystemService(Class<?> c){return this;}
    }
    ClipboardManager userContext = new ClipboardManager();
JAVA
sed -n '/^    private void refreshClip()/,/^    }$/p' "$page" | sed 's/ShoalNotesStore.currentUser/currentUser/g;s/System.currentTimeMillis()/50L/g;s/Log.w(.*);/throw new AssertionError(e);/'
cat <<'JAVA'
    void checkCollision() {
        owner = currentUser(this);
        store.notes.add(new ShoalNotes.Note(42, "original", false, 0, false, 42, 42));
        clip = "clipboard";
        pinClip(new View());
        if (store.last.size() != 2 || !ShoalNotes.find(store.last, 42).text.equals("original"))
            throw new AssertionError("pin replaced saved note");
        store.notes = store.last;
        drafts.active.text = "composer";
        commit(new View());
        if (store.last.size() != 3 || !ShoalNotes.find(store.last, 42).text.equals("original"))
            throw new AssertionError("composer replaced saved note");
        System.out.println("Notes pin and compose preserved all three cards at time 42");
    }

    void beginEdit() {
        ShoalNotes.Note n = ShoalNotes.find(store.notes, 42);
        if (n == null) {
            n = new ShoalNotes.Note(42, "original", false, 0, false, 1, 1);
            store.notes.add(n);
        }
        drafts.active.original = n;
        drafts.active.editingId = n.id;
        drafts.active.editingCreatedAt = n.createdAt;
    }
    void retained(boolean queued, boolean tick) {
        owner = currentUser(this);
        beginEdit();
        store.delay = true;
        drafts.active.text = "[ ] oat";
        tap(false);
        drafts.active.text = tick ? "[ ] oat\nmore" : "[ ] oats";
        if (queued) tap(false);
        store.workers.remove().run();
        if (tick) store.notes = List.of(store.notes.get(0).withItemDone(0, true, 333));
        store.completions.remove().run();
        if (!queued) tap(false);
        store.workers.remove().run();
        store.completions.remove().run();
        String expected = tick ? "[x] oat\nmore" : "[ ] oats";
        if (!store.notes.get(0).text.equals(expected)) throw new AssertionError("retained " + store.notes.get(0).text);
    }
    void tap(boolean pin) {
        if (pin) pinClip(new View()); else commit(new View());
    }
    void bind(Drafts source) {
        drafts = source;
JAVA
sed -n '/^            drafts.page = /p' "$page"
cat <<'JAVA'
        load();
    }
    void checkRecreation(boolean pin, String scenario) {
        owner = currentUser(this);
        store.delay = true;
        store.unreadable = scenario.equals("failure");
        clipStamp = 10;
        clip = drafts.active.text = "submitted";
        tap(pin);
        released = true;
        StoreReplay next = new StoreReplay();
        next.owner = owner;
        next.store = store;
        boolean late = scenario.equals("late");
        boolean hidden = late || scenario.equals("hidden");
        next.clipStamp = hidden ? 0 : clipStamp;
        next.clip = hidden ? null : clip;
        if (!late) next.bind(drafts);
        if (scenario.equals("serial")) next.serial++;
        if (scenario.equals("released")) next.released = true;
        if (scenario.equals("changed")) {
            next.clipStamp++;
            drafts.active.text = next.visible = "new edit";
        }
        store.workers.remove().run();
        store.completions.remove().run();
        if (scenario.equals("serial") || scenario.equals("released")) {
            if (!"submitted".equals(pin ? next.clip : next.visible))
                throw new AssertionError(scenario + " touched inactive page");
            return;
        }
        if (hidden) {
            if (late) next.bind(drafts);
            next.refreshClip();
            next.tap(true);
            if (!store.workers.isEmpty() || next.clip != null)
                throw new AssertionError(scenario + " offered successful Pin twice");
            return;
        }
        if (scenario.equals("saved")) {
            if (pin) next.tap(true);
            if (!store.workers.isEmpty() || store.notes.size()!=1 || (pin ? next.clip!=null : !next.visible.isEmpty()))
                throw new AssertionError("recreated " + (pin ? "Pin queued twice" : "Done stale field"));
        } else if (pin ? next.clip==null : !next.visible.equals(drafts.active.text) || next.visible.isEmpty()) {
            throw new AssertionError("recreated " + scenario + " lost newer input");
        }
    }
    void checkSubmission(boolean pin) {
        owner = currentUser(this);
        store.delay = true;
        clip = drafts.active.text = "same";
        tap(pin);
        tap(pin);
        store.workers.remove().run();
        tap(pin);
        while (!store.workers.isEmpty()) store.workers.remove().run();
        while (!store.completions.isEmpty()) store.completions.remove().run();
        if (store.notes.size()!=1) throw new AssertionError((pin?"Pin":"Done")+" cards="+store.notes.size());
        clip = drafts.active.text = "same";
        store.unreadable = true;
        tap(pin);
        store.workers.remove().run();
        store.completions.remove().run();
        store.unreadable = false;
        tap(pin);
        store.workers.remove().run();
        clip = drafts.active.text = "different";
        tap(pin);
        store.completions.remove().run();
        if (!"different".equals(pin?clip:drafts.active.text)) throw new AssertionError("late completion");
        tap(pin);
        store.workers.remove().run();
        store.completions.remove().run();
        if (!store.workers.isEmpty() || store.notes.size()!=3) throw new AssertionError("retry or new content");
        if (pin) {
            clip = "copied again";
            tap(true);
            clipStamp++;
            tap(true);
            store.workers.remove().run();
            store.completions.remove().run();
            if (clip == null) throw new AssertionError("late dismissal of a new copy");
            store.workers.remove().run();
            store.completions.remove().run();
            if (clip != null || store.notes.size()!=5) throw new AssertionError("new copy blocked");
        }
        locked = true;
        clip = drafts.active.text = "private";
        if (pin) {
            tap(true);
            if (!store.workers.isEmpty()) throw new AssertionError("locked pin");
            locked = false;
            tap(true);
            store.workers.remove().run();
            user++;
            owner = currentUser(this);
            drafts = new Drafts();
            tap(true);
            store.completions.remove().run();
            if (clip == null) throw new AssertionError("old user's completion cleared suggestion");
            store.workers.remove().run();
            store.completions.remove().run();
            if (clip != null) throw new AssertionError("new user's pin blocked");
        } else {
            locked = false;
            tap(false);
            locked = true;
            drafts.stashed.push(drafts.active);
            drafts.active = new Draft();
            store.workers.remove().run();
            store.completions.remove().run();
            if (!drafts.stashed.isEmpty()) throw new AssertionError("saved draft restored on unlock");
            locked = false;
            Drafts source = drafts;
            source.active.text = "before switch";
            tap(false);
            store.workers.remove().run();
            user++;
            owner = currentUser(this);
            drafts = new Drafts();
            drafts.active.text = "new user";
            store.completions.remove().run();
            if (!source.active.isEmpty() || !"new user".equals(drafts.active.text)) throw new AssertionError("switch");
        }
    }
    void checkLimit() {
        for (int i = 0; i < ShoalNotes.MAX_NOTES; i++)
            store.notes.add(new ShoalNotes.Note(i, "note", false, 0, false, 1, 1));
        drafts.active.text = "keep";
        commit(new View());
        callback.done(false);
        if (!refused || !atLimit || !"keep".equals(drafts.active.text)) throw new AssertionError("limit");
        store.unreadable = true;
        commit(new View());
        callback.done(false);
        if (atLimit || !"keep".equals(drafts.active.text)) throw new AssertionError("unreadable");
        store.unreadable = false;
        beginEdit();
        commit(new View());
        callback.done(false);
        if (refused || atLimit || !"keep".equals(drafts.active.text)) throw new AssertionError("write error");
        commit(new View());
        callback.done(true);
        if (refused || !drafts.active.isEmpty()) throw new AssertionError("edit at capacity");
        store.notes.clear();
    }
    void checkDraft() {
        for (long id : new long[]{-1, 42}) {
            if (id >= 0) beginEdit();
            String oversized = "a".repeat(4001);
            drafts.active.text = oversized;
            callback = null;
            commit(new View());
            if (callback != null || !oversized.equals(drafts.active.text)) throw new AssertionError("oversized draft submitted");
            drafts.active.text = oversized.substring(1);
            commit(new View());
            if (callback == null || refused) throw new AssertionError("corrected draft refused");
            callback.done(true);
            if (!drafts.active.isEmpty()) throw new AssertionError("corrected draft retained");
        }
        for (String text : List.of("edited", "")) {
            beginEdit();
            drafts.active.text = text;
            Draft original = drafts.active;
            callback = null;
            commit(new View());
            if (callback == null) throw new AssertionError("no completion for [" + text + "]");
            callback.done(false);
            if (drafts.active != original || !text.equals(drafts.active.text)) throw new AssertionError("draft lost");
            commit(new View());
            callback.done(true);
            if (!drafts.active.isEmpty()) throw new AssertionError("retry did not clear draft");
        }
        beginEdit();
        drafts.active.text = "unsaved";
        remove(new ShoalNotes.Note(42, "original", false, 0, false, 1, 1));
        if (callback == null) throw new AssertionError("no delete callback");
        callback.done(false);
        if (!drafts.active.text.equals("unsaved") || pending != null) throw new AssertionError("failed delete");
        commit(new View());
        drafts.active.text = "newer";
        callback.done(true);
        if (!drafts.active.text.equals("newer")) throw new AssertionError("late save discarded input");
    }
    public static void main(String[] args) throws Exception {
        new StoreReplay().checkCollision();
        for (boolean queued : new boolean[]{true,false})
            for (boolean tick : new boolean[]{false,true}) new StoreReplay().retained(queued,tick);
        List<String> failures = new ArrayList<>();
        for (boolean pin : new boolean[]{true, false}) {
            for (String scenario : List.of("saved", "changed", "failure", "late", "hidden", "serial", "released")) {
                if (!pin && (scenario.equals("late") || scenario.equals("hidden"))) continue;
                try { new StoreReplay().checkRecreation(pin, scenario); }
                catch (AssertionError e) { failures.add(e.getMessage()); }
            }
            try { new StoreReplay().checkSubmission(pin); }
            catch (AssertionError e) { failures.add(e.getMessage()); }
        }
        if (!failures.isEmpty()) throw new AssertionError(failures);
        StoreReplay s = new StoreReplay();
        s.fixture = new File(args[0]);
        s.owner=s.currentUser(s);
        s.checkLimit();
        s.checkDraft();
        for (String m : new String[]{"new", "ok", "io", "invalid", "utf", "locked", "ok"}) {
            s.mode = m;
            boolean expect = m.equals("new") || m.equals("ok");
            int before = s.writes;
            List<Boolean> results = new ArrayList<>();
            s.edit(s.owner, cur -> cur, results::add);
            if (!results.equals(List.of(expect)) || s.writes != before + (expect ? 1 : 0))
                throw new AssertionError(m + " results=" + results + " writes=" + (s.writes - before));
            if (m.equals("new") && !s.fixture.createNewFile()) throw new AssertionError();
        }
        for (String m : new String[]{"writefail", "ok"}) {
            s.mode = m;
            List<String> events = new ArrayList<>();
            s.submit(s.owner, cur -> cur, ok -> events.add("done " + ok), () -> events.add("saved"));
            if (!events.equals(m.equals("ok") ? List.of("saved", "done true") : List.of("done false")))
                throw new AssertionError("baseline " + m + events);
        }
        int writes=s.writes;
        s.bg=new Handler();
        s.bg.defer=true;
        List<Boolean> results=new ArrayList<>();
        s.edit(s.owner, cur -> cur, results::add);
        s.user=10;
        s.bg.next.run();
        if(s.writes!=writes || !results.isEmpty()) throw new AssertionError("edit crossed users");
        s.user=0;
        s.publish(s.owner,List.of(new ShoalNotes.Note(1,"secret",false,0,false,1,1)));
        List<Integer> observed=new ArrayList<>();
        Listener l=(user,n,ready)->observed.add(ready?n.size():-1);
        s.addListener(l);
        s.main.defer=true;
        s.publish(s.owner,s.notes);
        s.user=10;
        s.main.next.run();
        s.addListener(l);
        s.user=-1;
        s.addListener(l);
        if(!observed.equals(List.of(1,-1,-1))) throw new AssertionError("cache "+observed);
        if(!s.read(Owner.NONE).isEmpty() || s.ready) throw new AssertionError("negative user");
        s.user=10;
        s.serial=41;
        Owner first=s.currentUser(s);
        s.ready=true;
        s.main.defer=false;
        s.publish(first,List.of(new ShoalNotes.Note(10,"private",false,0,false,1,1)));
        s.edit(first,cur -> cur,results::add);
        s.serial=42;
        observed.clear();
        s.addListener(l);
        s.bg.next.run();
        if(s.writes!=writes || !results.isEmpty() || !observed.equals(List.of(-1)))
            throw new AssertionError("reused ID edit or cache");
        s.serial=41;
        s.main.defer=true;
        s.publish(first,s.notes);
        s.serial=42;
        observed.clear();
        s.main.next.run();
        if(!observed.isEmpty()) throw new AssertionError("stale publish");
        s.serial=41;
        s.edit(first,cur -> cur,results::add);
        s.bg.next.run();
        s.serial=42;
        s.main.next.run();
        if(s.writes!=writes+1 || !results.isEmpty()) throw new AssertionError("stale completion");

        // A submission must settle even if the user switches before the write or before the UI callback.
        for (boolean afterWrite : new boolean[]{false,true}) {
            s.serial=41;
            s.submit(first,cur -> cur,results::add);
            if (!afterWrite) s.serial=42;
            s.bg.next.run();
            s.serial=42;
            s.main.next.run();
        }
        if(s.writes!=writes+2 || !results.equals(List.of(false,true))) throw new AssertionError("unsettled submission");
    }
}
JAVA
} > "$tmp/StoreReplay.java"
javac -cp "$tmp" -d "$tmp" "$tmp/StoreReplay.java" "$src/ShoalNotes.java"
java -cp "$tmp" com.android.systemui.samsung.quicksetting.shoal.StoreReplay "$tmp/store"
# Replay visible labels without SystemUI. Check the call sites too.
test -f "$src/ShoalPanelLabels.java" || { echo "Missing localized Notes labels" >&2; exit 1; }
javac -encoding UTF-8 -d "$tmp" "$src/ShoalPanelLabels.java" "$(dirname "$0")/PanelLabelsTest.java"
java -cp "$tmp" com.android.systemui.samsung.quicksetting.shoal.PanelLabelsTest "$src"

bash "$(dirname "$0")/notes-lock.sh" "$page" "$tmp"

bash "$(dirname "$0")/notes-loss.sh" "$src" "$tmp"
