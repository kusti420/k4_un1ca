"""Run sidebar taps and queued starts with SystemUI on user zero."""
from pathlib import Path
import tempfile
import subprocess

src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
side = (src / 'SlimSidebar.java').read_text()
panel = (src / 'SlimPanel.java').read_text()
callbacks = side[side.index('    void launchQueued()'):side.index('    /** The sidebar is the focused')]
probe = """
class SidebarProbe {
    static int foreground, target;
    int mOwner;
    String TAG = "";
    Entry mQueued;
    SidebarProbe mHost=this, mToast;
    void cancel() {}
    void sidebarLaunched() {}
    SidebarProbe getContext(){return this;}
    void startActivity(Intent i){target=0;}
    static class SlimTasks {
        static int currentUser(){return foreground;}
        static void startForUser(SidebarProbe c,int user,Intent i,Object opts){target=user;}
    }
    static class Intent {
        static int ACTION_MAIN=1, CATEGORY_LAUNCHER=2, FLAG_ACTIVITY_NEW_TASK=4, FLAG_ACTIVITY_RESET_TASK_IF_NEEDED=8;
        Intent(int action){}
        Intent addCategory(int c){return this;}
        Intent setComponent(Entry e){return this;}
        Intent addFlags(int f){return this;}
    }
    static class Entry { Entry component = this; String flattenToShortString(){return "app";} }
    static class Log {
        static void d(String tag,String s){}
        static void w(String tag,String s,Throwable t){throw new AssertionError(t);}
    }
    CALLBACKS
    public static void main(String[] args) {
        int failures=0;
        for(int owner : new int[]{0,10,-1}) for(int user : new int[]{0,10,-1}) for(boolean queued : new boolean[]{false,true}){
            SidebarProbe p=new SidebarProbe();
            p.mOwner=owner;
            target=-1;
            p.mQueued=new Entry();
            foreground=user;
            if(queued) p.launchQueued(); else p.launch(p.mQueued);
            int expected = owner>=0 && user==owner ? owner : -1;
            if(target!=expected){
                failures++;
                System.err.println("sidebar owner="+owner+" current="+user+" queued="+queued+" actual="+target);
            }
        }
        if(failures!=0) throw new AssertionError(failures+" wrong sidebar starts");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "SidebarProbe.java")
    path.write_text(probe.replace('CALLBACKS', callbacks))
    subprocess.run(['java', str(path)], cwd=tmp, check=True)

# The cached window is SystemUI's. Query packages with the settings user's context.
for fragment in ('final int owner = mSettingsUser;', 'new SlimSidebar(mCtx, SlimPanel.this, owner,',
                 'Context userContext = mSettingsContext;',
                 'SlimSidebar.load(userContext, content, SlimIcons.load(userContext,'):
    if fragment not in ' '.join(panel[panel.index('private void addSidebar()'):panel.index('private void removeSidebar(')].split()):
        raise AssertionError(fragment)
if 'mOwner = owner;' not in side:
    raise AssertionError('missing sidebar owner')

# Sidebar and cards share a single parsed pack. Neither may seed it from the window user.
tasks = (src / 'SlimTasks.java').read_text()
for source, fragment in ((panel, 'rq.settingsContext = mSettingsContext;'),
                         (panel, 'rq.owner = mSettingsUser;'),
                         (tasks, 'SlimIcons.load(rq.settingsContext, rq.iconPack, rq.labelVersion)'),
                         (tasks, 'if (user < 0 || currentUser() != user) return result;')):
    if fragment not in source:
        raise AssertionError(fragment)

# Execute the actual attach, worker and delivery callbacks in a deterministic order with the real
# pack cache. A package broadcast can invalidate a result already posted to the main thread.
add = panel[panel.index('    private void addSidebar()'):panel.index('    private void removeSidebar(')]
forget = panel[panel.index('    private void forgetLabels('):panel.index('    /** Main thread. An older snapshot')]
harness = """
package com.android.systemui.recents.slim;

import java.util.*;

