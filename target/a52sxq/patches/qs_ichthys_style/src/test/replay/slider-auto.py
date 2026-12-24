"""Replay slider write results, delayed provider notifications and fading controls without a phone."""
from pathlib import Path
import re
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
slider = (root / "com/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider.java").read_text()
names = ("toggleAuto toggleFloor finishDrag writeFloor readFloor updatePills enabledForUser canChange "
         "performAccessibilityAction onNight watch readSettings restricted setListening release").split()
methods = []
for name in names + ["acceptsInput", "canToggle", "refreshModes", "automatic", "rebindUser", "observe", "unwatch", "quiet",
                     "unobserve", "sameUser"]:
    match = re.search(r"^    (?:(?:private|public) )?(?:static )?(?:void|boolean) " + name + r"\(.*?^    }",
                      slider, re.M | re.S)
    if match:
        methods.append(match.group())
    else:
        assert name not in names, name

probe = """
class Parent {
    public boolean performAccessibilityAction(int a, Probe.Bundle b) { return a == 42; }
}
class Probe extends Parent {
    static final int VISIBLE=0, GONE=8;
    static final String FLOOR="value", FLOOR_ENABLED="enabled";
    static final float A11Y_STEP=.05f;
    static final String SHOW_AUTO="show",SHAPE="shape",NIGHT_TILE="night";
    static class Intent {}
    static class IntentFilter {IntentFilter(String action){}}
    abstract static class BroadcastReceiver {abstract void onReceive(Context c,Intent i);}
    static class UserManager {
        static String DISALLOW_CONFIG_BRIGHTNESS="blocked";
        boolean blocked;
        boolean hasUserRestriction(String name){return blocked;}
    }
    static class Context {
        static final int RECEIVER_NOT_EXPORTED=4;
        ContentResolver cr=new ContentResolver();
        UserManager policy=new UserManager();
        ContentResolver getContentResolver(){return cr;}
        UserManager getSystemService(Class<UserManager> c){return policy;}
        BroadcastReceiver receiver;
        void registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){receiver=r;}
        void unregisterReceiver(BroadcastReceiver r){if(receiver==r)receiver=null;}
        void switched(){if(receiver!=null)receiver.onReceive(this,new Intent());}
    }
    static class ShoalDialogs {
        static class DialogUser {
            static Context foreground;
            Context context;
            static DialogUser capture(Context c){
                if(foreground==null)return null;
                DialogUser u=new DialogUser();u.context=foreground;return u;
            }
            boolean active(){return context==foreground;}
        }
    }
    abstract static class ContentObserver {
        ContentObserver(Object main){}
        abstract void onChange(boolean self);
    }
    static class ContentResolver {
        int night, scheduled;
        java.util.Map<String, ContentObserver> subscriptions=new java.util.HashMap<>();
        static int registrations;
        String failKey;
        void registerContentObserver(String k,boolean b,ContentObserver o){
            if(k.equals(failKey))throw new SecurityException();
            registrations++;subscriptions.put(k,o);}
        void unregisterContentObserver(ContentObserver o){subscriptions.values().removeIf(x->x==o);}
        void notifyKey(String k){if(subscriptions.containsKey(k))subscriptions.get(k).onChange(false);}
        int mode, enabled, calls;
        Float value;
        String fault="";
        boolean accept() {
            calls++;
            if (fault.equals("throw")) throw new SecurityException();
            return fault.isEmpty();
        }
    }
    static class Settings {
        static class Secure {
            static String getUriFor(String k){return k;}
            static int getInt(ContentResolver c,String key,int d){return d;}
        }
        static class System {
            static String getUriFor(String k){return k;}
            static final String SCREEN_BRIGHTNESS_MODE="mode";
            static final int SCREEN_BRIGHTNESS_MODE_MANUAL=0, SCREEN_BRIGHTNESS_MODE_AUTOMATIC=1;
            static int getInt(ContentResolver c,String key,int d) {
                return key.equals("mode") ? c.mode : key.equals("enabled") ? c.enabled : d;
            }
            static boolean putInt(ContentResolver c,String key,int v) {
                if (!c.accept()) return c.fault.equals("ignored");
                if (key.equals("mode")) c.mode=v; else c.enabled=v;
                return true;
            }
            static String getString(ContentResolver c,String key) {return c.value==null?null:"saved";}
            static float getFloat(ContentResolver c,String key,float d) {return c.value==null?d:c.value;}
            static boolean putFloat(ContentResolver c,String key,float v) {
                if (!c.accept()) return c.fault.equals("ignored");
                c.value=v;
                return true;
            }
        }
    }
    static class Log {static void e(Object... o){} static void w(Object... o){}}
    static class ShoalQs {static String TAG;}
    static class ShoalBrightnessMath {static int SHAPE_DEFAULT=0;static int percent(float v){return Math.round(v*100);}static String percentText(int p){return p+"%";}}
    static class ShoalBrightnessLabels {static String text(String s){return s;}}
    static class Pill {
        boolean active, enabled, selected, enabledLook, pressed, pending;
        void cancelPendingInputEvents(){pending=false;}
        void setPressed(boolean b){pressed=b;}
        int visibility;
        String text, description;
        void setEnabled(boolean v){enabled=v;}
        void setSelected(boolean v){selected=v;}
        void setContentDescription(String s){description=s;}
        void requestLayout(){} void invalidate(){}
        void setVisibility(int v){visibility=v;} int getVisibility(){return visibility;}
    }
    static class android {static class R {static class id {static int accessibilityActionSetProgress=3;}}}
    static class AccessibilityNodeInfo {
        static final int ACTION_SCROLL_FORWARD=1, ACTION_SCROLL_BACKWARD=2;
        static String ACTION_ARGUMENT_PROGRESS_VALUE="level";
    }
    static class Bundle {float getFloat(String k,float d){return 73f;}}
    static class ShoalSteps {static int MODE_OFF=0, MODE_ON=1;static int nextNightMode(int m){return m+1;}}
    static class ShoalHaptics {static boolean tileHaptics(Object c){return false;}}
    static class ShoalTileActions {static void longPressHaptic(Object n){}}
    static class ShoalColorDialogs {
        static int changes;
        static String EC_ON="eye",EC_TYPE="type",EC_SCHEDULED="schedule";
        static boolean eyeComfortOn(ContentResolver c){return c.night==1;}
        static int eyeComfortMode(ContentResolver c){return c.night==0?0:c.scheduled==1?2:c.night;}
        static void eyeComfortSetMode(Object n,Object t,int mode,ShoalDialogs.DialogUser u,Runnable applied){
            if(u!=null && u.active())changes++;
        }
        static boolean nightLight(Object n,Object t){changes++;return true;}
        static void eyeComfortSetMode(Object n,Object t,int mode){changes++;}
    }
    Object nightTile;
    int nightMode;
    Pill auto=new Pill(), floorPill=new Pill(), night=new Pill();
    Context owner=new Context();
    ContentResolver cr=owner.cr;
    ShoalDialogs.DialogUser user;
    BroadcastReceiver userReceiver;
    ContentObserver observer;
    ContentResolver observed;
    ShoalDialogs.DialogUser observedUser;
    Object main;
    boolean nightTinted;
    int shape;
    void applyNight(){} void rebuildTrack(){} void requestLayout(){}
    Object findTile(String name){return null;} void bindNight(Object t){}
    class Controller {
        boolean available=true;
        void setListener(Probe p){}
        void setListening(boolean b){}
        void release(){}
        ShoalDialogs.DialogUser committedUser;
        boolean committedAuto;
        void commit(float v){commits++;}
        void commit(float v,ShoalDialogs.DialogUser account,boolean automatic){
            committedUser=account;committedAuto=automatic;commits++;
        }
        void clearTemporary(){clears++;}
        float levelOf(float v){return v;} float linearOf(float v){return v;}
        void refresh(){} void refreshForUser(){}
    }
    Controller controller=new Controller();
    Probe panel=this;
    Context getContext(){return owner;}
    boolean autoMode, floorEnabled, restrictedNow, blocked, overridden, draggingFloor, dragging;
    boolean listening=true, showAuto=true, known=true;
    float level=.4f, floorLevel, alpha=1, rowAlpha=1;
    String autoLabel="Adaptive brightness";
    int commits, clears;
    boolean floorPreview, gaveUp, mirror;
    Probe velocity;
    void setBrightnessMirror(boolean visible){mirror=visible;}
    void recycle(){}

    float contentAlphaNow(){return alpha;}

    void invalidate(){} void showAdminSupport(){} void showOverrideToast(){}
    void setLevel(float v,boolean temp,boolean commit){level=v;if(commit)commits++;}
""" + "\n".join(methods) + """
    static int checks, failures;
    static void check(boolean ok,String name){
        checks++;
        if(!ok){failures++;System.out.println("FAIL "+name);}
    }
    Probe(int mode){
        ShoalDialogs.DialogUser.foreground=owner;
        user=ShoalDialogs.DialogUser.capture(owner);
        cr.mode=mode;autoMode=mode==1;readFloor();
    }
    boolean accurate(){
        boolean on=cr.mode==1;
        return autoMode==on && auto.active==on && auto.selected==on &&
            (autoLabel+", "+(on?"On":"Off")).equals(auto.description) &&
            floorPill.enabled==(on && controller.available && !blocked);
    }
    public static void main(String[] args){
        for(int mode=0;mode<=1;mode++) for(String fault:new String[]{"", "false","ignored","throw"}){
            Probe p=new Probe(mode);
            p.cr.fault=fault;
            p.toggleAuto();
            check(p.cr.calls==1 && p.cr.mode==(fault.isEmpty()?1-mode:mode) && p.accurate(),
                  "mode="+mode+" fault="+fault);
        }
        Probe p=new Probe(1);
        p.cr.mode=0;
        p.toggleFloor();
        check(p.cr.calls==0 && p.accurate(),"manual before observer");
        p=new Probe(1);
        p.cr.value=0f;
        p.toggleFloor();
        check(p.cr.calls==1 && p.cr.value==0 && p.floorEnabled && p.floorPill.active &&
              "0%".equals(p.floorPill.text),"saved zero");
        p.toggleFloor();
        check(!p.floorEnabled && !p.floorPill.active,"disable floor");
        p=new Probe(1);
        p.toggleFloor();
        check(p.floorEnabled && p.cr.value==p.level && p.cr.calls==2,"first minimum");
        for(String fault:new String[]{"false","throw","ignored"}){
            p=new Probe(1);
            p.cr.fault=fault;
            p.toggleFloor();
            check(!p.floorEnabled && p.cr.calls==1,"failed minimum "+fault);
            p.cr.value=.2f;
            p.toggleFloor();
            check(!p.floorEnabled && p.cr.calls==2,"failed enable "+fault);
            p.cr.enabled=1;
            p.readFloor();
            p.floorLevel=.9f;
            p.draggingFloor=p.floorPreview=true;
            p.finishDrag();
            check(p.floorLevel==.2f && p.cr.calls==3 && p.clears==1 && !p.floorPreview,
                  "revert floor "+fault);
        }
        for(int state=0;state<4;state++){
            p=new Probe(1);
            p.cr.enabled=1;p.cr.value=.2f;
            p.readFloor();
            p.floorLevel=.8f;
            p.draggingFloor=p.floorPreview=true;
            if(state==0)p.alpha=.2f; // collapse finishes a drag that already started
            if(state==1)p.cr.mode=0;
            if(state==2)p.cr.enabled=0;
            if(state==3)p.owner.policy.blocked=p.blocked=true;
            p.finishDrag();
            p.finishDrag();
            check(p.clears==1 && !p.draggingFloor && !p.floorPreview &&
                  p.cr.calls==(state==0?1:0) && p.cr.value==(state==0?.8f:.2f) &&
                  p.cr.value==p.floorLevel && p.accurate(),"floor end "+state);
        }
        p=new Probe(1);
        p.dragging=p.mirror=true;
        p.alpha=0;
        p.finishDrag();p.finishDrag();
        check(p.commits==1 && !p.mirror && p.gaveUp && p.controller.committedUser==p.user &&
              p.controller.committedAuto,"commit on collapse uses the displayed account and mode");
        for(int state=0;state<4;state++){
            p=new Probe(1);
            if(state==0)p.alpha=.49f;
            if(state==1)p.listening=false;
            if(state==2)p.owner.policy.blocked=p.blocked=true;
            if(state==3)p.controller.available=false;
            p.toggleFloor();p.toggleAuto();
            check(p.cr.calls==0,"blocked pills "+state);
            check(!p.performAccessibilityAction(1,null) && p.commits==0,"blocked progress "+state);
            if(state<2){
                ShoalColorDialogs.changes=0;
                p.onNight(false);p.onNight(true);
                check(ShoalColorDialogs.changes==0,"hidden night "+state);
            }
        }
        p=new Probe(1);
        p.rowAlpha=0;
        p.toggleFloor();p.toggleAuto();
        check(p.cr.calls==0,"mirror");
        p=new Probe(1);
        p.showAuto=false;
        p.toggleFloor();p.toggleAuto();
        check(p.cr.calls==0,"hidden auto");
        p=new Probe(0);
        p.alpha=.5f;
        p.toggleAuto();
        check(p.autoMode && p.accurate(),"visible threshold");
        check(p.performAccessibilityAction(1,null) && p.level>.4f,"forward");
        check(p.performAccessibilityAction(2,null) && p.level==.4f,"back");
        check(p.performAccessibilityAction(3,new Bundle()) && p.level==.73f,"set progress");
        check(p.performAccessibilityAction(42,null) && p.commits==3,"parent actions");
        ShoalColorDialogs.changes=0;
        p.onNight(false);p.onNight(true);
        check(ShoalColorDialogs.changes==2,"visible night");
        p=new Probe(0);
        Context second=new Context();
        second.cr.mode=1;second.cr.night=1;
        ShoalDialogs.DialogUser.foreground=second;
        p.user=null;p.listening=false;p.setListening(true);
        check(p.nightMode==1 && p.nightTinted && p.autoMode &&
              second.cr.subscriptions.size()==8 && p.cr.subscriptions.isEmpty(),"foreground observer");
        second.cr.scheduled=1;second.cr.notifyKey("schedule");
        check(p.nightMode==2,"schedule notification");
        second.cr.night=0;second.cr.notifyKey("eye");
        check(!p.nightTinted && p.nightMode==0,"eye notification");
        p.toggleAuto();
        check(p.cr.calls==0 && second.cr.calls==1 && second.cr.mode==0,"foreground auto target");
        ContentObserver old=second.cr.subscriptions.get("eye");
        ShoalDialogs.DialogUser.foreground=p.owner;
        ShoalColorDialogs.changes=0;
        p.toggleAuto();p.onNight(false);
        check(p.cr.calls==0 && second.cr.calls==1 && ShoalColorDialogs.changes==0,"queued switch");
        p.auto.pressed=p.night.pending=p.floorPill.pending=true;
        p.owner.switched();
        check(!p.auto.pressed && !p.night.pending && !p.floorPill.pending,"pending clicks canceled");
        check(second.cr.subscriptions.isEmpty() && p.cr.subscriptions.size()==8 &&
              p.nightMode==0 && !p.nightTinted,"rebind after switch");
        second.cr.night=1;
        if(old!=null)old.onChange(false);
        check(p.nightMode==0 && !p.nightTinted,"discard old callback");
        p.cr.night=1;p.cr.notifyKey("eye");
        check(p.nightMode==1 && p.nightTinted,"owner observer restored");
        p.dragging=p.mirror=true;
        ShoalDialogs.DialogUser.foreground=null;
        p.owner.switched();
        p.finishDrag();p.toggleAuto();p.onNight(false);
        check(p.cr.calls==0 && p.commits==0 && !p.mirror && !p.nightTinted &&
              p.cr.subscriptions.isEmpty(),"no identity, no stale drag");
        ShoalDialogs.DialogUser.foreground=second;
        p.owner.switched();
        check(second.cr.subscriptions.size()==8 && p.nightMode==2,"recover identity");
        p.setListening(false);
        ContentObserver kept=second.cr.subscriptions.get("eye");
        check(p.owner.receiver!=null && p.cr.subscriptions.isEmpty() && second.cr.subscriptions.size()==8,
              "a close keeps one set, the foreground user's");
        second.cr.night=0;second.cr.notifyKey("eye");p.owner.switched();
        check(p.nightMode==2 && p.user==null,"closed ignores changes and switches");
        int before=ContentResolver.registrations;
        for(int i=0;i<10;i++){p.setListening(true);p.setListening(false);}
        check(ContentResolver.registrations==before && second.cr.subscriptions.get("eye")==kept,
              "10 opens register nothing again");
        second.cr.night=1;p.setListening(true);
        check(p.nightMode==2 && p.nightTinted,"an open reads what changed while closed");
        second.cr.night=0;second.cr.notifyKey("eye");
        check(p.nightMode==0 && !p.nightTinted,"the kept observer still delivers");
        p.setListening(false);
        ShoalDialogs.DialogUser.foreground=p.owner;
        p.setListening(true);
        check(second.cr.subscriptions.isEmpty() && p.cr.subscriptions.size()==8 && p.user.context==p.owner,
              "a switch while closed moves the set");
        p.setListening(false);
        ShoalDialogs.DialogUser.foreground=second;
        second.cr.failKey="eye";
        p.setListening(true);p.setListening(false);
        second.cr.failKey=null;
        p.setListening(true);
        check(second.cr.subscriptions.size()==8 && p.cr.subscriptions.isEmpty(),"a failed set is retried");
        p.setListening(false);
        second.policy.blocked=true;
        p.setListening(true);
        p.toggleAuto();
        check(!p.auto.enabled && second.cr.calls==1 && !p.performAccessibilityAction(1,null),
              "foreground policy");
        BroadcastReceiver previous=p.owner.receiver;
        p.release();
        check(p.owner.receiver==null && second.cr.subscriptions.isEmpty() && p.cr.subscriptions.isEmpty(),"release");
        ShoalDialogs.DialogUser.foreground=p.owner;
        p.setListening(true);
        if(previous!=null)previous.onReceive(p.owner,new Intent());
        p.toggleAuto();
        check(p.auto.enabled && p.autoMode && p.cr.calls==1 && second.cr.subscriptions.isEmpty(),
              "reattach and restore owner policy");
        System.out.println("Brightness provider and input: "+checks+" checks, "+failures+" failures");
        if(failures!=0) throw new AssertionError();
    }
}
"""
with tempfile.TemporaryDirectory() as directory:
    path = Path(directory) / "Probe.java"
    path.write_text(probe)
    subprocess.run(["javac", "-d", directory, str(path)], check=True)
    subprocess.run(["java", "-cp", directory, "Probe"], check=True)
