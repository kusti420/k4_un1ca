"""Drive the actual controller with a paused background Handler and a recording DisplayManager."""
from pathlib import Path
import re
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
path = root / "com/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController.java"
controller = re.sub(r"^(?:package |import android\.|import com\.android\.).*\n", "", path.read_text(), flags=re.M)
controller = controller.replace('"android.hardware.display.BrightnessInfo"', '"BrightnessInfo"')
slider = path.with_name("ShoalBrightnessSlider.java").read_text()
methods = []
for name in ("setLevel", "moveFloor", "finishDrag", "watch", "unwatch", "quiet", "unobserve", "observe", "rebindUser",
             "readSettings", "onBrightness", "setListening", "canChange", "acceptsInput",
             "automatic", "sameUser","touch", "performAccessibilityAction", "release"):
    match = re.search(r"^    (?:private |public )?(?:static )?(?:void|boolean) " + name + r"\(.*?^    }", slider, re.M | re.S)
    assert match, name
    methods.append(match.group())
fixture = r"""
class Looper {
    static Looper getMainLooper(){return new Looper();}
}
class HandlerThread {
    HandlerThread(String s){}
    void start(){}
    Looper getLooper(){return new Looper();}
}
class Handler {
    static java.util.ArrayDeque<Runnable> jobs=new java.util.ArrayDeque<>();
    Handler(Looper l){}
    boolean post(Runnable r){jobs.addLast(r);return true;}
    void removeCallbacks(Runnable r){jobs.removeIf(j->j==r);delayed.removeIf(j->j==r);}
    static java.util.ArrayDeque<Runnable> delayed=new java.util.ArrayDeque<>();
    boolean postDelayed(Runnable r,long delay){
        assert delay>0 && delay<=1000;
        delayed.addLast(r);return true;
    }
    static void run(){
        int limit=100;
        while(!jobs.isEmpty()||!delayed.isEmpty()){
            if(--limit==0)throw new AssertionError("unbounded work");
            (jobs.isEmpty()?delayed:jobs).removeFirst().run();
        }
    }
}
class ContentObserver {
    ContentObserver(Handler h){}
    public void onChange(boolean self){}
}
class ContentResolver {
    java.util.Map<String,ContentObserver> registered=new java.util.HashMap<>();
    void emit(String key){ContentObserver o=registered.get(key);if(o!=null)o.onChange(false);}

    int mode;
    boolean unreadable;
    void registerContentObserver(String k,boolean b,ContentObserver o){registered.put(k,o);}
    void unregisterContentObserver(ContentObserver o){registered.values().removeIf(x->x==o);}
}
class ShoalUser {
    static final String[] NONE={};
    static class Watch {    // the controller's one foreground user; user-settings.py covers the switch
        ContentResolver cr; final Context base; final String[] keys; ContentObserver observer;
        Watch(Context base,Handler h,Runnable changed,String[] secure,String[] system){
            this.base=base;keys=system;observer=null;this.changed=changed;this.handler=h;
        }
        final Runnable changed; final Handler handler;
        boolean bind(){
            if(observer!=null)return false;
            cr=base.getContentResolver();
            observer=new ContentObserver(handler){public void onChange(boolean self){if(this==observer)changed.run();}};
            for(String k:keys)cr.registerContentObserver(k,false,observer);
            return true;
        }
        void close(){if(observer!=null)cr.unregisterContentObserver(observer);observer=null;}
        boolean current(){return true;}
    }
}
class Settings {
    static class Secure extends System {}

    static class System {
        static final String SCREEN_BRIGHTNESS_MODE="screen_brightness_mode";
        static final int SCREEN_BRIGHTNESS_MODE_MANUAL=0, SCREEN_BRIGHTNESS_MODE_AUTOMATIC=1;
        static String getUriFor(String k){return k;}
        static int getInt(ContentResolver cr,String k,int fallback){
            if(cr.unreadable)throw new SecurityException();
            return cr.mode;
        }
    }
}
class UserManager {
    static final String DISALLOW_CONFIG_BRIGHTNESS="blocked";
    boolean blocked;
    boolean hasUserRestriction(String name){return blocked;}
}
class Intent{}
class IntentFilter { IntentFilter(String s){} }
abstract class BroadcastReceiver{ public abstract void onReceive(Context c,Intent i); }
class ShoalSteps {static int MODE_OFF;}
class ShoalColorDialogs {
 static String EC_ON="eye",EC_TYPE="type",EC_SCHEDULED="auto_eye";
 static int eyeComfortMode(ContentResolver cr){return 0;}
 static boolean eyeComfortOn(ContentResolver cr){return false;}
}
class Context {
 static int RECEIVER_NOT_EXPORTED;
 BroadcastReceiver receiver;
 void registerReceiver(BroadcastReceiver r,IntentFilter f,int b){receiver=r;}
 void unregisterReceiver(BroadcastReceiver r){receiver=null;}

    static Context active;
    long serial=1;
    UserManager manager=new UserManager();
    ContentResolver resolver=new ContentResolver();
    ContentResolver getContentResolver(){return resolver;}
    <T>T getSystemService(Class<T> c){
        return c.cast(c==UserManager.class ? manager : Probe.dm);
    }
}
class ShoalDialogs {
    static class DialogUser {
        Context context;
        long serial;
        static DialogUser capture(Context c){
            Context a=Context.active;
            if(a==null)return null;
            DialogUser u=new DialogUser();u.context=a;u.serial=a.serial;return u;
        }
        boolean active(){return context==Context.active && serial==context.serial;}
    }
}
class Log {static void e(Object... o){} static void w(Object... o){} static void d(Object... o){}}
class ShoalQs {static String TAG;}
class ShoalBrightnessMath {static int SHAPE_DEFAULT,FLOOR_GRAB_DP;
 static boolean grabsFloor(Object...args){return false;}
    static float clamp01(float x){return Math.max(0,Math.min(x,1));}
    static float clampToFloor(float x,float floor,boolean active){return active?Math.max(floor,x):x;}
    static int gammaOfLevel(float v){return Math.round(v*65535);}
    static float levelOfGamma(int g){return g/65535f;}
}
class BrightnessUtils {
    static int convertLinearToGammaFloat(float v,float lo,float hi){return Math.round(v*65535);}
    static float convertGammaToLinearFloat(float lo,float hi,int g){return g/65535f;}
}
class BrightnessInfo {
    public float brightness=.5f,brightnessMinimum=0f,brightnessMaximum=1f;
    public boolean isBrightnessOverrideByWindow;
}
class Display {
    public BrightnessInfo getBrightnessInfo(){
        if(Probe.onRead!=null){Runnable r=Probe.onRead;Probe.onRead=null;r.run();}
        Probe.reads++;
        if(Probe.misses>0){Probe.misses--;return null;}
        return Probe.info;
    }
}
class DisplayManager {
    interface DisplayListener {
        void onDisplayAdded(int id);
        void onDisplayRemoved(int id);
        void onDisplayChanged(int id);
    }
    DisplayListener l; void registerDisplayListener(java.util.concurrent.Executor e,long flags,DisplayListener l){if(flags!=32)throw new AssertionError();this.l=l;}
    void unregisterDisplayListener(DisplayListener l){this.l=null;}
    Display getDisplay(int id){return new Display();}
    boolean fail;
    String calls="";
    public void setTemporaryBrightness(int id,float v){
        calls+=Float.isNaN(v)?"clear ":"preview"+Math.round(v*100)+" ";
    }
    public void setBrightness(int id,float v){
        if(fail)throw new IllegalStateException();
        calls+="save"+Math.round(v*100)+" ";
    }
}
class Probe { static int reads,misses; static BrightnessInfo info=new BrightnessInfo();
static class ViewParent{void requestDisallowInterceptTouchEvent(boolean b){}}
static class MotionEvent{
 int act;float x;
 static final int ACTION_DOWN=0,ACTION_MOVE=2,ACTION_UP=1,ACTION_CANCEL=3;
 MotionEvent(int a,float p){act=a;x=p;}
 int getActionMasked(){return act;} float getX(){return x;} float getY(){return 2;}
}
static class VelocityTracker{
 static VelocityTracker obtain(){return new VelocityTracker();}
 void addMovement(MotionEvent e){} void recycle(){}
}
static class Bundle{ float getFloat(String key,float d){return d;} }
static class android{static class R{static class id{static int accessibilityActionSetProgress=3;}}}
static class AccessibilityNodeInfo{static int ACTION_SCROLL_FORWARD=1,ACTION_SCROLL_BACKWARD=2;static String ACTION_ARGUMENT_PROGRESS_VALUE="level";}
static class View {boolean performAccessibilityAction(int a,Bundle b){return false;}}
static class Slider extends View implements ShoalBrightnessController.Listener {
 int shape,nightMode; boolean nightTinted,showAuto,floorEnabled,restrictedNow,listening,gaveUp,dragging,known,overridden;
 BroadcastReceiver userReceiver; ContentObserver observer; ContentResolver observed; ShoalDialogs.DialogUser observedUser; Handler main;
 class Pill {void cancelPendingInputEvents(){} void setPressed(boolean v){} }
 Pill auto=new Pill(),night=new Pill(),floorPill=new Pill();
 String SHOW_AUTO="show",SHAPE="shape",FLOOR="floor",FLOOR_ENABLED="enable",NIGHT_TILE="night";
 Slider panel=this,haptics=this; VelocityTracker velocity;
 float downX,downY,touchSlop=.03f,A11Y_STEP=.1f; boolean inRow;
 int trackTop(){return 1;} int getWidth(){return 100;} int edge(){return 0;}
 boolean rtl(){return false;} int dp(int d){return d;}
 float fracAt(float x){return x;} float progressVelocity(){return 0;}
 ViewParent getParent(){return null;} void start(){} void onProgress(float l,float v){}

 Context getContext(){return owner;}
 Object findTile(String t){return null;}
 float contentAlphaNow(){return 1;}
 void setBrightnessMirror(boolean v){} void recycle(){} void readFloor(){} void writeFloor(){} void requestLayout(){}
 void bindNight(Object t){} void applyNight(){} void rebuildTrack(){} void showOverrideToast(){} void showAdminSupport(){}
 boolean restricted(){return user.context.manager.blocked;}

    ShoalBrightnessController controller=Probe.c;
    ShoalDialogs.DialogUser user=ShoalDialogs.DialogUser.capture(Probe.owner);
    float level=.4f, floorLevel=.1f, floorDragBaseline=.4f;
    boolean floorPreview, draggingFloor=true, autoMode=true;
    boolean showFloor(){return autoMode;}
    void invalidate(){} void updatePills(){} void updateState(){}
    SLIDER_METHODS
}
    static void preview(float v){c.setTemporary(vARGS);}
    static void save(float v){c.commit(vARGS);}
    static DisplayManager dm;
    static Runnable onRead;
    static Context owner,second;
    static ShoalBrightnessController c;
    static int failures,checks,callbacks;
    static float reported;
    static void reset(){
        Handler.run();
        dm=new DisplayManager();owner=new Context();second=new Context();Context.active=owner;
        onRead=null;callbacks=0;reported=0;
        c=new ShoalBrightnessController(owner,0);
        c.setListener((level,override)->{callbacks++;reported=level;});
        if(!c.available)throw new AssertionError("framework doubles unavailable");
    }
    static void check(String why,String want){
        Handler.run();
        checks++;
        if(!dm.calls.trim().equals(want)){
            System.out.println("FAIL "+why+" expected ["+want+"] observed ["+dm.calls.trim()+"]");
            failures++;
        }
    }
    static void switchState(String scenario){
        switch(scenario){
            case "switch": Context.active=second;break;
            case "reuse": owner.serial++;break;
            case "unknown": Context.active=null;break;
            case "mode": owner.resolver.mode^=1;break;
            case "policy": owner.manager.blocked=true;break;
            case "read failure": owner.resolver.unreadable=true;break;
            default: throw new AssertionError();
        }
    }
    // No listener event is guaranteed after Display.getBrightnessInfo() temporarily returns null.
    static Slider attach(boolean reopen) {
        reset();
        info=new BrightnessInfo();
        Slider s=new Slider();s.user=null;s.draggingFloor=false;
        if(reopen){
            s.setListening(true);Handler.run();assert s.known;
            s.setListening(false);Handler.run();
        }
        reads=misses=0;
        return s;
    }

    static void retryCases(){
        for(boolean reopen:new boolean[]{false,true}){
            for(int missing=0;missing<=2;missing++){
                Slider s=attach(reopen);
                misses=missing; info.brightness=.25f;
                s.setListening(true);Handler.run();
                assert s.known && reads==missing+1 : "attach reopen="+reopen+" missing="+missing+" reads="+reads;
                assert Math.round(s.level*100)==25;
                assert s.performAccessibilityAction(1,null);
                check("accessibility after attach","preview35 save35");
                assert s.touch(new MotionEvent(0,.6f));
                assert s.touch(new MotionEvent(1,.6f));
                check("tap after attach","preview35 save35 preview60 save60");
            }
        }
        Slider s=attach(false);misses=100;
        s.setListening(true);Handler.run();
        assert !s.known && reads==3;
        assert !s.performAccessibilityAction(1,null);
        assert s.touch(new MotionEvent(0,.6f));
        assert s.touch(new MotionEvent(1,.6f));
        check("no information, no write","");
        assert reads==6 && !s.known;
        misses=0;
        assert s.touch(new MotionEvent(0,.3f));Handler.run();
        assert s.touch(new MotionEvent(2,.6f));
        assert s.touch(new MotionEvent(1,.6f));
        check("drag recovers after retry exhaustion","preview60 save60");

        // The retry must not resurrect a writable slider under an app window override.
        Slider blocked=attach(true);misses=2;info.isBrightnessOverrideByWindow=true;
        blocked.setListening(true);Handler.run();
        assert blocked.known && !blocked.performAccessibilityAction(1,null);
        assert blocked.touch(new MotionEvent(0,.6f));
        assert blocked.touch(new MotionEvent(1,.6f));
        check("override on retry","");

        // A display event already dispatched before unregister may arrive after hide.
        Slider hidden=attach(false);hidden.setListening(true);Handler.run();
        DisplayManager.DisplayListener stale=dm.l;
        hidden.setListening(false);Handler.run();
        stale.onDisplayChanged(0);Handler.run();
        assert reads==1 : "hidden event read display";
        check("late event after hide","");

        // Hide between a successful retry and the main-thread callback.
        Slider closing=attach(false);misses=1;closing.setListening(true);
        Handler.jobs.removeFirst().run();Handler.jobs.removeFirst().run();
        Handler.delayed.removeFirst().run();closing.setListening(false);Handler.run();
        assert !closing.known && reads==2;
        check("queued retry after hide","");

        for(String event:new String[]{"hide","release","switch","display"}){
            for(boolean inFlight:new boolean[]{false,true}){
                Slider panel=attach(false);misses=1;
                panel.setListening(true);
                Runnable interrupt=()->{
                    switch(event){
                        case "hide":panel.setListening(false);break;
                        case "release":panel.release();break;
                        case "switch":
                            Context.active=second;info.isBrightnessOverrideByWindow=true;
                            owner.receiver.onReceive(owner,null);break;
                        case "display":dm.l.onDisplayChanged(0);break;
                    }
                };
                if(inFlight)onRead=interrupt;
                Handler.jobs.removeFirst().run(); // register
                Handler.jobs.removeFirst().run(); // first read
                if(!inFlight){
                    assert Handler.delayed.size()==1;
                    interrupt.run();
                }
                Handler.run();
                boolean active=event.equals("switch")||event.equals("display");
                assert reads==(active?2:1) && panel.known==active : event+" reads="+reads;
                if(active){
                    assert panel.touch(new MotionEvent(0,.6f));
                    assert panel.touch(new MotionEvent(1,.6f));
                }
                check(event+" cancels retry",event.equals("display")?"preview60 save60":"");
            }
        }
    }
    public static void main(String[] args){
        retryCases();
        info=new BrightnessInfo();
        for(int mode=0;mode<=1;mode++){
            for(String scenario:new String[]{"switch","reuse","unknown","mode","policy","read failure"}){
                reset();owner.resolver.mode=mode;
                preview(.4f);save(.4f);
                switchState(scenario);
                check(scenario+" queued mode "+mode,"");
                reset();owner.resolver.mode=mode;
                preview(.4f);Handler.run();
                save(.4f);
                switchState(scenario);
                check(scenario+" prior preview mode "+mode,"preview40 clear");
                reset();owner.resolver.mode=mode;
                preview(.4f);Handler.run();
                switchState(scenario);
                preview(.6f);save(.6f);
                check(scenario+" mid-drag mode "+mode,"preview40 clear");
            }
            reset();owner.resolver.mode=mode;
            preview(.2f);preview(.4f);save(.4f);
            check("coalesce mode "+mode,"preview40 save40");
            reset();owner.resolver.mode=mode;
            preview(.3f);save(.3f);preview(.7f);save(.7f);
            check("two gestures mode "+mode,"preview30 save30 preview70 save70");
            reset();owner.resolver.mode=mode;
            preview(.4f);save(.4f);c.release();
            check("valid collapse mode "+mode,"preview40 save40");
            reset();owner.resolver.mode=mode;
            preview(.2f);Handler.run();c.clearTemporary();
            check("floor release mode "+mode,"preview20 clear");
            reset();owner.resolver.mode=mode;
            preview(.7f);save(.7f);dm.fail=true;
            check("failed commit mode "+mode,"preview70 clear");
            checks++;
            if(callbacks!=1 || Math.abs(reported-.5f)>.001f){
                failures++;System.out.println("FAIL no readback after failed commit");
            }
            reset();owner.resolver.mode=mode;
            preview(.4f);Handler.run();c.release();
            check("release with no save "+mode,"preview40 clear");
            reset();owner.resolver.mode=mode;
            preview(.4f);c.release();
            check("release with queued preview "+mode,"");
            reset();owner.resolver.mode=mode;
            preview(.2f);preview(.4f);preview(.8f);Handler.run();
            preview(.6f);save(.6f);
            check("multi-frame drag "+mode,"preview80 preview60 save60");
            reset();owner.resolver.mode=mode;
            preview(.2f);Handler.run();c.clearTemporary();preview(.6f);save(.6f);
            check("new drag after clear "+mode,"preview20 clear preview60 save60");
            reset();owner.resolver.mode=mode;
            preview(.2f);Handler.run();owner.resolver.mode^=1;
            preview(.4f);Handler.run();owner.resolver.mode=mode;save(.4f);
            check("observed interruption invalidates drag "+mode,"preview20 clear");
        }
        reset();save(.6f);onRead=()->Context.active=second;
        check("switch during display query","");
        reset();preview(.5f);save(.5f);onRead=()->owner.resolver.mode=1;
        check("mode change during display query","");
        reset();Context.active=second;second.resolver.mode=1;
        preview(.7f);save(.7f);owner.resolver.mode=1;
        check("secondary independent of owner","preview70 save70");
        reset();Context.active=second;second.resolver.mode=1;
        preview(.7f);save(.7f);second.resolver.mode=0;
        check("secondary mode changed","");
        reset();preview(.2f);save(.2f);Context.active=second;
        preview(.8f);save(.8f);
        check("new account gesture after stale gesture","preview80 save80");
        reset();preview(.2f);save(.2f);owner.resolver.mode=1;
        preview(.8f);save(.8f);
        check("new mode gesture after stale gesture","preview80 save80");
        reset();owner.resolver.mode=1;
        Slider slider=new Slider();
        slider.moveFloor(.2f);Handler.run();
        Context.active=second;second.resolver.mode=1;
        slider.moveFloor(.8f);
        check("first floor preview after switch","");
        reset();owner.resolver.mode=1;
        slider=new Slider();
        slider.moveFloor(.8f);Handler.run();slider.moveFloor(.2f);Handler.run();
        Context.active=second;second.resolver.mode=1;
        slider.moveFloor(.7f);
        check("floor restart after switch","preview80 clear");
        reset();owner.resolver.mode=1;
        slider=new Slider();
        slider.moveFloor(.8f);Handler.run();slider.moveFloor(.2f);Handler.run();
        slider.moveFloor(.7f);Handler.run();c.clearTemporary();
        check("normal floor restart","preview80 clear preview70 clear");
        reset();owner.resolver.mode=1;
        slider=new Slider();
        owner.resolver.mode=0;slider.autoMode=false;
        slider.moveFloor(.8f);
        check("floor cannot preview manual mode","");
        reset();owner.resolver.mode=0;
        slider=new Slider();slider.draggingFloor=false;slider.autoMode=false;
        slider.setLevel(.3f,true,true);
        check("manual slider tap","preview30 save30");
        reset();owner.resolver.mode=1;
        slider=new Slider();slider.draggingFloor=false;
        slider.setLevel(.6f,true,true);
        check("automatic slider tap","preview60 save60");
        reset();Slider s=new Slider();s.user=null;s.draggingFloor=false;s.setListening(true);Handler.run();
        assert s.known && !s.autoMode;
        s.dragging=true;s.setLevel(.3f,true,false);Handler.run();
        Context.active=second;second.resolver.mode=1;info.brightness=.72f;
        owner.receiver.onReceive(owner,null);assert s.gaveUp && !s.known && s.autoMode;
        check("switch","preview30 clear");assert s.known && Math.round(s.level*100)==72;
        second.resolver.mode=0;second.resolver.emit("screen_brightness_mode");assert !s.autoMode;
        info.brightness=.64f;second.resolver.emit("screen_brightness");Handler.run();
        assert Math.round(s.level*100)==72;
        dm.l.onDisplayChanged(1);Handler.run();assert Math.round(s.level*100)==72;
        dm.l.onDisplayChanged(0);Handler.run();assert Math.round(s.level*100)==64;
        assert s.canChange();s.setLevel(.54f,true,true);check("guest","preview30 clear preview54 save54");
        // Reopen with a new user before the display read completes.
        dm.calls="";
        s.setListening(false);Handler.run();Context.active=owner;info.isBrightnessOverrideByWindow=true;info.brightness=.14f;
        s.setListening(true);
        assert s.touch(new MotionEvent(0,.42f));assert s.touch(new MotionEvent(1,.42f));
        check("collapsed switch under override","");assert s.known && !s.canChange();
        // Pause after reading the old display, then deliver that result after a switch.
        dm.calls="";
        info.isBrightnessOverrideByWindow=false;info.brightness=.45f;dm.l.onDisplayChanged(0);Handler.jobs.removeFirst().run();
        Context.active=second;info.isBrightnessOverrideByWindow=true;
        owner.receiver.onReceive(owner,null);assert !s.known;Handler.jobs.removeFirst().run();
        assert s.touch(new MotionEvent(0,.61f));assert s.touch(new MotionEvent(1,.61f));
        check("queued callback after switch","");assert s.known && !s.canChange();
        System.out.println("Brightness queue: "+checks+" checks, "+failures+" failures");
        if(failures!=0)throw new AssertionError();
    }
}
"""
# Keep the controller-only cases runnable against the old API. Slider methods always compile unmodified.
args = ""
if "setTemporary(float level, ShoalDialogs.DialogUser" in controller:
    args = ",ShoalDialogs.DialogUser.capture(owner),Context.active!=null && Context.active.resolver.mode==1"
fixture = fixture.replace("vARGS", "v" + args).replace("SLIDER_METHODS", "\n".join(methods))
with tempfile.TemporaryDirectory() as folder:
    source = Path(folder) / "Probe.java"
    source.write_text(controller + fixture)
    subprocess.run(["javac", "-d", folder, str(source)], check=True)
    subprocess.run(["java","-ea", "-cp", folder, "Probe"], check=True)
