"""Production K4Sims against telephony fakes. No SDK, Binder, phone or identifier."""
import limits
import re
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
UI = HERE.parent/'src/ui'
STUBS = {
'android.util.Log': 'public class Log{public static int w(String a,String b){return 0;}}',
'android.content.Context': 'public class Context{public java.util.concurrent.Executor getMainExecutor(){return Runnable::run;}}',
'android.telephony.NetworkRegistrationInfo': '''import java.util.*;
public class NetworkRegistrationInfo{
 public static final int DOMAIN_CS=1,DOMAIN_PS=2,SERVICE_TYPE_EMERGENCY=5;
 int transport,domain,cause,tech; boolean registered; List<Integer> services;
 public NetworkRegistrationInfo(int t,int d,boolean r,int c,Integer... s){transport=t;domain=d;registered=r;cause=c;tech=r?13:0;services=List.of(s);}
 public int getTransportType(){return transport;} public int getDomain(){return domain;}
 public boolean isRegistered(){return registered;} public int getRejectCause(){return cause;}
 public int getAccessNetworkTechnology(){return tech;} public NetworkRegistrationInfo on(int t){tech=t;return this;}
 public List<Integer> getAvailableServices(){return services;}
}''',
'android.telephony.ServiceState': '''import java.util.*;
public class ServiceState{
 public static final int STATE_IN_SERVICE=0,STATE_OUT_OF_SERVICE=1,STATE_EMERGENCY_ONLY=2,STATE_POWER_OFF=3;
 int state; List<NetworkRegistrationInfo> infos;
 public ServiceState(int s,NetworkRegistrationInfo... i){state=s;infos=List.of(i);}
 public int getState(){return state;} public List<NetworkRegistrationInfo> getNetworkRegistrationInfoList(){return infos;}
 public String toString(){return "PERSONAL_OPERATOR";}
}''',
'android.telephony.TelephonyCallback': '''public class TelephonyCallback{
 public interface ServiceStateListener{void onServiceStateChanged(ServiceState s);}
 public interface DataConnectionStateListener{void onDataConnectionStateChanged(int s,int t);}
 public interface ActiveDataSubscriptionIdListener{void onActiveDataSubscriptionIdChanged(int s);}
 public interface SignalStrengthsListener{void onSignalStrengthsChanged(SignalStrength s);}
}''',
'android.telephony.SignalStrength': 'public class SignalStrength{final int l; public SignalStrength(int l){this.l=l;} public int getLevel(){return l;}}',
'android.telephony.SubscriptionManager': '''public class SubscriptionManager{
 public static int[] subs={3,8};
 public static int getSubscriptionId(int slot){if(subs[slot]==-9)throw new SecurityException("PERSONAL");return subs[slot];}
 public static int getSlotIndex(int sub){for(int i=0;i<2;i++)if(subs[i]==sub)return i;return -1;}
}''',
'android.telephony.TelephonyManager': '''import java.util.*;
public class TelephonyManager{
 public static final int DATA_DISCONNECTED=0,DATA_CONNECTING=1,DATA_CONNECTED=2,DATA_SUSPENDED=3,DATA_DISCONNECTING=4,DATA_HANDOVER_IN_PROGRESS=5;
 public static Map<Integer,TelephonyManager> bySub=new HashMap<>();
 public List<TelephonyCallback> live=new ArrayList<>(); public int power=1; public boolean deny;
 public TelephonyManager createForSubscriptionId(int sub){return bySub.computeIfAbsent(sub,k->new TelephonyManager());}
 public int getRadioPowerState(){return power;}
 public void registerTelephonyCallback(java.util.concurrent.Executor e,TelephonyCallback c){if(deny)throw new SecurityException();live.add(c);}
 public void unregisterTelephonyCallback(TelephonyCallback c){if(!live.remove(c))throw new AssertionError("not registered");}
}''',
}
TEST = '''package com.android.systemui.k4;
import android.telephony.*;
import java.util.*;
public class Trial {
 static List<String> events=new ArrayList<>();
 static Map<String,String> latest=new HashMap<>();
 static NetworkRegistrationInfo info(int domain,boolean in,int cause,Integer... services){
    return new NetworkRegistrationInfo(1,domain,in,cause,services);
 }
 static ServiceState good(){return new ServiceState(0,
    new NetworkRegistrationInfo(2,2,false,0),info(1,true,0,1,2),info(2,true,0,3));}
 static ServiceState limited(int cause){return new ServiceState(1,info(1,false,cause,5),info(2,false,0));}
 static ServiceState none(){return new ServiceState(1,info(1,false,0),info(2,false,0));}
 static TelephonyManager sub(int n){return TelephonyManager.bySub.get(n);}
 static void state(TelephonyCallback c,ServiceState s){((TelephonyCallback.ServiceStateListener)c).onServiceStateChanged(s);}
 static void data(TelephonyCallback c,int s){((TelephonyCallback.DataConnectionStateListener)c).onDataConnectionStateChanged(s,13);}
 static void expect(String... wanted){
    if(!events.equals(List.of(wanted))) throw new AssertionError("got "+events+" wanted "+List.of(wanted));
    events.clear();
 }
 public static void main(String[] x){
    TelephonyManager tm=new TelephonyManager();
    K4Sims sims=new K4Sims(new android.content.Context(),(k,v)->{if(!v.equals(latest.put(k,v)))events.add(k+"="+v);});
    sims.bind(tm,2); sims.bind(tm,2);
    TelephonyCallback one=sub(3).live.get(0), two=sub(8).live.get(0);
    assert sub(3).live.size()==1 && sub(8).live.size()==1 && tm.live.size()==1;
    expect();
    state(one,good()); expect("radio0=on","svc0=in","ps0=in","rej0=none","rat0=4g","vrat0=4g");
    state(two,good()); expect("radio1=on","svc1=in","ps1=in","rej1=none","rat1=4g","vrat1=4g");
    // Circuit-switched fallback: data and voice leave LTE for the length of a call.
    state(two,new ServiceState(0,info(1,true,0,1,2).on(15),info(2,true,0,3).on(3))); expect("rat1=3g","vrat1=3g");
    state(two,new ServiceState(0,info(1,true,0,1,2).on(19),info(2,true,0,3).on(20))); expect("rat1=5g","vrat1=4g");
    state(two,good()); expect("rat1=4g");
    data(two,1); expect(); data(two,2); expect("pdn1=connected"); data(two,3); expect("pdn1=suspended");
    var active=(TelephonyCallback.ActiveDataSubscriptionIdListener)tm.live.get(0);
    active.onActiveDataSubscriptionIdChanged(8); expect("data_slot=1");
    active.onActiveDataSubscriptionIdChanged(3); expect("data_slot=0");
    active.onActiveDataSubscriptionIdChanged(-1); expect("data_slot=unknown");
    // "Emergency calls only" with a live modem, refused with cause 17, on one SIM only.
    state(two,limited(17)); expect("svc1=emergency","ps1=out","rej1=cause_17","rat1=none","vrat1=none");
    // A lost modem: same outage for the owner, another layer.
    sub(3).power=2; state(one,none()); expect("radio0=unavailable","svc0=out","ps0=out","rat0=none","vrat0=none");
    sub(3).power=0; state(one,new ServiceState(3)); expect("radio0=off","svc0=off","ps0=unknown","rej0=unknown","rat0=unknown","vrat0=unknown");
    sub(3).power=1; state(one,good()); events.clear();
    // The same SIM slot gets another subscription: the old callback is dead.
    SubscriptionManager.subs[1]=9; sims.bind(tm,2);
    assert sub(8).live.isEmpty() && sub(9).live.size()==1 && sub(3).live.get(0)==one;
    state(two,good()); data(two,0); expect();
    state(sub(9).live.get(0),good()); expect("svc1=in","ps1=in","rej1=none","rat1=4g","vrat1=4g");
    // SIM removed or switched off, then an unreadable slot.
    SubscriptionManager.subs[1]=-1; sims.bind(tm,2);
    expect("radio1=absent","svc1=absent","ps1=absent","rej1=absent","pdn1=absent","rat1=absent","vrat1=absent");
    SubscriptionManager.subs[1]=-9; sims.bind(tm,2);
    expect("radio1=unknown","svc1=unknown","ps1=unknown","rej1=unknown","pdn1=unknown","rat1=unknown","vrat1=unknown");
    // Dual SIM switched to one modem: the second slot is released, not left listening.
    SubscriptionManager.subs[1]=8; sims.bind(tm,2); assert sub(8).live.size()==1; expect();
    sims.bind(tm,1); assert sub(8).live.isEmpty() && sub(3).live.size()==1;
    expect("radio1=absent","svc1=absent","ps1=absent","rej1=absent","pdn1=absent","rat1=absent","vrat1=absent");
    SubscriptionManager.subs[1]=-9; sims.bind(tm,2);
    expect("radio1=unknown","svc1=unknown","ps1=unknown","rej1=unknown","pdn1=unknown","rat1=unknown","vrat1=unknown");
    // Single-SIM phone: the second slot is never touched.
    SubscriptionManager.subs[1]=8; events.clear();
    K4Sims single=new K4Sims(new android.content.Context(),(k,v)->events.add(k+"="+v));
    single.bind(tm,1); assert sub(8).live.isEmpty(); expect(); single.close();
    // Refused registration is unknown, not a crash and not a good value.
    TelephonyManager.bySub.get(8).deny=true; sims.bind(tm,2);
    expect(); // already unknown
    assert "unknown".equals(latest.get("svc1"));
    sims.close(); sims.close();
    assert sub(3).live.isEmpty() && tm.live.isEmpty();
    state(one,limited(3)); active.onActiveDataSubscriptionIdChanged(3); expect();
    ((TelephonyCallback.SignalStrengthsListener)one).onSignalStrengthsChanged(new SignalStrength(3)); expect();
    for(Object v:latest.values()) assert !v.toString().contains("PERSONAL");
    System.out.println("K4Sims per-slot service, reject cause, data, stale callbacks and teardown verified");
 }
}
'''
MUTATIONS = {
    'emergency-only hidden as out': ('? "emergency" : "out"', '? "out" : "out"'),
    'slot number lost': ('out.change("svc"+index,service)', 'out.change("svc0",service)'),
    'stale service callback accepted': ('if (slots[index] != this || state == null) return;', 'if (state == null) return;'),
    'stale data callback accepted': ('if (slots[index] != this) return;', ''),
    'lost modem reported as on': ('"in".equals(service) ? "on" : K4Sims.radio(manager)', '"on"'),
    'reject cause dropped': ('if (found == 0) found = (Integer) cause;', ''),
    'Wi-Fi calling taken for cellular': ('info.getTransportType() == 1 /* WWAN */ && ', ''),
    'callback leaked': ('if (old != null) old.remove();\n        if (!valid)', 'if (!valid)'),
}


