#!/usr/bin/env python3
# Unconfirmed note text survives the process: the REAL ShoalNotesStore and ShoalNotes, the page's real draft code, a
# file-backed AtomicFile that halts the JVM at each step of every write, and one new JVM per "restart".
import glob, os, subprocess, sys, tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
src = Path(os.environ.get('NOTES_SRC', here / '../../com/android/systemui/samsung/quicksetting/shoal'))
# org.json is Android's own; the Robolectric jar of the render check carries it.
jars = glob.glob(os.path.expanduser('~/.cache/viewshot/maven/fw/android-all*.jar'))
if not jars:
    print('SKIPPED PART: notes draft replay not run, no android-all jar (org.json) in ~/.cache/viewshot')
    sys.exit(0)

FAKES = {
    'android/content/BroadcastReceiver': 'public abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }',
    'android/content/Intent': 'public class Intent { public static final String ACTION_USER_UNLOCKED="u"; }',
    'android/content/IntentFilter': 'public class IntentFilter { public IntentFilter(String a){} public void addAction(String a){} }',
    'android/content/Context': '''public class Context {
        public static final int RECEIVER_NOT_EXPORTED=4;
        public java.io.File dir; public boolean unlocked=true;
        public Context getApplicationContext(){ return this; }
        public Context createCredentialProtectedStorageContext(){ return this; }
        public java.io.File getFilesDir(){ return dir; }
        public <T> T getSystemService(Class<T> c){ return c.cast(new android.os.UserManager(this)); }
        public Object registerReceiver(BroadcastReceiver r, IntentFilter f, String p, android.os.Handler h, int flags){ return null; } }''',
    'android/os/UserManager': '''public class UserManager { final android.content.Context c; public UserManager(android.content.Context c){this.c=c;}
        public boolean isUserUnlocked(UserHandle u){ return c.unlocked; } public long getSerialNumberForUser(UserHandle u){ return 100+u.id; } }''',
    'android/os/UserHandle': '''public class UserHandle { final int id; UserHandle(int i){id=i;} public static UserHandle of(int i){ return new UserHandle(i); }
        @Override public boolean equals(Object o){ return o instanceof UserHandle && ((UserHandle)o).id==id; } @Override public int hashCode(){return id;} }''',
    'android/os/Process': 'public class Process { public static UserHandle myUserHandle(){ return UserHandle.of(0); } }',
    'android/os/Looper': 'public class Looper { public static Looper getMainLooper(){ return new Looper(); } }',
    'android/os/Handler': '''public class Handler { public Handler(Looper l){} public boolean post(Runnable r){ queue.add(r); run(); return true; }
        static final java.util.ArrayDeque<Runnable> queue=new java.util.ArrayDeque<>(); static boolean running;
        static void run(){ if(running) return; running=true; try { while(!queue.isEmpty()) queue.poll().run(); } finally { running=false; } } }''',
    'android/os/HandlerThread': 'public class HandlerThread { public HandlerThread(String n){} public void start(){} public Looper getLooper(){ return new Looper(); } }',
    'android/app/ActivityManager': 'public class ActivityManager { public static int user; public static int getCurrentUser(){ return user; } }',
    'android/util/Log': '''public class Log { public static int w(String t,String m){ System.err.println(m); return 0; }
        public static int w(String t,String m,Throwable e){ System.err.println(m+" "+e); return 0; } public static int e(String t,String m,Throwable e){ return w(t,m,e); } }''',
    # android.util.AtomicFile: write "<name>.new", sync, rename; a reader drops a left-over ".new".
    'android/util/AtomicFile': '''import java.io.*;
    public class AtomicFile {
        public static int killAt=-1, steps, writes;
        static void step(){ if(steps++==killAt) Runtime.getRuntime().halt(137); }
        final File base, next;
        public AtomicFile(File f){ base=f; next=new File(f.getPath()+".new"); }
        public FileOutputStream startWrite() throws IOException { step(); writes++; FileOutputStream o=new FileOutputStream(next){
            @Override public void write(byte[] b) throws IOException { step(); super.write(b,0,b.length/2); step(); super.write(b,b.length/2,b.length-b.length/2); } };
            step(); return o; }
        public void finishWrite(FileOutputStream o){ try { o.close(); } catch(IOException e){ throw new UncheckedIOException(e); }
            step(); if(!next.renameTo(base)) throw new AssertionError("rename"); step(); }
        public void failWrite(FileOutputStream o){ next.delete(); }
        public static boolean failRead;
        public byte[] readFully() throws IOException { if(failRead) throw new IOException("io"); if(base.exists()) next.delete(); return java.nio.file.Files.readAllBytes(base.toPath()); }
        public void delete(){ step(); base.delete(); next.delete(); step(); }
    }''',
    'com/android/systemui/samsung/quicksetting/shoal/ShoalQs': 'class ShoalQs { static final String TAG="t"; }',
    'com/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock': 'class ShoalMediaDock { static void guarded(Runnable r){ r.run(); } }',
}

