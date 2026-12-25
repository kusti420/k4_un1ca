"""Host test of the screen-off wakeup intervals (K4Wake) on a fake /sys. Run under fair-run."""
import tempfile
from pathlib import Path

import limits

ROOT = Path(__file__).resolve().parents[1]
PKG = 'com.samsung.android.settings.extended.ui'
STUBS = {
    'android.content.Context': '''public class Context {
        public java.io.File files;
        public Context createDeviceProtectedStorageContext(){return this;}
        public java.io.File getFilesDir(){return files;}
        public ContentResolver getContentResolver(){return null;} }''',
    'android.content.ContentResolver': 'public class ContentResolver {}',
    'android.os.SystemClock': '''public class SystemClock {
        public static long elapsed, uptime;
        public static long elapsedRealtime(){return elapsed;}
        public static long uptimeMillis(){return uptime;} }''',
    'android.os.SELinux': '''public class SELinux {
        public static String getFileContext(String path){
            try { return java.nio.file.Files.readString(java.nio.file.Path.of(path,"label")).trim(); }
            catch (java.io.IOException gone) { return null; } } }''',
    'android.provider.Settings': '''public class Settings { public static class Global {
        public static final String BOOT_COUNT="boot_count";
        public static int getInt(android.content.ContentResolver r,String k,int d){return 7;} } }''',
}

