"""Replay the tile's actual accessibility actions against a failing dialog and ActivityStarter."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
view = (src / "ShoalTileView.java").read_text()
actions = (src / "ShoalTileActions.java").read_text()


def method(name):
    return re.search(r"^    (?:private |public )?[\w<>]+ " + name + r"\(.*?^    }$", view, re.M | re.S)[0]


fixture = """
import java.util.*;
import java.lang.reflect.Method;
class Log { static void d(Object... a){} static void w(Object... a){} static void e(Object... a){} static void i(Object... a){} }
class ShoalQs { static String TAG="test"; }
class Bundle {}
class android {
    static class provider { static class Settings {
        static String ACTION_WIFI_SETTINGS="wifi", ACTION_BLUETOOTH_SETTINGS="bluetooth";
    }}
    static class os { static class SystemClock {static long uptimeMillis(){return 100;}} }
}
class Intent {
    static int FLAG_ACTIVITY_NEW_TASK=1;
    String action;
    Intent(String s){action=s;}
    Intent addFlags(int f){return this;}
}
class ActivityTransitionAnimator { static class Controller {} }
class Expandable {
    static Expandable Companion=new Expandable();
    Expandable fromView(View v){return this;}
    ActivityTransitionAnimator.Controller activityTransitionController(Object i){return null;}
}
class Dependency { static Dependency sDependency; Object getDependencyInner(Object key){return null;} }
class ActivityStarter {
    String launched;
    boolean fail;
    void postStartActivityDismissingKeyguard(Intent i,int n,ActivityTransitionAnimator.Controller c){
        if(fail) throw new SecurityException();
        launched=i.action;
    }
}
class DetailComposeRune {static List<String> tilesList=List.of("Wifi","Bluetooth","Flashlight","RotationLock","ScreenPrivacy");}
class DetailAdapter {
    Intent intent;
    boolean fail;
    Intent getSettingsIntent(){if(fail)throw new IllegalStateException();return intent;}
}
class QSTile {
    static class State {int state; CharSequence stateDescription,secondaryLabel; String expandedAccessibilityClassName;}
    String spec;
    DetailAdapter adapter;
    int clicks,secondary,longs,notices;
    boolean available=true, dialog, badSpec, badAvailable, badNotice;
    String getTileSpec(){if(badSpec)throw new IllegalStateException();return spec;}
    DetailAdapter getDetailAdapter(){return adapter;}
    boolean isDetailAvailable(){if(badAvailable)throw new IllegalStateException();return available;}
    void doDetailUnavailableAction(){if(badNotice)throw new IllegalStateException();notices++;}
    void click(Expandable e){clicks++;}
    void secondaryClick(Expandable e){secondary++;}
    void longClick(Expandable e){longs++;}
}
class QSTileImpl extends QSTile {
    ActivityStarter mActivityStarter;
    Intent intent;
    Intent getLongClickIntent(){return intent;}
}
class ShoalDialogs {
    static boolean longPress(View v,QSTile t){return t.dialog;}
    static boolean cycleTap(View v,QSTile t){return false;}
}
class AccessibilityNodeInfo {
    static int ACTION_LONG_CLICK=32;
    static class AccessibilityAction {int id; AccessibilityAction(int i,String s){id=i;}}
    Set<Integer> ids=new HashSet<>();
    void addAction(AccessibilityAction a){ids.add(a.id);}
    void setStateDescription(CharSequence s){}
    void setCheckable(boolean c){}
    void setChecked(boolean c){}
}
class TextUtils {
    static boolean isEmpty(CharSequence c){return c==null;}
    static boolean equals(CharSequence a,CharSequence b){return Objects.equals(a,b);}
    static String concat(Object... a){return "";}
}
class View {
    Object getContext(){return null;}
    CharSequence getAccessibilityClassName(){return "android.widget.Switch";}
    String string(String key,String fallback){return fallback;}
    void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info){}
    boolean performAccessibilityAction(int a,Bundle b){return a==16 && performClick();}
    public boolean performClick(){return false;}
}
""" + actions[actions.index("final class ShoalTileActions"):actions.index("    // --- feedback")] + """
    static CharSequence stateText(Object c,QSTile t,QSTile.State s){return "";}
}
class Replay extends View {
    boolean wide=true,tapWasActive,released;
    int STATE_UNAVAILABLE=0, STATE_ACTIVE=2;
    long tapAt;
    float downX;
    QSTile.State state;
    QSTile tile;
""" + re.search(r"^    private static final int A11Y_ACTION_DETAILS = .*;$",view,re.M)[0] + "\n".join(
    method(m) for m in ("dualTarget","getAccessibilityClassName","diagnosticSpec","handlesMainClick","performClick","onInitializeAccessibilityNodeInfo","performAccessibilityAction")) + """
    static List<String> failures=new ArrayList<>();
    static int checks;
    static void check(boolean ok,String name){checks++; if(!ok)failures.add(name);}
    void test(String phase,QSTile t,boolean advertised,boolean handled){
        tile=t;
        t.clicks=t.secondary=t.longs=0;
        AccessibilityNodeInfo node=new AccessibilityNodeInfo();
        try{onInitializeAccessibilityNodeInfo(node);}
        catch(Throwable x){failures.add(phase+" node escaped "+x);}
        check(node.ids.contains(A11Y_ACTION_DETAILS)==advertised,phase+" advertisement");
        boolean ok=false;
        try{ok=performAccessibilityAction(A11Y_ACTION_DETAILS,null);}
        catch(Throwable x){failures.add(phase+" escaped "+x);}
        check(ok==handled,phase+" result");
        check(t.clicks==0 && t.secondary==0 && t.longs==0,phase+" sent tile gesture");
    }
    void run(){
        for(String spec:List.of("Wifi","MobileData")){
            QSTileImpl t=new QSTileImpl();
            t.spec=spec;
            t.adapter=new DetailAdapter();
            test(spec+" no starter or intent",t,true,false);
            t.mActivityStarter=new ActivityStarter();
            t.mActivityStarter.fail=true;
            t.adapter.intent=new Intent("adapter");
            test(spec+" launch denied",t,true,false);
            t.mActivityStarter.fail=false;
            test(spec+" adapter",t,true,true);
            check("adapter".equals(t.mActivityStarter.launched),"adapter intent");
            t.adapter.fail=true;
            t.intent=new Intent("settings");
            test(spec+" tile settings",t,true,true);
            check("settings".equals(t.mActivityStarter.launched),"tile intent");
            t.intent=null;
            t.mActivityStarter.launched=null;
            test(spec+" missing intent",t,true,spec.equals("Wifi"));
            check(Objects.equals(t.mActivityStarter.launched,spec.equals("Wifi")?"wifi":null),"known settings");
            t.mActivityStarter=null;
            t.dialog=true;
            test(spec+" internet",t,true,true);
            t.available=false;
            test(spec+" unavailable",t,true,true);
            check(t.notices==1,"Samsung unavailable action");
            t.badNotice=true;
            test(spec+" broken unavailable handler",t,true,false);
            t.badNotice=false;t.badAvailable=true;
            test(spec+" broken availability",t,true,false);
            t.badAvailable=false;t.available=true;
            wide=false;
            test(spec+" stale after resize",t,false,false);
            wide=true;
            check(performAccessibilityAction(16,null) && t.clicks==1,spec+" normal click");
            check(!performAccessibilityAction(999,null),"delegate unknown");
        }
        QSTileImpl data=new QSTileImpl();
        data.spec="MobileData";
        test("plain mobile tile",data,false,false);
        QSTile plugin=new QSTile();
        plugin.spec="custom";
        plugin.adapter=new DetailAdapter();
        test("plugin missing details",plugin,true,false);
        check(ShoalTileActions.openDetails(this,plugin,false) && plugin.longs==1 && plugin.clicks==0,
                "physical plugin hold still delegates");
        plugin.badSpec=true;
        test("broken plugin",plugin,true,false);
        plugin.adapter=null;
        test("broken spec in node",plugin,false,false);
        testPluginGestures(plugin);
        if(!failures.isEmpty()) throw new AssertionError(failures);
        System.out.println("Tile accessibility details passed "+checks+" checks");
    }
    // Separate gesture regressions from the accessibility Details assertion count.
    static void requireGesture(boolean ok,String name){
        if(!ok) throw new AssertionError(name);
    }
    void testPluginGestures(QSTile plugin){
        tile=plugin;
        state=new QSTile.State();
        state.state=STATE_UNAVAILABLE;
        wide=false;
        requireGesture("android.widget.Button".equals(getAccessibilityClassName()),"broken spec accessibility role");
        state.expandedAccessibilityClassName="custom.role";
        requireGesture("custom.role".equals(getAccessibilityClassName()),"preserve plugin role");
        wide=true;
        requireGesture(performClick() && plugin.clicks==0,"unavailable tap with broken spec");
        state.state=STATE_ACTIVE;
        requireGesture(performClick() && plugin.clicks==0,"broken spec cannot dispatch tap");
        ShoalTileActions.secondaryClick(this,plugin);
        requireGesture(plugin.secondary==0,"broken spec cannot dispatch secondary");
        plugin.badSpec=false;
        requireGesture(performClick() && plugin.clicks==1,"recovered plugin tap");
        ShoalTileActions.secondaryClick(this,plugin);
        requireGesture(plugin.secondary==1,"recovered secondary");
        released=true;
        requireGesture(!performClick() && !performAccessibilityAction(16,null) && plugin.clicks==1,"retired tap");
        requireGesture(!performAccessibilityAction(A11Y_ACTION_DETAILS,null),"retired details");
        released=false;
    }
    public static void main(String[] args){new Replay().run();}
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "Replay.java"
    path.write_text(fixture)
    subprocess.run(["javac", "-d", tmp, path], check=True)
    subprocess.run(["java", "-cp", tmp, "Replay"], check=True)