page = (src / 'ShoalNotesPage.java').read_text()
def between(a, b):
    if a not in page or b not in page:
        sys.exit('notes draft: the page does not keep unconfirmed text (missing %r)' % (a if a not in page else b))
    return page[page.index(a):page.index(b, page.index(a))]

reader = between('    private void readLocked()', 'drafts = owner.id < 0 ?')
if 'composer.dropFocus()' not in reader:
    sys.exit('notes draft: the old user\'s text must settle before the drafts are swapped')

# Every event at which the text settles must hand it to the store.
for what, a, b in (('focus lost', 'field.setOnFocusChangeListener', 'field.addTextChangedListener'),
                   ('shade closed', 'void setListening(boolean on)', 'void release()'),
                   ('page left', 'void setShowing(boolean on)', 'private void watch('),
                   ('screen off / shutdown', 'public void onReceive(Context ctx, Intent i)', 'IntentFilter f ='),
                   ('discard', 'cancel.setOnClickListener', 'listButton = new'),
                   ('Done', 'private void commit(View v)', 'private void glyphs('),
                   ('delete', 'private void remove(ShoalNotes.Note n)', 'private void restore(')):
    if 'persist(' not in between(a, b):
        sys.exit('notes draft: not kept on: ' + what)
if 'Intent.ACTION_SHUTDOWN' not in page or 'if (r) loadDrafts();' not in page:
    sys.exit('notes draft: shutdown or load not wired')

