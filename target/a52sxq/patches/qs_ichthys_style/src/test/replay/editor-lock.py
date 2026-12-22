"""Run production ShoalEditor with deferred keyguard dismissal and replaceable panels."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
editor = (src / "ShoalEditor.java").read_text()
# Leave the entire editor implementation (including the real callback) intact.
editor = editor[editor.index("final class ShoalEditor {"):]
panel = (src / "ShoalPanelView.java").read_text()
cancel = "\n".join(line for line in panel.splitlines() if "ShoalEditor.cancelUnlock(this)" in line)
start = panel.find("    void clearEditTransition() {")
transition = "" if start < 0 else panel[start:panel.index("\n    }", start)+6]
motion = (src / "ShoalEditMotion.java").read_text()
motion = motion[motion.index("final class ShoalEditMotion {"):]
fixture = """
import java.lang.ref.WeakReference;
import java.util.ArrayList;
class ActivityManager {
    static int user;
    public static int getCurrentUser() {
        if (user == -2) throw new IllegalStateException("unknown user");
        return user;
    }
}
class KeyguardManager {
    boolean locked, unavailable, switchDuringRead, trusted;
    boolean isKeyguardLocked() {
        if (unavailable) throw new IllegalStateException("keyguard unavailable");
        if (switchDuringRead) ActivityManager.user=10;
        return locked;
    }
    boolean isDeviceLocked() { return !trusted && isKeyguardLocked(); }
}
class Intent { static final String ACTION_SCREEN_OFF="android.intent.action.SCREEN_OFF"; }
class IntentFilter {
    ArrayList<String> actions=new ArrayList<>();
    IntentFilter(String action){actions.add(action);}
    void addAction(String action){actions.add(action);}
}
abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }
class Context {
    static final int RECEIVER_NOT_EXPORTED=4;
    boolean deny;
    int id;
    public int getUserId(){return id;}
    KeyguardManager km=new KeyguardManager();
    KeyguardManager getSystemService(Class<KeyguardManager> k){return km;}
    Object getContentResolver(){return null;}
    BroadcastReceiver receiver;
    IntentFilter filter;
    void registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){
        if(deny) throw new SecurityException();
        filter=f;
        receiver=r;
    }
    void unregisterReceiver(BroadcastReceiver r){if(receiver==r) receiver=null;}
    void send(String action){
        if(receiver!=null && filter.actions.contains(action)) receiver.onReceive(this,new Intent());
    }
    void boundary(){send(Intent.ACTION_SCREEN_OFF);}
}
class Settings { static class System { static int getInt(Object o,String k,int d){return d;} } }
class ShoalUser { static int systemInt(Context c,String k,int d){return d;} }
class QSHost {
    final Context root, guest=new Context();
    boolean stale, wrongContext, missing;
    QSHost(Context root){this.root=root;guest.id=10;guest.km=root.km;}
    int getUserId(){return stale ? 0 : ActivityManager.user;}
    Context getUserContext(){return missing ? null : wrongContext || getUserId()==0 ? root : guest;}
}
class ShoalQs { static final String TAG="test"; }
class Log { static void i(Object... a){} static void w(Object... a){} static void e(Object... a){} }
class ShoalDialogs { static Object dependency(String s){return null;} }
class ActivityStarter {
    ArrayList<Runnable> jobs=new ArrayList<>();
    void postQSRunnableDismissingKeyguard(Runnable r){jobs.add(r);}
}
class ShoalTileActions {
    static ActivityStarter as;
    static ActivityStarter starter(Object o){return as;}
}
class ShoalEditView {
    boolean released, throwOnRelease;
    Context store; int owner;
    ShoalEditView(Context c,ShoalPanelView p,QSHost h,int owner){this.owner=owner;this.store=c;}
    void start(){}
    void release(){released=true;if(throwOnRelease) throw new IllegalStateException();}
}
class ShoalPanelView {
    Context c=new Context();
    float e=1;
    QSHost host=new QSHost(c); int opened;
    ShoalEditView editor, editFadingOut;
    static class Column {float alpha; void setAlpha(float a){alpha=a;}}
    Column column=new Column();
    void collapse(){e=0;boolean open=false;CANCEL_UNLOCK}
    TRANSITION
    float expansion(){return e;}
    Context getContext(){return c;}
    void showEditor(ShoalEditView v){editor=v;opened++;}
    void hideEditor(){editFadingOut=editor;editor=null;}
    void finishEditFade(){editFadingOut=null;}
}
class Replay {
    static int checks;
    static ArrayList<String> failures=new ArrayList<>();
    static void check(boolean ok,String name){checks++; if(!ok)failures.add(name);}
    static ShoalPanelView panel(boolean locked) {
        ActivityManager.user=0;
        ShoalTileActions.as=new ActivityStarter();
        ShoalPanelView p=new ShoalPanelView();
        p.c.km.locked=locked;
        ShoalEditor.register(p,p.host);
        return p;
    }
    static Runnable pending(ShoalPanelView p) {
        int n=ShoalTileActions.as.jobs.size();
        ShoalEditor.open(p);
        if(p.opened!=0 || ShoalTileActions.as.jobs.size()!=n+1)
            throw new AssertionError("locked request must defer exactly once");
        return ShoalTileActions.as.jobs.get(n);
    }
    public static void main(String[] args) {
        ShoalPanelView p=panel(false);
        ShoalEditor.open(p); ShoalEditor.open(p);
        check(p.opened==1,"ordinary edit opens once");
        int owner=p.editor.owner;
        check(ShoalEditor.canEdit(p.c,owner),"active editor");
        p.c.km.locked=true;
        check(!ShoalEditor.canEdit(p.c,owner),"lock before broadcast");
        p.c.km.locked=false;
        p.c.km.switchDuringRead=true;
        check(!ShoalEditor.canEdit(p.c,owner),"user switch before broadcast");
        p.c.km.switchDuringRead=false;
        ActivityManager.user=-2;
        check(!ShoalEditor.canEdit(p.c,owner),"failed user probe");
        ActivityManager.user=owner;
        p.c.km=null;
        check(!ShoalEditor.canEdit(p.c,owner),"missing manager during edit");
        p=panel(true);
        Runnable call=pending(p);
        p.c.km.locked=false;
        call.run();
        check(p.opened==1,"successful unlock");
        ShoalEditor.close(p);
        call.run();
        check(p.opened==1,"one-shot callback");
        p=panel(true);
        ShoalTileActions.as=null;
        ShoalEditor.open(p);
        check(p.opened==0,"missing starter");
        p=panel(true); p.c.km=null;
        ShoalEditor.open(p);
        check(p.opened==0,"missing manager");
        p=panel(true); p.c.km.unavailable=true;
        ShoalEditor.open(p);
        check(p.opened==0,"throwing manager");
        p=panel(true); pending(p).run();
        check(p.opened==0,"still locked");
        p=panel(true); call=pending(p); p.c.km=null; call.run();
        check(p.opened==0,"manager lost before callback");
        p=panel(true); call=pending(p);
        ShoalPanelView q=panel(false); call.run();
        check(p.opened==0 && q.opened==0,"panel replacement");
        ShoalEditor.open(p);
        check(p.opened==0 && q.opened==0 && ShoalTileActions.as.jobs.isEmpty(),"stale button");
        p=panel(true); call=pending(p);
        ShoalEditor.unregister(p); ShoalEditor.register(p,p.host);
        p.c.km.locked=false; call.run();
        check(p.opened==0,"same panel reattached");
        p=panel(true); call=pending(p); p.c.km.locked=false; ActivityManager.user=10; call.run();
        check(p.opened==0,"foreground changed before callback");
        p=panel(true); call=pending(p); p.c.km.locked=false; p.c.boundary(); call.run();
        check(p.opened==0,"screen off or switch invalidates pending unlock");
        p=panel(true); call=pending(p); p.c.km.locked=false; p.e=0; call.run();
        check(p.opened==0,"closed shade");
        p=panel(true); call=pending(p); p.c.km.locked=false; p.e=.5f; call.run();
        check(p.opened==0,"shade half closed");
        p=panel(false); p.e=.995f; ShoalEditor.open(p);
        check(p.opened==1,"fully expanded tolerance");
        p=panel(true); call=pending(p); p.c.km.locked=false;
        p.collapse(); p.e=1; call.run();
        check(p.opened==0,"shade collapsed then reopened");
        p=panel(false); p.c.km.switchDuringRead=true; ShoalEditor.open(p);
        check(p.opened==0,"user changes during keyguard read");
        p=panel(true); call=pending(p); p.c.km.locked=false; p.c.km.switchDuringRead=true;
        call.run();
        check(p.opened==0,"user changes while rechecking dismissal");
        p=panel(true); call=pending(p); Runnable newer=pending(p); p.c.km.locked=false;
        call.run(); check(p.opened==0,"superseded unlock");
        newer.run(); check(p.opened==1,"latest unlock succeeds");
        p=panel(false); ActivityManager.user=-2; ShoalEditor.open(p);
        check(p.opened==0,"owner lookup throws");
        p=panel(false); ActivityManager.user=-1; ShoalEditor.open(p);
        check(p.opened==0,"unknown owner");
        p=panel(false); ActivityManager.user=10; ShoalEditor.open(p);
        check(p.opened==1,"unlocked foreground guest can edit");
        check(p.editor.store==p.host.guest,"secondary edit needs secondary resolver");
        check(ShoalEditor.canEdit(p.editor.store,10),"secondary is allowed by current policy");
        p.host.stale=true;
        check(!ShoalEditor.canEdit(p.editor.store,10),"stale host cannot save");
        p.host.stale=false;
        ShoalEditView old=p.editor;
        p.c.boundary();
        check(old.released && p.editor==null && p.editFadingOut==null && p.column.alpha==1f,"no editor on screen off");
        ShoalEditor.open(p);
        p.c.send("android.intent.action.USER_SWITCHED");
        check(p.editor==null && p.editFadingOut==null,"switch clears active editor");
        p=panel(true); call=pending(p);
        p.c.send("android.intent.action.USER_SWITCHED");
        p.c.km.locked=false; call.run();
        check(p.opened==0,"switch away and back invalidates pending unlock");
        p=panel(false); ActivityManager.user=10; p.host.stale=true; ShoalEditor.open(p);
        check(p.opened==0,"host has not switched");
        p.host.stale=false; p.host.wrongContext=true; ShoalEditor.open(p);
        check(p.opened==0,"context has not switched");
        p.host.wrongContext=false; p.host.missing=true; ShoalEditor.open(p);
        check(p.opened==0,"missing context");
        p.host.missing=false; ShoalEditor.open(p);
        check(p.opened==1 && p.editor.store.id==10,"retry when host agrees");
        p=panel(false); p.c.deny=true; ShoalEditor.open(p);
        check(p.opened==0,"receiver denied");
        p.c.deny=false; ShoalEditor.open(p); check(p.opened==1,"monitor retry");
        ShoalEditor.unregister(p);
        check(p.c.receiver==null,"observer removed");
        p=panel(true); p.c.km.trusted=true;
        ShoalEditor.open(p);
        check(p.opened==0 && ShoalTileActions.as.jobs.size()==1,"visible trusted keyguard also dismisses first");
        p=panel(false); ShoalEditor.open(p); p.editor.throwOnRelease=true;
        p.c.boundary();
        check(p.editor==null && p.editFadingOut==null,"release failure still clears editor");
        if(!failures.isEmpty()) throw new AssertionError(failures);
        System.err.println("Shoal editor keyguard replay passed "+checks+" checks");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / 'Replay.java'
    path.write_text(fixture.replace("CANCEL_UNLOCK", cancel).replace("TRANSITION", transition) + motion + editor)
    subprocess.run(['javac', '-d', tmp, str(path)], check=True)
    subprocess.run(['java', '-cp', tmp, 'Replay'], check=True)
assert "ShoalEditor.open(panel)" in (src / "ShoalEditButton.java").read_text()