def trial(source, work):
    for key, body in STUBS.items():
        f = work/(key.replace('.', '/')+'.java')
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(f'package {key.rsplit(".", 1)[0]};\n{body}')
    (work/'K4Sims.java').write_text(source)
    (work/'Trial.java').write_text(TEST)
    limits.run(['javac', '--release', '11', '-d', work, *work.rglob('*.java')], check=True)
    return limits.run(['java', '-ea', '-cp', work, 'com.android.systemui.k4.Trial'], capture_output=True, text=True)


def allowlists():
    """The recorder and the exporter must both accept each value and nothing longer."""
    events = (UI/'K4Events.java').read_text()
    report = (HERE.parent/'src/settings/K4Report.java').read_text()
    words = (HERE.parent/'src/shared/com/android/systemui/k4/K4Words.java').read_text()
    assert 'Pattern.compile(K4Words.KEY)' in events and 'Pattern.compile(K4Words.VALUE)' in events
    assert 'K4Words.KEY' in report and 'Pattern.compile(K4Words.VALUE)' in report
    pairs = [tuple(''.join(re.findall(r'"([^"]*)"', re.search(r'String '+name+r' = (.*?);', words, re.S)[1]))
                   for name in ('KEY', 'VALUE'))]
    good = [(k+s, v) for s in '01' for k, vs in {
        'radio': 'on off unavailable absent unknown', 'svc': 'in emergency out off absent unknown',
        'ps': 'in out absent unknown', 'rej': 'none cause_17 cause_999 absent unknown',
        'pdn': 'connected suspended disconnected absent unknown'}.items() for v in vs.split()]
    good += [('data_slot', v) for v in ('0', '1', 'unknown')]
    for key, value in pairs:
        for k, v in good:
            if not re.fullmatch(key, k) or not re.fullmatch(value, v):
                raise SystemExit(f'not recorded or not exported: {k}={v}')
        for k in ('svc2', 'svc', 'sub0', 'iccid', 'operator0'):
            if re.fullmatch(key, k):
                raise SystemExit(f'key must not pass: {k}')
        for v in ('cause_1234567', '24801', '17', 'cause_', '8937201234567890123', 'Operator EE'):
            if re.fullmatch(value, v):
                raise SystemExit(f'value must not pass: {v}')


