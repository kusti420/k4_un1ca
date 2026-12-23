#!/usr/bin/env bash
# Called by store.sh after ShoalNotes is compiled. Run the page's lookup, draft
# transition and rendering code against a recording host view hierarchy.
set -euo pipefail
page=$1
tmp=$2
{
cat <<'JAVA'
package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
import com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore.Owner;

class NotesLockReplay {
    static final int GONE=8, VISIBLE=0, VERTICAL=1, HORIZONTAL=0, CARD_GAP=8;
    static class View {
        int visibility;
        void setVisibility(int v) { visibility = v; }
        void setTextColor(int c) {}
        LayoutParams getLayoutParams() { return new LayoutParams(0,0); }
        void setLayoutParams(LayoutParams p) {}
    }
    static class LayoutParams {
        static final int MATCH_PARENT=-1, WRAP_CONTENT=-2;
        int topMargin, bottomMargin;
        LayoutParams(float... sizes) {}
        void setMarginEnd(int i) {}
        void setMarginStart(int i) {}
    }
    static class LinearLayout extends View {
        List<View> children = new ArrayList<>();
        LinearLayout(Context c) {}
        void setOrientation(int i) {}
        void addView(View v, LayoutParams... p) { children.add(v); }
        void removeAllViews() { children.clear(); }
        void removeViewAt(int i) { children.remove(i); }
        int getChildCount() { return children.size(); }
        View getChildAt(int i) { return children.get(i); }
    }
    static class TextView extends View { String label; void setText(String s) { label=s; } }
    TextView text(Context c, String label, float sp, int weight) {
        TextView v=new TextView();
        v.label=label;
        return v;
    }
    static class Card extends View {
        final long id;
        Card(Context c, ShoalNotes.Note n) { id = n.id; }
    }
    View lockedCard(ShoalNotes.Note n) { return new View(); }
    int px(float n) { return (int)n; }
    static class Context {
        String mode;
        KeyguardManager getSystemService(Class<?> type) {
            if ("lookup".equals(mode)) throw new IllegalStateException();
            return "missing".equals(mode) ? null : new KeyguardManager(mode);
        }
    }
    static class KeyguardManager {
        String mode;
        KeyguardManager(String m) { mode=m; }
        boolean isKeyguardLocked() {
            if ("query".equals(mode)) throw new SecurityException();
            return mode.equals("locked");
        }
    }
    Context context = new Context();
    Context getContext() { return context; }
    static class Log { static void w(Object... x) {} static void e(Object... x) { throw new AssertionError(Arrays.toString(x)); } }
    static class ShoalMediaDock { static void guarded(Runnable r) { r.run(); } }
    static class ActivityStarter {
        Runnable afterUnlock;
        void postQSRunnableDismissingKeyguard(Runnable r) { afterUnlock=r; }
    }
    static class ShoalTileActions {
        static ActivityStarter fake=new ActivityStarter();
        static ActivityStarter starter(Object o) { return fake; }
    }
    NotesLockReplay panel=this;
    int opened;
    void showNotesPage(boolean b) { opened++; }
    static class ShoalQs { static final String TAG=""; }
    static class SystemClock { static long now=1; static long uptimeMillis() { return now; } }
    static class UndoStrip extends View { UndoStrip(Context c) {} }
    class Composer extends View {
        String text="";
        int loads, focuses;
        void load() { loads++; text=drafts.active.text; }
        void dropFocus() {}
        void focus() { focuses++; }
        void unfinished() {}
        Object getParent() { return foot.children.contains(this) ? foot : null; }
    }
    Composer composer = new Composer();
    void persist(Object drafts) {} // keeping the draft: notes-draft.py
    void loadDrafts() {}
    LinearLayout list = new LinearLayout(context), foot = new LinearLayout(context);
    View emptyView = new View(), emptyMsg = new View(), suggestion = new View();
    View clipRow(Context c) { return suggestion; }
    View unlockPill(Context c) { return new View(); }
    void footAdd(View v) { foot.addView(v); }
    NotesLockReplay t=this;
    int muted, lockedPref, reads;
    boolean grid, locked, showing, ready=true, clipboardOn=true;
    long pendingAt, heldId;
    boolean released;
    String clip, dismissedClip;
    long copiedId;
    boolean lockedSaved, undoFailed;
    ShoalNotes.Note restoring;
    void readPrefs() {}
    static class ShoalNotesStore {
        static int user;
        static long serial;
        static boolean shared;
        static boolean sharesStorage(Owner account) { return shared && account.id>0; }
        static boolean isCurrent(Owner owner) { return owner.id>=0 && owner.equals(currentUser(null)); }
        static Owner currentUser(Context c) { return user<0 ? Owner.NONE : new Owner(user, serial, 0); }
        static Context userContext(Context c,Owner user) { return user.id<0?null:c; }
    }
    void refreshClip() { reads++; clip="private clip"; }
    List<ShoalNotes.Note> notes=List.of(new ShoalNotes.Note(1,"private",false,0,false,1,1),
            new ShoalNotes.Note(2,"public",false,0,true,1,1));
    ShoalNotes.Note pending;
    TextView count=new TextView();
    View lockGlyph=new View();
JAVA
sed -n '/^    private static final class Draft {/,/^    private Context userContext;/p
        /^    private boolean lockKnown;/p
        /^    .*static long sOpenNotesUntil;/p
        /^    private static Owner sOpenOwner =/p
        /^    private void unlockToOpen()/,/^    }$/p
        /^    static boolean consumeOpenNotes()/,/^    }$/p
        /^    private void readLocked()/,/^    }$/p
        /^    private boolean currentCard(/,/^    }$/p
        /^    private void edit(ShoalNotes.Note n)/,/^    }$/p
        /^    public void onNotes(/,/^    }$/p
        /^    void setShowing(/,/^    }$/p
        /^    private void render()/,/^    }$/p
        /^    private void renderList()/,/^    }$/p
        /^    private void addCard(/,/^    }$/p
        /^    private void renderFoot()/,/^    }$/{
            /^        if (lockedSaved/,/^        }$/d
            p
        }' "$page" | sed "s/ShoalNotesPage/NotesLockReplay/g"
