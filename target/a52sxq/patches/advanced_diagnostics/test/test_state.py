"""Host smoke test for the exact Java export collector. Run under fair-run 1 1."""
from pathlib import Path
from limits import run
from tempfile import TemporaryDirectory

STUBS = {
    'android.content.Context': '''
        public boolean denied;
        public <T> T getSystemService(Class<T> k) {
            if (denied) throw new SecurityException("PRIVATE");
            return k.cast(k==android.app.ActivityManager.class
                ? (Object)new android.app.ActivityManager() : new android.os.PowerManager());
        }
        public android.content.pm.PackageManager getPackageManager(){
            if (denied) throw new SecurityException("PRIVATE");
            return new android.content.pm.PackageManager();
        }
        public Intent registerReceiver(Object unused, IntentFilter f) {
            if(denied) throw new SecurityException("PRIVATE");
            return new Intent();
        }''',
    'android.content.IntentFilter': 'public IntentFilter(String s) {}',
    'android.content.Intent': '''
        public static final String ACTION_BATTERY_CHANGED="battery";
        public int getIntExtra(String s,int fallback) {
            switch(s) {
                case "level": return 7;
                case "scale": return 10;
                case "temperature": return 331;
                case "status": return 2;
                case "plugged": return 123456789;
                default: throw new AssertionError(s);
            }
        }''',
    'android.content.ComponentName': '''
        private final String name;
        public ComponentName(String name){this.name=name;}
        public String getPackageName(){return name;}''',
    'android.content.pm.PackageInfo': '''
        public long firstInstallTime=1704067259999L, lastUpdateTime=0;''',
    'android.content.pm.PackageManager': '''
        public static class NameNotFoundException extends Exception {}
        public PackageInfo getPackageInfo(String p,int flags) throws NameNotFoundException {
            if (p.equals("com.android.settings")||p.equals("com.samsung.android.qstuner")
               ||p.equals("com.samsung.systemui.lockstar")||p.equals("com.samsung.android.goodlock"))
                return new PackageInfo();
            throw new NameNotFoundException();
        }''',
    'android.system.StructUtsname': 'public String release;',
    'android.system.Os': '''
        public static int calls, failure;
        public static String value;
        public static StructUtsname uname(){
            calls++;
            if(failure==1) throw new SecurityException();
            if(failure==2) throw new UnsatisfiedLinkError();
            StructUtsname info=new StructUtsname();
            info.release=value;
            return info;
        }''',
    'android.os.SystemClock': '''
        public static long elapsedRealtime(){return 100000;}
        public static long uptimeMillis(){return 56000;}''',
    'android.os.PowerManager': 'public int getCurrentThermalStatus(){return 3;}',
    'android.os.SemSystemProperties': '''
        public static String rom="9.3.226-degoogled";
        public static String get(String s) {
            if(!s.equals("ro.build.version.rom_release")) throw new AssertionError(s);
            return rom;
        }''',
    'android.app.ActivityManager': '''
        public static class RunningServiceInfo {
            public int pid=111,uid,clientCount;
            public boolean started;
            public android.content.ComponentName service;
            RunningServiceInfo(String name,int u,int clients) {
                service=new android.content.ComponentName(name); uid=u; clientCount=clients;
            }
        }
        public java.util.List<RunningServiceInfo> getRunningServices(int max) {
            if(max!=256) throw new AssertionError();
            return java.util.Arrays.asList(
                new RunningServiceInfo("com.samsung.android.qstuner",10001,1),
                new RunningServiceInfo("com.samsung.systemui.lockstar",110001,1),
                new RunningServiceInfo("com.samsung.android.goodlock",10003,0),
                new RunningServiceInfo("PRIVATE@example.com",10004,1));
        }
        public java.util.List<ApplicationExitInfo> getHistoricalProcessExitReasons(String pkg,int pid,int n) {
            if(pid!=0) throw new AssertionError();
            if(pkg.equals("com.sec.android.app.camera")) throw new SecurityException("PRIVATE");
            if(pkg.equals("com.sec.android.app.launcher")) return java.util.List.of();
            if(pkg.equals("com.android.settings"))
{
                java.util.List<ApplicationExitInfo> all=new java.util.ArrayList<>(java.util.Collections.nCopies(40,
                    new ApplicationExitInfo(4,pkg+":remote")));
                all.addAll(java.util.Collections.nCopies(64,new ApplicationExitInfo(3,pkg)));
                return n>0&&n<all.size() ? all.subList(0,n) : all;
            }
            if(!pkg.equals("com.android.systemui")) throw new AssertionError(pkg);
            return java.util.Arrays.asList(new ApplicationExitInfo(4,pkg+":edgelighting"),
                new ApplicationExitInfo(1,pkg+":PRIVATE@example.com"),
                new ApplicationExitInfo(0,pkg),new ApplicationExitInfo(1,pkg),
                new ApplicationExitInfo(2,pkg),new ApplicationExitInfo(4,pkg),new ApplicationExitInfo(123456789,pkg));
        }''',
    'android.app.ApplicationExitInfo': '''
        public static final int REASON_CRASH=1, REASON_CRASH_NATIVE=2, REASON_ANR=3, REASON_LOW_MEMORY=4;
        private final int reason;
        private final String process;
        ApplicationExitInfo(int reason,String process){this.reason=reason;this.process=process;}
        public String getProcessName(){return process;}
        public int getReason(){return reason;}
        public long getTimestamp(){return reason==4 ? 123456789L : 1704067259999L;}
        public String getDescription(){throw new AssertionError("PRIVATE");}''',
    'android.content.res.Resources': '''
        public static Resources getSystem(){return new Resources();}
        public int getIdentifier(String name,String type,String pkg){return 1;}
        public int getInteger(int id){return 16;}''',
}
PACKAGE = 'com.samsung.android.settings.extended.ui'
HARNESS = r'''
import android.content.Context;
import java.io.File;
import java.nio.file.*;
public class Snapshot {
    static void dumpsys(String body)throws Exception{
        file("system/bin/dumpsys","#!/bin/sh\n"+body+"\n");
        assert new File("system/bin/dumpsys").setExecutable(true);
    }
    static void file(String path,String content)throws Exception{
        Path p=Path.of(path);
        Files.createDirectories(p.getParent());
        Files.writeString(p,content);
    }
    static void check(String report,String... rows) {
        assert report.length()<12288;
        assert report.matches("[ -~\\n]+");
        java.util.Set<String> keys=new java.util.HashSet<>();
        for(String row:report.split("\n")){
            assert row.matches("[a-z_]+=[a-zA-Z0-9_.,:@+\\-]+") : row;
            assert keys.add(row.split("=")[0]);
        }
        for(String r:rows)assert ("\n"+report).contains("\n"+r+"\n"):r+" in "+report;
        for(String s:new String[]{"PRIVATE","123456789","@example","60.123","355555555555555",
                "SecretSSID","text message","Mystreet"})assert !report.contains(s):s;
    }
    public static void main(String[] args)throws Exception{
        Context c=new Context();
        File root=new File(".");
        String planted="PRIVATE@example.com +123456789 355555555555555 SecretSSID 60.123 Mystreet text message";
        file("proc/sys/kernel/osrelease","6.12.8-"+planted);
        file("data/ota_package/kernel-switch.state","selected=6.12-susfs\nkeepResult=kept\nkeepRom=9.3.225\nother="+planted);
        file("sys/power/suspend_stats/success","503\n");
        file("sys/power/suspend_stats/fail","1\n"+planted);
        String t="2024-01-01T00:00:00Z";
        check(K4State.summary(c,root),
            "settings_first_install_utc="+t,"settings_update_utc=unavailable",
            "kernel_release=6.12.8","kernel_selected=6.12-susfs","kernel_keep=kept","kernel_keep_rom=9.3.225",
            "rom_release=9.3.226-degoogled","thermal_status=3","battery_percent=70",
            "battery_deci_c=331","battery_status=2","battery_plugged_mask=unavailable",
            "elapsed_seconds=100","asleep_seconds=44","suspend_success=503","suspend_fail=unavailable",
            "goodlock_service_visibility=partial","goodlock_quickstar=active_service",
            "goodlock_lockstar=installed_activity_unknown","goodlock_goodlock=installed_activity_unknown",
            "goodlock_navstar=not_visible","systemui_exits=crash@"+t+",native@"+t+",low_memory@unavailable",
            "camera_exits=unavailable","launcher_exits=none_returned",
            "launcher_helper_exits=none_returned","camera_helper_exits=unavailable",
            "systemui_helper_exits=edgelighting:low_memory@unavailable,other:crash@"+t,
            "settings_helper_exits="+String.join(",",java.util.Collections.nCopies(32,"remote:low_memory@unavailable")),
            "settings_exits_window=at_limit","systemui_exits_window=below_limit",
            "settings_exits="+String.join(",",java.util.Collections.nCopies(32,"anr@"+t)));
        assert android.system.Os.calls==0 : "valid proc should win";
        android.system.Os.value="5.4.302-"+planted;
        check(K4State.summary(c,new File("missing")),"kernel_release=5.4.302");
        file("proc/sys/kernel/osrelease",planted);
        android.system.Os.value="6.12.97+"+planted;
        check(K4State.summary(c,root),"kernel_release=6.12.97");
        android.system.Os.value=planted;
        check(K4State.summary(c,root),"kernel_release=unavailable");
        android.system.Os.value=null;
        check(K4State.summary(c,root),"kernel_release=unavailable");
        for(int failure=1;failure<=2;failure++){
            android.system.Os.failure=failure;
            check(K4State.summary(c,root),"kernel_release=unavailable","thermal_status=3");
        }
        android.system.Os.failure=0;
        c.denied=true;
        file("sys/power/suspend_stats/success","123456789");
        android.os.SemSystemProperties.rom="9.3.226\n"+planted;
        file("proc/sys/kernel/osrelease","6.12.8-"+"a".repeat(300));
        file("data/ota_package/kernel-switch.state","selected=5.4\nselected=6.12\nkeepResult="+planted);
        check(K4State.summary(c,root),"kernel_release=unavailable","rom_release=unavailable",
            "suspend_success=unavailable","kernel_selected=unavailable","kernel_keep=unavailable","battery_percent=unavailable",
            "thermal_status=unavailable","goodlock_service_visibility=unavailable",
            "goodlock_quickstar=unavailable","settings_exits=unavailable","systemui_exits=unavailable");
        check(K4State.summary(c,new File("missing")),"suspend_success=unavailable");
        assert !K4State.summary(c,root).contains("wakeup_sources") : "Settings may not read that directory";
        String stats="Statistics since last charge:\n"
            +"  Time on battery screen off: 7h 3m 45s 611ms (96,1%) realtime, 2h 7m 16s 634ms (28,9%) uptime\n"
            +"  All kernel wake locks:\n"
            +"  Kernel Wake lock IPA_WS: 500ms (7 times) realtime\n"
            +"  Kernel Wake lock com.planted.secretapp: 1d 2h 3m 4s 5ms (3 times) realtime\n"
            +"  Kernel Wake lock wl_com.planted: 2h 0m 0s 1ms (2 times) max=5 actual=9 realtime\n"
            +"  Kernel Wake lock *job*/com.planted/x: 3m 0s 7ms (2 times) realtime\n"
            +"  Kernel Wake lock 17a10040.qcom,wcn6750: 2s 0ms (1 times) realtime\n"
            +"  Kernel Wake lock rmnet_ipa%d: 400ms (4 times) realtime\n"
            +"  Kernel Wake lock sixth: 1ms (1 times) realtime\n"
            +"\n"
            +"  All partial wake locks:\n"
            +"  Wake lock u0a1 com.planted.app: 9d 0h 0m 0s 0ms (999 times) max=1 realtime\n"
            +"  Wake lock u0a1 tag\n"
            +"  Kernel Wake lock injected: 9d 0h 0m 0s 0ms (999 times) realtime\n"
            +"\n"
            +"  All wakeup reasons:\n"
            +"  Wakeup reason 282 stm_ts: 10ms (1 times) realtime\n"
            +"  Wakeup reason Abort: Pending Wakeup Sources: IPA_WS: 28s 12ms (45 times) realtime\n"
            +"  Wakeup reason PRIVATE@example.com: 5ms (9 times) realtime\n"
            +"  Wakeup reason 115 pmic_pwrkey: 5ms (3 times) realtime\n"
            +"\n"
            +"  u0a123:\n"
            +"    Wake lock com.planted.app: 5s 1ms (3 times) realtime\n";
        file("d/stats",stats);
        // The real tool prints more than 8 MB of history first when asked for "-c".
        dumpsys("case \"$*\" in '-t 3 batterystats --charged') cat d/stats;; "
            +"'-t 3 batterystats -c') head -c 9000000 /dev/zero | tr '\\0' h; echo; cat d/stats;; *) exit 2;; esac");
        file("sys/power/suspend_stats/last_failed_dev","17a10040.qcom,wcn6750\n");
        file("sys/power/suspend_stats/last_failed_step","suspend_late\n");
        check(K4State.summary(c,root),"batterystats=ok","batterystats_scope=unplugged_time_only",
            "screen_off_realtime_seconds=25425","screen_off_uptime_seconds=7636",
            "kernel_wakelocks=other_kernel_lock:93784005:3+other_kernel_lock:7200001:2+other_kernel_lock:180007:2+17a10040.qcom_wcn6750:2000:1+IPA_WS:500:7",
            "wakeup_reasons=Abort__Pending_Wakeup_Sources__IPA_WS:28012:45+other_wakeup_reason:5:9+115_pmic_pwrkey:5:3",
            "suspend_last_failed_dev=17a10040.qcom,wcn6750","suspend_last_failed_step=suspend_late");
        assert !K4State.summary(c,root).contains("planted") && !K4State.summary(c,root).contains("injected");
        // Stops at the end of the last wanted block, however long the rest is.
        dumpsys("cat d/stats; exec sleep 30");
        check(K4State.summary(c,root),"batterystats=ok");
        for(String bad:new String[]{planted,"com.planted.secretapp","aa:bb:cc:dd:ee:ff",""}){
            file("sys/power/suspend_stats/last_failed_dev",bad);
            file("sys/power/suspend_stats/last_failed_step",bad);
            check(K4State.summary(c,root),"suspend_last_failed_dev=unknown","suspend_last_failed_step=unknown");
        }
        for(String broken:new String[]{"head -n 6 d/stats; exit 1","head -n 6 d/stats; echo '*** SERVICE DUMP TIMEOUT ***'",
                "echo denied","exec sleep 30","head -n 6 d/stats; exec sleep 30",
                "head -c 9000000 /dev/zero; cat d/stats","head -n 21 d/stats; echo; echo '*** SERVICE DUMP TIMEOUT ***'"}){
            dumpsys(broken);
            long begin=System.nanoTime();
            String report=K4State.summary(c,root);
            assert System.nanoTime()-begin<8000000000L : broken;
            check(report,"batterystats=unavailable");
            assert !report.contains("screen_off_") && !report.contains("kernel_wakelocks") : broken;
        }
        check(K4State.summary(c,new File("missing")),"batterystats=unavailable",
            "suspend_last_failed_dev=unavailable","suspend_last_failed_step=unavailable");
        System.out.println("PASS state collector: planted secrets, permission denial, bounds, live services, exits, sleep");
    }
}
'''


def test_state():
    source = Path(__file__).resolve().with_name('K4State.java')
    if not source.exists():
        source = source.parents[1] / 'src/settings/K4State.java'
    with TemporaryDirectory() as temp:
        root = Path(temp)
        for fqcn, body in STUBS.items():
            package, name = fqcn.rsplit('.', 1)
            (root / f'{name}.java').write_text(f'package {package}; public class {name} {{ {body} }}')
        (root / 'Snapshot.java').write_text(f'package {PACKAGE};\n{HARNESS}')
        # Wi-Fi state has its own test (test_wifi_export.py).
        (root / 'K4Wifi.java').write_text(f'package {PACKAGE}; final class K4Wifi {{ static void summary(android.content.Context c, StringBuilder out) {{}} }}')
        run(['javac', '-J-XX:ActiveProcessorCount=1', '--release', '11', '-d', temp,
             source, *source.parent.glob('K4Exits.java'), *root.glob('*.java')], cwd=root, check=True)
        run(['java', '-XX:ActiveProcessorCount=1', '-ea', '-cp', temp, PACKAGE+'.Snapshot'],
            cwd=root, check=True)


if __name__ == '__main__':
    test_state()
