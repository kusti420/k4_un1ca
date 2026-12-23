"""Production K4SimBoot, K4Discharge and K4Flow's Wi-Fi verdict. No SDK or phone.
K4_SRC runs another tree."""
import os
import tempfile
from pathlib import Path

import limits
from test_flow import STUBS as FLOW

SRC = Path(os.environ.get('K4_SRC', Path(__file__).resolve().parents[1]/'src'))
STUBS = dict(FLOW)
STUBS.update({
'android.content.Context': '''public class Context{public static final int MODE_PRIVATE=0;
 public android.net.ConnectivityManager cm=new android.net.ConnectivityManager();
 public android.os.BatteryManager battery=new android.os.BatteryManager();
 public SharedPreferences prefs=new SharedPreferences();
 public Object getContentResolver(){return null;}
 public SharedPreferences getSharedPreferences(String n,int m){return prefs;}
 public <T> T getSystemService(Class<T> c){return c.cast(c==android.os.BatteryManager.class?battery:cm);}}''',
'android.content.SharedPreferences': '''public class SharedPreferences{
 public final java.util.Map<String,Integer> data=new java.util.HashMap<>();
 public int getInt(String k,int d){return data.getOrDefault(k,d);}
 public Editor edit(){return new Editor();}
 public class Editor{public Editor putInt(String k,int v){data.put(k,v);return this;} public void apply(){}}}''',
'android.provider.Settings': '''public class Settings{public static class Global{public static final String BOOT_COUNT="boot";
 public static final java.util.Map<String,Integer> data=new java.util.HashMap<>();
 public static int getInt(Object c,String k,int d){return data.getOrDefault(k,d);}}}''',
'android.os.BatteryManager': '''public class BatteryManager{public static final int BATTERY_PROPERTY_CHARGE_COUNTER=1;
 public int charge=3000000; public boolean denied;
 public int getIntProperty(int id){if(denied)throw new SecurityException();return charge;}}''',
})
TRIAL = '''
import android.content.Context;
import android.net.TrafficStats;
import android.os.Handler;
import android.os.SystemClock;
import android.provider.Settings;
import java.util.*;
public class Trial {
 static final List<String> got=new ArrayList<>();
 static void is(String name,Object... wanted){if(!got.toString().equals(List.of(wanted).toString()))
   throw new AssertionError(name+": "+got+" wanted "+List.of(wanted));got.clear();}
 static void eq(String name,String a,String b){if(!Objects.equals(a,b))throw new AssertionError(name+": "+a+" wanted "+b);}

 static String sim(Context c,int boot,int slots,String a,String b,boolean quiet){
  Settings.Global.data.put("boot",boot); return new K4SimBoot(c).sample(slots,new String[]{a,b},quiet);}
 static void sims(){
  Settings.Global.data.clear(); SystemClock.now=50000;
  Context c=new Context();
  eq("never used",sim(c,1,2,"absent","absent",false),null);
  eq("never used, next boot",sim(c,2,2,"absent","absent",false),null);
  eq("first card",sim(c,3,2,"present","absent",false),null);
  eq("read back",sim(c,4,2,"present","absent",false),"ok");
  eq("gone after boot",sim(c,5,2,"absent","absent",false),"bad");
  eq("reported once",sim(c,6,2,"absent","absent",false),null);
  eq("dual",sim(c,7,2,"present","present",false),null);
  eq("second slot gone",sim(c,8,2,"present","absent",false),"bad");
  sim(c,9,2,"present","present",false);
  eq("single SIM setting ignores slot 1",sim(c,10,1,"present","absent",false),"ok");
  // The same owner sees the card arrive late in the same boot.
  Settings.Global.data.put("boot",11); K4SimBoot late=new K4SimBoot(c);
  eq("early absent",late.sample(1,new String[]{"absent",null},false),"bad");
  eq("still absent",late.sample(1,new String[]{"absent",null},false),null);
  eq("arrived",late.sample(1,new String[]{"present",null},false),"ok");
  eq("removed later in the boot",late.sample(1,new String[]{"absent",null},false),null);
  eq("missing sample",sim(c,12,1,"unknown",null,false),null);
  eq("judged by the next sample",sim(c,12,1,"absent",null,false),"bad");
  sim(c,13,1,"present",null,false);
  eq("airplane",sim(c,14,1,"absent",null,true),null);
  eq("airplane consumes nothing",sim(c,14,1,"absent",null,false),"bad");
  sim(c,15,1,"present",null,false);
  SystemClock.now=K4SimBoot.WINDOW_MS+1;
  eq("first sample too late",sim(c,16,1,"absent",null,false),null);
  SystemClock.now=50000;
  Settings.Global.data.put("phone1_on",0);
  eq("switched off by the user",sim(c,17,1,"absent",null,false),null);
  Settings.Global.data.remove("phone1_on");
  eq("and forgotten",sim(c,18,1,"absent",null,false),null);
  sim(c,19,1,"present",null,false); Context wiped=new Context();
  eq("memory erased by stop",sim(wiped,20,1,"absent",null,false),null);
  Settings.Global.data.remove("boot");
  eq("unknown boot",new K4SimBoot(c).sample(1,new String[]{"absent",null},false),null);
 }

 // One interval: unplugged wake with q0, ms later screen off with q1, then the next wake delivers.
 static void interval(Context c,K4Discharge d,long ms,int q1){
  c.battery.charge=4000000; d.battery(0,300); d.wake(); got.clear();
  SystemClock.now+=ms; c.battery.charge=q1; d.sleep(); is("nothing sent in the dark");
 }
 static void discharge(){
  Context c=new Context(); K4Discharge d=new K4Discharge(c,(k,v)->got.add(k+"="+v));
  SystemClock.now=1000;
  // 200 mAh in 10 minutes is 1200 mA.
  interval(c,d,600000,3800000); d.wake();
  is("heavy drain","drain=unknown","drain_s=600","drain_q0=4000","drain_q1=3800","drain_c0=300","drain_c1=300","drain=bad");
  d.sleep(); got.clear();
  interval(c,d,3600000,3600000); d.wake();
  is("normal use","drain_s=3600","drain_q0=4000","drain_q1=3600","drain_c0=300","drain_c1=300","drain=ok");
  interval(c,d,599999,3000000); d.wake(); is("too short");
  interval(c,d,K4Discharge.MAX_MS+1,3000000); d.wake(); is("too long","drain=unknown");
  interval(c,d,600000,4100000); d.wake(); is("counter rose","drain=unknown");
  interval(c,d,600000,Integer.MIN_VALUE); d.wake(); is("end sample missing","drain=unknown");
  c.battery.charge=4000000; d.wake(); got.clear(); SystemClock.now+=900000; d.battery(2,300); d.battery(0,300);
  c.battery.charge=3000000; d.sleep(); d.wake(); is("plugged midway","drain=unknown");
  d.sleep(); d.battery(2,300); d.wake(); SystemClock.now+=900000; c.battery.charge=3000000; d.sleep(); d.wake(); is("plugged throughout");
  interval(c,d,600000,3000000); is("restart loses the interval");
  d=new K4Discharge(c,(k,v)->got.add(k+"="+v)); d.wake(); is("after a restart");
  SystemClock.now+=900000; d.sleep(); d.wake(); is("no battery reading yet");
  c.battery.charge=4000000; d.battery(0,300); SystemClock.now+=600000; c.battery.charge=3800000; d.battery(0,310); d.sleep(); d.wake();
  is("first reading starts the interval","drain=unknown","drain_s=600","drain_q0=4000","drain_q1=3800","drain_c0=300","drain_c1=310","drain=bad");
  c.battery.denied=true; d.sleep(); d.wake(); SystemClock.now+=900000; d.sleep(); d.wake(); is("unsupported counter");
  c.battery.denied=false; c.battery.charge=4000; d.sleep(); d.wake(); SystemClock.now+=900000; d.sleep(); d.wake(); is("counter in another unit");
 }

 static void after(long ms,long rx,long tx){SystemClock.now+=ms;TrafficStats.rx+=rx;TrafficStats.tx+=tx;
   Runnable r=Handler.posted;Handler.posted=null;if(r!=null)r.run();}
 static K4Flow flow(Context c){
  c.cm.caps.cellular=false; Handler.posted=null;
  K4Flow f=new K4Flow(c,(k,v)->got.add(k+"="+v)); f.screen(true); f.wifi(true); after(0,0,0); return f;}
 static void stalls(){
  Context c=new Context(); got.clear();
  K4Flow f=flow(c); after(20000,0,4); is("one interval is not enough"); after(40000,0,4); is("stall","wifi_rx=bad");
  after(60000,3,3); is("recovered","wifi_rx=ok");
  f=flow(c); after(20000,0,4); after(40000,0,4); got.clear(); f.wifi(false); is("left Wi-Fi","wifi_rx=unknown");
  f=flow(c); after(20000,0,4); after(40000,2,4); is("replies","wifi_rx=ok");
  f=flow(c); after(20000,0,4); after(40000,0,0); after(60000,0,4); is("quiet interval starts over");
  f=flow(c); after(20000,0,1); after(40000,0,1); is("too few packets");
  c.cm.caps.rssi=-85; f=flow(c); after(20000,0,9); after(40000,0,9); is("weak signal");
  c.cm.caps.rssi=Integer.MIN_VALUE; f=flow(c); after(20000,0,9); after(40000,0,9); is("signal unknown");
  c.cm.caps.rssi=-55; f=flow(c); c.cm.denied=true; after(20000,0,9); c.cm.denied=false; after(40000,0,9); is("missing sample");
  f=flow(c); f.screen(false); if(Handler.posted!=null)throw new AssertionError("timer in the dark"); got.clear();
 }
 public static void main(String[] args){
  sims(); discharge(); stalls();
  System.out.println("SIM boot, screen-on discharge and Wi-Fi receive stall inputs verified");
 }
}
'''


def main():
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        for name, body in STUBS.items():
            path = work/(name.replace('.', '/')+'.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('package '+name.rsplit('.', 1)[0]+';\n'+body)
        trial = work/'com/android/systemui/k4/Trial.java'
        trial.write_text('package com.android.systemui.k4;\n'+TRIAL)
        sources = [SRC/'ui'/(name+'.java') for name in ('K4SimBoot', 'K4Discharge', 'K4Flow')]
        limits.run(['javac', '--release', '11', '-d', work, *work.rglob('*.java'), *sources], check=True, timeout=120)
        limits.run(['java', '-cp', work, 'com.android.systemui.k4.Trial'], check=True, timeout=60)


if __name__ == '__main__':
    main()
