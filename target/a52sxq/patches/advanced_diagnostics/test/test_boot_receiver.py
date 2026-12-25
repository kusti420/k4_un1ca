"""Host behavior of the unmodified Settings receiver, with in-memory framework fakes."""
import limits
from pathlib import Path
import tempfile
import subprocess

PKG = "com.samsung.android.settings.extended.ui"
BASE = Path(__file__).resolve().parent
SRC = BASE if (BASE / "K4Boot.java").exists() else BASE.parent / "src/settings"
STUBS = {
    "android.content.BroadcastReceiver": """
public abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }""",
    "android.content.Context": """
import android.app.*;
public class Context {
 public java.util.Locale locale=java.util.Locale.ENGLISH;
 public Context getResources(){return this;}
 public Context getConfiguration(){return this;}
 public java.util.List<java.util.Locale> getLocales(){return java.util.Collections.singletonList(locale);}
 public static final int MODE_PRIVATE=0;
 public android.content.pm.PackageManager manager = new android.content.pm.PackageManager();
 public SharedPreferences prefs=new SharedPreferences();
 public NotificationManager notices=new NotificationManager();
 public android.os.DropBoxManager drop=new android.os.DropBoxManager();
 public SharedPreferences getSharedPreferences(String name, int mode){return prefs;}
 public android.content.pm.PackageManager getPackageManager(){return manager;}
 public Object getContentResolver(){return this;}
 public <T> T getSystemService(Class<T> type){return type.cast(type.isInstance(notices) ? notices : drop);}
}""",
    "android.content.ComponentName": """
public class ComponentName {public ComponentName(Context c,Class<?> k){if(!k.getSimpleName().equals("K4Boot"))throw new AssertionError();}}""",
    "android.content.pm.PackageManager": """
public class PackageManager {
 public static final int COMPONENT_ENABLED_STATE_DEFAULT=0,COMPONENT_ENABLED_STATE_ENABLED=1,COMPONENT_ENABLED_STATE_DISABLED=2,DONT_KILL_APP=1;
 public int state;
 public int getComponentEnabledSetting(Object name){return state;}
 public void setComponentEnabledSetting(Object name,int s,int flags){
  if(flags!=DONT_KILL_APP) throw new AssertionError();
  state=s;
 }
}""",
    "android.content.SharedPreferences": """
public class SharedPreferences {
 public java.util.Map<String,Object> map=new java.util.HashMap<>();
 public int getInt(String k,int d){return (Integer)map.getOrDefault(k,d);}
 public String getString(String k,String d){return (String)map.getOrDefault(k,d);}
 public Editor edit(){return new Editor();}
 public class Editor {
  public Editor putInt(String k,int v){map.put(k,v);return this;}
  public Editor putString(String k,String v){map.put(k,v);return this;}
  public Editor clear(){map.clear();return this;}
  public void apply(){}
  public boolean commit(){return true;}
 }
}""",
    "android.content.Intent": """
public class Intent {
 public static final String ACTION_BOOT_COMPLETED="boot";
 public String target,action;
 public Intent(){}
 public Intent(String a){action=a;}
 public String getAction(){return action;}
 public Intent setClassName(Context c,String name){target=name;return this;}
}""",
    "android.os.Process": "public class Process {public static int uid=1000; public static int myUid(){return uid;}}",
    "android.os.SystemClock": "public class SystemClock {public static long elapsedRealtime(){return 100000L;}}",
    "android.os.SemSystemProperties": """
public class SemSystemProperties {
 public static String reason;
 public static String get(String k){return k.equals("ro.build.version.rom_release")?"9.3.225":reason;}
}""",
    "android.provider.Settings": """
public class Settings {public static class Global {
 public static final String BOOT_COUNT="boot_count"; public static int boot=1;
 public static int getInt(Object c,String k,int d){return boot;}
}}""",
    "android.util.Log": "public class Log {public static int w(String t,String m){return 0;}}",
    "android.os.DropBoxManager": """
public class DropBoxManager {
 public int reads;
 public boolean denied;
 // What system_server writes on one boot: SYSTEM_BOOT, then the previous console under a suffixed tag.
 public final long now=System.currentTimeMillis();
 public final java.util.List<Object[]> rows=new java.util.ArrayList<>(java.util.Arrays.asList(
   new Object[]{"SYSTEM_BOOT",now-50000,"Build: x\\n"},
   new Object[]{"SYSTEM_LAST_KMSG_20261221_100048_NA",now-49988,"Kernel panic - not syncing: private@example.org"}));
 public Entry getNextEntry(String tag,long t){
  if(denied){reads++;throw new SecurityException();}
  for(Object[] r:rows) if((tag==null||tag.equals(r[0])) && (Long)r[1]>t){
   if(((String)r[0]).startsWith("SYSTEM_LAST_KMSG"))reads++;
   return new Entry((String)r[0],(Long)r[1],(String)r[2]);
  }
  return null;
 }
 public static class Entry implements AutoCloseable {
  private final String tag,text; private final long time;
  Entry(String tag,long time,String text){this.tag=tag;this.time=time;this.text=text;}
  public String getTag(){return tag;}
  public long getTimeMillis(){return time;}
  public java.io.InputStream getInputStream(){
   return new java.io.ByteArrayInputStream(text.getBytes());
  }
  public void close(){}
 }
}""",
    "android.R": "public class R {public static class drawable{public static final int stat_notify_error=1;}}",
    "android.app.PendingIntent": """
public class PendingIntent {
 public static final int FLAG_IMMUTABLE=1;
 public static PendingIntent getActivity(Object c,int id,android.content.Intent i,int flags){
  if (flags!=FLAG_IMMUTABLE || !i.target.equals("com.samsung.android.settings.extended.ui.K4DiagnosticsActivity")
      || i.action!=null) throw new AssertionError("only open diagnostics");
  return new PendingIntent();
 }
}""",
    "android.app.Notification": """
public class Notification {
 public static final int VISIBILITY_SECRET=-1;
 public String title,text;
 public static class Builder {
  private final Notification n=new Notification();
  public Builder(Object c,String id){}
  public Builder setSmallIcon(int i){return this;}
  public Builder setContentTitle(String s){n.title=s;return this;}
  public Builder setContentText(String s){n.text=s;return this;}
  public Builder setContentIntent(PendingIntent p){return this;}
  public Builder setAutoCancel(boolean b){return this;}
  public Builder setOnlyAlertOnce(boolean b){return this;}
  public Builder setVisibility(int i){if(i!=-1)throw new AssertionError();return this;}
  public Notification build(){return n;}
 }
}""",
    "android.app.NotificationChannel": """
public class NotificationChannel {
 public boolean vibration=true,sound=true;
 public String name;
 public NotificationChannel(String id,String label,int importance){name=label;if(importance!=2)throw new AssertionError();}
 public void setSound(Object s,Object attr){sound=s!=null;}
 public void enableVibration(boolean v){vibration=v;}
 public void setShowBadge(boolean b){}
 public int getImportance(){return 2;}
}""",
    "android.app.NotificationManager": """
public class NotificationManager {
 public static final int IMPORTANCE_NONE=0,IMPORTANCE_LOW=2;
 public boolean allowed=true;
 public int posts,cancels;
 public Notification last;
 public NotificationChannel current;
 public boolean areNotificationsEnabled(){return allowed;}
 public void createNotificationChannel(NotificationChannel c){current=c;}
 public NotificationChannel getNotificationChannel(String id){return current;}
 public void notify(String tag,int id,Notification n){
  if(current.vibration || current.sound || !allowed)throw new AssertionError();
  last=n; posts++;
 }
 public void cancel(String tag,int id){cancels++;}
}""",
    PKG+".K4DeviceFacts": r"""
final class K4DeviceFacts {
 static int calls;
 static boolean denied;
 static String next="device.board=r01\ndevice.kernel=6.12+\n";
 static String summary(android.content.Context c){
  calls++;
  if(denied)throw new SecurityException();
  return next;
 }
 static boolean valid(String text){
  return text.matches("device[.]board=r[0-9]{2}\\ndevice[.]kernel=6[.]12[+]\\n(device[.]param_byte0=unknown\\n)?");
 }
}""",
    PKG+".ReceiverTest": """
import android.content.*;
import android.os.SemSystemProperties;
import android.provider.Settings.Global;
public class ReceiverTest {
 static void snapshots(K4Boot r,Intent i){
  Context h=new Context();
  int first=Global.boot;
  String original=K4DeviceFacts.next;
  String injected="device.board=R5CR0000000\\ndevice.imei=123456789012345\\ndevice.phone=+15555550199\\n";
  K4Boot.enable(h,true);
  assert K4Boot.summary(h).contains("boot_device_capture=not_captured\\n");
  r.onReceive(h,i);
  K4DeviceFacts.next=original.replace("r01","r04");
  r.onReceive(h,i);
  String s=K4Boot.summary(h);
  assert K4DeviceFacts.calls==1 && s.contains("boot_device_board=r01\\n") && !s.contains("r04") : s;
  assert s.contains("boot_device_capture=current\\n") && s.contains("boot_device_kernel=6.12+\\n");
  assert s.contains("previous_boot_device_capture=not_captured\\n");
  Global.boot++;
  r.onReceive(h,i);
  s=K4Boot.summary(h);
  assert s.contains("\\nboot_device_board=r04\\n") && s.contains("previous_boot_device_board=r01\\n") : s;
  K4Boot.enable(h,false);
  Global.boot++;
  r.onReceive(h,i);
  s=K4Boot.summary(h);
  assert K4DeviceFacts.calls==2 && s.contains("boot_device_capture=last_recorded\\n");
  assert s.contains("boot_device_board=r04\\n") && s.contains("previous_boot_device_board=r01\\n");
  h.prefs.edit().putString("device_0",original+"device.param_byte0=unknown\\n").apply(); // an older build's boot
  s=K4Boot.summary(h);
  assert s.contains("\\nboot_device_board=r01\\n") && !s.contains("param_byte0") : s;
  h.prefs.edit().putString("device_0",injected).putString("device_1",injected).apply();
  s=K4Boot.summary(h);
  assert !s.contains("R5CR") && !s.contains("123456789012345") && !s.contains("+15555550199");
  assert s.contains("\\nboot_device_capture=unknown\\n") && s.contains("previous_boot_device_capture=unknown\\n");
  K4Boot.enable(h,true);
  K4DeviceFacts.next=injected;
  r.onReceive(h,i);
  assert !h.prefs.map.containsValue(injected);
  Global.boot++;
  K4DeviceFacts.denied=true;
  r.onReceive(h,i);
  K4DeviceFacts.denied=false;
  s=K4Boot.summary(h);
  assert s.contains("boot_reason=rescueparty") && s.contains("\\nboot_device_capture=unknown\\n");
  for(int n=10;n<=22;n++){
   Global.boot++;
   K4DeviceFacts.next=original.replace("r01","r"+n);
   r.onReceive(h,i);
  }
  assert h.prefs.getString("device_11","").contains("r11");
  assert !h.prefs.map.toString().contains("r10") && !h.prefs.map.containsKey("device_12");
  K4Boot.clear(h);
  assert h.prefs.map.isEmpty() && !K4Boot.summary(h).contains("boot_device_board=");
  K4DeviceFacts.next=original;
  Global.boot=first;
 }
 public static void main(String[] args) {
  Context c=new Context();
  Intent i=new Intent(Intent.ACTION_BOOT_COMPLETED);
  K4Boot r=new K4Boot();
  SemSystemProperties.reason="reboot,rescueparty_warm_reboot";
  r.onReceive(c,i);
  assert c.prefs.map.isEmpty() && c.notices.posts==0;
  K4Boot.enable(c,true);
  r.onReceive(c,new Intent("wrong"));
  assert c.prefs.map.isEmpty();
  assert K4Boot.summary(c).contains("last_log=not_captured");
  android.os.Process.uid=101000;
  r.onReceive(c,i);
  assert c.prefs.map.isEmpty();
  android.os.Process.uid=1000;
  assert K4DeviceFacts.calls==0;
  snapshots(r,i);
  for(String[] row:new String[][]{
   {"en-US","Unexpected restarts","Unexpected restart","Save a diagnostic report?"},
   {"ar-EG","عمليات إعادة التشغيل غير المتوقعة","إعادة تشغيل غير متوقعة","هل تريد حفظ تقرير تشخيصي؟"},
   {"de-DE","Unerwartete Neustarts","Unerwarteter Neustart","Diagnosebericht speichern?"},
   {"es-MX","Reinicios inesperados","Reinicio inesperado","¿Guardar un informe de diagnóstico?"},
   {"ja-JP","予期しない再起動","予期しない再起動","診断レポートを保存しますか？"},
   {"ru-RU","Неожиданные перезагрузки","Неожиданная перезагрузка","Сохранить диагностический отчёт?"},
   {"tr-TR","Beklenmeyen yeniden başlatmalar","Beklenmeyen yeniden başlatma","Tanılama raporu kaydedilsin mi?"},
   {"fr-FR","Redémarrages inattendus","Redémarrage inattendu","Enregistrer un rapport de diagnostic ?"},
   {"it-IT","Unexpected restarts","Unexpected restart","Save a diagnostic report?"},
  }){
   Context local=new Context();
   local.locale=java.util.Locale.forLanguageTag(row[0]);
   K4Boot.enable(local,true);
   r.onReceive(local,i);
   r.onReceive(local,i);
   assert local.notices.posts==1 && local.drop.reads==1;
   assert row[1].equals(local.notices.current.name) : row[0];
   assert row[2].equals(local.notices.last.title) : row[0];
   assert row[3].equals(local.notices.last.text) : row[0];
  }
  r.onReceive(c,i);
  r.onReceive(c,i);
  assert c.notices.posts==1 && c.drop.reads==2;
  String s=K4Boot.summary(c);
  assert s.contains("boot_notice=posted") && s.contains("boot_reason=rescueparty");
  assert s.contains("last_log=kernel_panic") && !s.contains("example.org");
  assert s.contains("last_log_source=system_last_kmsg");
  assert s.contains(":9.3.225") && c.drop.reads==3;
  Global.boot++;
  SemSystemProperties.reason="reboot,userrequested";
  r.onReceive(c,i);
  assert c.notices.posts==1 && c.drop.reads==4;
  assert K4Boot.summary(c).matches("(?s).*:user,[0-9]+:rescueparty.*");
  Global.boot++;
  c.notices.allowed=false;
  c.drop.denied=true;
  SemSystemProperties.reason="reboot,rescuehardy_by_coldchecker_r2";
  r.onReceive(c,i);
  s=K4Boot.summary(c);
  assert s.contains("boot_notice=blocked") && s.contains("last_log=unavailable");
  int reads=c.drop.reads;
  K4Boot.enable(c,false);
  assert K4Boot.summary(c).contains("last_log=unavailable");
  reads++;
  assert c.drop.reads == reads;
  Global.boot++;
  r.onReceive(c,i);
  assert c.notices.cancels==1 && !c.prefs.map.isEmpty();
  assert K4Boot.summary(c).contains("last_log=off") && c.drop.reads==reads;
  try {
   java.io.File log=java.io.File.createTempFile("k4console",".txt");
   log.deleteOnExit();
   java.nio.file.Files.write(log.toPath(),("[ 1.0] icnss2: Received shutdown indication\\n[ 2.0] WLAN Driver forced stop MyHomeSSID 02:00:00:aa:bb:cc\\n"
     +"wmitlv_check_tlv_params:393\\nwmitlv_check_tlv_params:393\\n[ 3.0] remoteproc remoteproc2: crash detected in 8a00000.remoteproc-wpss: type fatal error\\n").getBytes());
   K4Boot.consoles=new String[]{log.getPath()+".missing",log.getPath()};
   Global.boot++;
   K4Boot.enable(c,true);
   r.onReceive(c,i);
   s=K4Boot.summary(c);
   assert s.contains("previous_boot_wlan=wlan_forced_stop:1,wmi_tlv_error:2,icnss_shutdown:1,wpss_crash:1,remoteproc_crash:1\\n") : s;
   assert !s.contains("SSID") && !s.contains("aa:bb") && s.contains("previous_boot_reset_raw=");
   java.nio.file.Files.write(log.toPath(),"[ 1.0] wlan: connected to network, wpss recovery enabled\\n".getBytes());
   Global.boot++;
   r.onReceive(c,i);
   assert K4Boot.summary(c).contains("previous_boot_wlan=no_signature\\n");
  } catch (java.io.IOException e) { throw new AssertionError(e); }
  K4Boot.enable(c,true);
  K4Boot.clear(c);
  r.onReceive(c,i);
  assert c.prefs.map.isEmpty() && !K4Boot.enabled(c) && c.notices.cancels==2;
  System.out.println("Receiver opt-in, owner, duplicate delivery, history, quiet notification, denial, clear passed");
 }
}""",
}

def main():
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        sources = []
        for cls, body in STUBS.items():
            src = root.joinpath(*cls.split(".")).with_suffix(".java")
            src.parent.mkdir(parents=True, exist_ok=True)
            src.write_text("package " + cls.rsplit(".", 1)[0] + ";\n" + body)
            sources.append(src)
        for name in ("K4Boot.java", "K4BootEvidence.java"):
            sources.append(SRC / name)
        limits.run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "11",
                        "-d", root, *sources], check=True)
        limits.run(["java", "-ea", "-XX:ActiveProcessorCount=1", "-cp", root,
                        PKG + ".ReceiverTest"], check=True)

if __name__ == "__main__":
    main()
