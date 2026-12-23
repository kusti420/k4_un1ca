"""Production K4Flow and K4Network wiring. No SDK or phone."""
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
UI = ROOT/'src/ui'
STUBS = {
'android.content.Context': 'public class Context{public android.net.ConnectivityManager cm=new android.net.ConnectivityManager();'
    ' public <T> T getSystemService(Class<T> c){return c.cast(cm);}}',
'android.os.SystemClock': 'public class SystemClock{public static long now; public static long elapsedRealtime(){return now;}}',
'android.os.Looper': 'public class Looper{public static Looper getMainLooper(){return null;}}',
'android.os.Handler': """public class Handler{
 public static Runnable posted; public static long delay;
 public Handler(Looper l){}
 public boolean postDelayed(Runnable r,long ms){posted=r;delay=ms;return true;}
 public void removeCallbacks(Runnable r){if(posted==r)posted=null;}}""",
'android.net.Network': 'public class Network{}',
'android.net.LinkProperties': 'public class LinkProperties{public String name="rmnet_data7"; public String getInterfaceName(){return name;}}',
'android.net.NetworkCapabilities': """public class NetworkCapabilities{
 public static final int TRANSPORT_CELLULAR=0, TRANSPORT_WIFI=1, NET_CAPABILITY_VALIDATED=16;
 public int rssi=-55; public int getSignalStrength(){return rssi;}
 public boolean cellular=true, validated=true;
 public boolean hasTransport(int t){return cellular ? t==0 : t==1;}
 public boolean hasCapability(int c){return validated && c==16;}}""",
'android.net.ConnectivityManager': """public class ConnectivityManager{
 public Network network=new Network(); public NetworkCapabilities caps=new NetworkCapabilities();
 public LinkProperties link=new LinkProperties(); public boolean denied;
 public Network getActiveNetwork(){if(denied)throw new SecurityException();return network;}
 public NetworkCapabilities getNetworkCapabilities(Network n){return caps;}
 public LinkProperties getLinkProperties(Network n){return link;}}""",
'android.net.TrafficStats': """public class TrafficStats{
 public static long rx,tx;
 public static long getRxPackets(String i){return rx;} public static long getTxPackets(String i){return tx;}}""",
'com.android.systemui.k4.K4Network': 'public class K4Network{public interface Sink{void event(String k,String v);}}',
}
TRIAL = """
import android.content.Context;
import android.net.TrafficStats;
import android.os.Handler;
import java.util.*;
public class Trial {
 static final List<String> got=new ArrayList<>();
 static void after(long rx,long tx){TrafficStats.rx+=rx;TrafficStats.tx+=tx;Runnable r=Handler.posted;Handler.posted=null;r.run();}
 static void is(String... wanted){if(!got.equals(List.of(wanted)))throw new AssertionError(got+" wanted "+List.of(wanted));got.clear();}
 public static void main(String[] a){
  Context c=new Context();
  K4Flow f=new K4Flow(c,(k,v)->got.add(k+"="+v));
  // Screen on, data works, then stops receiving, then the user locks the phone.
  f.screen(true); if(Handler.posted!=null) throw new AssertionError("runs without mobile default");
  f.mobile(true); if(Handler.delay!=0) throw new AssertionError("sampled on the wake itself"); after(0,0); if(Handler.delay!=20000) throw new AssertionError(); is();
  f.mobile(false); if(Handler.posted!=null) throw new AssertionError("timer survives leaving mobile"); f.mobile(true); after(0,0);
  after(5,4); is("data_flow=ok");
  if(Handler.delay!=40000) throw new AssertionError();
  after(5,4); is();
  after(0,9); is("data_flow=no_rx");
  TrafficStats.tx+=3; f.screen(false); is();
  if(Handler.posted!=null) throw new AssertionError("timer survives screen off");
  // A stopped uplink queue counts nothing in either direction.
  f.screen(true); after(0,0); after(3,3); after(0,0); is("data_flow=ok","data_flow=idle");
  c.cm.caps.validated=false; after(2,2); is("data_flow=unvalidated"); c.cm.caps.validated=true;
  // Locked before the first timer: the screen off sample still records.
  f.screen(false); got.clear(); f.screen(true); after(0,0); TrafficStats.tx+=8; f.screen(false); is("data_flow=no_rx");
  // Bounded per wake.
  f.screen(true); int ticks=0; while(Handler.posted!=null){after(0,0);ticks++;} if(ticks!=6) throw new AssertionError("ticks "+ticks);
  got.clear();
  // Another interface has its own counters: no comparison across them.
  f.screen(false); got.clear(); f.screen(true); after(0,0); c.cm.link.name="rmnet_data8"; after(0,7); is(); after(0,7); is("data_flow=no_rx");
  // Wi-Fi, no network and denied access record nothing and do not throw.
  f.stop(); c.cm.caps.cellular=false; f.screen(true); after(0,9); f.screen(false); is();
  c.cm.caps.cellular=true; c.cm.network=null; f.screen(true); after(1,1); f.screen(false); is();
  c.cm.denied=true; f.screen(true); after(1,1); f.screen(false); is();
  f.screen(false); is();
 }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    for name, body in STUBS.items():
        path = work/(name.replace('.', '/')+'.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        package = name.rsplit('.', 1)[0]
        path.write_text(f'package {package};\n{body}\n')
    (work/'Trial.java').write_text('package com.android.systemui.k4;\n'+TRIAL)
    subprocess.run(['javac', '--release', '11', '-d', tmp, *map(str, work.rglob('*.java')), str(UI/'K4Flow.java')], check=True)
    subprocess.run(['java', '-ea', '-cp', tmp, 'com.android.systemui.k4.Trial'], check=True)

network = (UI/'K4Network.java').read_text()
screen = network[network.index('void screen(boolean active)'):]
assert screen.index('flow.screen(active)') < screen.index('send("screen"'), 'screen off sample must precede the screen event'
assert 'flow.stop()' in network
print('flow: stall labels, screen off sample, bounds, interface change, non-cellular, denied')