harness = '''package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
import com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore.Owner;
public class Page {
''' + between('    private static final class Draft {', '    private Owner owner =') + '''
    ShoalNotesStore store; boolean released, locked, keyguard;
    Owner owner; android.content.Context getContext(){ return null; }
    static class Composer { String text=""; int focused, told; Page p; void load(){ text=p.drafts.active.text; } void focus(){ focused++; } void unfinished(){ told++; } }
    Composer composer=new Composer();
    void render(){} void readLocked(){ // the real transition is replayed by notes-lock.sh
        if(locked!=keyguard){ locked=keyguard; if(locked){ if(!drafts.active.isEmpty()){ drafts.stashed.push(drafts.active); drafts.active=new Draft(); } }
          else if(!drafts.stashed.isEmpty()&&drafts.active.isEmpty()) drafts.active=drafts.stashed.pop(); }
        drafts.activeLocked=locked; composer.load(); }
    boolean currentCard(ShoalNotes.Note n){ return true; }
''' + between('    // --- unconfirmed text', '    @Override\n    public void onNotes') \
    + between('    private void edit(ShoalNotes.Note n) {', '    /** remove (IchthysNotesViewModel') + r'''
    static final Owner ME=new Owner(0,100,0);
    static Page open(java.io.File dir, boolean keyguard, boolean unlocked) {
        android.content.Context c=new android.content.Context(); c.dir=dir; c.unlocked=unlocked;
        Page p=new Page(); p.composer.p=p; p.store=ShoalNotesStore.get(c); p.keyguard=keyguard;
        p.drafts=new Drafts(); p.drafts.owner=ME; p.drafts.page=new java.lang.ref.WeakReference<>(p);
        p.readLocked(); p.loadDrafts(); return p;
    }
    static List<ShoalNotes.Note> notes(java.io.File dir) throws Exception {
        java.io.File f=new java.io.File(dir,"shoal_notes_0.json");
        return f.exists()?ShoalNotesStore.decode(new String(java.nio.file.Files.readAllBytes(f.toPath()),"UTF-8")):new ArrayList<>();
    }
    static ShoalNotes.Note note(long id,String text){ return new ShoalNotes.Note(id,text,false,0,false,id,id); }
    static void check(boolean b,String m){ if(!b) throw new AssertionError(m); }
    void type(String text){ drafts.active.text=text; }
    List<String> all(){ List<String> out=new ArrayList<>(); if(!drafts.active.isEmpty()) out.add(drafts.active.text); for(Draft d:drafts.stashed) out.add(d.text); return out; }
    /** Done, as commit(): text settles (focus), the note is written, then the draft is dropped. */
    void done(){ Draft d=drafts.active; persist(drafts); long now=900;
        ShoalNotes.Note n=new ShoalNotes.Note(d.editingId>=0?d.editingId:now,d.text.trim(),d.pinned,d.tint,false,d.editingId>=0?d.editingCreatedAt:now,now);
        store.submit(drafts.owner, cur -> d.editingId<0?ShoalNotes.insert(cur,n):ShoalNotes.saveEdit(cur,d.original,n),
            ok -> { check(ok,"save refused"); drafts.active=new Draft(); persist(drafts); }); }

    public static void main(String[] a) throws Exception {
        java.io.File dir=new java.io.File(a[1]); String mode=a[0];
        if(mode.equals("seed")) {
            Page p=open(dir,false,true);
            p.store.submit(ME, cur -> Arrays.asList(note(1,"one"),note(2,"two"),note(3,"three")), ok -> check(ok,"seed"));
        } else if(mode.equals("old-file")) {                 // rows as the oldest builds wrote them, no draft file
            java.nio.file.Files.writeString(new java.io.File(dir,"shoal_notes_0.json").toPath(),
                "[{\"t\":\"one\",\"ts\":1},{\"id\":2,\"t\":\"two\"},{\"id\":3,\"t\":\"three\"}]");
            Page p=open(dir,false,true); check(p.drafts.loaded&&p.composer.text.isEmpty()&&notes(dir).size()==3,"old file");
        } else if(mode.equals("format")) {                    // what an older build reads after a downgrade
            org.json.JSONArray rows=new org.json.JSONArray(java.nio.file.Files.readString(new java.io.File(dir,"shoal_notes_0.json").toPath()));
            check(rows.length()==4,"rows");
            for(int i=0;i<rows.length();i++) { Set<String> keys=new TreeSet<>(); rows.getJSONObject(i).keys().forEachRemaining(keys::add);
                check(keys.equals(new TreeSet<>(Arrays.asList("id","t","p","c","l","ts","u"))),"notes format changed "+keys); }
        } else if(mode.startsWith("type")) {                 // type, leave, die
            Page p=open(dir,false,true);
            if(mode.equals("type-edit")) p.edit(notes(dir).stream().filter(n->n.id==2).findFirst().get());
            p.type(mode.equals("type-edit")?"two changed":mode.equals("type-long")?"x".repeat(4100):"typed, no Done");
            p.persist(p.drafts);
        } else if(mode.startsWith("kill-")) {
            Page p=open(dir,false,true);
            if(mode.equals("kill-edit")) p.edit(notes(dir).stream().filter(n->n.id==2).findFirst().get());
            android.util.AtomicFile.killAt=Integer.parseInt(a[2]);
            p.type(mode.equals("kill-edit")?"two changed":"typed, no Done");
            p.persist(p.drafts);
            if(!mode.equals("kill-keep")) p.done();
            System.out.println("COMPLETE");
        } else if(mode.startsWith("after-")) {
            List<String> texts=new ArrayList<>(); for(ShoalNotes.Note n:notes(dir)) texts.add(n.text);
            Page p=open(dir,false,true);
            check(texts.contains("one")&&texts.contains("three"),"note lost "+texts);
            String typed=mode.equals("after-kill-edit")?"two changed":"typed, no Done";
            int count=Collections.frequency(texts,typed)+Collections.frequency(p.all(),typed);
            if(mode.equals("after-kill-edit")) check(texts.contains("two")!=texts.contains(typed)&&texts.size()==3,"edit "+texts);
            else { check(texts.contains("two"),"note lost "+texts);
                   // before the first draft write has finished, only the last words may be missing
                   check(count==1||(count==0&&Integer.parseInt(a[2])<5),"typed text "+count+" times "+texts+p.all()); }
            if(mode.equals("after-kill-edit")) check(count>=1||Integer.parseInt(a[2])<5,"edit text lost "+texts+p.all());
            check(count<=1,"twice "+texts+p.all());
        } else if(mode.equals("restored")) {
            Page p=open(dir,false,true);
            check(p.composer.text.equals("typed, no Done"),"draft gone after restart: '"+p.composer.text+"'");
            p.done();
            check(notes(dir).size()==4,"not saved"); check(!new java.io.File(dir,"shoal_drafts_0.json").exists(),"draft not cleared");
        } else if(mode.equals("restored-long")) {
            check(open(dir,false,true).composer.text.length()==4100,"long draft cut");
        } else if(mode.equals("restored-edit")) {
            Page p=open(dir,false,true);
            check(p.composer.text.equals("two changed")&&p.drafts.active.editingId==2,"edit draft gone");
            // another note asked for: nothing is lost and the user is told
            p.edit(note(1,"one"));
            check(p.composer.told==1&&p.composer.text.equals("two changed"),"tap on another note silent");
            p.edit(notes(dir).stream().filter(n->n.id==2).findFirst().get());
            check(p.composer.told==1,"told on the same note");
            p.done(); check(notes(dir).stream().anyMatch(n->n.id==2&&n.text.equals("two changed")),"edit not saved");
        } else if(mode.equals("locked")) {                    // restart on a locked phone, then unlock
            Page p=open(dir,true,true);
            check(p.composer.text.isEmpty(),"private draft on a locked phone");
            p.type("on lock screen"); p.persist(p.drafts);
            check(p.all().contains("typed, no Done"),"private draft dropped");
            p.drafts=null;
        } else if(mode.equals("locked-again")) {
            Page p=open(dir,true,true);
            check(p.composer.text.equals("on lock screen"),"lock screen draft: '"+p.composer.text+"'");
            p.persist(p.drafts); p.keyguard=false; p.drafts.active=new Draft(); p.readLocked();
            check(p.composer.text.equals("typed, no Done"),"private draft gone after unlock: '"+p.composer.text+"'");
        } else if(mode.equals("bfu")) {                       // before the first unlock: nothing read, nothing written
            java.io.File f=new java.io.File(dir,"shoal_drafts_0.json"); byte[] before=java.nio.file.Files.readAllBytes(f.toPath());
            Page p=open(dir,true,false); p.type("zz"); p.persist(p.drafts);
            check(!p.drafts.loaded&&Arrays.equals(before,java.nio.file.Files.readAllBytes(f.toPath())),"touched before unlock");
        } else if(mode.startsWith("damage-")) {             // bad JSON, or one bad entry beside a good one
            java.io.File f=new java.io.File(dir,"shoal_drafts_0.json");
            String bad=mode.equals("damage-json")?"{newer":"[{\"t\":\"typed, no Done\"},7,{\"c\":1}]";
            java.nio.file.Files.writeString(f.toPath(),bad);
            Page p=open(dir,false,true);
            check(p.drafts.loaded,"damaged file blocks drafts for good");
            check(mode.equals("damage-json")||p.composer.text.equals("typed, no Done"),"good entry lost");
            check(java.nio.file.Files.readString(new java.io.File(dir,"shoal_drafts_0.json.damaged1").toPath()).equals(bad),"damaged bytes not kept");
            p.type("typed, no Done"); p.persist(p.drafts);
        } else if(mode.equals("damaged-once")) {
            check(!new java.io.File(dir,"shoal_drafts_0.json.damaged2").exists()&&notes(dir).size()>=3,"set aside twice");
        } else if(mode.equals("io")) {                        // unreadable now is not damaged
            java.io.File f=new java.io.File(dir,"shoal_drafts_0.json"); byte[] before=java.nio.file.Files.readAllBytes(f.toPath());
            android.content.Context c=new android.content.Context(); c.dir=dir;
            Page p=new Page(); p.composer.p=p; p.store=ShoalNotesStore.get(c); p.drafts=new Drafts(); p.drafts.owner=ME;
            android.util.AtomicFile.failRead=true; p.loadDrafts(); p.type("zz"); p.persist(p.drafts);
            check(!p.drafts.loaded&&!p.drafts.loading&&Arrays.equals(before,java.nio.file.Files.readAllBytes(f.toPath()))
                &&!new java.io.File(dir,"shoal_drafts_0.json.damaged1").exists(),"I/O error treated as damage");
            android.util.AtomicFile.failRead=false; p.loadDrafts(); check(p.drafts.loaded&&p.all().contains("typed, no Done"),"no retry");
        } else if(mode.startsWith("screenoff-")) {            // typed unlocked, the lock comes, the process dies
            Page p=open(dir,false,true); p.type("typed, no Done"); p.keyguard=true;
            if(mode.equals("screenoff-persist-first")) p.persist(p.drafts);
            else { p.readLocked(); p.persist(p.drafts); }
        } else if(mode.equals("still-locked")) {
            Page p=open(dir,true,true);
            check(p.composer.text.isEmpty()&&p.all().contains("typed, no Done"),"private draft on a locked phone, or lost");
        } else if(mode.startsWith("late-")) {                 // the read ends after the phone was locked
            android.content.Context c=new android.content.Context(); c.dir=dir;
            Page p=new Page(); p.composer.p=p; p.store=ShoalNotesStore.get(c); p.drafts=new Drafts(); p.drafts.owner=ME;
            p.drafts.page=new java.lang.ref.WeakReference<>(p); p.readLocked();
            List<ShoalNotesStore.SavedDraft> got=new ArrayList<>(); p.store.loadDrafts(ME, got::addAll);
            check(got.size()==1,"nothing read");
            p.keyguard=true; if(mode.equals("late-released")) p.released=true;
            p.adopt(p.drafts,got);
            check(p.drafts.active.isEmpty()&&p.composer.text.isEmpty()&&p.all().contains("typed, no Done"),"late read showed a private draft");
        } else if(mode.equals("users")) {                     // A types, the phone switches to B, then A's text settles
            Page a2=open(dir,false,true); a2.type("A private");
            android.app.ActivityManager.user=10;
            Page b=new Page(); b.composer.p=b; b.store=a2.store; b.drafts=new Drafts(); b.drafts.owner=new Owner(10,110,0);
            b.loadDrafts(); b.type("B text"); a2.persist(a2.drafts); b.persist(b.drafts);
            String fa=java.nio.file.Files.readString(new java.io.File(dir,"shoal_drafts_0.json").toPath());
            String fb=java.nio.file.Files.readString(new java.io.File(dir,"shoal_drafts_10_s110_0.json").toPath());
            check(fa.contains("A private")&&!fa.contains("B text"),"A's file: "+fa);
            check(fb.contains("B text")&&!fb.contains("A private"),"B's file: "+fb);
            // a read for the user that is no longer current gives nothing and leaves that user unloaded
            Page late=new Page(); late.composer.p=late; late.store=a2.store; late.drafts=new Drafts(); late.drafts.owner=ME;
            late.loadDrafts(); check(!late.drafts.loaded,"adopted after the switch");
        } else if(mode.startsWith("deleted")) {               // the edited note is gone at the next start
            Page p=open(dir,false,true);
            p.store.submit(ME, cur -> ShoalNotes.remove(cur,2), ok -> check(ok,"remove"));
        } else if(mode.equals("orphan")) {
            Page p=open(dir,false,true);
            check(p.composer.text.equals("two changed")&&p.drafts.active.editingId<0,"orphan edit lost");
            p.done(); check(notes(dir).size()==3&&notes(dir).stream().anyMatch(n->n.text.equals("two changed")),"orphan not saved");
        }
    }
}
'''

