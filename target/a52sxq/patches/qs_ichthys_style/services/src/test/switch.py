"""Replay display-handler user switches against the production helper, no settings writes."""
from pathlib import Path
import subprocess
import tempfile

SRC = Path(__file__).resolve().parents[1]
FLOOR = SRC / "com/android/server/display/K4AutoBrightnessFloor.java"
FAKES = {
    "android.os.Binder": """public class Binder {
        public static long identity=42;
        public static long clearCallingIdentity(){long old=identity; identity=0; return old;}
        public static void restoreCallingIdentity(long token){identity=token;}
    }""",
    "android.os.Bundle": """public class Bundle {
        public int user;
        public String value;
        public void putInt(String k,int u){assert k.equals("_user");user=u;}
        public String getString(String k){assert k.equals("value");return value;}
    }""",
    "android.content.Context": """public class Context {
        public ContentResolver cr = new ContentResolver();
        public ContentResolver getContentResolver() { return cr; }
    }""",
    "android.content.ContentResolver": """public class ContentResolver {
        public int registrations, reads;
        public boolean fail;
        public int outage;
        public String enabled="1", floor=".65";
        public android.os.Bundle call(String uri,String op,String key,android.os.Bundle args){
            assert android.os.Binder.identity==0;
            assert op.equals("GET_system") && uri.equals(key);
            int user=args.user==-2?android.provider.Settings.System.current:args.user;
            boolean toggle=key.equals("auto_brightness_min_floor_enabled");
            assert toggle || key.equals("auto_brightness_min_floor");
            reads++;
            if(fail) throw new SecurityException();
            if(outage==(toggle?1:2))return null;
            android.os.Bundle reply=new android.os.Bundle();
            reply.value=toggle?(user==11?"0":enabled):(user==0?floor:".25");
            return reply;
        }
        public android.database.ContentObserver observer;
        public void registerContentObserver(String uri,boolean tree,android.database.ContentObserver o,int user) {
            assert user == -1; registrations++; observer=o;
        }
        public void unregisterContentObserver(android.database.ContentObserver o) {}
    }""",
    "android.database.ContentObserver": """public abstract class ContentObserver {
        public ContentObserver(Object handler) {}
        public abstract void onChange(boolean self);
    }""",
    "android.os.SystemClock": """public class SystemClock {
        public static long now=2000;
        public static long uptimeMillis(){return now;}
    }""",
    "android.util.Log": "public class Log { public static int i(String tag,String msg){return 0;} }",
    "android.provider.Settings": """import android.content.ContentResolver;
    public class Settings {
        public static class System {
            public static int current;
            public static String getUriFor(String k){return k;}
            public static int getIntForUser(ContentResolver cr,String k,int def,int user){
                cr.reads++;
                if(cr.outage==1)return def;
                if(cr.fail) throw new SecurityException();
                return (user==-2?current:user)==11?0:1;
            }
            public static float getFloatForUser(ContentResolver cr,String k,float def,int user){
                cr.reads++;
                if(cr.outage==2)return def;
                return (user==-2?current:user)==0?.65f:.25f;
            }
        }
    }""",
    "com.android.server.display.Trial": """
    import android.provider.Settings;
    class AutomaticBrightnessController {
        android.content.Context mContext=new android.content.Context();
        boolean mLightSensorEnabled=true;
        int updates;
        java.util.Queue<Runnable> tasks=new java.util.ArrayDeque<>();
        class Handler {boolean post(Runnable r){return tasks.add(r);}}
        Handler mHandler=new Handler();
        void updateAutoBrightness(boolean send){assert send; updates++;}
        void drain(){while(!tasks.isEmpty())tasks.remove().run();}
    }
    class BrightnessRangeController {
        float mBrightnessMin=.02f;
        BrightnessRangeController mHbmController=this;
        float getCurrentBrightnessMax(){return .8f;}
    }
    public class Trial {
        static void switchTo(AutomaticBrightnessController c,int id) throws Exception {
            Settings.System.current=id;
            try {
                K4AutoBrightnessFloor.class.getMethod("userSwitched",AutomaticBrightnessController.class,int.class)
                    .invoke(null,c,id);
            } catch(NoSuchMethodException original) { /* old controller receives no switch signal */ }
        }
        static void check(AutomaticBrightnessController c,float expected) {
            float got=K4AutoBrightnessFloor.apply(c,new BrightnessRangeController(),.1f);
            assert android.os.Binder.identity==42;
            if(got!=expected)throw new AssertionError("floor expected "+expected+" got "+got);
        }
        public static void main(String[] args) throws Exception {
            AutomaticBrightnessController c=new AutomaticBrightnessController();
            check(c,.65f);
            switchTo(c,10);
            c.drain();
            check(c,.25f);
            assert c.updates==1;
            int reads=c.mContext.cr.reads;
            for(int i=0;i<100;i++)check(c,.25f);
            assert c.mContext.cr.reads==reads;
            AutomaticBrightnessController second=new AutomaticBrightnessController();
            check(second,.25f);
            switchTo(c,11);
            check(c,.1f); // disabled, even before queued work runs
            check(second,.25f);
            c.mContext.cr.observer.onChange(false);
            switchTo(c,0);
            c.drain();
            check(c,.65f); // old callbacks cannot restore the other floor
            check(second,.25f);
            c.mContext.cr.fail=true;
            switchTo(c,10);
            c.drain();
            check(c,.1f);
            c.mContext.cr.fail=false;
            android.os.SystemClock.now+=1001;
            check(c,.25f);
            int updates=c.updates;
            c.mLightSensorEnabled=false;
            switchTo(c,0);
            c.drain();
            check(c,.65f);
            assert updates==c.updates && c.mContext.cr.registrations==2;
            AutomaticBrightnessController cold=new AutomaticBrightnessController();
            switchTo(cold,10);
            Settings.System.current=0; // the display has the authoritative ID before first apply
            assert cold.mContext.cr.reads==0 && cold.mContext.cr.registrations==0;
            check(cold,.25f);
            cold.mContext.cr.observer.onChange(false);
            cold.drain();
            check(cold,.25f);
            for(int key=1;key<=2;key++) {
                AutomaticBrightnessController d=new AutomaticBrightnessController();
                android.content.ContentResolver cr=d.mContext.cr;
                cr.outage=key;
                check(d,.1f);
                int failedReads=cr.reads;
                cr.outage=0;
                android.os.SystemClock.now+=999;
                check(d,.1f);
                assert cr.reads==failedReads;
                android.os.SystemClock.now+=2;
                check(d,.65f); // recovery without a notification
                cr.outage=key;
                cr.observer.onChange(false);
                d.drain();
                check(d,.65f); // preserve a same-user floor
                switchTo(d,10);
                d.drain();
                check(d,.1f); // never carry another user's floor
                cr.outage=0;
                android.os.SystemClock.now+=1001;
                check(d,.25f);
                Settings.System.current=0;
            }
            for(String[] pair:new String[][]{{null,".6"},{"0",".6"},{"1",null},
                    {"bad",".6"},{"1","bad"},{"1","NaN"},{"1",".95"}}){
                AutomaticBrightnessController d=new AutomaticBrightnessController();
                android.content.ContentResolver cr=d.mContext.cr;
                cr.enabled=pair[0]; cr.floor=pair[1];
                float expected=".95".equals(cr.floor)?.8f:.1f;
                check(d,expected);
                int n=cr.reads;
                android.os.SystemClock.now+=60000;
                check(d,expected);
                assert n==cr.reads;
            }
        }
    }"""
}

with tempfile.TemporaryDirectory() as tmp:
    files = []
    for name, body in FAKES.items():
        package, cls = name.rsplit(".", 1)
        path = Path(tmp) / (cls + ".java")
        path.write_text("package " + package + ";\n" + body)
        files.append(path)
    subprocess.run(["javac", "--release", "11", "-d", tmp, FLOOR, *files], check=True)
    subprocess.run(["java", "-ea", "-cp", tmp, "com.android.server.display.Trial"], check=True)
