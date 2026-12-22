"""Host lifecycle tests for the real recorder coordinator. No Android IPC or device."""
import subprocess
import tempfile
from pathlib import Path

STUBS = {
    'android.content.Context': '''public class Context {
        public static final int MODE_PRIVATE=0;
        public Object getContentResolver(){return null;}
        public SharedPreferences prefs=new SharedPreferences();
        public Context createDeviceProtectedStorageContext(){return this;}
        public static java.io.File dir;
        public java.io.File getFilesDir(){
            if(dir==null) dir=new java.io.File(System.getProperty("k4dir"));
            return dir;
        }
        public SharedPreferences getSharedPreferences(String k,int m){return prefs;}
    }''',
    'android.content.SharedPreferences': '''public class SharedPreferences {
        public interface Editor {
            Editor remove(String key);
            Editor putBoolean(String key,boolean value);
            Editor putInt(String key,int value);
            boolean commit();
            void apply();
        }
        public java.util.Map<String,Integer> data=new java.util.HashMap<>();
        public int getInt(String k,int d){return data.getOrDefault(k,d);}
        public Editor edit(){return new Editor(){
            public Editor remove(String k){data.remove(k);return this;}
            public Editor putInt(String k,int n){data.put(k,n);return this;}
            public Editor putBoolean(String k,boolean b){if(!fail)opt=b;return this;}
            public boolean commit(){return !fail;}
            public void apply(){}
        };}
        public Boolean opt; public boolean fail;
        public boolean getBoolean(String k,boolean fallback){return opt==null?fallback:opt;}

    }''',
    'android.provider.Settings': """public class Settings {
        public static class Global {
            public static String BOOT_COUNT="boot"; public static int boot=7;
            public static int getInt(Object c,String k,int d){return boot;}
        }
    }""",
    'android.os.Process': 'public class Process {public static int uid;public static int myUid(){return uid;}}',
    'android.os.Bundle': '''public class Bundle extends java.util.HashMap<String,String> {
        public void putInt(String k,int i){put(k,Integer.toString(i));}
        public void putString(String k,String v){put(k,v);}
    }''',
    'android.os.Handler': '''public class Handler {
        public static java.util.Queue<Runnable> tasks=new java.util.ArrayDeque<>();
        public static Runnable alarm;
        public Handler(Looper l){}
        public static void drain(){while(!tasks.isEmpty())tasks.remove().run();}
        public void post(Runnable r){tasks.add(r);}
        public void postDelayed(Runnable r,long ms){if(ms!=20)throw new AssertionError(); alarm=r;}
        public void removeCallbacks(Runnable r){if(alarm==r)alarm=null;}
    }''',
    'android.os.Looper':'public class Looper {public static Looper getMainLooper(){return null;}}',
    'android.os.SystemClock':'public class SystemClock {public static long now; public static long elapsedRealtime(){return now;}}',
    'com.android.systemui.k4.Mock':r'''
import android.os.*;
import android.content.Context;

class K4Catalog {static boolean LAB=Boolean.getBoolean("lab"); static boolean OWNER=Boolean.getBoolean("owner");}
class K4Rules {
    static int created;
    K4Rules(){created++;}
    long due=Long.MAX_VALUE;
    String accept(long t,String k,String v,String owner){
        if(k.equals("wifi")) due=t+20;
        if(k.equals("off_watch"))return "0\tsim_loss\twarn\tunknown\n0\twifi_loss\twarn\tunknown\n";
        if(t>=due){
            due=Long.MAX_VALUE;
            return t+"\twifi_loss\twarn\tunknown\n";
        }
        return "";
    }
    long deadline(){return due;}
}
class K4Network {
    interface Sink {void event(String k,String v);}
    static Sink live;
    static int count;
    K4Network(Context c,Sink s){live=s;}
    boolean drainWake(){return true;}
    void start(){count++; live.event("screen","on");}
    void stop(){count--;}
}
class K4Watch {
    static int count;
    K4Watch(Context c,K4Network.Sink s){}
    void start(){count++;}
    void stop(){count--;}
}
class K4Trace {
    static Bundle command(String m){return new Bundle();}
    static void screen(boolean active){assert K4Events.awake()==active;}
}

class Check {
    static String events(){return K4Events.command("snapshot").get("events");}
    static void running(boolean on){
        Handler.drain();
        assert K4Network.count==(on?1:0) && K4Watch.count==K4Network.count;
        assert K4Events.awake()==on;
    }
    public static void main(String[] args) {
        Context c=new Context();
        android.os.Process.uid=101000;
        c.prefs.opt=true;
        K4Events.init(c);
        running(false);
        android.os.Process.uid=1000;
        c.prefs.opt=null;
        if(args.length>0)c.prefs.opt=Boolean.valueOf(args[0]);
        K4Events.init(c);
        boolean initial=c.prefs.getBoolean("",K4Catalog.LAB);
        running(initial);
        if(!initial)assert events()==null && K4Rules.created==0;
        K4Events.command("stop");
        running(false);
        c.prefs.fail=true;
        try { K4Events.command("start"); throw new AssertionError(); }
        catch(IllegalStateException expected){}
        running(false);
        c.prefs.fail=false;
        K4Events.command("start");
        K4Events.command("stop");
        K4Events.command("start");
        K4Events.command("start");
        running(true);
        assert c.prefs.opt;
        K4Network.Sink old=K4Network.live;
        old.event("owner_foreground","active");
        old.event("camera_other","1");
        old.event("user_switch","on");
        old.event("off_owner_foreground","1");
        old.event("wifi","privateSSID");
        old.event("email@example.com","on");
        assert events().equals("0\tscreen\ton\tunknown\n");
        K4Events.geometry(true);
        assert events().endsWith("0\tstatus_icons\tbad\tunknown\n");
        old.event("touch_sensitivity","on");
        assert events().endsWith("0\ttouch_sensitivity\ton\tunknown\n") : events();
        old.event("wifi","on");
        assert (Handler.alarm!=null)==K4Catalog.LAB;
        old.event("screen","off");
        assert Handler.alarm==null;
        String asleep=events();
        old.event("sim","absent");
        K4Events.geometry(false);
        assert events().equals(asleep);
        old.event("screen","on");
        String woke=events();old.event("screen","on");assert events().equals(woke);
        if(K4Catalog.LAB){
            SystemClock.now=20;
            Handler.alarm.run(); Handler.alarm=null;
            assert K4Events.command("snapshot").get("rules").equals("20\twifi_loss\twarn\tunknown\n");
        } else assert !K4Events.command("snapshot").containsKey("rules") && K4Rules.created==0;
        for(int i=0;i<5000;i++)old.event("off_watch","7");
        String history=events();
        Bundle report=K4Events.command("snapshot");
        assert Integer.parseInt(report.get("events_lost"))+history.lines().count()==5006;
        if(K4Catalog.LAB) assert Integer.parseInt(report.get("rules_lost"))+report.get("rules").lines().count()==10001;
        assert history.length()<=32768 && history.length()>32000 && history.endsWith("\n");
        assert history.matches("([0-9]+\toff_watch\t7\tunknown\n)++");
        K4Events.command("stop");
        old.event("wifi","off");
        running(false);
        assert !c.prefs.opt && events().equals(history);
        K4Events.command("start");
        running(true);
        old.event("wifi","off");
        assert !events().contains("wifi");
        K4Events.command("clear");
        running(false);
        assert events()==null && !c.prefs.opt && c.prefs.data.isEmpty();
        K4Baseline last=new K4Baseline(c,c.prefs);
        last.observe("wifi","on"); last.observe("sim","present");
        last.observe("data","personal"); last.observe("other","on");
        StringBuilder replay=new StringBuilder();
        K4Network.Sink sink=(k,v)->replay.append(k+"="+v+";");
        android.provider.Settings.Global.boot=8;
        new K4Baseline(c,c.prefs).restore(sink);
        assert replay.toString().equals("baseline=begin;wifi=on;sim=present;reboot=begin;wifi=unknown;sim=unknown;data=unknown;airplane=unknown;reboot=end;baseline=end;");
        replay.setLength(0);
        new K4Baseline(c,c.prefs).restore(sink);
        assert replay.length()==0;
        last.observe("airplane","off");
        android.provider.Settings.Global.boot=7;
        new K4Baseline(c,c.prefs).restore(sink);
        assert replay.indexOf("airplane=off")>=0 && replay.indexOf("reboot")==-1;
        replay.setLength(0);
        last.observe("wifi","off");
        android.provider.Settings.Global.boot=9;
        new K4Baseline(c,c.prefs).restore(sink);
        assert replay.length()==0;
        System.out.println("PASS lab="+K4Catalog.LAB+" initial="+initial);
    }
}''',
}