cat <<'JAVA'
    void check(String mode, boolean on, boolean visible, int cards, boolean offer) {
        context.mode=mode;
        if (on) setShowing(true); else { readLocked(); render(); }
        long shown=list.children.stream().filter(v->v instanceof Card).mapToLong(v->((Card)v).id).sum();
        if (shown!=cards || foot.children.contains(suggestion)!=offer || (composer.visibility==VISIBLE)!=visible)
            throw new AssertionError(mode+" visible card IDs="+shown+" clipboard="+foot.children.contains(suggestion)
                    +" composer="+composer.visibility);
    }
    static void run(String failure, int policy) {
        sByUser.clear();
        NotesLockReplay p=new NotesLockReplay();
        List<ShoalNotes.Note> fixture=p.notes;
        p.context.mode="open";
        p.readLocked();
        p.notes=fixture;
        p.ready=true;
        Draft privateDraft=p.drafts.active;
        p.drafts.active.text="private draft";
        p.lockedPref=policy;
        p.composer.load();
        p.check("open",true,true,3,true);
        p.pending=p.notes.get(0);
        p.check(failure,false,false,0,false);
        if (!p.composer.text.isEmpty() || p.drafts.stashed.peek()!=privateDraft || p.pending!=null)
            throw new AssertionError(failure+" lost or exposed draft/undo");
        p.setShowing(false);
        p.check(failure,true,false,0,false);
        if (p.reads!=1) throw new AssertionError(failure+" read clipboard");
        p.check("locked",false,policy==0,policy==0 ? 2 : 0,false);
        if (!p.composer.text.isEmpty()) throw new AssertionError("locked draft");
        p.check(failure,false,false,0,false);
        p.setShowing(false);
        p.check("open",true,true,3,true);
        if (p.drafts.active!=privateDraft || !p.composer.text.equals("private draft") || p.drafts.stashed.peek()!=null)
            throw new AssertionError("unlock lost draft");
        p.check("locked",false,policy==0,policy==0 ? 2 : 0,false);
        NotesLockReplay next=new NotesLockReplay();
        next.context.mode="open";
        next.onNotes(ShoalNotesStore.currentUser(next.context),fixture,true);
        next.check("open",true,true,3,true);
        if (p.drafts.active!=privateDraft || !next.composer.text.equals("private draft"))
            throw new AssertionError("recreated page lost draft");
    }
    static void switchUser(boolean stash) {
        sByUser.clear();
        ShoalNotesStore.user=0;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        p.notes=List.of(new ShoalNotes.Note(1,"owner",false,0,false,1,1));
        p.drafts.active.text="owner";
        p.composer.load();
        if(stash) { p.context.mode="locked"; p.readLocked(); }
        p.setShowing(false);
        p.pending=new ShoalNotes.Note(3,"private",false,0,false,1,1);
        p.context.mode="open";
        ShoalNotesStore.user=10;
        p.setShowing(true);
        if(!p.composer.text.isEmpty() || !p.notes.isEmpty() || p.pending!=null)
            throw new AssertionError("switch stashed="+stash+" draft="+p.composer.text+" notes="+p.notes.size());
        p.drafts.active.text="secondary";
        p.setShowing(false);
        ShoalNotesStore.user=-1;
        p.setShowing(true);
        if(!p.composer.text.isEmpty() || p.composer.visibility==VISIBLE || p.clip!=null)
            throw new AssertionError("unknown user exposed");
        for(int user:new int[]{0,10}) {
            ShoalNotesStore.user=user;
            p.setShowing(false);
            p.setShowing(true);
            if(!p.composer.text.equals(user==0?"owner":"secondary")) throw new AssertionError("lost "+user);
        }
    }
    static void nestedDrafts() {
        sByUser.clear();
        ShoalNotesStore.user=0;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.readLocked();
        p.drafts.active.text="owner";
        p.context.mode="locked";
        p.readLocked();
        p.drafts.active.text="lock";
        ShoalNotesStore.user=10;
        p.readLocked();
        ShoalNotesStore.user=0;
        p.readLocked();
        if(!p.composer.text.isEmpty()) throw new AssertionError("exposed draft on lock");
        p.context.mode="open";
        p.readLocked();
        if(!p.composer.text.equals("lock")) throw new AssertionError("lost lock draft");
        p.drafts.active=new Draft();
        p.readLocked();
        if(!p.composer.text.equals("owner")) throw new AssertionError("lost private draft");
    }
    static void reuse(boolean stash) {
        sByUser.clear();
        ShoalNotesStore.user=10;
        ShoalNotesStore.serial=41;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        p.drafts.active.text="old draft";
        p.composer.load();
        if(stash) { p.context.mode="locked"; p.readLocked(); }
        p.setShowing(false);
        ShoalNotesStore.user=0;
        p.readLocked();
        ShoalNotesStore.user=10;
        ShoalNotesStore.serial=42;
        p.context.mode="open";
        p.setShowing(true);
        if(!p.composer.text.isEmpty()) throw new AssertionError("reused ID stale draft stash="+stash);
    }
    static void draftTap(String change, List<String> errors) {
        sByUser.clear();
        ShoalNotesStore.user=0;
        ShoalNotesStore.serial=10;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        ShoalNotes.Note a=new ShoalNotes.Note(1,"saved",false,0,false,11,11);
        ShoalNotes.Note b=new ShoalNotes.Note(2,"other",true,1,false,22,22);
        p.notes=List.of(a,b);
        if (!change.equals("new")) p.edit(a);
        Draft d=p.drafts.active;
        switch(change) {
            case "pin": d.pinned=true; break;
            case "tint": d.tint=2; break;
            case "deleted": d.text=""; break;
            case "spaces": d.text+=" "; break;
            default: d.text="未保存 📝";
        }
        p.composer.load();
        if (change.equals("lock")) {
            p.context.mode="locked";
            p.readLocked();
            p.edit(b);
            if (!p.composer.text.isEmpty() || p.drafts.active==d) errors.add("lock leaked");
            p.context.mode="open";
            p.readLocked();
        }
        if (change.equals("switch")) {
            ShoalNotesStore.user=10;
            p.readLocked();
            p.edit(a);
            if (!p.composer.text.isEmpty() || p.drafts.active==d) errors.add("owner leaked");
            ShoalNotesStore.user=0;
            p.readLocked();
            p.notes=List.of(a,b);
        }
        if (change.equals("reuse")) {
            b=new ShoalNotes.Note(a.id,"replacement",false,0,false,99,99);
            p.notes=List.of(b);
        }
        int loads=p.composer.loads, focuses=p.composer.focuses;
        String typed=d.text;
        p.edit(change.equals("same") ? a : b);
        if (p.drafts.active!=d || !p.composer.text.equals(typed) || loads!=p.composer.loads
                || p.composer.focuses!=focuses+1)
            errors.add("replaced "+change+" draft on tap");
    }
    static void cleanTap(List<String> errors) {
        sByUser.clear();
        ShoalNotesStore.user=0;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        ShoalNotes.Note a=new ShoalNotes.Note(1,"saved",true,1,false,11,11);
        ShoalNotes.Note b=new ShoalNotes.Note(2,"other",false,0,false,22,22);
        ShoalNotes.Note reuse=new ShoalNotes.Note(2,"other",false,0,false,33,22);
        p.notes=List.of(a,b);
        p.edit(a);
        if (!p.composer.text.equals("saved") || !p.drafts.active.pinned || p.drafts.active.tint!=1)
            errors.add("empty composer did not open card");
        Draft opened=p.drafts.active;
        p.edit(a);
        if (p.drafts.active!=opened) errors.add("clean retap reloaded card");
        opened.text="changed";
        p.composer.load();
        opened.text=a.text;
        p.composer.load();
        p.edit(b);
        if (!p.composer.text.equals("other")) errors.add("reverted edit blocked switch");
        p.notes=List.of(reuse);
        p.edit(reuse);
        if (!p.composer.text.equals("other") || p.drafts.active.editingCreatedAt!=33)
            errors.add("reused card ID mistaken for active note");
    }
    static void detachedCard() {
        sByUser.clear();
        ShoalNotesStore.user=10;
        ShoalNotesStore.serial=41;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        ShoalNotes.Note old=new ShoalNotes.Note(1,"previous",false,0,false,1,1);
        p.notes=List.of(old);
        Owner first=p.owner;
        ShoalNotesStore.serial=42;
        p.onNotes(first,List.of(old),true);
        if(!p.notes.isEmpty() || p.ready || p.clip!=null || p.dismissedClip!=null)
            throw new AssertionError("late snapshot crossed owner");
        p.notes=List.of(new ShoalNotes.Note(1,"current",false,0,false,1,1));
        int focuses=p.composer.focuses;
        p.edit(old);
        if(p.composer.focuses!=focuses || !p.composer.text.isEmpty()) throw new AssertionError("detached card opened");
        p.edit(p.notes.get(0));
        if(!p.composer.text.equals("current")) throw new AssertionError("current card refused");
    }
    static void navigation() {
        ShoalNotesStore.user=10;
        ShoalNotesStore.serial=41;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="locked";
        p.readLocked();
        p.unlockToOpen();
        ShoalTileActions.fake.afterUnlock.run();
        if(p.opened!=1 || !consumeOpenNotes() || consumeOpenNotes())
            throw new AssertionError("current navigation failed");
        p.unlockToOpen();
        SystemClock.now+=5001;
        if(consumeOpenNotes()) throw new AssertionError("expired navigation opened");
        p.unlockToOpen();
        ShoalNotesStore.serial=42;
        boolean stale=consumeOpenNotes();
        ShoalTileActions.fake.afterUnlock.run();
        if(stale || p.opened!=1 || consumeOpenNotes()) throw new AssertionError("navigation crossed serial");
        p.readLocked();
        p.unlockToOpen();
        ShoalNotesStore.user=0;
        ShoalTileActions.fake.afterUnlock.run();
        if(p.opened!=1 || consumeOpenNotes()) throw new AssertionError("navigation crossed ID");
    }
    static void upgradeNotice() {
        sByUser.clear();
        ShoalNotesStore.user=10;
        ShoalNotesStore.serial=42;
        ShoalNotesStore.shared=true;
        NotesLockReplay p=new NotesLockReplay();
        p.context.mode="open";
        p.setShowing(true);
        if(!p.list.children.isEmpty()) throw new AssertionError("notice during load");
        p.onNotes(p.owner,List.of(),true);
        if(p.list.children.size()!=1 || !(p.list.children.get(0) instanceof TextView)
                || !((TextView)p.list.children.get(0)).label.equals(ShoalPanelLabels.text(
                        "Older notes stay separate if we can’t verify who owns them."))
                || p.emptyView.visibility!=GONE || p.composer.visibility!=VISIBLE)
            throw new AssertionError("no upgrade privacy notice");
        p.context.mode="locked";
        p.readLocked();
        p.render();
        if(!p.list.children.isEmpty()) throw new AssertionError("notice while locked");
        p.context.mode="open";
        p.onNotes(p.owner,List.of(new ShoalNotes.Note(1,"new",false,0,false,1,1)),true);
        if(p.list.children.size()!=1 || !(p.list.children.get(0) instanceof Card))
            throw new AssertionError("notice replaced new notes");
        ShoalNotesStore.shared=false;
        p.onNotes(p.owner,List.of(),true);
        if(!p.list.children.isEmpty() || p.emptyView.visibility!=VISIBLE)
            throw new AssertionError("notice for local storage");
    }
    static void header(int policy, List<String> errors) {
        sByUser.clear();
        NotesLockReplay p=new NotesLockReplay();
        List<ShoalNotes.Note> fixture=p.notes;
        p.context.mode="open";
        p.setShowing(true);
        p.lockedPref=policy;
        p.onNotes(p.owner,fixture,true);
        for(String mode:List.of("open","locked","missing","lookup","query","locked","open")) {
            p.setShowing(false);
            p.context.mode=mode;
            p.setShowing(true);
            boolean visible=mode.equals("open") || (mode.equals("locked") && policy==0);
            if(p.count.visibility!=(visible ? VISIBLE : GONE) || (visible && !"2".equals(p.count.label))
                    || p.list.getChildCount()!=(visible ? 2 : 0) || (p.composer.visibility==VISIBLE)!=visible)
                errors.add("header policy="+policy+" mode="+mode+" count="+p.count.label
                        +" visibility="+p.count.visibility+" rows="+p.list.getChildCount());
        }
        p.onNotes(p.owner,List.of(),true);
        if(p.count.visibility!=GONE) errors.add("empty header policy="+policy);
    }
    public static void main(String[] args) {
        upgradeNotice();
        List<String> errors=new ArrayList<>();
        for(int policy=0;policy<=1;policy++) header(policy,errors);
        for(String failure:List.of("missing","lookup","query")) for(int policy=0;policy<=1;policy++) {
            try { run(failure,policy); } catch(AssertionError e) { errors.add(e.getMessage()); }
        }
        for(boolean stash:new boolean[]{false,true}) {
            try { switchUser(stash); } catch(AssertionError e) { errors.add(e.getMessage()); }
        }
        nestedDrafts();
        cleanTap(errors);
        for(String change:List.of("new","same","text","deleted","spaces","pin","tint","lock","switch","reuse"))
            draftTap(change,errors);
        for(boolean stash:new boolean[]{false,true}) {
            try { reuse(stash); } catch(AssertionError e) { errors.add(e.getMessage()); }
        }
        try { detachedCard(); } catch(AssertionError e) { errors.add(e.getMessage()); }
        try { navigation(); } catch(AssertionError e) { errors.add(e.getMessage()); }
        if(!errors.isEmpty()) throw new AssertionError(errors);
        System.out.println("Notes draft taps passed clean, reverted, reused ID and 10 dirty cases");
        System.out.println("Notes header passed 14 lock transitions and 2 empty lists");
    }
}
JAVA
} > "$tmp/NotesLockReplay.java"
javac -cp "$tmp" -d "$tmp" "$tmp/NotesLockReplay.java"
java -cp "$tmp" com.android.systemui.samsung.quicksetting.shoal.NotesLockReplay
