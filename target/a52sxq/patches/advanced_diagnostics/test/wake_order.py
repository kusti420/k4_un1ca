"""Drive the real network, sink and lab rules with both main-thread broadcast orders."""
import limits
from pathlib import Path
import subprocess
import tempfile

from test_network import FAKES

CHECK = r'''
import android.content.Context;
import android.os.*;
import android.telephony.*;

class K4Watch {
    static K4Network.Sink sink;
    K4Watch(Context c,K4Network.Sink s){sink=s;}
    void start(){}
    void stop(){}
}
class K4Trace {
    static Bundle command(String m){return new Bundle();}
    static void screen(boolean active){}
}
class Wake {
    public static void main(String[] args) {
        Context c=new Context();
        TelephonyManager t=new TelephonyManager();
        c.services.put(TelephonyManager.class,t);
        c.services.put(PowerManager.class,new PowerManager());
        c.services.put(SubscriptionManager.class,new SubscriptionManager());
        c.services.put(android.net.ConnectivityManager.class,new android.net.ConnectivityManager());
        c.services.put(android.net.wifi.WifiManager.class,new android.net.wifi.WifiManager());
        K4Events.init(c);
        for(boolean first:new boolean[]{false,true}) for(String mode:new String[]{"charge","call","idle","missing","late"}) {
            c.fail=mode.equals("missing");
            K4Events.command("start"); Handler.drain();
            K4Network.Sink watch=K4Watch.sink;
            watch.event("screen","on");
            if(!c.fail){
                c.fire("battery",0);
                t.listener.onCallStateChanged(0);
                c.fire("off",0);
                if(mode.equals("charge")) c.fire("battery",1);
                if(mode.equals("call")) t.listener.onCallStateChanged(1);
            }
            watch.event("screen","off");
            if(first && !c.fail && !mode.equals("late")) c.fire("on",0);
            watch.event("screen","on");
            watch.event("standby","bad");
            if(!first && !c.fail && !mode.equals("late")) c.fire("on",0);
            Bundle report=K4Events.command("snapshot");
            String events=report.get("events");
            boolean expected=mode.equals("idle") || mode.equals("late");
            assert report.get("rules").contains("standby_no_suspend")==expected : mode+" "+first+" "+report;
            assert events.contains("\tstandby\t"+(c.fail?"unknown":"bad")+"\t"):events;
            assert events.split("\twake\t",-1).length==(c.fail?1:2):events;
            K4Events.command("clear"); Handler.drain();
        }
    }
}
'''

def check(stubs, src):
    def sub(body, old, new):
        assert body.count(old)==1, old
        return body.replace(old,new)
    data = {**FAKES, **stubs}
    data.pop('com.android.systemui.k4.Mock')
    name='android.content.Context'
    data[name]=sub(FAKES[name],'boolean card=f.actions', 'if(fail)throw new IllegalStateException(); boolean card=f.actions')[:-1]+'''
        public boolean fail;
        public static final int MODE_PRIVATE=0;
        public SharedPreferences prefs=new SharedPreferences();
        public Context createDeviceProtectedStorageContext(){return this;}
        public java.io.File getFilesDir(){return new java.io.File(System.getProperty("k4dir"));}
        public SharedPreferences getSharedPreferences(String k,int m){return prefs;}
    }'''
    data['android.provider.Settings']=sub(FAKES['android.provider.Settings'],'AIRPLANE_MODE_ON=', 'BOOT_COUNT="boot", AIRPLANE_MODE_ON=')
    data['android.os.Handler']=sub(data['android.os.Handler'],'if(ms!=20)throw new AssertionError();','')
    data['com.android.systemui.k4.Wake']=CHECK
    data['com.android.systemui.k4.K4Catalog']=sub((src/'K4Catalog.java').read_text().split(';',1)[1],'parseBoolean("false")','parseBoolean("true")')
    with tempfile.TemporaryDirectory() as work:
        paths=[]
        for name,body in data.items():
            package,cls=name.rsplit('.',1)
            path=Path(work)/(cls+'.java')
            path.write_text(f'package {package};\n{body}')
            paths.append(path)
        limits.run(['javac','--release','11','-sourcepath',Path(__file__).resolve().parents[1]/'src/shared','-implicit:none','-d',work,*paths,
                        *(src/(part+'.java') for part in ('K4Events','K4Baseline','K4Network','K4Rules','K4Persist','K4Moments'))],check=True)
        limits.run(['java','-ea','-Dk4dir='+work+'/files','-cp',work,'com.android.systemui.k4.Wake'],check=True)
