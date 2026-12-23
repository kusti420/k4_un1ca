#!/usr/bin/env python3
"""A mobile data drop must carry Android's fail cause, and nothing else from the data connection."""
import limits
import subprocess, sys, tempfile
from pathlib import Path
from test_network import FAKES

fakes = FAKES

TEST = '''package com.android.systemui.k4;
import android.content.*; import android.net.*; import android.net.wifi.*; import android.os.*; import android.telephony.*;
import android.telephony.data.ApnSetting; import java.util.*;
public class Cause{
 static TelephonyManager t; static Context c; static List<String> events=new ArrayList<>(),timed=new ArrayList<>(); static int failed;
 static void check(String n,boolean ok){System.out.println((ok?"ok   ":"FAIL ")+n+(ok?"":" "+events)); if(!ok)failed++;}
 static K4Network start(boolean deny){
  c=new Context(); t=new TelephonyManager(); t.denyPrecise=deny;
  for(Object svc:new Object[]{t,new SubscriptionManager(),new ConnectivityManager(),new PowerManager(),new WifiManager()})c.services.put(svc.getClass(),svc);
  events.clear(); K4Network r=new K4Network(c,new K4Network.Sink(){
   public void event(String k,String v){events.add(k+"="+v);}
   public void moment(String k,String v){if(k.equals("data_cause"))timed.add(v);}}); r.start(); return r;}
 static void pdn(int state,int cause,int types){ if(t.precise!=null) t.precise.onPreciseDataConnectionStateChanged(
   new PreciseDataConnectionState(state,cause,new ApnSetting(types)));}
 static long causes(){return events.stream().filter(e->e.startsWith("data_cause=")).count();}
 public static void main(String[] args){
  K4Network r=start(false);
  pdn(2,0,17); check("connected alone is silent",causes()==0);
  pdn(0,36,17); check("drop names the cause",events.contains("data_cause=cause_36"));
  pdn(0,36,17); check("duplicate once",causes()==1);
  pdn(2,0,17); pdn(0,36,17); check("same cause after reconnect again",causes()==3);
  events.clear(); pdn(0,38,64); check("IMS connection ignored",causes()==0);
  pdn(0,0,17); check("no cause, no event",causes()==0);
  check("nothing personal",!events.toString().matches("(?s).*(secret|244051|893580|358401|10\\\\.23).*"));
  c.fire("off",0); events.clear(); pdn(2,0,17); pdn(0,65540,17); pdn(2,0,17);
  check("dark: nothing written",causes()==0);
  check("dark: the cause is timed at once",timed.contains("cause_65540"));
  c.fire("on",0); check("dark drop reported at wake",events.contains("data_cause=cause_65540"));
  r.stop(); check("listener removed",t.precise==null);
  r=start(false); SubscriptionManager sm=c.getSystemService(SubscriptionManager.class);
  pdn(0,33,17); SubscriptionManager.dataId=8; SubscriptionManager.slotId=8; sm.cb.onSubscriptionsChanged();
  pdn(0,33,17); check("the same cause on the other data SIM is recorded",causes()==2);
  SubscriptionManager.dataId=7; SubscriptionManager.slotId=7; r.stop();
 r=start(true); pdn(0,36,17);
  check("without the permission data policy still binds",t.policy!=null && causes()==0);
  System.exit(failed==0?0:1);
 }
}'''

with tempfile.TemporaryDirectory() as root:
    work = Path(root)
    for key, body in fakes.items():
        f = work / (key.replace('.', '/') + '.java')
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text('package ' + key.rsplit('.', 1)[0] + ';\n' + body)
    (work / 'Cause.java').write_text(TEST)
    ui = Path(__file__).resolve().parent.parent / 'src/ui'
    limits.run(['javac', '--release', '11', '-d', work, *work.rglob('*.java'), ui / 'K4Network.java',
                    ui / 'K4Rules.java', ui / 'K4Catalog.java'], check=True)
    sys.exit(limits.run(['java', '-cp', work, 'com.android.systemui.k4.Cause']).returncode)
