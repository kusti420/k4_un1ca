"""SIM and service loss, end to end on the host: production K4Moments, K4Radio and K4RadioProvider
against fakes and radio lines shaped like real ones. Every number and name below is invented."""
import limits
import re
import subprocess
import tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[1]/'src'
# Reachable before the first unlock, and only through the UID check.
assert re.search(r'RADIO_AUTH\}" android:exported="true" android:directBootAware="true" />',
                 (SRC.parent/'apply.py').read_text()), 'the radio provider must be directBootAware'
SOURCES = [SRC/'ui/K4Moments.java', SRC/'settings/K4Radio.java', SRC/'settings/K4RadioProvider.java']
STUBS = {
# K4Wake has its own test (test_wake); here only who reaches it.
# test_freeze has the collector; here only the provider's other methods are called.
'com.samsung.android.settings.extended.ui.K4Freeze': 'public class K4Freeze{public static String snapshot(){return "";}}',
'com.samsung.android.settings.extended.ui.K4Paths': 'class K4Paths { static void update(android.content.Context c,android.os.Bundle steps){} }',
'com.samsung.android.settings.extended.ui.K4Wake': '''
public class K4Wake{public static String calls="";
 static void screen(android.content.Context c,boolean on,long at){calls+=on?"on ":"off ";}}''',
'android.content.ContentProvider': '''public abstract class ContentProvider{
 public static Context context; public Context getContext(){return context;}
 public abstract boolean onCreate(); public android.os.Bundle call(String m,String a,android.os.Bundle e){return null;}
 public abstract android.database.Cursor query(android.net.Uri u,String[] p,String s,String[] a,String o);
 public abstract String getType(android.net.Uri u); public abstract android.net.Uri insert(android.net.Uri u,ContentValues v);
 public abstract int update(android.net.Uri u,ContentValues v,String s,String[] a);
 public abstract int delete(android.net.Uri u,String s,String[] a);}''',
'android.content.ContentValues': 'public class ContentValues{}',
'android.content.ContentResolver': 'public class ContentResolver{}',
'android.content.Context': '''public class Context{
 public android.content.pm.PackageManager pm=new android.content.pm.PackageManager();
 public android.content.pm.PackageManager getPackageManager(){return pm;}
 public ContentResolver getContentResolver(){return null;}
 public <T> T getSystemService(Class<T> c){return null;}}''',
'android.content.pm.PackageManager': '''public class PackageManager{
 public static class NameNotFoundException extends Exception{}
 public static int user; public static boolean gone;
 public int getPackageUid(String name,int flags) throws NameNotFoundException{
  if(gone||!name.equals("com.android.systemui"))throw new NameNotFoundException(); return user*100000+10077;}}''',
'android.database.Cursor': 'public interface Cursor{}',
'android.net.Uri': 'public class Uri{}',
'android.os.Binder': '''public class Binder{public static int uid;public static int getCallingUid(){return uid;}
 public static long clearCallingIdentity(){return 0;} public static void restoreCallingIdentity(long t){}}''',
'android.os.Bundle': '''public class Bundle{final java.util.HashMap<String,Object> m=new java.util.HashMap<>();
 public void putString(String k,String v){m.put(k,v);} public String getString(String k){return (String)m.get(k);}
 public long getLong(String k,long d){return m.containsKey(k)?(Long)m.get(k):d;}}''',
'android.os.SystemClock': 'public class SystemClock{public static int reads;public static long elapsedRealtime(){reads++;return 0;}}',
'android.provider.Settings': 'public class Settings{public static class Global{public static int getInt(Object r,String k,int d){return d;}}}',
'android.telephony.SubscriptionManager': '''public class SubscriptionManager{
 public static int getSlotIndex(int s){return 0;} public static int getSubscriptionId(int s){return 0;}
 public static int getDefaultDataSubscriptionId(){return 0;}}''',
'android.telephony.TelephonyManager': '''public class TelephonyManager{
 public int getActiveModemCount(){return 1;}
 public TelephonyManager createForSubscriptionId(int s){return this;} public boolean isDataEnabled(){return true;}
 public boolean isDataEnabledForReason(int r){return true;} public long getAllowedNetworkTypesForReason(int r){return 0;}
 public int getDataNetworkType(){return 0;} public int getVoiceNetworkType(){return 0;} public int getDataState(){return 0;}}''',
}
BRIDGE = r'''package com.samsung.android.settings.extended.ui;
import java.io.*;
public class Bridge{
 public static String read(String log,long boot,long since){
  return read(log,boot,since,Long.MAX_VALUE);}
 public static String read(String log,long boot,long since,long now){
  try{return K4Radio.moment(new BufferedReader(new StringReader(log)),boot,since,now,new java.util.concurrent.atomic.AtomicBoolean());}catch(IOException e){throw new AssertionError(e);}}
 /** As a read whose time limit ran out: the stream closes after these characters. */
 public static String cut(String log,long boot,long since,long now){
  java.io.Reader killed=new java.io.FilterReader(new StringReader(log)){
   @Override public int read(char[] b,int o,int n) throws IOException{int got=super.read(b,o,n);if(got<0)throw new IOException("Stream closed");return got;}};
  try{return K4Radio.moment(new BufferedReader(killed),boot,since,now,new java.util.concurrent.atomic.AtomicBoolean(true));}catch(IOException e){throw new AssertionError(e);}}
 public static String export(String log,long boot){
  try{return K4Radio.parse(new BufferedReader(new StringReader(log)),boot);}catch(IOException e){throw new AssertionError(e);}}
 public static String moment(long since){return K4Radio.moment(since);}
 public static void command(long millis,String... command){K4Radio.momentMillis=millis;K4Radio.momentCommand=command;}
 public static void busy(boolean b) throws Exception{
  var f=K4RadioProvider.class.getDeclaredField("BUSY");f.setAccessible(true);
  ((java.util.concurrent.atomic.AtomicBoolean)f.get(null)).set(b);}
}'''
HARNESS = r'''package com.android.systemui.k4;
import com.samsung.android.settings.extended.ui.Bridge;
import com.samsung.android.settings.extended.ui.K4RadioProvider;
import com.samsung.android.settings.extended.ui.K4Wake;
import java.util.*;

public class MomentHarness{
 static final long BOOT=1800000000000L;
 static final List<String> all=new ArrayList<>();
 static class Phone implements K4Moments.Host,K4Moments.Reader{
  final List<String> out=new ArrayList<>(); final StringBuilder log=new StringBuilder();
  final ArrayDeque<Runnable> work=new ArrayDeque<>(); boolean airplane,dead,dataOn=true; int dataSub=1; long now=10000; int reads;
  final K4Moments m=new K4Moments(this,this);
  public boolean airplane(){return airplane;} public long now(){return now;}
  public boolean dataOn(){return dataOn;} public int dataSub(){return dataSub;}
  public void record(String k,String v){out.add(k+" "+v);all.add(k+" "+v);}
  public void worker(Runnable r){work.add(r);} public void main(Runnable r){r.run();}
  public String read(long since){reads++;if(dead)throw new SecurityException("PRIVATE");return Bridge.read(log.toString(),BOOT,since);}
  void line(long at,int pid,String level,String tag,String text){
   log.append(String.format("      %d.%03d  %d  %d %s %-8s: %s\n",(BOOT+at)/1000,(BOOT+at)%1000,pid,pid+7,level,tag,text));}
  void set(String key,String value){m.change(key,value);}
  void run(){while(!work.isEmpty())work.remove().run();}
  long count(String prefix){return out.stream().filter(s->s.startsWith(prefix)).count();}
  void is(String... wanted){for(String w:wanted)if(!out.contains(w))throw new AssertionError("missing "+w+" in "+out);}
  void none(String prefix){if(count(prefix)!=0)throw new AssertionError("unwanted "+prefix+" in "+out);}
  void hourOfFlapping(){
   for(int i=0;i<600;i++){
    now=10000+i*5000L;
    for(String s:new String[]{"0","1"}){
     set("sig"+s,"2"); set("rat"+s,"4g");
     set("svc"+s,"out"); set("svc"+s,"emergency"); set("svc"+s,"off"); set("svc"+s,"in");
     set("radio"+s,"off"); set("radio"+s,"unavailable"); set("radio"+s,"off"); set("radio"+s,"on");
     set("rej"+s,"cause_999999"); set("rej"+s,"denied"); set("rej"+s,"cause_15"); set("rej"+s,"none");
     set("sim"+s,"absent"); set("sim"+s,"present");
    }
    set("data","disconnected"); set("data_cause","cause_999999"); set("data","connected");
    work.clear();
   }
  }
  void up(String... slots){for(String s:slots){set("sim"+s,"present");set("svc"+s,"in");set("radio"+s,"on");set("rej"+s,"none");}}
 }
 static String card(String state,String slot){
  return "[0769]< GET_SIM_STATUS IccCardState {CARDSTATE_"+state+",PINSTATE_UNKNOWN,num_apps=0,gsm_id=-1,atr=3B9F9600PRIVATE,"
   +"iccid=8900000000000000017,eid=,SlotPortMapping={physicalSlotIndex=0}} [PHONE"+slot+"]";
 }
 static void noPrivate(String text){
  for(String s:new String[]{"PRIVATE","8900000000000000017","001010000000001","+10000000001","InventedTel","3B9F","268435455"})
   if(text.contains(s))throw new AssertionError("leaked "+s+" in "+text);
 }

 static void phoneProcess(){ // held radio-off reasons, an unreadable SIM count, the one-tray card swap
  Phone p=new Phone(); p.up("0");
  p.line(1000,500,"E","SIM_CONFIG","getSimCount(): can not open the file - /mnt/vendor/efs/factory.prop, errno 13");
  p.line(1001,500,"I","SIM_CONFIG","setSimConfig() slot count : 1");
  p.line(9000,3160,"D","SubscriptionManagerService","<EVENT_CARD_SWAPED> SIM1 state:6, cardSwapCount:1, isOnetrayCount:true");
  p.log.append("");
  p.set("svc0","out"); p.run();
  p.is("log_modem sim_count_unreadable_ago_9","log_sim_slots count_1_ago_8","log_modem card_swap_ago_1");
  p.m.woke(); p.out.clear(); p.set("svc0","in");
  Phone q=new Phone(){public String read(long since){return "status=ok\nlast=1\n10000\tradio_held slot=0 reason=13\n";}};
  q.up("0"); q.set("svc0","off"); q.run(); q.is("log_held0 reason_13_ago_0");
 }
 static void loss(){ // slot 1 loses its card, slot 2 is empty
  Phone p=new Phone();
  p.up("0"); p.set("sim1","absent"); p.set("svc1","absent"); p.set("radio1","absent");
  p.line(5000,2025,"E","RILD2","SIM CARD ERROR cause : 3");
  p.line(9500,2025,"E","RILD","SIM CARD ERROR cause : 6");
  p.line(9500,2025,"E","RILD","SIM CARD ERROR cause : 6");
  p.line(9501,2025,"E","RILD2","SIM CARD ERROR cause : 3");
  p.line(9550,3148,"D","SEM_RILJ",card("ABSENT","0"));
  p.line(9551,3148,"D","SEM_RILJ",card("ABSENT","1"));
  if(p.reads!=0||!p.work.isEmpty())throw new AssertionError("read at start "+p.out);
  p.set("sim0","absent");
  if(p.reads!=0||p.work.size()!=1)throw new AssertionError("read on main");
  p.set("svc0","absent"); p.set("radio0","absent"); p.run();
  p.is("mo_sim0 absent","log_read ok","log_sim_error0 cause_6_ago_0","log_card0 absent_ago_0","log_rild same");
  p.none("log_sim_error1"); p.none("log_card1"); p.none("mo_sim1");
  if(p.count("mo_sim0")!=1||p.count("log_sim_error0")!=1||p.reads!=1)throw new AssertionError("not once "+p.out);
  p.set("sim0","present"); p.is("mo_sim0 present");
 }
 static void oneSimBoot(){
  Phone p=new Phone();
  p.line(5000,2025,"E","RILD2","SIM CARD ERROR cause : 3");
  p.up("0"); p.set("sim1","absent"); p.set("svc1","absent"); p.set("radio1","absent"); p.set("rej1","absent"); p.run();
  if(!p.out.isEmpty()||p.reads!=0)throw new AssertionError("boot "+p.out);
 }
 static void denied(){
  Phone p=new Phone();
  for(String s:new String[]{"0","1"}){p.set("sim"+s,"present");p.set("svc"+s,"emergency");p.set("radio"+s,"on");p.set("rej"+s,"cause_15");}
  p.run(); p.is("mo_rej0 cause_15","mo_rej1 cause_15");
  if(p.reads>2)throw new AssertionError("reads "+p.reads);
  p.set("rej0","denied"); p.is("mo_rej0 denied"); p.set("rej0","none"); p.is("mo_rej0 none");
 }
 static void airplane(){
  Phone p=new Phone(); p.up("0","1"); p.airplane=true;
  for(String s:new String[]{"0","1"}){p.set("svc"+s,"off");p.set("radio"+s,"off");}
  p.airplane=false;
  for(String s:new String[]{"0","1"}){p.set("svc"+s,"out");p.set("radio"+s,"on");p.set("svc"+s,"in");}
  p.run(); if(!p.out.isEmpty()||p.reads!=0)throw new AssertionError("airplane "+p.out);
 }
 static void radioOff(){ // the same without airplane mode: thermal or carrier, with its reason
  Phone p=new Phone(); p.up("0");
  p.line(9000,3160,"D","SST-SEM","[0] setRadioPowerForReason - power: false, forEmergencyCall: false, forceApply: false, reason: 1, com.android.phone.PhoneUtils");
  p.line(9001,3160,"D","SST-0","setRadioPower power false forEmergencyCall false forceApply false reason 1");
  p.line(9010,3142,"D","RILJ","[UNSL]< UNSOL_RESPONSE_RADIO_STATE_CHANGED radioStateChanged: OFF [PHONE0]");
  p.set("svc0","off"); p.set("radio0","off"); p.run();
  p.is("mo_svc0 off","mo_radio0 off","log_radio_off0 reason_1_ago_0","log_radio0 off_ago_0");
 }
 static void restart(){
  Phone p=new Phone(); p.up("0");
  p.line(2000,1895,"D","RILD","ready");
  p.set("svc0","out"); p.run(); p.is("log_rild same"); p.m.woke(); p.set("svc0","in");
  p.now=100000;
  p.line(90000,1895,"E","RILD","!@Force CP Reset by CP Request");
  p.line(90001,1895,"E","RILD","ioctl(RESET) error(-1) errno = 19");
  p.line(90002,1895,"E","RILD","CP reset was already called");
  p.line(95000,2999,"I","RILD","libsec-ril starting");
  p.line(95100,3142,"D","RILJ","[UNSL]< UNSOL_MODEM_RESTART PRIVATE [PHONE0]");
  p.out.clear(); p.set("radio0","unavailable"); p.run();
  p.is("mo_radio0 unavailable","log_rild changed","log_modem cp_reset_by_modem_ago_10","log_modem cp_reset_refused_ago_9",
   "log_modem cp_reset_blocked_ago_9","log_modem modem_restart_ago_4");
  p.set("radio0","on"); p.is("mo_radio0 on");
 }
 // The modem says itself that it crashed: the reason for a lost service.
 static void crash(){
  Phone p=new Phone(); p.up("0");
  p.line(9000,1895,"E","RILD","MODEM_STATE_CRASH_EXIT PRIVATE");
  p.line(9500,1895,"E","RILD","MODEM_SILENT_RESET");
  p.set("svc0","out"); p.run();
  p.is("log_modem modem_crash_ago_1","log_modem modem_silent_reset_ago_0");
 }
 // The clock was set back: older lines then lie in the future. They must not hide the new ones.
 static void clockBack(){
  Phone p=new Phone();
  p.line(3600000,2025,"E","RILD","SIM CARD ERROR cause : 5");
  p.line(9000,2025,"E","RILD","SIM CARD ERROR cause : 6");
  String answer=Bridge.read(p.log.toString(),BOOT,0,10000);
  if(!answer.contains("last=9000\n")||!answer.contains("cause=6")||answer.contains("cause=5"))throw new AssertionError(answer);
 }
 static void flapping(){
  Phone p=new Phone(); p.up("0");
  for(int i=0;i<50;i++){p.set("radio0","unavailable");p.set("svc0","out");p.set("radio0","on");p.set("svc0","in");}
  if(p.work.size()!=1)throw new AssertionError("more than one read at a time "+p.work.size());
  p.run(); if(p.reads!=2)throw new AssertionError("reads "+p.reads);
  for(int i=0;i<50;i++){p.set("radio0","unavailable");p.set("radio0","on");p.run();}
  if(p.reads!=2)throw new AssertionError("flapping read again "+p.reads);
  p.m.woke(); p.set("radio0","unavailable"); p.run(); if(p.reads!=3)throw new AssertionError("wake "+p.reads);
  p.m.close(); p.m.woke(); p.set("radio0","on"); p.set("radio0","unavailable"); p.run();
  if(p.reads!=3)throw new AssertionError("read after stop");
 }
 static Phone mobile(){ // both SIMs registered, data connected on slot 0, mobile is the default network
  Phone p=new Phone(); p.up("0","1"); p.set("data_slot","0"); p.set("default_net","cellular"); p.set("data","connected");
  return p;
 }
 static void dataLoss(){
  Phone p=mobile(); p.set("rat0","4g"); p.set("sig0","3");
  p.now=15000; p.set("rat0","none"); p.set("data","disconnected");
  p.is("mo_sig0 level_3_ago_5_rat_4g","mo_data0 disconnected");
  p.set("data_cause","cause_33"); p.set("data_cause","cause_36"); p.is("mo_cause0 cause_33");
  if(p.count("mo_cause")!=1)throw new AssertionError("one cause per loss "+p.out);
  p.now=40000; p.set("data","connected"); p.is("mo_data0 connected");
  p.out.clear(); p.set("data_cause","cause_65540"); p.set("data","disconnected"); p.is("mo_cause0 cause_65540");
  p.set("data","connected"); p.out.clear(); p.set("data","disconnected"); p.none("mo_cause");
  Phone q=mobile(); q.set("rat1","3g"); q.set("sig1","0"); q.set("svc1","out");
  q.is("mo_sig1 level_0_ago_0_rat_3g","mo_svc1 out"); q.set("svc0","out"); q.is("mo_sig0 level_unknown_rat_unknown");
  q.set("sim1","absent"); q.set("sim1","present"); q.set("svc1","in"); q.out.clear(); q.set("svc1","out");
  q.is("mo_sig1 level_unknown_rat_unknown");
  Phone v=new Phone(); v.up("0"); v.set("vrat0","2g"); v.set("rat0","none"); v.set("svc0","off"); v.is("mo_sig0 level_unknown_rat_2g");
 }
 static void silent(Phone p,String why){
  p.set("data","disconnected"); p.none("mo_data"); p.none("mo_sig"); p.set("data","connected"); p.none("mo_data");
 }
 static void notLosses(){
  Phone p=mobile(); p.airplane=true; silent(p,"airplane");
  p=mobile(); p.dataOn=false; silent(p,"switched off by the user");
  p=mobile(); p.set("default_net","wifi"); silent(p,"Wi-Fi is the default");
  p=mobile(); p.set("default_net","other"); silent(p,"wired");
  p=mobile(); p.set("wifi_network","connected"); p.set("default_net","vpn"); silent(p,"VPN over Wi-Fi");
  p=mobile(); p.dataSub=2; silent(p,"default data moved to the other SIM");
  p=mobile(); p.set("data_slot","1"); silent(p,"data moved to the other SIM");
  p=mobile(); p.set("sim0","absent"); p.out.clear(); silent(p,"no card");
  p=new Phone(); p.set("data","disconnected"); p.set("data","unknown"); p.none("mo_data");
  p=mobile(); p.set("default_net","vpn"); p.set("data","disconnected"); p.is("mo_data0 disconnected");
  // Unknown values neither end nor start a loss.
  p=mobile(); p.set("data","unknown"); p.set("data","disconnected"); p.is("mo_data0 disconnected");
  // Wi-Fi taking over ends the loss once.
  p.set("default_net","wifi"); p.is("mo_data0 wifi"); p.out.clear(); p.set("data","connected"); p.none("mo_data");
  // A second network after a switch belongs to the new slot; its loss counts there.
  p=mobile(); p.set("data_slot","1"); p.dataSub=2; p.set("data_network","available"); p.set("data","disconnected");
  p.is("mo_data1 disconnected");
  // The slot can arrive after the first connected sample.
  p=new Phone(); p.up("0"); p.set("data","connected"); p.set("data_slot","0"); p.set("data","disconnected"); p.is("mo_data0 disconnected");
 }
 // A call takes data away by design: recorded as such, in either order of the two callbacks.
 static void callLosses(){
  Phone p=mobile(); p.set("call","active"); p.set("data","disconnected");
  p.is("mo_data0 call"); p.none("mo_data0 disconnected");
  p.set("data","connected"); p.set("call","idle"); p.is("mo_data0 connected"); p.none("mo_data0 after_call");
  // The data callback first.
  p=mobile(); p.set("data","disconnected"); p.out.clear(); p.set("call","active"); p.is("mo_data0 call");
  p.set("data","connected"); p.set("call","idle"); p.none("mo_data0 after_call");
  // Data stays away after the call: said once, also with a second call, and the return is written.
  p=mobile(); p.set("call","active"); p.set("data","disconnected"); p.out.clear();
  p.set("call","idle"); p.is("mo_data0 after_call");
  p.out.clear(); p.set("call","active"); p.set("call","idle"); p.none("mo_data");
  p.set("data","connected"); p.is("mo_data0 connected");
  // The next loss is an ordinary one, and an unknown call state is no call.
  p.out.clear(); p.set("call","unknown"); p.set("data","disconnected"); p.is("mo_data0 disconnected"); p.none("mo_data0 call");
 }
 static int bytes(Phone p){
  int n=0; for(String s:p.out){String[] f=s.split(" ",2); n+=("123456789\t"+f[0]+"\t"+f[1]+"\tunknown\n").length();} return n;
 }
 static void storm(){
  Phone p=mobile();
  for(int i=0;i<100;i++){p.set("svc0","out");p.set("svc0","in");p.set("data","disconnected");p.set("data","connected");}
  if(p.count("mo_svc0 out")!=4||p.count("mo_data0 disconnected")!=4||p.count("mo_sig0")!=8)throw new AssertionError("budget "+p.out);
  p.none("mo_more"); p.out.clear(); p.m.dark();
  p.is("mo_more_svc0 count_96","mo_more_data0 count_96");
  p.out.clear(); p.m.woke(); p.none("mo_more");
  // Still open when the screen changes: said so, and its return is then written.
  p.set("data","disconnected"); p.none("mo_data"); p.now=40000; p.m.woke(); p.is("mo_more_data0 count_1_ago_30");
  p.out.clear(); p.set("data","connected"); p.is("mo_data0 connected");
  // Returned before the screen changes: counted only.
  p.out.clear(); p.set("data","disconnected"); p.set("data","connected"); p.none("mo_data"); p.m.dark(); p.is("mo_more_data0 count_1");
  // The next hour writes again, after the counts of the last one.
  p.out.clear(); p.set("svc0","out"); p.set("svc0","in"); p.now=3_700_000; p.set("svc0","out");
  p.is("mo_more_svc0 count_1","mo_svc0 out");
  if(p.out.indexOf("mo_more_svc0 count_1")>p.out.indexOf("mo_svc0 out"))throw new AssertionError("order "+p.out);
  // Flapping inside one loss writes two more changes at most.
  p=mobile(); p.set("svc0","out");
  for(int i=0;i<100;i++){p.set("svc0","emergency");p.set("svc0","out");}
  if(p.count("mo_svc0")!=3)throw new AssertionError("changes "+p.out);
  p.set("svc0","in"); p.is("mo_svc0 in");
  // Everything flapping for an hour without a screen change.
  p=mobile(); p.hourOfFlapping();
  if(bytes(p)>6000)throw new AssertionError("an hour wrote "+bytes(p)+" bytes");
  int before=p.out.size(); p.m.dark(); if(p.out.size()-before>9)throw new AssertionError("counts "+p.out);
  System.err.println("worst hour: "+bytes(p)+" bytes");
 }
 static void unknownNumberAndRefusal(){
  Phone p=new Phone(); p.up("0","1");
  p.line(9500,2025,"E","RILD2","SIM CARD ERROR cause : 77");
  p.set("sim1","absent"); p.run(); p.is("log_sim_error1 cause_77_ago_0");
  p.dead=true; p.set("sim0","absent"); p.run(); p.is("log_read unavailable");
  noPrivate(p.out.toString());
 }
 static void privacy(){
  Phone p=new Phone(); p.up("0");
  p.line(9000,3148,"D","SEM_RILJ",card("ERROR","0"));
  p.line(9001,3148,"D","RILJ","[0001]< OPERATOR {InventedTel PRIVATE, 001010000000001} [PHONE0]");
  p.line(9002,3148,"D","RILJ","[0002]> DIAL +10000000001 [PHONE0]");
  p.line(9003,3148,"D","RILJ","[UNSL]< UNSOL_CELL_INFO_LIST CellIdentityLte{ mCi=268435455 InventedTel} [PHONE0]");
  p.line(9004,2025,"E","RILD","SIM CARD ERROR cause : 6 imsi=001010000000001");
  p.line(9005,3160,"D","SST-0","setRadioPower power false InventedTel +10000000001 reason 3");
  p.line(9006,2025,"E","RILD","CP reset was already called for 001010000000001");
  p.line(9007,3148,"D","RILJ","[UNSL]< UNSOL_MODEM_RESTART InventedTel 8900000000000000017 [PHONE0]");
  p.set("sim0","absent"); p.run(); noPrivate(p.out.toString());
  String answer=Bridge.read(p.log.toString(),BOOT,0); noPrivate(answer);
  noPrivate(Bridge.export(p.log.toString(),BOOT));
  p.is("log_card0 error_ago_1","log_sim_error0 cause_6_ago_0","log_radio_off0 reason_3_ago_0");
  // Already reported lines are not reported again by the next read.
  p.set("sim0","present"); p.m.woke(); p.out.clear(); p.set("sim0","absent"); p.run();
  p.none("log_sim_error0"); p.none("log_card0");
 }
 static void caller() throws Exception{
  android.content.ContentProvider.context=new android.content.Context();
  K4RadioProvider provider=new K4RadioProvider();
  Bridge.busy(true);
  for(int uid:new int[]{0,1000,2000,10078,1010077}){
   android.os.Binder.uid=uid;
   for(String method:new String[]{"radio","wake_on","wake_off","other"}){
    try{provider.call(method,null,null);throw new AssertionError("accepted "+uid);}catch(SecurityException refused){}
   }
  }
  android.os.Binder.uid=10077;
  if(provider.call("other",null,null)!=null)throw new AssertionError("unknown method");
  // The counters are read also while a radio read runs; another caller never reached them.
  if(!K4Wake.calls.isEmpty())throw new AssertionError(K4Wake.calls);
  provider.call("wake_off",null,null); provider.call("wake_on",null,null);
  if(!K4Wake.calls.equals("off on "))throw new AssertionError(K4Wake.calls);
  if(!provider.call("radio",null,null).getString("radio").equals("status=busy\n"))throw new AssertionError("second read started");
  Bridge.busy(false);
  // No /system/bin/logcat on the host: the failure is reported, and the reader is free again.
  for(int i=0;i<2;i++)if(!provider.call("radio",null,null).getString("radio").equals("status=unavailable\n"))throw new AssertionError("unavailable");
 }
 // The caller check alone decides: nothing is read for anyone else. Each user's Settings has its own
 // provider instance and compares with that user's SystemUI (0, a second user 10, Secure Folder 150).
 static void callers() throws Exception{
  android.content.ContentProvider.context=new android.content.Context();
  K4RadioProvider provider=new K4RadioProvider();
  Bridge.busy(false);
  for(int user:new int[]{0,10,150}){
   android.content.pm.PackageManager.user=user;
   int base=user*100000, other=(user==0?10:0)*100000;
   for(int uid:new int[]{0,1000,2000,base+1000,base+2000,base+10078,other+10077}){
    android.os.Binder.uid=uid;
    int before=android.os.SystemClock.reads;
    try{provider.call("radio",null,null);throw new AssertionError("user "+user+" accepted "+uid);}catch(SecurityException refused){}
    if(android.os.SystemClock.reads!=before)throw new AssertionError("read before refusing "+uid);
   }
   android.os.Binder.uid=base+10077;
   int before=android.os.SystemClock.reads;
   if(provider.call("radio",null,null)==null||android.os.SystemClock.reads==before)throw new AssertionError("own SystemUI "+user);
  }
  android.content.pm.PackageManager.user=0; android.content.pm.PackageManager.gone=true; android.os.Binder.uid=10077;
  try{provider.call("radio",null,null);throw new AssertionError("no SystemUI package");}catch(SecurityException refused){}
  android.content.pm.PackageManager.gone=false;
 }
 // A logcat that never ends, without and with output first: a bounded, whole refusal, and free again.
 static void stuck() throws Exception{
  android.os.Binder.uid=10077;
  K4RadioProvider provider=new K4RadioProvider();
  for(String script:new String[]{"exec sleep 30","echo '      1800000001.000  1  8 E RILD    : SIM CARD ERROR cause : 6'; exec sleep 30"}){
   Bridge.command(300,"/bin/sh","-c",script);
   for(int i=0;i<2;i++){
    long start=System.nanoTime();
    String answer=provider.call("radio",null,null).getString("radio");
    if(System.nanoTime()-start>5_000_000_000L)throw new AssertionError("no time bound");
    if(!answer.equals("status=unavailable\n"))throw new AssertionError("cut read reported "+answer);
   }
  }
  // With a whole line behind it the read is reported as cut, and "last" does not pass it.
  Bridge.command(300,"/bin/sh","-c","echo '      1800000001.000  1  8 E RILD    : x'; echo '      1800000002.000  1  8 E RILD    : y'; exec sleep 30");
  String cut=provider.call("radio",null,null).getString("radio");
  if(!cut.startsWith("status=cut\nlast=0\n"))throw new AssertionError("cut "+cut);
 }
 // SystemUI: a refusal, a missing provider and an empty or no answer cost one line, never the recorder.
 static void survives(){
  for(RuntimeException failure:new RuntimeException[]{new SecurityException(),new IllegalArgumentException("Unknown authority"),null}){
   Phone p=new Phone(){public String read(long since){if(failure!=null)throw failure;return null;}};
   p.up("0"); p.set("sim0","absent"); p.run(); p.is("mo_sim0 absent","log_read unavailable");
   p.set("sim0","present"); p.is("mo_sim0 present");
  }
  Phone hung=new Phone(); hung.up("0"); hung.set("sim0","absent");  // the worker never returns
  hung.set("svc0","out"); hung.set("radio0","off");
  hung.is("mo_sim0 absent","mo_svc0 out","mo_radio0 off");
  if(hung.work.size()!=1||hung.reads!=0)throw new AssertionError("waits on a silent provider");
 }
 // A SIM switched off and on in Settings: absent, then a new registration. Not a loss.
 static void switchedOff(){
  Phone p=new Phone(); p.up("0");
  p.set("svc0","absent"); p.set("radio0","absent");
  p.set("radio0","unavailable"); p.set("svc0","out"); p.set("radio0","on"); p.set("svc0","in"); p.run();
  if(!p.out.isEmpty()||p.reads!=0)throw new AssertionError("switched off and on "+p.out);
  // A loss that was open before the switch still gets its return.
  p.set("svc0","out"); p.set("svc0","absent"); p.set("svc0","out"); p.set("svc0","in"); p.run();
  p.is("mo_svc0 out","mo_svc0 in");
 }
 // A flapping network: each key writes a few losses an hour, the rest are counted.
 static void radioStorm(){
  Phone p=new Phone(); p.up("0","1");
  for(int i=0;i<600;i++){
   p.now=10000+i*5000L;
   for(String s:new String[]{"0","1"}){
    p.set("svc"+s,"out"); p.set("svc"+s,"emergency"); p.set("svc"+s,"off"); p.set("svc"+s,"in");
    p.set("radio"+s,"off"); p.set("radio"+s,"unavailable"); p.set("radio"+s,"off"); p.set("radio"+s,"on");
    p.set("rej"+s,"cause_999999"); p.set("rej"+s,"denied"); p.set("rej"+s,"cause_15"); p.set("rej"+s,"none");
    p.set("sim"+s,"absent"); p.set("sim"+s,"present");
   }
  }
  long bytes=0; for(String r:p.out)bytes+=r.length()+9;
  // Four losses of a key, each at most with two changes and a return.
  if(p.count("mo_svc0 ")!=16||p.count("mo_sim1 ")!=8)throw new AssertionError("budget "+p.count("mo_svc0 ")+" "+p.count("mo_sim1 "));
  if(bytes>4000)throw new AssertionError("an hour wrote "+bytes+" bytes");
  p.m.dark(); p.is("mo_more_svc0 count_596","mo_more_sim1 count_596","mo_more_radio0 count_596","mo_more_rej1 count_596");
  int before=p.out.size(); p.m.dark(); p.m.woke(); if(p.out.size()!=before)throw new AssertionError("counted twice "+p.out);
  // A counted loss that is still open says since when, and its return is written.
  p.out.clear(); p.set("svc0","out"); p.now+=7000; p.m.dark(); p.set("svc0","in");
  p.is("mo_more_svc0 count_1_ago_7","mo_svc0 in");
  // The next hour writes again.
  p.now=3_600_000*2L; p.out.clear(); p.set("svc0","out"); p.is("mo_svc0 out");
 }
 // Reads: a budget per elapsed hour. A loss over it is still recorded, without a read.
 static void readBudget(){
  Phone p=new Phone(); p.up("0","1");
  for(int i=0;i<4;i++)for(String key:new String[]{"radio0","radio1","svc0","svc1"}){
   p.m.woke(); p.set(key,key.startsWith("svc")?"out":"unavailable"); p.run(); p.set(key,key.startsWith("svc")?"in":"on");
  }
  if(p.reads!=6)throw new AssertionError("reads in an hour "+p.reads);
  if(p.count("mo_svc1 out")!=4||p.count("log_read skipped")!=1)throw new AssertionError("over budget "+p.out);
  p.now=3_600_000; p.m.woke(); p.set("radio0","unavailable"); p.run(); if(p.reads!=7)throw new AssertionError("next hour "+p.reads);
  // The hour is the loss's, also when its read runs later.
  Phone q=new Phone(); q.up("0","1"); q.now=3_599_000;
  q.set("radio0","unavailable"); q.set("radio1","unavailable"); q.now=3_600_000; q.run();
  for(int i=0;i<10;i++){q.m.woke(); q.set("radio0","on"); q.set("radio0","unavailable"); q.run();}
  if(q.reads!=2+6)throw new AssertionError("late read charged late "+q.reads);
 }
 // Each read asks for what is newer than the last one read, also after a cut one.
 static void since(){
  final List<Long> asked=new ArrayList<>(); final ArrayDeque<String> answers=new ArrayDeque<>(List.of(
    "status=cut\nlast=7000\n10000\tradio_held slot=0 reason=13\n","status=ok\nlast=9000\n","status=ok\nlast=9000\n"));
  Phone p=new Phone(){public String read(long since){asked.add(since);return answers.poll();}};
  p.up("0"); for(int i=0;i<3;i++){p.m.woke();p.set("radio0","unavailable");p.run();p.set("radio0","on");}
  if(!asked.equals(List.of(0L,7000L,9000L)))throw new AssertionError("asked since "+asked);
  p.is("log_read cut","log_held0 reason_13_ago_0","log_read ok");
 }
 static void cutRead() throws Exception{
  String line="      %d.000  1  8 E RILD    : SIM CARD ERROR cause : %d\n";
  String log=String.format(line,1800000005,6)+String.format(line,1800000007,7)+"      1800000009.000  1  8 E RILD    : SIM CARD ERROR cause : 8";
  String answer=Bridge.cut(log,1800000000000L,0,60000);
  // The half line is not used, and "last" stays before it: the next read gets it.
  if(!answer.startsWith("status=cut\nlast=6999\n")||!answer.contains("cause=7")||answer.contains("cause=8"))throw new AssertionError(answer);
  // Above 16M characters the newest lines are still there.
  StringBuilder big=new StringBuilder();
  String filler="      1800000001.000  1  8 D Tag     : "+"x".repeat(10000)+"\n";
  while(big.length()<=17<<20)big.append(filler);
  big.append(String.format(line,1800000009,6));
  answer=Bridge.read(big.toString(),1800000000000L,0,60000);
  if(!answer.startsWith("status=ok\nlast=9000\n")||!answer.contains("cause=6"))throw new AssertionError("newest lost: "+answer);
  // After an earlier read, no new line is an answer; a message from logcat is not.
  if(!Bridge.read("--------- beginning of radio\n",0,5000,60000).startsWith("status=ok\nlast=5000\n"))throw new AssertionError("nothing new");
  for(String bad:new String[]{Bridge.read("",0,0,60000),Bridge.read("logcat: denied\n",0,5000,60000)})
   if(!bad.equals("status=unavailable\n"))throw new AssertionError(bad);
 }
 // logcat is asked for the new lines only: -T seconds.millis of the wall clock.
 static void newLinesOnly() throws Exception{
  java.io.File args=java.io.File.createTempFile("k4args",null); args.deleteOnExit();
  Bridge.command(5000,"/bin/sh","-c","echo \"$*\" > '"+args+"'","logcat");
  Bridge.moment(0);
  if(!java.nio.file.Files.readString(args.toPath()).equals("\n"))throw new AssertionError("first read is whole");
  long before=System.currentTimeMillis(); String answer=Bridge.moment(5000);
  String got=java.nio.file.Files.readString(args.toPath()).trim();
  if(!got.matches("-T [0-9]{10}\\.[0-9]{3}"))throw new AssertionError("asked "+got);
  // SystemClock is 0 here, so the boot is now: since 5000 less a second of margin.
  long ahead=Long.parseLong(got.substring(3).replace(".",""))-before;
  if(ahead<4000||ahead>9000)throw new AssertionError("time "+ahead);
  if(!answer.startsWith("status=ok\n"))throw new AssertionError(answer);
  Bridge.command(5000,"/bin/sh","-c","exit 1","logcat");
  if(!Bridge.moment(5000).equals("status=unavailable\n"))throw new AssertionError("failed logcat");
 }
 public static void main(String[] args) throws Exception{
  callers(); stuck(); survives();
  phoneProcess(); loss(); oneSimBoot(); denied(); airplane(); radioOff(); restart(); crash(); clockBack(); flapping(); switchedOff(); dataLoss(); notLosses(); callLosses(); radioStorm(); storm(); readBudget(); since(); cutRead(); newLinesOnly(); unknownNumberAndRefusal(); privacy(); caller();
  for(String record:all)System.out.println(record);
 }
}'''


