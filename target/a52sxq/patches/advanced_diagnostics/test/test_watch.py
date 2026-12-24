"""Host exercise of the actual observer lifecycle with instrumented stand-ins."""
from pathlib import Path
from limits import run
from tempfile import TemporaryDirectory

PACKAGE = 'com.android.systemui.k4'
STUBS = {
    'android.net.wifi.WifiManager': 'public static int state=11; public int getWifiApState(){return state;}',
    'android.media.AudioPlaybackConfiguration': '',
    'android.media.AudioManager': '''
        public static int mode; public static boolean music;
        public static OnModeChangedListener modes; public static AudioPlaybackCallback playback;
        public interface OnModeChangedListener { void onModeChanged(int m); }
        public static class AudioPlaybackCallback {
            public void onPlaybackConfigChanged(java.util.List<AudioPlaybackConfiguration> l){} }
        public int getMode(){return mode;}
        public boolean isMusicActive(){return music;}
        public void addOnModeChangedListener(Object e,OnModeChangedListener l){modes=l;}
        public void removeOnModeChangedListener(OnModeChangedListener l){assert modes==l;modes=null;}
        public void registerAudioPlaybackCallback(AudioPlaybackCallback c,android.os.Handler h){playback=c;}
        public void unregisterAudioPlaybackCallback(AudioPlaybackCallback c){assert playback==c;playback=null;}''',
    PACKAGE+'.K4Network': 'public interface Sink { void event(String key, String value); }',
    'android.Manifest': 'public static class permission { public static String READ_PHONE_STATE="phone"; }',
    'android.util.Log': 'public static int w(String k, String v){return 0;}',
    'android.os.SystemClock': '''
        public static long elapsed, uptime;
        public static long elapsedRealtime(){return elapsed;}
        public static long uptimeMillis(){return uptime;}''',
    'android.view.Display': '''
        public static final int DEFAULT_DISPLAY=0, STATE_UNKNOWN=0, STATE_OFF=1, STATE_ON=2, STATE_DOZE=3;
        public int state=STATE_ON;
        public int getState(){return state;}''',
    'android.hardware.display.DisplayManager': '''
        public android.view.Display panel=new android.view.Display();
        public int reads;
        public android.view.Display getDisplay(int id){
            assert id==0;reads++;return panel;
        }''',
    'android.os.Handler': '''
        public Handler(Looper l){}
        public static Runnable pending;
        public boolean postDelayed(Runnable r,long delay) {
            assert delay==2000 && pending==null;pending=r;return true;
        }
        public void removeCallbacks(Runnable r){if(pending==r)pending=null;}
        public static void drain(){Runnable r=pending;pending=null;r.run();assert pending==null;}''',
    'android.os.Looper': 'public static Looper getMainLooper(){return null;}',
    'android.database.ContentObserver': '''
        public ContentObserver(android.os.Handler h){}
        public void onChange(boolean self){}''',
    'android.provider.Settings': '''
        public static class System {
            public static final String FONT_SCALE="font",ACCELEROMETER_ROTATION="rotation";
            public static String getString(android.content.ContentResolver r,String key){
                r.reads++; return "auto_adjust_touch".equals(key)?r.touch:r.raw;
            }
            public static String getUriFor(String k){return k;}
        }''',
    'android.os.SemSystemProperties': '''
        public static String enabled="1";
        // SystemUI is platform_app; of the Abyss properties the policy lets it read the switch only
        // (abyss.cil). A denied read returns "" on the phone, so the value would never be known.
        public static String get(String s){
            assert s.equals("persist.abyss.enabled") : "SystemUI may not read "+s;
            return enabled;}''',
    'android.content.res.Configuration': '''
        public static int SEM_DESKTOP_MODE_ENABLED=1, SEM_DESKTOP_MODE_DISABLED=0;
        public int semDesktopModeEnabled;
        public Configuration getConfiguration(){return this;}''',
    'android.content.pm.ResolveInfo': '''
        public ResolveInfo activityInfo=this;
        public String packageName="PRIVATE";''',
    'android.content.pm.PackageInfo': '''
        public PackageInfo applicationInfo=this;
        public String sourceDir;
        public long version=1999900000L;
        public long getLongVersionCode(){return version;}''',
    'android.content.pm.PackageManager': '''
        public static int MATCH_DEFAULT_ONLY=1,PERMISSION_GRANTED=0;
        public boolean denied,shadow,wrong;
        public ResolveInfo home=new ResolveInfo();
        public ResolveInfo resolveActivity(android.content.Intent i,int f){return home;}
        public PackageInfo getPackageInfo(String p,int flags){
            if(denied) throw new SecurityException("PRIVATE");
            String name=p.endsWith("camera")?"SamsungCamera":p.endsWith("lool")?"SmartManager_v5":"PhotoRemasterService";
            PackageInfo info=new PackageInfo();
            info.sourceDir=shadow?"/data/app/PRIVATE":"/system/priv-app/"+name+"/"+name+".apk";
            if(wrong) info.version=123;
            return info;
        }''',
    'android.telecom.TelecomManager': '''
        public String dialer="PRIVATE";
        public String getDefaultDialerPackage(){return dialer;}''',
    'android.os.UserManager': '''
        public static boolean foreground=true, denied;
        public static int reads;
        public boolean isUserForeground(){
            reads++;
            if(denied)throw new SecurityException("PRIVATE");
            return foreground;
        }''',
    'android.os.UserHandle': '''
        private final int id;
        private UserHandle(int id){this.id=id;}
        public static UserHandle getUserHandleForUid(int uid){return new UserHandle(uid/100000);}
        public boolean equals(Object other){return other instanceof UserHandle && ((UserHandle)other).id==id;}
        public int hashCode(){return id;}''',
    'android.os.Process': '''
        public static int uid=1000;
        public static int myPid(){return 421;}
        public static int myUid(){return uid;}
        public static UserHandle myUserHandle(){return UserHandle.getUserHandleForUid(uid);}''',
    'android.os.PowerManager': '''
        public boolean on=true,ignored;
        public boolean isInteractive(){return on;}
        public boolean isIgnoringBatteryOptimizations(String pkg){return ignored;}''',
    'android.app.AppOpsManager': '''
        public static String OPSTR_CAMERA="camera";
        public interface OnOpActiveChangedListener {
            void onOpActiveChanged(String op,int uid,String pkg,boolean active);
        }
        public OnOpActiveChangedListener listener;
        public void startWatchingActive(String[] ops,Object executor,OnOpActiveChangedListener l){listener=l;}
        public void stopWatchingActive(OnOpActiveChangedListener l){assert l==listener;listener=null;}''',
    'android.content.Intent': '''
        public static String ACTION_MAIN="main",CATEGORY_HOME="home",ACTION_SCREEN_ON="on",ACTION_SCREEN_OFF="off",
            ACTION_CONFIGURATION_CHANGED="config",ACTION_PACKAGE_ADDED="add",ACTION_PACKAGE_REMOVED="remove",
            ACTION_USER_SWITCHED="android.intent.action.USER_SWITCHED",EXTRA_REPLACING="replacing";
        String action;
        public int ap;
        public static final String ACTION_BATTERY_CHANGED="battery",ACTION_POWER_CONNECTED="power";
        public Intent(String a){action=a;}
        public Intent addCategory(String c){return this;}
        public String getAction(){return action;}
        public int getIntExtra(String s,int def){return ap;}
        public boolean getBooleanExtra(String s,boolean def){return true;}''',
    'android.content.IntentFilter': '''
        public IntentFilter(){}
        public IntentFilter(String s){}
        public boolean user;
        public void addAction(String s){if(Intent.ACTION_USER_SWITCHED.equals(s))user=true;}
        public void addDataScheme(String s){}''',
    'android.content.BroadcastReceiver': 'public void onReceive(Context c,Intent i){}',
    'android.content.ContentResolver': '''
        public int reads;
        public android.database.ContentObserver listener;
        public String raw="PRIVATE",touch;
        public java.util.Set<String> watched=new java.util.HashSet<>();
        public void registerContentObserver(String uri,boolean children,android.database.ContentObserver l){listener=l;watched.add(uri);}
        public void unregisterContentObserver(android.database.ContentObserver l){assert listener==l;listener=null;}''',
    'android.content.Context': '''
        public static int RECEIVER_NOT_EXPORTED=4;
        public boolean denied, userSwitch;
        public int permission;
        public ContentResolver r=new ContentResolver();
        public android.app.AppOpsManager ops=new android.app.AppOpsManager();
        public android.telecom.TelecomManager tel=new android.telecom.TelecomManager();
        public android.hardware.display.DisplayManager display=new android.hardware.display.DisplayManager();
        public android.os.PowerManager power=new android.os.PowerManager();
        public android.content.pm.PackageManager pm=new android.content.pm.PackageManager();
        public android.content.res.Configuration config=new android.content.res.Configuration();
        public BroadcastReceiver receiver;
        public ContentResolver getContentResolver(){return r;}
        public android.content.pm.PackageManager getPackageManager(){return pm;}
        public android.content.res.Configuration getResources(){return config;}
        public int checkSelfPermission(String p){return permission;}
        public Object getMainExecutor(){return null;}
        public String getPackageName(){return "PRIVATE";}
        public void registerReceiver(BroadcastReceiver b,IntentFilter f,int flag){
            assert flag==4;
            if(denied)throw new SecurityException("PRIVATE");
            userSwitch|=f.user;receiver=b;
        }
        public static int plugged;
        public Intent registerReceiver(Object none,IntentFilter f){
            assert none==null;Intent i=new Intent("battery");i.ap=plugged;return i;}
        public void unregisterReceiver(BroadcastReceiver b){assert receiver==b;receiver=null;}
        public <T> T getSystemService(Class<T> k){
            if(k==android.net.wifi.WifiManager.class)return k.cast(new android.net.wifi.WifiManager());
            if(k==android.media.AudioManager.class)return k.cast(new android.media.AudioManager());
            if(k==android.os.UserManager.class)return k.cast(new android.os.UserManager());
            if(k.isInstance(display))return k.cast(display);
            if(k.isInstance(ops))return k.cast(ops);
            if(k.isInstance(tel))return k.cast(tel);
            return k.cast(power);
        }''',
}
HARNESS = '''
import android.content.*;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.os.Handler;
import android.os.UserManager;
import android.view.Display;
import java.util.ArrayList;
public class Verify {
    static Context c=new Context();
    static ArrayList<String> events=new ArrayList<>();
    static void expect(String... tokens){
        for(String t:tokens) if(!events.contains(t))throw new AssertionError(t+" missing from "+events);
        events.clear();
    }
    static void event(String action){c.receiver.onReceive(c,new Intent(action));}
    static void asleep(long length,long sleep,Runnable before,Runnable during){
        if(before!=null)before.run();
        event("off");
        if(during!=null)during.run();
        SystemClock.elapsed+=length;SystemClock.uptime+=length-sleep;
        events.clear();event("on");
    }
    static void none(String key){
        assert events.stream().noneMatch(s -> s.startsWith(key+"=")) : events;
    }
    static void excused(String why,Runnable before,Runnable during,Runnable after){
        asleep(60000,0,before,during);expect("standby=unknown","standby_why="+why);
        if(after!=null)after.run();
    }
    public static void main(String[] args) {
        K4Watch w=new K4Watch(c,(key,value)->{
            assert !key.contains("PRIVATE") && !value.contains("PRIVATE");
            if(key.equals("owner_foreground"))assert value.matches("on|off|unknown");
            if(key.equals("user_switch"))assert value.equals("changed");
            if(key.equals("camera_other"))assert value.matches("active|observed_end|unknown");
            assert !key.contains("123456") && !value.contains("123456");
            events.add(key+"="+value);
        });
        w.start(); w.start();
        assert c.r.watched.contains("auto_adjust_touch") : c.r.watched;
        expect("touch_sensitivity=off","font_scale=same","rotation=same","package_version=good","default_home=same",
            "default_dialer=same","doze=same","tuning=same","property=same","permission=same",
            "dex=idle","camera=unknown","hotspot=idle",
            "camera_other=unknown","owner_foreground=on");
        assert c.userSwitch;
        UserManager.foreground=false;
        for(int i=0;i<2;i++){
            event(Intent.ACTION_USER_SWITCHED);
            expect("user_switch=changed","owner_foreground=off");
        }
        UserManager.denied=true;
        event(Intent.ACTION_USER_SWITCHED);
        expect("user_switch=changed","owner_foreground=unknown");
        UserManager.denied=false;UserManager.foreground=true;
        event(Intent.ACTION_USER_SWITCHED);
        expect("user_switch=changed","owner_foreground=on");
        c.r.raw="PRIVATE2"; SemSystemProperties.enabled="0";
        c.config.semDesktopModeEnabled=1;
        c.r.listener.onChange(false);
        expect("font_scale=changed","rotation=changed","tuning=changed","property=changed",
            "dex=active");
        // Touch sensitivity is the glove-mode switch: its state, not just "changed".
        for(String[] touch:new String[][]{{"1","on"},{"0","off"},{"PRIVATE","unknown"},{null,"off"}}){
            c.r.touch=touch[0];
            c.r.listener.onChange(false);
            expect("touch_sensitivity="+touch[1]);
        }
        c.r.raw=null;
        c.r.listener.onChange(false);
        expect("font_scale=unknown");
        c.r.raw="PRIVATE";
        c.r.listener.onChange(false);
        expect("font_scale=same");
        c.pm.home.packageName="PRIVATE2"; c.tel.dialer="PRIVATE2"; c.power.ignored=true;
        c.permission=-1; c.pm.wrong=true;
        event("remove");event("add");
        expect("default_home=changed","default_dialer=changed","permission=changed","doze=changed",
            "package_version=bad","update=begin","update=end");
        c.pm.denied=true;event("add");expect("package_version=unknown");
        c.pm.denied=false;c.pm.wrong=false;c.pm.shadow=true;event("add");expect("package_version=bad");
        c.pm.shadow=false;event("add");expect("package_version=good");
        Intent ap=new Intent("android.net.wifi.WIFI_AP_STATE_CHANGED");
        ap.ap=13;c.receiver.onReceive(c,ap);ap.ap=11;c.receiver.onReceive(c,ap);
        expect("hotspot=active","hotspot=idle");
        var camera=c.ops.listener;
        camera.onOpActiveChanged("camera",10,"PRIVATE",true);
        camera.onOpActiveChanged("camera",11,"PRIVATE",true);
        camera.onOpActiveChanged("camera",10,"PRIVATE",false);
        assert events.size()==1 : events;expect("camera=active");
        camera.onOpActiveChanged("camera",11,"PRIVATE",false);expect("camera=observed_end");
        camera.onOpActiveChanged("camera",123456,"PRIVATE",true);
        expect("camera=active","camera_other=active");
        camera.onOpActiveChanged("camera",123456,"PRIVATE_B",true);
        camera.onOpActiveChanged("camera",123456,"PRIVATE_B",true);
        camera.onOpActiveChanged("camera",123456,"PRIVATE",false);
        assert events.isEmpty() : events;
        camera.onOpActiveChanged("camera",123456,"PRIVATE",true);
        camera.onOpActiveChanged("camera",123456,"PRIVATE_B",false);
        assert events.isEmpty() : events;
        camera.onOpActiveChanged("camera",234567,"PRIVATE",true);
        camera.onOpActiveChanged("camera",10,"PRIVATE",true);
        camera.onOpActiveChanged("camera",123456,"PRIVATE",false);
        assert events.isEmpty() : events;
        camera.onOpActiveChanged("camera",234567,"PRIVATE",false);
        assert events.size()==1 : events;expect("camera_other=observed_end");
        camera.onOpActiveChanged("camera",10,"PRIVATE",false);
        expect("camera=observed_end");
        camera.onOpActiveChanged("camera",10,null,true);
        expect("camera=unknown","camera_other=unknown");
        camera.onOpActiveChanged("camera",10,"PRIVATE",false);
        assert events.isEmpty() : events;
        camera.onOpActiveChanged("camera",10,"PRIVATE",true);
        expect("camera=active");
        camera.onOpActiveChanged("camera",10,"PRIVATE",false);
        expect("camera=observed_end");
        camera.onOpActiveChanged("camera",10,"PRIVATE",false);
        expect("camera=unknown");
        SystemClock.elapsed=9000000000L;SystemClock.uptime=6000000000L;
        int displays=c.display.reads;
        event("off");expect("screen=off");c.r.raw="PRIVATE2";int reads=c.r.reads;
        c.r.listener.onChange(false);event("config");
        camera.onOpActiveChanged("camera",10,"PRIVATE",true);
        SystemClock.elapsed+=10000;SystemClock.uptime+=1500;
        event("off"); // duplicate broadcast must not restart the interval
        assert events.isEmpty() && reads==c.r.reads && c.display.reads==displays;
        SystemClock.elapsed+=70000;SystemClock.uptime+=3500;
        c.display.panel.state=Display.STATE_OFF;
        event("on");assert events.get(0).equals("screen=on");
        assert !events.contains("display=bad");
        expect("font_scale=changed","off_watch=3","camera=unknown",
            "camera_other=unknown","owner_foreground=on","off_elapsed_ms=80000","off_uptime_ms=5000","off_suspend_ms=75000","display=off","standby=ok");
        Handler.drain();expect("display=bad");
        event("on");
        assert events.stream().noneMatch(s -> s.startsWith("off_"));
        events.clear();
        event("off");expect("screen=off");
        SystemClock.elapsed+=60001;SystemClock.uptime+=60001;
        c.display.panel.state=Display.STATE_ON;
        event("on");expect("off_elapsed_ms=60001","off_uptime_ms=60001","off_suspend_ms=0","display=on","standby=bad");
        assert Handler.pending==null;
        event("off");expect("screen=off");
        SystemClock.elapsed+=59999;SystemClock.uptime+=59999;
        c.display.panel.state=Display.STATE_OFF;
        event("on");expect("standby=ok","display=off");
        c.display.panel.state=Display.STATE_ON;
        Handler.drain();expect("display=on");
        event("off");expect("screen=off");
        SystemClock.elapsed+=60000;SystemClock.uptime+=60000;
        c.display.panel.state=Display.STATE_OFF;
        event("on");expect("standby=bad","display=off","standby_why=none");
        // Under a tenth asleep is bad; a tenth is not; short intervals never are.
        asleep(60000,5999,null,null);expect("standby=bad","standby_why=none","off_suspend_ms=5999");
        asleep(60000,6000,null,null);expect("standby=ok");none("standby_why");
        asleep(59999,0,null,null);expect("standby=ok");none("standby_why");
        // Excuses seen at either edge or in between: no verdict, never bad.
        excused("charging",()->Context.plugged=2,null,()->Context.plugged=0);
        excused("charging",null,()->Context.plugged=1,()->Context.plugged=0);
        excused("charging",null,()->c.receiver.onReceive(c,new Intent(Intent.ACTION_POWER_CONNECTED)),null);
        excused("hotspot",()->android.net.wifi.WifiManager.state=13,null,()->android.net.wifi.WifiManager.state=11);
        excused("hotspot",null,()->{Intent i=new Intent("android.net.wifi.WIFI_AP_STATE_CHANGED");i.ap=13;c.receiver.onReceive(c,i);},null);
        excused("unknown",()->android.net.wifi.WifiManager.state=14,null,()->android.net.wifi.WifiManager.state=11);
        excused("call",null,()->android.media.AudioManager.modes.onModeChanged(3),null);
        excused("call",null,()->android.media.AudioManager.mode=2,()->android.media.AudioManager.mode=0);
        excused("audio",()->android.media.AudioManager.music=true,null,()->android.media.AudioManager.music=false);
        excused("audio",null,()->{android.media.AudioManager.music=true;
            android.media.AudioManager.playback.onPlaybackConfigChanged(null);
            android.media.AudioManager.music=false;},null);
        asleep(60000,0,null,null);expect("standby=bad","standby_why=none");
        c.display.panel.state=Display.STATE_OFF;
        asleep(60000,0,null,null);expect("standby=bad","display=off");
        event("off");expect("screen=off");assert Handler.pending==null;
        event("on");expect("display=off");
        c.power.on=false;
        Handler.drain();assert events.isEmpty();
        c.power.on=true;
        event("off");expect("screen=off");
        SystemClock.elapsed+=100;SystemClock.uptime+=110;
        c.display.panel.state=Display.STATE_DOZE;
        event("on");
        assert events.stream().noneMatch(s -> s.startsWith("off_"));
        expect("watch=unknown","display=unknown","standby=unknown");
        event("off");expect("screen=off");
        SystemClock.elapsed--;c.display.panel=null;
        event("on");
        assert events.stream().noneMatch(s -> s.startsWith("off_"));
        expect("watch=unknown","display=unknown","standby=unknown");
        event("off");expect("screen=off");
        c.display.panel=new Display();c.display.panel.state=Display.STATE_OFF;
        event("on");expect("display=off");assert Handler.pending!=null;
        var observer=c.r.listener;var receiver=c.receiver;
        w.stop();w.stop();assert Handler.pending==null;
        assert c.ops.listener==null && c.r.listener==null && c.receiver==null;
        assert android.media.AudioManager.modes==null && android.media.AudioManager.playback==null;
        c.power.on=false;c.display.panel=null;
        w.start();
        camera.onOpActiveChanged("camera",10,"PRIVATE",true);
        observer.onChange(false);receiver.onReceive(c,new Intent("on"));
        assert events.isEmpty();
        event("on");
        assert events.stream().noneMatch(s -> s.startsWith("off_"));
        expect("watch=unknown","font_scale=same","display=unknown");
        w.stop();c.power.on=true;c.permission=0;
        UserManager.foreground=false;
        w.start();expect("owner_foreground=off");
        event("off");expect("screen=off");
        int userReads=UserManager.reads;
        UserManager.foreground=true;
        event(Intent.ACTION_USER_SWITCHED);event(Intent.ACTION_USER_SWITCHED);
        c.ops.listener.onOpActiveChanged("camera",123456,"PRIVATE",true);
        assert events.isEmpty() && UserManager.reads==userReads;
        c.display.panel=new Display();
        c.display.panel.state=Display.STATE_ON;
        event("on");expect("user_switch=changed","owner_foreground=on");
        w.stop();UserManager.denied=true;
        w.start();expect("owner_foreground=unknown");w.stop();UserManager.denied=false;
        c.denied=true;w.start();expect("watch=unknown");w.stop();
        assert c.receiver==null && c.r.listener==null && c.ops.listener==null;
        System.out.println("PASS watcher lifecycle, drift, restoration, APK mismatches, redaction, standby clocks, one-shot display checks, denial");
    }
}
'''


def test_watch():
    source = Path(__file__).resolve().with_name('K4Watch.java')
    if not source.exists():
        source = source.parents[1] / 'src/ui/K4Watch.java'
    with TemporaryDirectory() as temp:
        root = Path(temp)
        for fqcn, body in STUBS.items():
            package, name = fqcn.rsplit('.', 1)
            (root / f'{name}.java').write_text(f'package {package}; public class {name} {{ {body} }}')
        (root / 'Verify.java').write_text(f'package {PACKAGE};\n{HARNESS}')
        run(['javac', '-J-XX:ActiveProcessorCount=1', '--release', '11', '-d', temp,
             source, *root.glob('*.java')], cwd=root, check=True)
        run(['java', '-XX:ActiveProcessorCount=1', '-ea', '-cp', temp, PACKAGE+'.Verify'],
            cwd=root, check=True)


if __name__ == '__main__':
    test_watch()