def run():
    source=Path(__file__).resolve().parents[1]/'src/ui/K4Events.java'
    with tempfile.TemporaryDirectory() as work:
        paths=[]
        replay=Path(work)/'Previous.java'
        replay.write_text(r"""package com.android.systemui.k4;
import android.content.Context;
import java.io.File;
class Previous {
    public static void main(String[] args) throws Exception {
        android.os.Process.uid=1000;
        Context c=new Context();
        K4Persist disk=new K4Persist(new File(c.getFilesDir(),"k4events"));
        disk.open("aaaa",1700000000L);
        String first="1\tscreen\ton\tunknown\n", second="2\tscreen\toff\tunknown\n";
        disk.append(first);
        disk.flush(1000,true);
        boolean disabled=args[0].equals("off");
        if(disabled) {
            disk.open("bbbb",1700000200L);
            disk.append(second);
            disk.flush(2000,true);
            assert first.equals(disk.previous());
        }
        c.prefs.opt=!disabled;
        K4Events.init(c);
        K4Events.drainIo();
        if(disabled) {
            assert K4Events.command("previous").isEmpty() : "boot A leaked on disabled C";
            K4Events.command("start");
            K4Events.drainIo();
        }
        assert (disabled?second:first).equals(K4Events.command("previous").get("events_previous"));
        K4Events.command("stop");
        assert K4Events.command("previous").isEmpty() : "export while stopped";
        K4Events.drainIo();
        assert !disk.previous().isEmpty() : "stop erased retained data";
        K4Events.command("clear");
        K4Events.drainIo();
        assert disk.previous().isEmpty();
    }
}
""")
        paths.append(replay)
        for name,body in STUBS.items():
            package,cls=name.rsplit('.',1)
            path=Path(work)/(cls+'.java')
            path.write_text(f'package {package};\n{body}')
            paths.append(path)
        subprocess.run(['javac','--release','11','-d',work,*paths,source,source.with_name('K4Baseline.java'),source.with_name('K4Persist.java')],check=True)
        for mode in ('off','on'):
            subprocess.run(['java','-ea','-Dk4dir='+tempfile.mkdtemp(dir=work),'-cp',work,'com.android.systemui.k4.Previous',mode],check=True)
        for lab,args in [('false',[]),('false',['true']),('true',[]),('true',['false'])]:
            subprocess.run(['java','-ea','-Dlab='+lab,'-Dk4dir='+tempfile.mkdtemp(dir=work),'-cp',work,'com.android.systemui.k4.Check',*args],check=True)


if __name__=='__main__':
    # wake_order.py combines this fixture with production network and rule callbacks.
    from wake_order import check
    check(STUBS,Path(__file__).resolve().parents[1]/'src/ui')
    run()
