"""Run actual Slim launch callbacks with a delayed executor and switching users."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
panel = (src / 'SlimPanel.java').read_text()
tasks = (src / 'SlimTasks.java').read_text()
bound = ''
if 'private boolean boundCard(' in panel:
    bound = panel[panel.index('    private boolean boundCard('):panel.index('    /** RecentPanelView.startApplication:')]
previous = panel[panel.index('    void previous()'):panel.index('    private Set<String> hiddenApps()')].replace('android.content.ContentResolver', 'Object')
card = panel[panel.index('    public void open(SlimCardView'):panel.index('    /** RecentPanelView.removeApplication:')]
start = tasks[tasks.index('    static void start(Context'):tasks.rindex('}')]
probe = """
import java.util.*;
class LaunchProbe {
    static int user, lookup, direct, fallback, scenario;
    static String TAG = "launch";
    int mSettingsUser;
    Object mResolver=new Object();
    static boolean changed;
    static Set<String> hiddenApps(Object resolver,int owner){
        if(changed && scenario==14) return null;
        return changed ? Collections.singleton("secret") : Collections.emptySet();
    }
    boolean mShowing=true;
    Set<String> mBlacklist=Collections.emptySet();
    boolean mRestricted, mSettingsStale;
    void invalidateTaskSettings(){}
    Object mList=new Object();
    Context mApp = new Context();
    LaunchProbe mSidebar;
    static class Context {}
    static class Bundle {}
    static class Intent {
        static final int FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY=1, FLAG_ACTIVITY_NEW_TASK=2;
        Intent(Intent src) {}
        void addFlags(int flags) {}
    }
    class SlimCardView {
        SlimTasks.Item item = new SlimTasks.Item(150);
        Object parent=mList;
        Object getParent(){return parent;}
    }
    static class Log {
        static void w(String tag,String msg) {}
        static void w(String tag,String msg,Throwable t) { throw new AssertionError(t); }
        static void e(String tag,String msg,Throwable t) { throw new AssertionError(t); }
    }
    static class SlimLogic { static boolean startSucceeded(int r) { return r==0; } }
    static class SlimTasks {
        static class Item {
            int owner, userId, persistentId; String pkg; Intent intent;
            Item(int u){userId=persistentId=u;}
        }
        static int currentUser(){return user;}
        static Item previous(Object app,Set<String> hidden){return previous(app,hidden,currentUser());}
        static Item previous(Object app,Set<String> hidden,int owner) {
            lookup=owner;
            if(scenario==3) user=10;
            if(scenario==13) changed=true;
            return new Item(lookup);
        }
        static Bundle launchOptions(Context c) { return new Bundle(); }
        static Object taskService() {return null;}
        static void lookUp() {}
        static SlimTasks sStartFromRecents = new SlimTasks();
        Object invoke(Object service,int id,Bundle options) {
            direct=id;
            if(scenario==4) user=10;
            if(scenario==15){changed=true;return -1;}
            return scenario==4 || scenario==5 ? -1 : 0;
        }
        static void startForUser(Context c,int u,Intent i,Bundle b){fallback=u;}
        START
    }
    void cancelQueued(){} void hide(boolean b){mShowing=false;} void profileChanged(){}
    Set<String> hiddenApps(){return Collections.emptySet();}
    Queue<Runnable> pending=new ArrayDeque<>();
    java.util.concurrent.Executor mActions=pending::add;
    METHODS
    public static void main(String[] args) {
        int failures=0;
        for(boolean card : new boolean[]{false,true}) {
            for(scenario=0;scenario<(card?12:16);scenario++){
                if(!card && scenario>=7 && scenario<12)continue;
                changed=false;
                LaunchProbe p=new LaunchProbe();
                user=scenario==1 ? 10 : 0;
                if(scenario==6) p.mSettingsUser=user=-1;
                direct=lookup=fallback=-1;
                SlimCardView clicked=p.new SlimCardView();
                // ACTION_UP may post PerformClick before the panel rebinds or repopulates.
                if (scenario==7) p.mSettingsUser=user=10;
                if (scenario==8) p.mList=new Object();
                if (scenario==9) p.mShowing=false;
                if (scenario==10) clicked.parent=null;
                if (scenario==11) clicked.item.owner=p.mSettingsUser=user=10;
                if(card) p.open(clicked); else p.previous();
                if(card && scenario>=7 && scenario<=10 &&
                        (!p.pending.isEmpty() || (scenario!=9 && !p.mShowing))){
                    System.err.println("stale click dismissed or dispatched scenario="+scenario);
                    failures++;
                }
                if(scenario==2)user=10;
                if(scenario==12 || scenario==14)changed=true;
                while(!p.pending.isEmpty())p.pending.remove().run();
                boolean valid=scenario!=1 && scenario!=2 && scenario!=6 && (scenario<7 || scenario==11 || scenario>=12);
                int target=card ? 150 : 0;
                if(lookup!=(valid&&!card ? 0 : -1)
                        || direct!=(valid&&(card||scenario!=3)&&(scenario<12||scenario==15) ? target : -1)
                        || fallback!=(scenario==5 ? target : -1)){
                    System.err.println("card="+card+" case="+scenario+" lookup="+lookup+
                            " direct="+direct+" fallback="+fallback);
                    failures++;
                }
            }
        }
        if(failures!=0) throw new AssertionError(failures+" invalid launches");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "LaunchProbe.java")
    path.write_text(probe.replace('START\n', start).replace('METHODS', bound+previous+card))
    launches = subprocess.run(['java', str(path)], cwd=tmp)

# Exercise the real split callback on a delayed shell executor and the real
# hide/removeSidebar decision, without Android windows or a MultiStar binder.
system = (src / 'SlimSystem.java').read_text()
split = system[system.index('    static boolean split('):system.index('    /**\n     * RecentController.pinApp')]
split = (split[:split.index('            Class<?> msm')] +
         '            Object controller=null, options=null;\n' +
         '            int a=taskId1, b=taskId2;\n' +
         split[split.index('            shell.execute('):])
# Exercise kill through forceStop, omitting only the UI completion callback.
kill_start = panel.index('    public void kill(')
actions = (panel[panel.index('    public void info('):panel.index('    /** OPTION_KILL:')] +
           panel[kill_start:panel.index('                mMain.post(', kill_start)] + '} }); }\n' +
           panel[panel.index('    private void startSplit('):panel.index('    private void toast(')] +
           panel[panel.index('    public void pin('):panel.index('    private void applyFavorites(')] +
           panel[panel.index('    void hide(boolean animate)'):panel.index('        Root root = mRoot;', panel.index('    void hide(boolean animate)'))] + '}\n' +
           panel[panel.index('    private void removeSidebar('):panel.index('        WindowManager.LayoutParams lp = sidebar')] + '}\n')
probe = """
import java.util.ArrayDeque;
import java.util.concurrent.Executor;
class ActionProbe {
    int mSettingsUser, mGeneration;
    Object mList=new Object();
    boolean mShowing=true, mSidebarAttached=true, mInHide;
    SlimSidebar mSidebar=new SlimSidebar();
    Object mRecents, mApp;
    Executor mActions=SlimSystem.jobs::add;
    static int stopped, info;
    static String TAG="tag";
    static class Intent { static int FLAG_ACTIVITY_NEW_TASK=1; Intent(String a,String b){} void addFlags(int f){} }
    static class Uri { static String fromParts(String s,String pkg,String fragment){return pkg;} }
    static class Settings { static String ACTION_APPLICATION_DETAILS_SETTINGS="info"; }
    static int user, launches, prompts, splits;
    static class SlimRecents { static void showing(boolean b){} }
    static class SlimTasks {
        static int currentUser(){return user;}
        static Object launchOptions(Object app){return app;}
        static void startForUser(Object app,int u,Intent i,Object b){info=u;}
        static class Item { int owner, persistentId, userId=11; String pkg="work"; boolean dockable=true; String label; }
    }
    boolean guardCard(SlimCardView card) { return true; }
    class SlimCardView {
        SlimTasks.Item item=new SlimTasks.Item();
        Object parent=mList;
        Object getParent(){return parent;}
    }
    static class SlimSidebar {
        boolean queued=true;
        boolean hasQueued(){return queued;}
        void cancelQueued(){queued=false;}
        void launchQueued(){if(queued) launches++;}
    }
    static class Log {
        static void d(String tag,String s){}
        static void w(String tag,String s,Throwable t){throw new AssertionError(t);}
        static void e(String tag,String s,Throwable t){throw new AssertionError(t);}
    }
    static class SlimLogic {
        static final int SPLIT_NO_PARTNER=1, SPLIT_UNSUPPORTED=2, SPLIT_CLOSE=3;
        static int splitDecision(int a,int b,boolean x,boolean y){return 0;}
    }
    static class SlimSystem {
        static String TAG="";
        static int SPLIT_POSITION_TOP_OR_LEFT=0;
        static float SPLIT_RATIO=.5f;
        static ArrayDeque<Runnable> jobs=new ArrayDeque<>();
        static Executor shell=jobs::add;
        static SlimSystem start=new SlimSystem();
        void invoke(Object c,int a,Object opts,int b,Object o,int p,float r,Object t){
            if(a!=17 || b!=21)throw new AssertionError();
            splits++;
        }
        static boolean pin(Object recents,int id,String label){
            if(id!=17)throw new AssertionError();
            prompts++;
            return true;
        }
        static boolean forceStop(Object app,String pkg,int id,int target,int owner){
            if(owner!=user)throw new AssertionError();
            if(!"work".equals(pkg)||id!=17||target!=11)throw new AssertionError();
            stopped++;
            return true;
        }
        SPLIT_BODY
    }
    void toast(String text){throw new AssertionError(text);}
    ACTIONS
    public static void main(String[] args) {
        int failures=0;
        for(int op=0;op<3;op++) for(int mode=0;mode<(op==1?7:5);mode++){
            ActionProbe p=new ActionProbe();
            user=p.mSettingsUser=mode==3 ? -1 : mode==4 ? 10 : 0;
            if(mode==1) user=10;
            launches=prompts=splits=0;
            SlimCardView card=p.new SlimCardView();
            card.item.owner=p.mSettingsUser;
            card.item.persistentId=17;
            SlimTasks.Item other=new SlimTasks.Item();
            other.persistentId=21;
            if(op==1 && mode==5) user=p.mSettingsUser=10;
            if(op==1 && mode==6) p.mList=new Object();
            if(op==0)p.startSplit(card.item,other);
            if(op==1)p.pin(card);
            if(op==2)p.hide(true);
            if(mode==2)user=10;
            while(!SlimSystem.jobs.isEmpty())SlimSystem.jobs.remove().run();
            boolean current=mode!=1 && mode!=3 && mode<5;
            if(launches!=(op==2?1:0) || prompts!=(op==1 && current?1:0) ||
                    splits!=(op==0 && current && mode!=2?1:0)){
                System.err.println("op="+op+" mode="+mode+" launches="+launches+
                        " prompts="+prompts+" splits="+splits);
                failures++;
            }
        }
        for(int mode=0;mode<5;mode++){
            ActionProbe p=new ActionProbe();
            user=p.mSettingsUser=0;
            SlimCardView card=p.new SlimCardView();
            if(mode==1)user=10;
            if(mode==2)user=p.mSettingsUser=10;
            if(mode==3)p.mList=new Object();
            if(mode==4)card.item.owner=user=p.mSettingsUser=10;
            info=-1;
            p.info(card);
            if(info!=(mode==0||mode==4?11:-1)){
                System.err.println("info mode="+mode+" target="+info);
                failures++;
            }
        }
        for(int mode=0;mode<8;mode++){
            ActionProbe p=new ActionProbe();
            user=p.mSettingsUser=mode==4 ? -1 : mode==5 ? 10 : 0;
            SlimCardView card=p.new SlimCardView();
            card.item.owner=p.mSettingsUser;
            card.item.persistentId=17;
            stopped=0;
            if(mode==1)user=10;
            if(mode==6)user=p.mSettingsUser=10;
            if(mode==7)p.mList=new Object();
            p.kill(card);
            if(mode==1)user=0;
            if(mode==2)user=p.mSettingsUser=10;
            if(mode==3)user=-1;
            while(!SlimSystem.jobs.isEmpty())SlimSystem.jobs.remove().run();
            if(stopped!=(mode==0||mode==5?1:0)){
                System.err.println("kill mode="+mode+" stopped="+stopped);
                failures++;
            }
        }
        if(failures!=0)throw new AssertionError(failures+" invalid actions");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "ActionProbe.java")
    path.write_text(probe.replace('SPLIT_BODY', split).replace('ACTIONS', bound+actions))
    subprocess.run(['java', str(path)], cwd=tmp, check=True)

launches.check_returncode()

# A Java-only change would leave the APK using the old callbacks.
generated = Path(__file__).resolve().parents[3] / 'smali/com/android/systemui/recents/slim'
pin = (generated / 'SlimPanel.smali').read_text().split('.method public pin(', 1)[1].split('.end method', 1)[0]
shell = (generated / 'SlimSystem$1.smali').read_text().split('.method public run()', 1)[1].split('.end method', 1)[0]
if not pin.index('SlimTasks;->currentUser()I') < pin.index('SlimSidebar;->cancelQueued()V') < pin.index('SlimSystem;->pin('):
    raise AssertionError('stale pin callback')
if shell.index('SlimTasks;->currentUser()I') >= shell.index('Method;->invoke('):
    raise AssertionError('stale split callback')
kill, = [s for p in generated.glob('SlimPanel$*.smali') if 'SlimSystem;->forceStop(' in (s := p.read_text())]
if kill.index('SlimTasks;->currentUser()I') >= kill.index('SlimSystem;->forceStop('):
    raise AssertionError('stale force-stop callback')

tasks_code = (generated / 'SlimTasks.smali').read_text()
assert tasks_code.count('BooleanSupplier;->getAsBoolean()Z') == 2, 'missing launch or retry privacy check'