harness = harness.replace('ShoalNotesPage', 'Page')
with tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    files = []
    for name, body in FAKES.items():
        f = tmp / 'j' / (name + '.java'); f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text('package %s;\n%s\n' % (os.path.dirname(name).replace('/', '.'), body)); files.append(f)
    h = tmp / 'j/Page.java'; h.write_text(harness); files.append(h)
    cls = tmp / 'cls'
    subprocess.run(['javac', '-nowarn', '--release', '17', '-proc:none', '-cp', jars[0], '-d', cls, *files,
                    src / 'ShoalNotes.java', src / 'ShoalNotesStore.java'], check=True)
    def run(work, *args, ok=(0,)):
        r = subprocess.run(['java', '-cp', '%s:%s' % (cls, jars[0]), 'com.android.systemui.samsung.quicksetting.shoal.Page',
                            args[0], str(work), *args[1:]], capture_output=True, text=True, timeout=120)
        if r.returncode not in ok:
            sys.exit('notes draft %s: %s' % (' '.join(args), r.stderr[-1500:]))
        return r
    def fresh(name, *steps):
        work = tmp / name; work.mkdir()
        for s in ('seed',) + steps:
            run(work, s)
        return work
    fresh('new', 'type', 'restored', 'format')
    fresh('old', 'old-file', 'type', 'restored', 'format')
    fresh('long', 'type-long', 'restored-long')
    fresh('edit', 'type-edit', 'restored-edit')
    fresh('lock', 'type', 'locked', 'locked-again')
    fresh('bfu', 'type', 'bfu')
    for kind in ('json', 'entry'):
        fresh('damage-' + kind, 'damage-' + kind, 'restored', 'damaged-once')
    fresh('io', 'type', 'io')
    for order in ('persist-first', 'stash-first'):
        fresh(order, 'screenoff-' + order, 'still-locked')
    for kind in ('live', 'released'):
        fresh('late-' + kind, 'type', 'late-' + kind)
    fresh('users', 'users')
    fresh('gone', 'type-edit', 'deleted', 'orphan')
    # Kill the process at every step of every write (draft, note, draft removal).
    for mode in ('kill-keep', 'kill-new', 'kill-edit'):
        for k in range(100):
            work = fresh('%s-%d' % (mode, k))
            r = run(work, mode, str(k), ok=(0, 137))
            run(work, 'after-' + mode, str(k))
            if r.returncode == 0:
                break
        if 'COMPLETE' not in r.stdout or k < 6:
            sys.exit('notes draft: kill points not covered: %s %d' % (mode, k))
        print('notes draft: %s killed at %d points, all notes found' % (mode, k))
print('notes draft replay: ok')