class SlimLogic {
    static final int MAX_MAX_APPS=50, SLIDE_IN_MS=450;
    static boolean labelKeyIsPackage(String key,String pkg){return key.equals(pkg);}
    static boolean sidebarEnabled(int enabled,String content){return enabled==1;}
    static boolean autoColor(int value){return false;}
}
class SlimPanel {
    static int checks, failures;
    static void check(boolean ok,String name){
        if(!ok){ System.err.println("FAIL "+name); failures++; }
        checks++;
    }
    static class SlimTasks {
        static int user;
        static int currentUser(){return user;}
        static SlimLabelCache<String,String> labels;
    }
    static class Queue extends ArrayDeque<Runnable> {
        void post(Runnable r){add(r);}
        void postDelayed(Runnable r,int delay){add(r);}
        void execute(Runnable r){add(r);}
        void next(){remove().run();}
    }
    static class Context {
        float density=1;
        Context getResources(){return this;}
        Context getDisplayMetrics(){return this;}
        Context getCurrentWindowMetrics(){return this;}
        Context getBounds(){return this;}
        int height(){return 1080;}
        void addView(View v,int p){}
        <T> T getSystemService(Class<T> type){return type.cast(new android.app.KeyguardManager());}
    }
    static class Root {}
    static class View {
        interface OnApplyWindowInsetsListener {WindowInsets onApplyWindowInsets(View v,WindowInsets i);}
        void setPadding(int l,int t,int r,int b){}
        void setOnApplyWindowInsetsListener(OnApplyWindowInsetsListener l){}
    }
    static class WindowInsets {
        Insets getInsets(int type){return null;}
        static class Type {
            static int systemBars(){return 1;}
            static int displayCutout(){return 2;}
        }
    }
    static class Insets {int left,right,top,bottom;}
    static class Log {static void d(String tag,String msg){} static void w(String tag,String msg,Throwable t){throw new AssertionError(t);}}
    static class SlimIcons {
        static int revision;
        static String load(Context c,String pack,long version) {
            String icon=SlimTasks.labels.pack(version);
            if(icon==null){
                icon=pack+"-"+revision;
                SlimTasks.labels.savePack(version,icon);
            }
            return icon;
        }
    }
    static class SlimSidebar extends View {
        List<Object> bound=new ArrayList<>();
        SlimSidebar(Object... args){}
        static int widthPx(float density,float scale){return 60;}
        static List<Object> load(Context c,String content,String icon){
            if(c!=scoped || !"app".equals(content))throw new AssertionError("wrong account/context");
            return Collections.singletonList(icon);
        }
        void setEntries(List<Object> entries,int h){bound.addAll(entries);}
    }
    static Context scoped=new Context();
    final Context mCtx=new Context(),mSettingsContext=scoped,mWm=mCtx;
    int mSidebarUse=1,mSettingsUser=10,mSidebarScale=100,mGeneration=1,mSidebarNoLabels,mSidebarText,
        FOREGROUND,mSidebarBg,mSidebarSimultaneous=1,scrim;
    boolean mShowing=true,mSidebarAttached,mLeft;
    Root mRoot=new Root();
    final Context mApp=new Context();
    java.lang.reflect.Method mDeviceLocked;
    String mSidebarContent="app",mIconPack="pack",TAG="Slim";
    SlimPanel mTheme=this;
    SlimSidebar mSidebar;
    Object mLast,mPreload;
    Queue mMain=new Queue(),mLoader=new Queue();
    int params(Object... args){return 0;}
    void fail(Throwable t){throw new AssertionError(t);}
    long labelVersion(){return SlimTasks.labels.configure(mIconPack,"en",420,0);}
    FORGET
    ATTACH
    static SlimPanel open(){
        SlimTasks.user=10;
        SlimTasks.labels=new SlimLabelCache<>();
        SlimIcons.revision=1;
        SlimPanel p=fresh();
        p.addSidebar();
        p.mMain.next();
        p.mLoader.next();
        return p;
    }
    static SlimPanel fresh(){
        SlimPanel p=new SlimPanel();
        android.app.KeyguardManager.LOCKED.clear();
        try { p.mDeviceLocked=android.app.KeyguardManager.class.getMethod("isDeviceLocked",int.class); }
        catch(NoSuchMethodException e){throw new AssertionError(e);}
        return p;
    }
    static void close(SlimPanel p){p.mShowing=false;p.mSidebar=null;p.mSidebarAttached=false;p.mGeneration++;}
    /** Everything posted so far runs, the delayed attach included. */
    static void drain(SlimPanel p){
        while(!p.mMain.isEmpty()||!p.mLoader.isEmpty()){
            if(!p.mMain.isEmpty())p.mMain.next(); else p.mLoader.next();
        }
    }
    static boolean bound(SlimPanel p){return p.mSidebar!=null&&p.mSidebar.bound.equals(List.of("pack-1"));}
    static SlimPanel waiting(int simultaneous){
        SlimTasks.user=10;
        SlimTasks.labels=new SlimLabelCache<>();
        SlimIcons.revision=1;
        SlimPanel p=fresh();
        p.mSidebarSimultaneous=simultaneous;
        p.addSidebar();
        return p;
    }
    static void lifetime(){
        // A list reload bumps the list generation. The sidebar of this open still comes and fills.
        for(int simultaneous=0;simultaneous<2;simultaneous++){
            SlimPanel p=waiting(simultaneous);
            p.mGeneration++;
            drain(p);
            check(bound(p),"a list reload before the attach keeps the sidebar, simultaneous="+simultaneous);
        }
        SlimPanel p=open();
        p.mGeneration++;
        drain(p);
        check(bound(p),"a list reload while the sidebar loads keeps its result");
        p=waiting(0);
        close(p);
        drain(p);
        check(p.mSidebar==null,"a closed panel gets no sidebar");
        p=waiting(0);
        close(p);
        p.mShowing=true;
        p.mRoot=new Root();
        drain(p);
        check(p.mSidebar==null,"a reopened panel does not take the old open's request");
        p=waiting(0);
        SlimTasks.user=0;
        drain(p);
        check(p.mSidebar==null,"a switched user gets no sidebar");
        p=waiting(0);
        android.app.KeyguardManager.LOCKED.add(10);
        drain(p);
        check(p.mSidebar==null,"a locked user gets no sidebar");
        p=open();
        SlimSidebar shown=p.mSidebar;
        android.app.KeyguardManager.LOCKED.add(10);
        drain(p);
        check(shown.bound.isEmpty(),"a result for a locked user is rejected");
        p=open();
        android.app.KeyguardManager.LOCKED.add(11);
        drain(p);
        check(bound(p),"another profile's lock does not empty the sidebar");
        p=open();
        p.mDeviceLocked=null;
        drain(p);
        check(bound(p),"no lock check on this build: as before");
    }
    static void invalidate(SlimPanel p){
        SlimIcons.revision++;
        p.forgetLabels(p.mIconPack);
    }
    public static void main(String[] args){
        SlimPanel p=open();
        p.mMain.next();
        check(p.mSidebar.bound.equals(List.of("pack-1")) && p.mLoader.isEmpty(),"fresh binds once");
        for(int changes=1;changes<=3;changes++){
            p=open();
            for(int i=0;i<changes;i++){
                invalidate(p);
                p.mMain.next();
                check(p.mSidebar.bound.isEmpty(),"never publish stale entries");
                check(p.mLoader.size()==1 && p.mMain.isEmpty(),"single asynchronous refresh");
                if(p.mLoader.isEmpty())break;
                p.mLoader.next();
            }
            if(!p.mMain.isEmpty())p.mMain.next();
            check(p.mSidebar.bound.equals(List.of("pack-"+(changes+1))) && p.mLoader.isEmpty(),
                    "publish latest pack after "+changes+" replacements");
        }
        for(int kind=0;kind<3;kind++) for(boolean stale:new boolean[]{false,true}){
            p=open();
            SlimSidebar original=p.mSidebar;
            if(stale)invalidate(p);
            if(kind==0)SlimTasks.user=0;
            if(kind==1)close(p);
            if(kind==2)p.mSidebar=new SlimSidebar();
            p.mMain.next();
            check(original.bound.isEmpty() && (p.mSidebar==null || p.mSidebar.bound.isEmpty()) && p.mLoader.isEmpty(),
                    "obsolete owner, generation or view must not retry or bind");
        }
        lifetime();
        p=open();
        p.mIconPack="new";
        p.mMain.next();
        if(!p.mLoader.isEmpty()){p.mLoader.next();p.mMain.next();}
        check(p.mSidebar.bound.equals(List.of("new-1")),"use current pack and stamp together");
        System.err.println("Sidebar delivery: "+checks+" checks, "+failures+" failures");
        if(failures!=0)System.exit(1);
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "SlimPanel.java")
    keyguard = Path(__file__).resolve().parents[1] / 'fake/android/app/KeyguardManager.java'
    path.write_text(harness.replace('FORGET', forget).replace('ATTACH', add))
    subprocess.run(['javac', '-d', tmp, path, keyguard, src / 'SlimLabelCache.java'], check=True)
    subprocess.run(['java', '-cp', tmp, 'com.android.systemui.recents.slim.SlimPanel'], check=True)
