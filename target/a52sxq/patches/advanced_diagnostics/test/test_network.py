"""Use the production class against local callback fakes. No SDK, Binder or phone."""
import limits
import subprocess, tempfile
from pathlib import Path
import sys

FAKES = {
'com.android.systemui.k4.K4Sims': '''class K4Sims {
 interface Change{void change(String k,String v);}
 static Change last; static int binds, closes;
 K4Sims(android.content.Context c,Change out){last=out;}
 void bind(android.telephony.TelephonyManager t,int slots){binds++;} void close(){closes++;}
}''',
'com.android.systemui.k4.K4SimBoot': '''class K4SimBoot {
 static final java.util.List<String> samples=new java.util.ArrayList<>(); static String next;
 K4SimBoot(android.content.Context c){}
 String sample(int slots,String[] presence,boolean quiet){samples.add(slots+","+presence[0]+","+presence[1]+","+quiet);return next;}
}''',
'com.android.systemui.k4.K4Discharge': '''class K4Discharge {
 static final java.util.List<String> calls=new java.util.ArrayList<>(); static K4Network.Sink out; static boolean speaks;
 K4Discharge(android.content.Context c,K4Network.Sink s){out=s;}
 void battery(int plug,int deci){calls.add("battery "+plug+" "+deci);}
 void wake(){calls.add("wake");if(speaks)out.event("drain","ok");} void sleep(){calls.add("sleep");if(speaks)out.event("drain","unknown");}
}''',
'com.android.systemui.k4.K4Flow': '''class K4Flow {
 static final java.util.List<Boolean> screens=new java.util.ArrayList<>(); static int stops;
 static java.util.List<Boolean> wifis=new java.util.ArrayList<>();
 K4Flow(android.content.Context c,K4Network.Sink s){}
 void wifi(boolean w){wifis.add(w);}
 static final java.util.List<Boolean> mobiles=new java.util.ArrayList<>();
 void screen(boolean on){screens.add(on);} void mobile(boolean carries){mobiles.add(carries);} void stop(){stops++;}
}''',
'com.android.systemui.k4.K4Audio': '''class K4Audio {
 K4Audio(android.content.Context c,K4Network.Sink s){}
 void open(){} void close(){} void phase(String p){}
}''',
'android.provider.Settings':'public class Settings {public static class Global { public static String AIRPLANE_MODE_ON="mode"; public static int wifiOn=0; public static int getInt(Object c,String key,int fallback){return "wifi_on".equals(key)?wifiOn:0;} }}',
'android.content.Context': '''import java.util.*;
public class Context {
 public static final int RECEIVER_EXPORTED=2, RECEIVER_NOT_EXPORTED=4;
 static final String CARD="android.telephony.action.SIM_CARD_STATE_CHANGED";
 public Map<BroadcastReceiver,IntentFilter> filters=new LinkedHashMap<>(); public Map<BroadcastReceiver,Integer> flags=new HashMap<>();
 public Object getContentResolver(){return null;}
 public Map<Class<?>,Object> services=new HashMap<>();
 public BroadcastReceiver receiver;
 public <T> T getSystemService(Class<T> t){return t.cast(services.get(t));}
 public void registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){
   // The card broadcast has its own exported receiver for that action alone; the rest stay private.
   boolean card=f.actions.contains(CARD);
   if(filters.containsKey(r) || flags!=(card?2:4) || (card && f.actions.size()!=1))throw new AssertionError("receiver "+flags+" "+f.actions);
   filters.put(r,f); this.flags.put(r,flags); if(!card){if(receiver!=null)throw new AssertionError(); receiver=r;}
 }
 public void unregisterReceiver(BroadcastReceiver r){if(filters.remove(r)==null)throw new AssertionError(); if(receiver==r)receiver=null;}
 public java.util.concurrent.Executor getMainExecutor(){return Runnable::run;}
 public void fire(String action,int value){receiver.onReceive(this,new Intent(action,value));}
 public void card(int slot,int state){Intent i=new Intent("android.telephony.action.SIM_CARD_STATE_CHANGED",-1);
  i.extras.put("android.telephony.extra.SLOT_INDEX",slot);i.extras.put("android.telephony.extra.SIM_STATE",state);
  // The phone process is uid radio: only an exported receiver gets its broadcast.
  for(Map.Entry<BroadcastReceiver,IntentFilter> e:new ArrayList<>(filters.entrySet()))
   if(e.getValue().actions.contains(CARD) && flags.get(e.getKey())==2)e.getKey().onReceive(this,i);}
}''',
'android.content.BroadcastReceiver': 'public abstract class BroadcastReceiver{public abstract void onReceive(Context c,Intent i);}',
'android.content.IntentFilter': 'public class IntentFilter{public final java.util.Set<String> actions=new java.util.HashSet<>(); public IntentFilter(String a){actions.add(a);} public void addAction(String a){actions.add(a);}}',
'android.content.Intent': '''public class Intent{
 public static final String ACTION_AIRPLANE_MODE_CHANGED="air",ACTION_SCREEN_ON="on", ACTION_SCREEN_OFF="off",ACTION_BATTERY_CHANGED="battery";
 String action; int value;
 public Intent(String a,int i){action=a;value=i;}
 public String getAction(){return action;}
 public final java.util.Map<String,Integer> extras=new java.util.HashMap<>();
 public int getIntExtra(String k,int d){return extras.getOrDefault(k,value);}
 public boolean getBooleanExtra(String k,boolean d){return value==0;}
 public boolean hasExtra(String k){return true;}
 public String toString(){return "PERSONAL_SSID";}
}''',
'android.os.SemSystemProperties':'public class SemSystemProperties{public static String fw=""; public static String dp=""; public static String get(String k){if("sys.wifi_dp_watchdog".equals(k))return dp; if(!"sys.wifi_fw_recovery".equals(k))throw new AssertionError(k); return fw;}}',
'android.os.Bundle':'public class Bundle{public java.util.Map<String,String> m=new java.util.HashMap<>(); public void putString(String k,String v){m.put(k,v);}}',
'android.os.Looper':'public class Looper{public static Looper getMainLooper(){return null;}}',
'android.os.Handler':'public class Handler{public Handler(Looper l){}}',
'android.os.BatteryManager':'public class BatteryManager{public static final String EXTRA_PLUGGED="p",EXTRA_BATTERY_LOW="low",EXTRA_TEMPERATURE="t";}',
'android.os.PowerManager':'''public class PowerManager{
 public interface OnThermalStatusChangedListener{void update(int v);}
 public OnThermalStatusChangedListener t;
 public boolean interactive=true;
 public boolean isInteractive(){return interactive;}
 public void addThermalStatusListener(java.util.concurrent.Executor e,OnThermalStatusChangedListener l){t=l;}
 public void removeThermalStatusListener(OnThermalStatusChangedListener l){t=null;}
}''',
'android.net.wifi.WifiManager':'''public class WifiManager{
 public static abstract class SubsystemRestartTrackingCallback{public abstract void onSubsystemRestarting(); public abstract void onSubsystemRestarted();}
 public SubsystemRestartTrackingCallback restart;
 public void registerSubsystemRestartTrackingCallback(java.util.concurrent.Executor e,SubsystemRestartTrackingCallback c){restart=c;}
 public void unregisterSubsystemRestartTrackingCallback(SubsystemRestartTrackingCallback c){restart=null;}
 public static final int WIFI_STATE_DISABLING=0,WIFI_STATE_ENABLED=3,WIFI_STATE_DISABLED=1,WIFI_STATE_UNKNOWN=4;
 public static final String WIFI_STATE_CHANGED_ACTION="wifi", EXTRA_WIFI_STATE="w";
 public int getWifiState(){return WIFI_STATE_ENABLED;}
}''',
'android.net.NetworkRequest':'''public class NetworkRequest {
 int type;
 public static class Builder{
 NetworkRequest r=new NetworkRequest();
 public Builder addTransportType(int t){r.type=t;return this;}
 public Builder addCapability(int c){return this;}
 public NetworkRequest build(){return r;}
 }
}''',
'android.net.Network':'public class Network{ public String toString(){return "PERSONAL_SSID";} }',
'android.net.NetworkCapabilities':'''public class NetworkCapabilities{
 public static final int TRANSPORT_WIFI=1,TRANSPORT_CELLULAR=0,NET_CAPABILITY_INTERNET=2,
 NET_CAPABILITY_TRUSTED=3,NET_CAPABILITY_NOT_VPN=4,NET_CAPABILITY_NOT_RESTRICTED=5,
 NET_CAPABILITY_VALIDATED=16,NET_CAPABILITY_CAPTIVE_PORTAL=17,TRANSPORT_VPN=4;
 public java.util.List<Integer> caps, transports;
 public boolean hasTransport(int t){return transports==null?t==1:transports.contains(t);}
 public boolean hasCapability(int c){return caps==null||caps.contains(c);}
}''',
'android.net.ConnectivityManager':'''public class ConnectivityManager {
 public static class NetworkCallback{public void onAvailable(Network n){} public void onLost(Network n){} public void onCapabilitiesChanged(Network n,NetworkCapabilities c){}}
 public NetworkCallback def;
 public void registerDefaultNetworkCallback(NetworkCallback c,android.os.Handler h){def=c;}
 public Network a=new Network();
 public int scans;
 public Network[] getAllNetworks(){scans++;return new Network[]{a};}
 public NetworkCapabilities getNetworkCapabilities(Network n){return new NetworkCapabilities();}
 public NetworkCallback[] cb=new NetworkCallback[2];
 public void registerNetworkCallback(NetworkRequest r,NetworkCallback c,android.os.Handler h){
   if(cb[r.type]!=null)throw new AssertionError();cb[r.type]=c;
 }
 public void unregisterNetworkCallback(NetworkCallback c){if(def==c)def=null; for(int i=0;i<2;i++)if(cb[i]==c)cb[i]=null;}
}''',
'android.telephony.TelephonyCallback':'public class TelephonyCallback{public interface UserMobileDataStateListener{void onUserMobileDataStateChanged(boolean on);} public interface CallStateListener{void onCallStateChanged(int s);} public interface PreciseDataConnectionStateListener{void onPreciseDataConnectionStateChanged(PreciseDataConnectionState s);}}',
'android.telephony.data.ApnSetting':'''public class ApnSetting{public static final int TYPE_DEFAULT=17;
 public int types; public ApnSetting(int t){types=t;} public int getApnTypeBitmask(){return types;}
 public String toString(){return "secret.apn secretuser secretpass 244051234567890 8935801234567890123 +358401234567 10.23.45.67";}}''',
'android.telephony.PreciseDataConnectionState':'''public class PreciseDataConnectionState{
 int state,cause; android.telephony.data.ApnSetting apn;
 public PreciseDataConnectionState(int s,int c,android.telephony.data.ApnSetting a){state=s;cause=c;apn=a;}
 public int getState(){return state;} public int getLastCauseCode(){return cause;}
 public android.telephony.data.ApnSetting getApnSetting(){return apn;}
 public String toString(){return String.valueOf(apn);}}''',
'android.telephony.TelephonyManager':'''public class TelephonyManager{
 public static final int SIM_STATE_ABSENT=1, SIM_STATE_READY=5,SIM_STATE_PIN_REQUIRED=2,
 SIM_STATE_PUK_REQUIRED=3,SIM_STATE_NETWORK_LOCKED=4,SIM_STATE_PERM_DISABLED=7,
 SIM_STATE_CARD_IO_ERROR=8,SIM_STATE_CARD_RESTRICTED=9,CALL_STATE_IDLE=0,CALL_STATE_OFFHOOK=2,CALL_STATE_RINGING=1;
 public int[] states={1,5};
 public int boundId=-1, binds, unbinds;
 public TelephonyManager createForSubscriptionId(int sub){
    if(sub<0 || policy!=null) throw new AssertionError();
    boundId=sub;binds++;return this;
 }
 public int reads=0; public boolean denyPolicy;
 public static final int DATA_DISCONNECTED=0, DATA_CONNECTED=2;
 public boolean denyPrecise; public TelephonyCallback.PreciseDataConnectionStateListener precise;
 public int getActiveModemCount(){return 2;}
 public int getSimState(int index){reads++;if(states[index]<0)throw new SecurityException("PERSONAL_SSID");return states[index];}
 public TelephonyCallback.UserMobileDataStateListener policy;
 public TelephonyCallback.CallStateListener listener;
 public void registerTelephonyCallback(java.util.concurrent.Executor e,TelephonyCallback l){
   if(l instanceof TelephonyCallback.UserMobileDataStateListener) { if(denyPolicy)throw new SecurityException(); policy=(TelephonyCallback.UserMobileDataStateListener)l; }
   else if(l instanceof TelephonyCallback.PreciseDataConnectionStateListener) { if(denyPrecise)throw new SecurityException(); precise=(TelephonyCallback.PreciseDataConnectionStateListener)l; }
   else listener=(TelephonyCallback.CallStateListener)l;
 }
 public void unregisterTelephonyCallback(TelephonyCallback l){if(precise==l){precise=null;}else if(policy==l){policy=null;unbinds++;}else if(listener==l)listener=null;}
}''',
'android.telephony.SubscriptionManager':'''public class SubscriptionManager{
 public static int dataId=7, slotId=7;
 public static int getDefaultDataSubscriptionId(){if(dataId==-2)throw new SecurityException();return dataId;}
 public static int getSubscriptionId(int slot){if(slotId==-2)throw new SecurityException();return slotId;}
 public static class OnSubscriptionsChangedListener{public void onSubscriptionsChanged(){}}
 public OnSubscriptionsChangedListener cb;
 public void addOnSubscriptionsChangedListener(java.util.concurrent.Executor e,OnSubscriptionsChangedListener c){cb=c;}
 public void removeOnSubscriptionsChangedListener(OnSubscriptionsChangedListener c){cb=null;}
}''',
'android.util.Log':'public class Log{public static int w(String k,String msg){return 0;}}',
}
TEST = '''
package com.android.systemui.k4;
import android.content.Context;
import android.os.PowerManager;
import android.telephony.*;
import android.net.*;
import android.net.wifi.WifiManager;
import java.util.*;
import com.android.systemui.k4.K4Network;

public class Trial {
 // Run real rules against both callback orders. Use one populated SIM unless
 // the case requests two. The passive Wi-Fi handle stays connected throughout.
 // The user's data switch has its own list: the exact checks on transport events stay as they are.
 static final List<String> switches=new ArrayList<>();
 static NetworkCapabilities caps(List<Integer> transports,Integer... c){
    NetworkCapabilities n=new NetworkCapabilities(); n.transports=transports; n.caps=List.of(c); return n;
 }
 // Wi-Fi off, the SIM samples and the discharge owner as K4Network feeds them.
 static void inputs() {
    Context c=new Context();
    TelephonyManager t=new TelephonyManager(); PowerManager p=new PowerManager(); WifiManager wifi=new WifiManager();
    SubscriptionManager s=new SubscriptionManager();
    for(Object svc:new Object[]{t,s,new ConnectivityManager(),p,wifi}) c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    android.os.SemSystemProperties.fw=""; android.os.SemSystemProperties.dp="";
    K4Discharge.calls.clear(); K4SimBoot.samples.clear(); K4SimBoot.next="bad";
    android.provider.Settings.Global.wifiOn=1; K4Discharge.speaks=true;
    K4Network recorder=new K4Network(c,(key,value)->events.add(key+"="+value));
    recorder.start();
    assert events.contains("sim_boot=bad") && K4SimBoot.samples.get(0).startsWith("2,"):events+" "+K4SimBoot.samples;
    assert events.indexOf("screen=on")<events.indexOf("drain=ok"):events;
    events.clear(); c.fire("off",0);
    assert events.indexOf("drain=unknown")>=0 && events.indexOf("drain=unknown")<events.indexOf("screen=off"):events;
    c.fire("on",0);
    c.fire("battery",0);
    assert K4Discharge.calls.contains("battery 0 0"):K4Discharge.calls;
    // wifi_on still says on: nobody asked. 0 is the user or the watchdog, 3 is airplane mode.
    String[][] cases={{"1","","","bad"},{"0","","","ok"},{"3","","","ok"},{"1","started","","unknown"},
                      {"1","","unwedge:wifi1","unknown"},{"-1","","","unknown"}};
    for(String[] k:cases) {
        android.provider.Settings.Global.wifiOn=1; android.os.SemSystemProperties.fw=""; android.os.SemSystemProperties.dp="";
        c.fire("wifi",WifiManager.WIFI_STATE_ENABLED); events.clear();
        android.provider.Settings.Global.wifiOn=Integer.parseInt(k[0]);
        android.os.SemSystemProperties.fw=k[1]; android.os.SemSystemProperties.dp=k[2];
        c.fire("wifi",WifiManager.WIFI_STATE_DISABLED);
        String got="ok";
        for(String e:events) if(e.startsWith("wifi_off=")) got=e.substring(9);
        assert got.equals(k[3]):List.of(k)+" "+events;
    }
    android.provider.Settings.Global.wifiOn=1; android.os.SemSystemProperties.fw=""; android.os.SemSystemProperties.dp="";
    c.fire("wifi",WifiManager.WIFI_STATE_ENABLED);
    c.fire("air",0); events.clear(); c.fire("wifi",WifiManager.WIFI_STATE_DISABLED);
    assert !events.contains("wifi_off=bad"):events;
    recorder.stop();
    android.provider.Settings.Global.wifiOn=0; K4SimBoot.next=null; K4Discharge.speaks=false;
 }
 // "Connected without internet": Android's verdict, the default network and the helpers, from callbacks only.
 static void wifiVerdict() {
    Context c=new Context();
    ConnectivityManager cm=new ConnectivityManager();
    WifiManager wifi=new WifiManager();
    for(Object svc:new Object[]{new TelephonyManager(),new SubscriptionManager(),cm,new PowerManager(),wifi})
        c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    android.os.SemSystemProperties.fw=""; android.os.SemSystemProperties.dp="";
    K4Network recorder=new K4Network(c,(key,value)->events.add(key+"="+value));
    recorder.start();
    Network n=cm.a;
    cm.cb[1].onAvailable(n);
    events.clear();
    cm.cb[1].onCapabilitiesChanged(n,caps(List.of(1),2,16));
    assert events.equals(List.of("wifi_valid=yes")):events;
    events.clear();
    cm.cb[1].onCapabilitiesChanged(n,caps(List.of(1),2,16));
    assert events.isEmpty():events;
    cm.cb[1].onCapabilitiesChanged(n,caps(List.of(1),2,24));
    cm.cb[1].onCapabilitiesChanged(n,caps(List.of(1),2,17));
    android.os.SemSystemProperties.dp="unwedge:wifi1";
    cm.cb[1].onCapabilitiesChanged(n,caps(List.of(1),2));
    assert events.equals(List.of("wifi_valid=partial","wifi_valid=captive","wifi_valid=no","wifi_dp=restarting")):events;
    events.clear();
    cm.def.onCapabilitiesChanged(n,caps(List.of(1),2));
    cm.def.onCapabilitiesChanged(n,caps(List.of(0),2));
    cm.def.onCapabilitiesChanged(n,caps(List.of(1,4),2));
    cm.def.onLost(n);
    assert events.equals(List.of("default_net=wifi","default_net=cellular","default_net=vpn","default_net=none")):events;
    assert K4Flow.mobiles.contains(true) && !K4Flow.mobiles.get(K4Flow.mobiles.size()-1) : K4Flow.mobiles;
    events.clear();
    wifi.restart.onSubsystemRestarting(); wifi.restart.onSubsystemRestarted();
    assert events.equals(List.of("wifi_restart=begin","wifi_restart=end")):events;
    events.clear();
    android.os.SemSystemProperties.dp="PERSONAL_SSID";
    cm.cb[1].onLost(n);
    assert events.contains("wifi_valid=unknown") && events.contains("wifi_dp=unknown")
        && !events.toString().contains("PERSONAL"):events;
    recorder.stop();
    assert cm.def==null && wifi.restart==null;
    android.os.SemSystemProperties.fw="stuck"; android.os.SemSystemProperties.dp="recovered:wifi1";
    android.os.Bundle now=new android.os.Bundle();
    K4Network.atExport(now);
    assert now.m.get("export_wifi_fw").equals("stuck") && now.m.get("export_wifi_dp").equals("recovered"):now.m;
    android.os.SemSystemProperties.fw=""; android.os.SemSystemProperties.dp="";
 }
 static void policy(boolean off, boolean first, boolean denied, boolean dual, boolean disable) {
    Context c=new Context();
    switches.clear();
    TelephonyManager t=new TelephonyManager();
    t.denyPolicy=denied;
    if(dual)t.states[0]=5;
    ConnectivityManager cm=new ConnectivityManager();
    for(Object svc:new Object[]{t,new SubscriptionManager(),cm,new PowerManager(),new WifiManager()})
        c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    K4Rules rules=new K4Rules();
    long[] now={0};
    K4Network recorder=new K4Network(c,(key,value)->{
        (key.endsWith("data_on")?switches:events).add(key+"="+value);rules.accept(now[0],key,value,"unknown");
    });
    recorder.start();
    Network n=new Network();
    cm.cb[0].onAvailable(n);
    if(!denied)t.policy.onUserMobileDataStateChanged(true);
    assert switches.equals(denied?List.of():List.of("data_on=on")):switches;
    if(off)c.fire("off",0);
    events.clear();
    if(disable && first)t.policy.onUserMobileDataStateChanged(false);
    cm.cb[0].onLost(n);
    if(disable && !first)t.policy.onUserMobileDataStateChanged(false);
    // One or two SIMs: a manual toggle must be told from a lost connection.
    if(disable && !off)assert switches.equals(List.of("data_on=on","data_on=off")):switches;
    if(off)assert switches.size()==(denied?0:1):switches;
    if(off){
        assert events.isEmpty():events;
        c.fire("on",0);
        if(disable)assert switches.subList(1,3).equals(List.of("off_data_on=1","data_on=off")):switches;
        assert events.contains("standby_wifi=ok"):events;
        assert events.contains("off_data=1"):events;
    }
    boolean masked=disable && !dual;
    now[0]=30000;
    String result=rules.accept(30000,"tick","ok","unknown");
    assert result.contains("mobile_loss")!=masked:events+" "+result;
    if(masked){
        assert events.contains("data=unknown"):events;
        events.clear();
        cm.cb[0].onAvailable(n);
        t.policy.onUserMobileDataStateChanged(true);
        assert events.equals(List.of("data=connected")):events;
        now[0]=60000;
        assert !rules.accept(60000,"tick","ok","unknown").contains("mobile_loss");
        // A policy-only change during standby must not create transport
        // transitions. Once enabled, the known disconnect gets fresh grace.
        cm.cb[0].onLost(n);
        c.fire("off",0);
        events.clear();
        t.policy.onUserMobileDataStateChanged(false);
        assert events.isEmpty();
        c.fire("on",0);
        assert events.contains("data=unknown") && events.stream().noneMatch(v->v.startsWith("off_data")):events;
        t.policy.onUserMobileDataStateChanged(true);
        assert events.contains("data=disconnected"):events;
        assert !rules.accept(89999,"tick","ok","unknown").contains("mobile_loss");
        now[0]=90000;
        assert rules.accept(90000,"tick","ok","unknown").contains("mobile_loss");
        t.policy.onUserMobileDataStateChanged(false);
        events.clear();
        t.states[0]=5;
        ((SubscriptionManager)c.services.get(SubscriptionManager.class)).cb.onSubscriptionsChanged();
        assert events.contains("data=disconnected"):events;
    }
    recorder.stop();
 }

 static int policyErrors;
 static void checkSubscriptionPolicy(int scenario, int slot, boolean standby, boolean lostFirst){
    Context c=new Context();
    TelephonyManager tm=new TelephonyManager();
    SubscriptionManager sm=new SubscriptionManager();
    ConnectivityManager cm=new ConnectivityManager();
    for(Object svc:new Object[]{tm,sm,cm,new PowerManager(),new WifiManager()})
        c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    K4Rules rules=new K4Rules();
    long[] now={0};
    K4Network recorder=new K4Network(c,(key,value)->{
        (key.endsWith("data_on")?switches:events).add(key+"="+value);rules.accept(now[0],key,value,"unknown");
    });
    recorder.start();
    Network n=new Network();
    cm.cb[0].onAvailable(n);
    tm.policy.onUserMobileDataStateChanged(true);
    int before=tm.states[slot];
    if(standby)c.fire("off",0);
    events.clear();
    // Loss and policy callbacks may precede the subscription callback.
    if(scenario==10) SubscriptionManager.slotId=8;
    if(scenario==11) SubscriptionManager.dataId=8;
    if(scenario==12) tm.states[0]=5;
    if(scenario==13) tm.states[1]=1;
    if(scenario==14) tm.states[1]=-1;
    if(lostFirst) cm.cb[0].onLost(n);
    if(scenario!=4) tm.policy.onUserMobileDataStateChanged(false);
    if(!lostFirst) cm.cb[0].onLost(n);
    if(scenario==1 || scenario==2)tm.states[slot]=-1;
    if(scenario==15 || scenario==16 || scenario==17) SubscriptionManager.dataId=14-scenario;
    if(scenario==18) SubscriptionManager.slotId=-2;
    if(scenario<10 || scenario>=15) sm.cb.onSubscriptionsChanged();
    if(standby)c.fire("on",0);
    if(scenario==15 || scenario==16) SubscriptionManager.dataId=7;
    if(scenario==18) SubscriptionManager.slotId=7;
    if(scenario==2)tm.policy.onUserMobileDataStateChanged(false);
    if(scenario<10) tm.states[slot]=before;
    if(scenario==6) SubscriptionManager.slotId=8;
    if(scenario==7) SubscriptionManager.dataId=8;
    if(scenario==8) SubscriptionManager.slotId=-2;
    if(scenario==9) {
        tm.states[1]=1;
        if(scenario<10 || scenario>=15) sm.cb.onSubscriptionsChanged();
        tm.states[1]=5;
    }
    if(scenario==3)tm.states[0]=5; // a second active SIM prevents attributing the disconnect
    sm.cb.onSubscriptionsChanged();
    if(scenario==5) tm.policy.onUserMobileDataStateChanged(true);
    String result=rules.accept(30000,"tick","ok","unknown");
    boolean hit=result.contains("mobile_loss"), expected=(scenario>=3 && scenario<=14) || scenario==17;
    if(hit!=expected) policyErrors++;
    if(hit!=expected) System.err.println("case="+scenario+" slot="+slot+" standby="+standby+" lostFirst="+lostFirst+" mobile_loss="+hit+" expected="+expected+" "+events);
    recorder.stop();
    SubscriptionManager.dataId=SubscriptionManager.slotId=7;
 }
 static void checkRetiredCallback(int scenario, int slot, boolean standby, boolean lostFirst){
    Context c=new Context();
    TelephonyManager tm=new TelephonyManager();
    SubscriptionManager sm=new SubscriptionManager();
    ConnectivityManager cm=new ConnectivityManager();
    for(Object svc:new Object[]{tm,sm,cm,new PowerManager(),new WifiManager()})
        c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    K4Rules rules=new K4Rules();
    long[] now={0};
    K4Network recorder=new K4Network(c,(key,value)->{
        (key.endsWith("data_on")?switches:events).add(key+"="+value);rules.accept(now[0],key,value,"unknown");
    });
    recorder.start();
    Network n=new Network();
    cm.cb[0].onAvailable(n);
    tm.policy.onUserMobileDataStateChanged(true);

    if(standby)c.fire("off",0);
    events.clear();
    var original=tm.policy; Runnable oldDisabled=()->original.onUserMobileDataStateChanged(false);
    if(slot==0){tm.states[0]=5;tm.states[1]=1;}
    if(scenario==1)oldDisabled.run();
    if(scenario>=1 && scenario<6){
      SubscriptionManager.dataId=8;
      SubscriptionManager.slotId=8;
    }
    if(scenario!=3)sm.cb.onSubscriptionsChanged();
    if(lostFirst) cm.cb[0].onLost(n);
    if(scenario==2 || scenario==3 || scenario==4 || scenario==0)oldDisabled.run();
    if(scenario==6 || scenario==7 || scenario==8){
      SubscriptionManager.dataId=scenario==7?-2:-1;
      oldDisabled.run();
      SubscriptionManager.dataId=7;
      sm.cb.onSubscriptionsChanged();
      if(scenario==8)tm.policy.onUserMobileDataStateChanged(false);
    }
    if(!lostFirst)cm.cb[0].onLost(n);
    if(scenario==3)sm.cb.onSubscriptionsChanged();
    if(scenario==4)tm.policy.onUserMobileDataStateChanged(true);
    if(standby)c.fire("on",0);
    String result=rules.accept(30000,"tick","ok","unknown");
    boolean hit=result.contains("mobile_loss"), expected=scenario>0 && scenario<6;

    if(hit!=expected){policyErrors++;System.err.println("case="+scenario+" slot="+slot+" standby="+standby+" lostFirst="+lostFirst+" mobile_loss="+hit+" expected="+expected+" "+events);}
    if(tm.binds>0) {
        assert tm.boundId==SubscriptionManager.dataId;
        if(scenario>0 && scenario<6){
            assert original!=tm.policy;
            tm.policy.onUserMobileDataStateChanged(false);
            events.clear();
            original.onUserMobileDataStateChanged(true);
            assert events.isEmpty():events;
            tm.policy.onUserMobileDataStateChanged(true);
            assert events.contains("data=disconnected"):events;
        }
    }
    recorder.stop();
    assert tm.binds==tm.unbinds && tm.binds>0;
    SubscriptionManager.dataId=SubscriptionManager.slotId=7;
 }
 static void checkFailedCleanup() {
    Context c=new Context();
    boolean[] block={true};
    TelephonyManager tm=new TelephonyManager(){
        @Override public void unregisterTelephonyCallback(TelephonyCallback cb){
            if(block[0] && cb==policy) throw new SecurityException();
            super.unregisterTelephonyCallback(cb);
        }
    };
    SubscriptionManager sm=new SubscriptionManager();
    ConnectivityManager cm=new ConnectivityManager();
    for(Object svc:new Object[]{tm,sm,cm,new PowerManager(),new WifiManager()})
        c.services.put(svc.getClass(),svc);
    c.services.put(TelephonyManager.class,tm);
    List<String> events=new ArrayList<>();
    for(int pass=0;pass<3;pass++){
        K4Network recorder=new K4Network(c,(key,value)->(key.endsWith("data_on")?switches:events).add(key+"="+value));
        block[0]=pass!=2;
        recorder.start();
        assert tm.binds==(pass==2?2:1);
        var previous=tm.policy;
        recorder.stop();
        events.clear();
        previous.onUserMobileDataStateChanged(false);
        assert events.isEmpty();
    }
    assert tm.unbinds==2 && tm.policy==null;
 }
 static void callWindow(int timing,int mode,int phase) {
    Context c=new Context();
    TelephonyManager tm=new TelephonyManager();
    SubscriptionManager sm=new SubscriptionManager();
    ConnectivityManager cm=new ConnectivityManager();
    for(Object svc:new Object[]{tm,sm,cm,new PowerManager(),new WifiManager()})
        c.services.put(svc.getClass(),svc);
    K4Rules rules=new K4Rules();
    long[] now={0};
    StringBuilder hits=new StringBuilder();
    K4Network recorder=new K4Network(c,(key,value)->{
        hits.append(rules.accept(now[0],key,value,
            mode==3 && key.equals("wifi") && value.equals("off")?"user":"unknown"));
    });
    recorder.start();
    cm.cb[0].onAvailable(new Network());
    tm.listener.onCallStateChanged(0);
    now[0]=100;if(timing==1)c.fire("off",0);
    if(mode==6)c.fire("wifi",1);
    now[0]=200;tm.listener.onCallStateChanged(phase);
    now[0]=400;if(timing==2)c.fire("off",0);
    now[0]=500;if(mode!=0)c.fire("wifi",1);
    if(mode==4)c.fire("air",0);
    if(mode==5){SubscriptionManager.slotId=8;sm.cb.onSubscriptionsChanged();}
    if(mode==7)tm.listener.onCallStateChanged(99);
    now[0]=1000;tm.listener.onCallStateChanged(0);
    now[0]=1200;if(timing!=0)c.fire("on",0);
    now[0]=2000;if(mode==2)c.fire("wifi",3);
    hits.append(rules.accept(30999,"tick","ok","unknown"));
    assert hits.indexOf("call_restore")==-1;
    hits.append(rules.accept(40000,"tick","ok","unknown"));
    assert (hits.indexOf("call_restore")>=0)==(mode==1):timing+"/"+mode+"/"+phase+" "+hits;
    recorder.stop();
    SubscriptionManager.slotId=7;
 }
 public static void main(String[] args) {
    inputs();
    wifiVerdict();
    for(int mode=0;mode<8;mode++) for(int timing=0;timing<3;timing++)
        for(int phase=1;phase<=2;phase++) callWindow(timing,mode,phase);
    for(int mode=0;mode<9;mode++) for(int slot=0;slot<2;slot++)
        for(boolean dark:new boolean[]{false,true}) for(boolean lost:new boolean[]{false,true})
            checkRetiredCallback(mode,slot,dark,lost);
    for(int mode=0;mode<19;mode++) for(int slot=0;slot<2;slot++)
        for(boolean dark:new boolean[]{false,true}) for(boolean lost:new boolean[]{false,true})
            checkSubscriptionPolicy(mode,slot,dark,lost);
    assert policyErrors==0:policyErrors;
    checkFailedCleanup();

    for(boolean off:new boolean[]{false,true}){
        policy(off,true,true,false,false);
        policy(off,true,false,false,false);
        policy(off,true,false,true,true);
        policy(off,true,false,false,true);
        policy(off,false,false,false,true);
    }
    Context c=new Context();
    TelephonyManager t=new TelephonyManager();
    SubscriptionManager s=new SubscriptionManager();
    ConnectivityManager cm=new ConnectivityManager();
    PowerManager p=new PowerManager();
    for(Object svc:new Object[]{t,s,cm,p,new WifiManager()})c.services.put(svc.getClass(),svc);
    List<String> events=new ArrayList<>();
    List<String> moments=new ArrayList<>();
    List<String> timed=new ArrayList<>();
    K4Network recorder=new K4Network(c,new K4Network.Sink(){
        public void moment(String key,String value){if(key.startsWith("sim"))moments.add(key+"="+value);
            else if(key.startsWith("data")||key.startsWith("sig"))timed.add(key+"="+value);}
        public void event(String key,String value){(key.endsWith("data_on")?switches:events).add(key+"="+value);}
    });
    assert c.filters.isEmpty() && events.isEmpty();
    recorder.start();recorder.start();
    assert events.containsAll(List.of("screen=on","airplane=off","wifi=on","data=disconnected","wifi_network=connected",
        "sim0=absent","sim1=present","sim=present")):events;
    assert !events.contains("wake=interactive") && cm.scans==1;
    events.clear();
    Network b=new Network();
    ConnectivityManager.NetworkCallback old=cm.cb[1];
    old.onAvailable(b); old.onLost(cm.a);
    assert events.isEmpty():events;
    old.onLost(b); old.onLost(b);
    assert events.equals(List.of("wifi_network=disconnected")):events;
    t.states[0]=-1;s.cb.onSubscriptionsChanged();
    assert events.contains("sim0=unknown") && !events.contains("sim=unknown"):events;
    t.states[0]=1;s.cb.onSubscriptionsChanged();
    t.policy.onUserMobileDataStateChanged(true);
    old.onAvailable(b);
    cm.cb[0].onAvailable(b);
    c.fire("off",0);
    int baseline=t.reads;
    events.clear();
    timed.clear(); K4Sims.last.change("sig0","3"); K4Sims.last.change("sig0","3");
    assert timed.equals(List.of("sig0=3","sig0=3")) && events.isEmpty():timed+" "+events;
    timed.clear();
    Network d=new Network();
    old.onAvailable(d);old.onLost(b);old.onLost(b);
    cm.cb[0].onAvailable(d);cm.cb[0].onLost(b);
    old.onLost(d);old.onAvailable(b);old.onLost(b);
    cm.cb[0].onLost(d);cm.cb[0].onAvailable(b);
    // Mobile data loss and return reach the moments at once, and each new network says so.
    assert timed.equals(List.of("data_network=available","data=disconnected","data=connected","data_network=available")):timed;
    t.states[1]=1;s.cb.onSubscriptionsChanged();s.cb.onSubscriptionsChanged();
    // A card change while dark reaches the moments at once, from the broadcast alone.
    moments.clear();
    c.card(0,1);c.card(1,11);c.card(0,11);c.card(0,0);c.card(5,1);
    assert moments.equals(List.of("sim0=absent","sim1=present","sim0=present")):moments;
    assert events.isEmpty() && t.reads==baseline && cm.scans==1;
    c.fire("on",0);
    assert events.containsAll(List.of("standby_wifi=bad","off_wifi_loss=2","off_wifi_network=3",
        "off_data=2","off_sim_loss=1","off_sim1_loss=1","off_subscriptions=2","sim=absent")):events;
    assert !events.contains("off_sim0_loss=1");
    // The moments own mobile data loss; the dark counter is gone, and signal is never an event.
    assert events.stream().noneMatch(v->v.startsWith("off_data_loss")||v.contains("sig")):events;
    t.states[1]=5;s.cb.onSubscriptionsChanged();
    old.onAvailable(b);
    c.fire("off",0);
    events.clear();
    old.onLost(b);old.onAvailable(d);
    c.fire("on",0);
    assert events.containsAll(List.of("off_wifi_loss=1","standby_wifi=ok")):events;
    c.fire("off",0);
    events.clear();
    old.onLost(d);c.fire("wifi",0);c.fire("wifi",1);
    cm.cb[0].onLost(b);t.policy.onUserMobileDataStateChanged(false);
    t.states[1]=1;s.cb.onSubscriptionsChanged();
    c.fire("air",0);c.fire("air",1);
    c.fire("on",0);
    assert events.contains("standby_wifi=unknown"):events;
    // Per-SIM changes go through the same path: live when awake, counted when dark.
    events.clear();
    assert K4Sims.binds>0;
    K4Sims.last.change("svc0","in"); K4Sims.last.change("svc0","in");
    assert events.equals(List.of("svc0=in")):events;
    c.fire("off",0); events.clear();
    K4Sims.last.change("svc0","emergency"); K4Sims.last.change("svc0","out"); K4Sims.last.change("svc0","emergency");
    assert events.isEmpty():events;
    c.fire("on",0);
    assert events.contains("off_svc0=3") && events.contains("svc0=emergency"):events;
    // Wi-Fi firmware recovery from sys.wifi_fw_recovery (wifi_watchdog), read on a Wi-Fi change.
    events.clear();
    android.os.SemSystemProperties.fw="stuck"; c.fire("wifi",3);
    assert events.contains("wifi_fw=stuck"):events;
    events.clear();
    android.os.SemSystemProperties.fw="failed"; c.fire("wifi",3);
    assert !events.contains("wifi_fw=stuck"):events;
    android.os.SemSystemProperties.fw="restarted"; c.fire("wifi",3);
    assert events.contains("wifi_fw=recovering"):events;
    android.os.SemSystemProperties.fw="recovered"; c.fire("wifi",3);
    assert events.contains("wifi_fw=ok"):events;
    android.os.SemSystemProperties.fw="garbage"; c.fire("wifi",3);
    assert events.contains("wifi_fw=unknown"):events;
    android.os.SemSystemProperties.fw="";
    assert events.stream().noneMatch(v->v.contains("_loss=")):events;
    t.policy.onUserMobileDataStateChanged(true);
    c.fire("battery",0); c.fire("wifi",1);
    t.listener.onCallStateChanged(1);
    c.fire("off",0);
    t.listener.onCallStateChanged(2);
    t.listener.onCallStateChanged(2);
    t.listener.onCallStateChanged(0);
    assert Collections.frequency(events,"call_phase=offhook")==1 : events;
    assert events.containsAll(List.of("call_phase=ringing","call_phase=idle")) : events;
    c.fire("on",0);
    t.listener.onCallStateChanged(1);
    t.listener.onCallStateChanged(0);
    p.t.update(3); p.t.update(123456789);
    t.states[1]=0;s.cb.onSubscriptionsChanged();
    assert events.containsAll(List.of("sim=unknown","battery=low","charging=off","wifi=off",
           "call=active","call=idle","thermal=3","thermal=unknown")):events;
    c.fire("off",0);
    int reads=t.reads;
    events.clear();
    t.states[1]=1;
    s.cb.onSubscriptionsChanged();
    cm.cb[0].onAvailable(b);cm.cb[0].onLost(b);
    c.fire("air",0); c.fire("wifi",3); p.t.update(4);
    assert events.isEmpty() && t.reads==reads;
    c.fire("on",0);
    assert events.containsAll(List.of("screen=on","wake=interactive","off_wifi=1","wifi=on",
       "off_airplane=1","airplane=on","off_data=2","data=disconnected","off_subscriptions=1","sim=absent","thermal=4")):events;
    assert !events.toString().contains("PERSONAL_SSID");
    events.clear();
    recorder.stop();recorder.stop();
    old.onAvailable(b);
    assert events.isEmpty() && t.policy==null && t.listener==null && c.filters.isEmpty() && cm.cb[0]==null &&
        cm.cb[1]==null && p.t==null && s.cb==null;
    p.interactive=false;
    recorder.start();
    assert events.equals(List.of("screen=off")) && cm.scans==1 && t.listener==null && t.reads==reads+2:events;
    c.fire("battery",0);
    c.fire("on",0);
    assert events.containsAll(List.of("wake=interactive","wifi_network=connected","battery=low")) && cm.scans==2:events;
    recorder.stop();
    events.clear();
    p.interactive=true;
    c.services.remove(TelephonyManager.class);
    recorder.start();
    assert events.containsAll(List.of("sim=unknown","call=unknown","call_phase=unknown")):events;
    events.clear(); old.onLost(b);old.onAvailable(b);old.onLost(b);
    assert events.isEmpty();
    recorder.stop();
    assert K4Sims.closes>0:"per-SIM callbacks never released";
    System.out.println("K4Network simulated handover, callbacks, screen-off counters and teardown verified");
 }
}
'''

def check(src):
    with tempfile.TemporaryDirectory() as root:
        work = Path(root)
        for key,body in FAKES.items():
            f = work / (key.replace('.', '/') + '.java')
            f.parent.mkdir(parents=True,exist_ok=True)
            f.write_text('package '+key.rsplit('.',1)[0]+';\n'+body)
        (work/'Trial.java').write_text(TEST)
        limits.run(['javac','--release','11','-d',work,*work.rglob('*.java'),src,src.parent/'K4Rules.java',src.parent/'K4Catalog.java'], check=True)
        limits.run(['java','-ea','-cp',work,'com.android.systemui.k4.Trial'], check=True)

if __name__ == '__main__':
    here = Path(__file__).resolve().parent
    src = here.parent/'src/ui/K4Network.java'
    check(Path(sys.argv[1]) if len(sys.argv)>1 else src if src.exists() else here/'K4Network.java')