def pattern(name):
    """A word list both filters use, rebuilt from K4Words' Java string literals."""
    source = (SRC/'shared/com/android/systemui/k4/K4Words.java').read_text()
    body = source.split(f'String {name} = ', 1)[1].split(';', 1)[0]
    return re.compile(''.join(re.findall(r'"((?:[^"\\]|\\.)*)"', body)).replace('\\\\', '\\'))


with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    files = list(SOURCES)
    stubs = dict(STUBS)
    for name, source in stubs.items():
        path = root.joinpath(*name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {name.rpartition(".")[0]};\n{source}')
        files.append(path)
    for name, source in (('Bridge', BRIDGE), ('MomentHarness', HARNESS)):
        (root/f'{name}.java').write_text(source)
        files.append(root/f'{name}.java')
    limits.run(['javac', '--release', '11', '-nowarn', '-d', root, *files], check=True)
    done = limits.run(['java', '-cp', root, 'com.android.systemui.k4.MomentHarness'], capture_output=True, text=True)
    assert done.returncode == 0, done.stderr
    records = done.stdout.splitlines()
# The export drops a whole timeline with one key or value it does not know.
key, value = pattern('KEY'), pattern('VALUE')
assert records
# And a restart or the previous boot keeps only lines K4Persist accepts.
stored = (SRC/'ui/K4Persist.java').read_text().split('Pattern LINE = Pattern.compile("', 1)[1].split('")', 1)[0]
stored = re.compile(stored.replace('\\t', '\t'))
longest = ['log_modem cp_reset_by_network_ago_9999999', 'log_radio_off1 reason_999999_ago_9999999']
for record in records+longest:
    name, result = record.split(' ')
    assert key.fullmatch(name) and value.fullmatch(result), record
    assert stored.fullmatch(f'1234567\t{name}\t{result}\tunknown'), record
print(done.stderr.strip())
print('moments: data loss, signal at a loss, bounded storm, SIM loss, empty slot, denial, airplane, radio off, restart, flapping, unknown number, private data, caller')
