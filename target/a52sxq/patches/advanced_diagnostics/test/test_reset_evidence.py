#!/usr/bin/env python3
"""The report after a reset must carry its cause: reset record, previous kernel console, last_kmsg.

Runs the real K4Boot with the receiver test's Android stubs, the shipped SELinux rule modelled as
"the console files cannot be opened", and a DropBox as system_server fills it."""
import limits
import re, subprocess, tempfile
from pathlib import Path
from test_boot_receiver import PKG, SRC, STUBS

LINE = re.search(r'return line\.matches\("(.*)"\);\n    \}', (SRC / "K4Report.java").read_text()).group(1)

stubs = dict(STUBS)
del stubs[PKG + ".ReceiverTest"]
stubs["android.os.SemSystemProperties"] = """
public class SemSystemProperties {
 public static String cause="n=739 c=aop_arc_timeout up=5";
 public static String get(String k){
  return k.equals("sys.k4.reset_entry_0")?cause:k.equals("sys.k4.reset_verdict")?"reset_proven kernel_panic":"reboot";}
}"""
stubs[PKG + ".EvidenceTest"] = r'''
import android.content.*;
import android.os.*;
public class EvidenceTest {
 static int failed;
 static void check(String name,boolean ok){System.out.println((ok?"ok   ":"FAIL ")+name); if(!ok)failed++;}
 static final long NOW=System.currentTimeMillis();
 static final String KMSG="SYSTEM_LAST_KMSG_20261221_100048_NA";
 static Object[] row(String tag,long ago,String text){return new Object[]{tag,NOW-ago,text};}
 static Context phone(Object[]... rows){
  Context c=new Context(); c.drop.rows.clear(); c.drop.rows.addAll(java.util.Arrays.asList(rows)); K4Boot.enable(c,true); return c;}
 static void boot(Context c){new K4Boot().onReceive(c,new Intent(Intent.ACTION_BOOT_COMPLETED));}
 public static void main(String[] args){
  K4Boot.consoles=new String[]{"/nonexistent/console-ramoops-0"};
  String panic="[  812.000001] Unable to handle kernel NULL pointer dereference\n"
    +"[  812.000002] pc : kgsl_free+0x1c/0x40\n[  812.000003] Kernel panic - not syncing: Oops\n"
    +"\nBoot info:\nLast boot reason: reboot\n";
  String[] secrets={"MyHomeNet","02:00:00:aa:bb:cc","a4-b1-c2-d3-e4-f5","358240051111110","+358 40 123 4567","040-123-4567",
    "R5CR30ABCDE","jane.doe@gmail.com","Jane","192.168.1.23","fe80:0:0:0:1c2d"};
  String personal="[ 1.1] wlan: connected to MyHomeNet 02:00:00:aa:bb:cc\n[ 1.2] peer a4-b1-c2-d3-e4-f5 gone\n"
    +"[ 1.3] modem id 358240051111110\n[ 1.4] call +358 40 123 4567 ended\n[ 1.5] number 040-123-4567\n"
    +"[ 1.6] androidboot.serialno=R5CR30ABCDE\n[ 1.7] gadget R5CR30ABCDE bound\n[ 1.8] sync jane.doe@gmail.com\n"
    +"[ 1.9] input: Jane's Buds (AVRCP) as /devices/virtual\n[ 2.0] ip 192.168.1.23 fe80:0:0:0:1c2d\n"
    +"[ 2.1] join \"MyHomeNet\" failed\n[ 2.2] open /data/media/0/Jane.pdf\n[ 2.3] SSID=MyHomeNet\n";

  // finding 1: pstore is closed to Settings, the console still reaches the report
  Context c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,panic));
  boot(c); String s=K4Boot.summary(c);
  check("finding1 console tail in report",s.contains("_Kernel_panic_-_not_syncing:_Oops\n"));
  check("finding1 pstore signature",s.contains("pstore=kernel_panic\npstore_source=system_last_kmsg\n"));
  check("finding1 encoding",s.contains("_pc_:_kgsl_free@0x1c:0x40\n") && !s.contains("Last_boot_reason"));
  // finding 2: the tag carries a date suffix
  check("finding2 last_log from suffixed tag",s.contains("last_log=kernel_panic\nlast_log_source=system_last_kmsg"));
  check("finding2 entry named",s.contains("last_kmsg_entry="+KMSG+"\n"));
  // finding 3: the bootloader's cause
  check("finding3 reset cause",s.contains("reset_entry_0=n=739,c=aop_arc_timeout,up=5\n")&&s.contains("reset_verdict=reset_proven,kernel_panic\n"));
  for(String p:new String[]{"358401234567","040 123-4567","244051234567890","8935801234567890123","10.23.45.67",
      "02:00:00:aa:bb:cc","a4-b1-c2-d3-e4-f5","fe80::1c2d","2001:db8:0:1"}){
   android.os.SemSystemProperties.cause="n=739 c="+p;
   check("cause withholds "+p,K4Boot.summary(c).contains("reset_entry_0=unreadable\n")&&!K4Boot.summary(c).contains(p));
  }
  android.os.SemSystemProperties.cause="";
  check("missing entry is not invented",!K4Boot.summary(c).contains("reset_entry_0="));
  boolean clean=true; for(String line:s.split("\n")) if(!line.startsWith("boot_device_") && !line.startsWith("previous_boot_device_")) clean&=line.matches(LINE);
  check("every line passes K4Report",clean);

  // never a stale console: this boot wrote none, an older one is still in DropBox
  c=phone(row("SYSTEM_BOOT",900000,"h"),row(KMSG,899990,panic),row("SYSTEM_BOOT",50000,"h"));
  boot(c); s=K4Boot.summary(c);
  check("stale: older entry ignored",s.contains("previous_console=unknown\n") && !s.contains("Oops") && !s.contains("last_log=kernel_panic"));
  c=phone(row("SYSTEM_BOOT",900000,"h"),row(KMSG,899990,panic));
  s=K4Boot.summary(c);
  check("stale: previous boot's SYSTEM_BOOT only",s.contains("previous_console=unknown\n") && !s.contains("Oops"));
  c=phone(row(KMSG,49990,panic));
  check("stale: unanchored entry ignored",!K4Boot.summary(c).contains("Oops"));
  // bound to the boot count: the stored copy survives DropBox trimming, never the next boot
  c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,panic));
  boot(c); c.drop.rows.clear();
  check("stored copy kept for this boot",K4Boot.summary(c).contains("_Kernel_panic_-_not_syncing"));
  android.provider.Settings.Global.boot++;
  s=K4Boot.summary(c);
  check("stale: stored copy not used on a later boot",s.contains("previous_console=unknown\n") && !s.contains("Oops"));

  // privacy: nothing planted leaves, on a line of its own or inside an allowed line
  String[] plant={"HomeNetXyz","Janes Buds","+358401234567","244051234567890","02:00:00:aa:bb:cc","10.23.45.67",
    "2001:db8:85a3::8a2e","jane.doe","holiday-photo.jpg"};
  String[] frames={"Kernel panic - not syncing: %s","Unable to handle kernel %s",
    "Internal error: %s: 0000000096000006 [#1] PREEMPT SMP","pc : kgsl_free+0x1c/0x40 %s",
    "CPU: 6 UID: 0 PID: 93 Comm: %s Tainted: G 6.12.97-4k-g11eb79be566c #1 %s",
    "INFO: task %s:93 blocked for more than 122 seconds.","Workqueue: %s qmi_data_ready_work",
    "WARNING: CPU: 7 PID: 85 at /home/%s/a.c:352 pmic_wait+0x1/0x2 [spmi]",
    "remoteproc remoteproc0: crash detected in soc:remoteproc-wpss@8a00000: type fatal error %s",
    "qcom_q6v5_pas soc:remoteproc-wpss@8a00000: fatal error received: %s","Modules linked in: ipa(OE) %s",
    "Call trace: %s","watchdog: BUG: soft lockup - CPU#3 stuck for 22s! [%s:93]","reboot: Restarting system with command '%s'",
    "rmnet_dfc: flow add failed mux=1 bearer=5 rc=-12 %s","PM: PON by CBLPWR %s","x0 : 0000000000000001 %s"};
  StringBuilder alone=new StringBuilder(), inside=new StringBuilder(); int n=0;
  for(String p:plant){ alone.append("[ 1.000000] "+p+"\n");
    for(String f:frames) inside.append("[ 2.000000][  T93] ").append(f.replace("%s",p)).append('\n'); }
  String ascii="[ 3.000000] x1 : 4d4f482d74656e2d x2 : 00000200aabbccee x3 : ffffffc08330bb70\n";
  c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,alone+""+inside+ascii+panic));
  boot(c); s=K4Boot.summary(c);
  String flat=s+String.valueOf(c.prefs.map);
  for(String p:plant) for(String form:new String[]{p,p.replace(' ','_').replace('+','@'),p.replace(":","-")})
    check("privacy "+form,!flat.contains(form));
  check("privacy: register text hidden",!flat.contains("4d4f482d74656e2d") && !flat.contains("aabbccee") && flat.contains("x3:_ffffffc08330bb70"));
  check("privacy keeps the panic",s.contains("_Kernel_panic_-_not_syncing:_Oops\n"));
  check("omitted lines counted",s.matches("(?s).*\nconsole_lines_omitted=[1-9][0-9]*\n.*"));
  // Clear removes the stored copy
  K4Boot.clear(c);
  check("clear removes console",!K4Boot.summary(c).contains("previous_console_") && !String.valueOf(c.prefs.map).contains("Kernel"));

  // rmnet_dfc lines survive, a log without them says nothing about them
  String dfc="rmnet_dfc: stopped mux=1 bearer=5 t=111 stopped=11 grant=0 tx_off=1 rat=0 off=1 on=0 held=1 held_all=0 wd=0";
  c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,"[ 5.000000] "+dfc+"\n"+panic));
  boot(c); check("rmnet_dfc line kept",K4Boot.summary(c).contains("5.000000_"+dfc.replace(' ','_')+"\n"));
  c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,panic));
  boot(c); check("no rmnet_dfc without lines",!K4Boot.summary(c).contains("rmnet_dfc"));

  // a saved crash from a 6.12 phone, when this checkout has it (not in the repository: it is a private log)
  java.io.File real=new java.io.File(System.getProperty("user.home")
    +"/agents/phonelogs/PHONE_B_SERIAL/bootloop-k97-20261220/pstore-dmesg-ramoops-0");
  if(real.exists()){
    String text=""; try{ byte[] all=java.nio.file.Files.readAllBytes(real.toPath());
      int from=Math.max(0,all.length-65536); text=new String(all,from,all.length-from,"UTF-8");
    }catch(java.io.IOException e){throw new AssertionError(e);}
    c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,text));
    boot(c); s=K4Boot.summary(c);
    check("real 6.12: fault",s.contains("Unable_to_handle_kernel_paging_request_at_virtual_address_ffffff8000000060\n"));
    check("real 6.12: function",s.contains("pc_:_qcom_pdm_get_domain_list@0xa4:0x228_-qcom_pd_mapper-\n"));
    check("real 6.12: panic",s.contains("Kernel_panic_-_not_syncing:_Oops:_Fatal_exception\n"));
  } else System.out.println("SKIP real 6.12 log not present");

  // size: a huge console stays inside K4Report's limit and keeps the newest lines
  StringBuilder big=new StringBuilder(); for(int k=0;k<4000;k++) big.append("[ "+k+".000000] func_"+k+"_"+"x".repeat(60)+"+0x1c/0x40\n");
  c=phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,big+panic));
  boot(c); s=K4Boot.summary(c);
  check("size capped",s.length()<=32000 && s.contains("_Kernel_panic_-_not_syncing"));

  // capture never enabled (tester build): the export itself reads; after Clear nothing does
  c=new Context(); c.drop.rows.clear();
  c.drop.rows.add(row("SYSTEM_BOOT",50000,"h")); c.drop.rows.add(row(KMSG,49990,panic));
  check("export without capture",K4Boot.summary(c).contains("previous_console=captured\n") && c.prefs.map.isEmpty());
  K4Boot.clear(c); int reads=c.drop.reads;
  check("cleared: nothing read",K4Boot.summary(c).contains("previous_console=off\n") && c.drop.reads==reads);
  if(failed>0) System.out.println(K4Boot.summary(phone(row("SYSTEM_BOOT",50000,"h"),row(KMSG,49990,panic))));
  System.exit(failed==0?0:1);
 }
}'''.replace("matches(LINE)", 'matches("' + LINE.replace("\\", "\\\\") + '")')

with tempfile.TemporaryDirectory() as folder:
    root = Path(folder)
    sources = []
    for cls, body in stubs.items():
        src = root.joinpath(*cls.split(".")).with_suffix(".java")
        src.parent.mkdir(parents=True, exist_ok=True)
        src.write_text("package " + cls.rsplit(".", 1)[0] + ";\n" + body)
        sources.append(src)
    sources += [SRC / "K4Boot.java", SRC / "K4BootEvidence.java"]
    limits.run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "11", "-d", root, *sources], check=True)
    raise SystemExit(limits.run(["java", "-XX:ActiveProcessorCount=1", "-cp", root, PKG + ".EvidenceTest"]).returncode)