def hooked():
    """K4Sims does nothing unless the recorder creates, binds and closes it."""
    java = (UI/'K4Network.java').read_text()
    smali = (HERE.parent/'generated/ui/com/android/systemui/k4/K4Network$Session.smali').read_text()
    for source, call in ((java, 'new K4Sims(context, this::change)'), (java, 'sims.bind(tm,slots);'),
                         (java, 'sims.close();'), (smali, 'Lcom/android/systemui/k4/K4Sims;-><init>('),
                         (smali, 'Lcom/android/systemui/k4/K4Sims;->bind('),
                         (smali, 'Lcom/android/systemui/k4/K4Sims;->close(')):
        if call not in source:
            raise SystemExit('K4Sims is not hooked into the recorder: '+call)


if __name__ == '__main__':
    hooked()
    source = (UI/'K4Sims.java').read_text()
    with tempfile.TemporaryDirectory() as d:
        r = trial(source, Path(d))
        sys.stdout.write(r.stdout)
        if r.returncode:
            raise SystemExit(r.stderr)
    for name, (old, new) in MUTATIONS.items():
        if source.count(old) != 1:
            raise SystemExit('mutation anchor changed: '+name)
        with tempfile.TemporaryDirectory() as d:
            if not trial(source.replace(old, new), Path(d)).returncode:
                raise SystemExit('fault not detected: '+name)
    print(f'{len(MUTATIONS)} planted faults detected')
    allowlists()
    print('recorder and exporter allowlists agree')