CHECK = r'''
import android.os.SystemClock;
import java.io.File;
import java.nio.file.*;

public class Check {
    static File root, dir;
    static void file(String path, String content) throws Exception {
        Path p = root.toPath().resolve(path);
        Files.createDirectories(p.getParent());
        Files.writeString(p,content);
    }
    static void source(int id, String name, long count, long ms) throws Exception {
        String base = "sys/class/wakeup/wakeup"+id+"/";
        file(base+"label","u:object_r:sysfs_wakeup:s0");
        file(base+"name",name+"\n");
        file(base+"active_count",count+"\n");
        file(base+"total_time_ms",ms+"\n");
    }
    static void state(int ok, int fail, String reason) throws Exception {
        file("sys/power/suspend_stats/success",ok+"\n");
        file("sys/power/suspend_stats/fail",fail+"\n");
        file("sys/kernel/wakeup_reasons/last_resume_reason",reason);
    }
    static void clock(long elapsed, long uptime) { SystemClock.elapsed=elapsed; SystemClock.uptime=uptime; }
    static void off(long at) { K4Wake.screen(root,dir,7,false,at); }
    static void on() { K4Wake.screen(root,dir,7,true,0); }
    static String summary() { return K4Wake.summary(root,dir,7); }
    static void has(String... rows) {
        String s = summary();
        for (String row : rows) assert ("\n"+s).contains("\n"+row+"\n") : row+" not in\n"+s;
    }

    public static void main(String[] args) throws Exception {
        root = new File("root"); dir = new File("state");
        assert summary().equals("wake_sources=unavailable\n") : summary();

        // Kernel words.
        String[][] reasons = {
            {"", "none"},
            {"256 sx9360_irq\n352 glink-native-modem", "irq:sx9360_irq,glink-native-modem"},
            {"17 WLAN_CE_2", "irq:WLAN_CE_2"},
            {"42 com.secret.app", "irq:other"},
            {"-1 whatever PRIVATE", "abnormal"},
            {"Abort: Pending Wakeup Sources: mgmt_txrx tx_cmp 99c000.qcom,qup_uart PRIVATE",
                    "abort_pending:mgmt_txrx_tx_cmp,99c000.qcom_qup_uart,other"},
            {"Abort: Last active Wakeup Source: SensorsHAL_WAKEUP.1532", "abort_last_active:SensorsHAL_WAKEUP"},
            {"Abort: Device alarmtimer.1.auto failed to suspend: error -16", "abort_device:alarmtimer.1.auto:-16"},
            {"Abort: Callback failed on 17a10040.qcom,wcn6750 in platform_pm_suspend+0x0/0x60 returned -11",
                    "abort_callback:17a10040.qcom_wcn6750"},
            {"Abort: something PRIVATE 00:11:22:33:44:55", "abort_other"},
        };
        for (String[] row : reasons) assert K4Wake.reason(row[0]).equals(row[1]) : row[0]+" -> "+K4Wake.reason(row[0]);
        assert K4Wake.source("radio-interface.2040").equals("radio-interface");
        assert K4Wake.source("rmnet_ipa-2120965385").equals("rmnet_ipa");
        assert K4Wake.source("sscrpcd:16222").equals("sscrpcd");
        assert K4Wake.source("[timerfd]").equals("_timerfd_");
        assert K4Wake.source("event12").equals("event12");
        for (String secret : new String[]{"com.secret.app","*job*/x","00:11:22:33:44:55","tsp.1","me@host"})
            assert K4Wake.source(secret).equals("other") : secret;

        // One interval: 100 s off, 40 s of it asleep, ids with a gap, two private names, one closed path.
        source(0,"tsp",10,5000);
        source(3,"com.secret.app",1,100);
        source(5,"qrtr_ws",50,900);
        source(9,"IPA_WS",7,7000);
        source(700,"00:11:22:33:44:55",0,0);
        file("sys/class/wakeup/wakeup8/label","u:object_r:sysfs:s0");
        file("sys/class/wakeup/wakeup8/name","tsp");
        state(100,3,"");
        clock(1000000,500000); off(999900);
        assert new File(dir,"off").isFile();
        assert !Files.readString(new File(dir,"off").toPath()).contains("secret");
        source(0,"tsp",25,6000);
        source(3,"com.secret.app",4,400);
        source(5,"qrtr_ws",1050,2900);
        source(700,"00:11:22:33:44:55",5,50);
        source(11,"wlan",2,60000);      // new while off
        state(7600,971,"282 stm_ts");
        clock(1100000,560000); on();
        has("wake_sources=available",
            "wake_1_span=0:1100:100:40:7500:968:100",
            "wake_1_read=6:1",
            "wake_1_reason=irq:stm_ts",
            "wake_1_count=qrtr_ws:2000:1000+tsp:1000:15+other:350:8+wlan:60000:2",
            "wake_1_time=wlan:60000:2+qrtr_ws:2000:1000+tsp:1000:15+other:350:8");
        assert !summary().contains("secret") && !summary().contains("00:11") : summary();
        assert !new File(dir,"off").exists();

        // Screen on twice adds nothing; a number reused by a smaller counter counts from zero.
        String before = summary(); on(); assert summary().equals(before);
        off(1100000); source(5,"tsp",2,10); clock(1101000,561000); on();
        has("wake_1_count=tsp:10:2","wake_2_span=0:1100:100:40:7500:968:100");

        // Five are kept, newest first; the sixth screen pair drops the oldest.
        for (int i=1;i<=5;i++) { clock(1200000+i*10000,600000); off(0); clock(1200000+i*10000+i*1000,600000); on(); }
        String kept = summary();
        assert kept.contains("wake_5_span=0:1211:1:1:") && !kept.contains("wake_6_") && !kept.contains(":968:") : kept;
        assert kept.contains("wake_1_count=none\n") : kept;
        // Every line passes K4Report's filter and the whole stays small.
        assert kept.matches("([a-z0-9_]+=[a-zA-Z0-9._,:@+=-]+\n)+") && kept.length() < 4000 : kept;

        // A night outlives any number of short looks; with only long ones the oldest goes.
        clock(2000000,600000); off(0); clock(30800000,900000); on();
        for (int i=1;i<=9;i++) { clock(31000000+i*10000,900000); off(0); clock(31000000+i*10000+i*1000,900000); on(); }
        kept = summary();
        assert kept.contains("wake_1_span=0:31099:9:") && kept.contains("wake_2_span=0:31088:8:") : kept;
        assert kept.contains("wake_5_span=0:30800:28800:") && !kept.contains("wake_6_") : kept;
        for (int i=1;i<=5;i++) { clock(32000000+i*3000000L,900000); off(0); clock(34000000+i*3000000L,900000); on(); }
        kept = summary();
        assert kept.contains("wake_1_span=0:49000:2000:") && kept.contains("wake_5_span=0:37000:2000:") : kept;
        clock(50000000,900000); off(0); clock(50005000,900000); on();
        kept = summary();
        assert kept.contains("wake_1_span=0:50005:5:") && kept.contains("wake_5_span=0:40000:2000:") : kept;

        // An off snapshot of another boot is not compared.
        K4Wake.screen(root,dir,6,false,0); on(); assert summary().equals(kept);
        assert K4Wake.summary(root,dir,8).contains("wake_1_span=1:");

        // Intervals that are there and cannot be read are named and stay as they are.
        File file = new File(dir,"intervals"), aside = new File(dir,"aside");
        kept = summary();
        assert file.renameTo(aside) && summary().equals(kept.substring(0,kept.indexOf('\n')+1)) && file.mkdir();
        assert kept.startsWith("wake_sources=available\n") && summary().equals("wake_sources=unavailable\n") : summary();
        off(0); on();
        assert file.isDirectory() && file.delete() && aside.renameTo(file) && summary().equals(kept) : summary();

        // Nothing readable (other policy): says so, suspend counts and the rest stay.
        for (int id : new int[]{0,3,5,9,11,700}) file("sys/class/wakeup/wakeup"+id+"/label","u:object_r:sysfs:s0");
        Files.delete(root.toPath().resolve("sys/kernel/wakeup_reasons/last_resume_reason"));
        off(0); on();
        has("wake_sources=unavailable","wake_1_read=0:7","wake_1_count=unavailable","wake_1_time=unavailable",
            "wake_1_reason=unavailable");
        Files.delete(root.toPath().resolve("sys/power/suspend_stats/fail"));
        off(0); on();
        assert summary().contains(":0:u:") : summary();

        // A damaged file costs that interval, and clear removes both files.
        off(0); Files.writeString(new File(dir,"off").toPath(),"junk"); on();
        assert !new File(dir,"off").exists();
        android.content.Context c = new android.content.Context();
        c.files = new File("files");
        File own = new File(c.files,"k4wake");
        assert own.mkdirs();
        Files.writeString(new File(own,"off").toPath(),"x");
        Files.writeString(new File(own,"intervals").toPath(),"x");
        K4Wake.clear(c);
        assert own.list().length == 0;
    }
}
'''

with tempfile.TemporaryDirectory() as work:
    work = Path(work)
    for name, body in STUBS.items():
        path = work.joinpath(*name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {name.rsplit(".", 1)[0]};\n{body}\n')
    check = work/'Check.java'
    check.write_text(f'package {PKG};\n{CHECK}')
    limits.run(['javac', '--release', '11', '-d', work, ROOT/'src/settings/K4Wake.java',
                *work.rglob('*.java')], check=True)
    limits.run(['java', '-ea', '-cp', work, PKG+'.Check'], cwd=work, check=True)
print('wake intervals: ok')
