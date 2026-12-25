package com.samsung.android.settings.extended.ui;

import java.io.ByteArrayInputStream;
import java.nio.charset.StandardCharsets;

public final class K4BootTest {
    private static void equal(String want, String got) {
        if (!want.equals(got)) throw new AssertionError(want+" != "+got);
    }
    public static void main(String[] args) throws Exception {
        String pii = "+15555550199 IMEI:490154203237518 user@example.com SSID=PrivateNetwork GPS=35.1,-110.9 message=secret";
        String[][] cases = {
            {"reboot,rescueparty_warm_reboot","rescueparty"},
            {"reboot,rescuehardy_by_coldchecker_r2","bootchecker"},
            {"rescueparty_by_bootchecker R2","bootchecker"},
            {"reboot,watchdog","watchdog"}, {"kernel_panic,sysrq","kernel_panic"},
            {"shutdown,battery","battery"}, {"shutdown,thermal,battery","thermal"},
            {"reboot,userrequested","user"}, {"reboot,ota","update"},
            {"reboot,wdog","watchdog"}, {"reboot,watchdog_disabled","unknown"},
            {"reboot,rotation","unknown"}, {"reboot,no_battery_error","unknown"},
            {"reboot,notrescueparty","unknown"}, {"reboot,ota_update","update"},
            {pii,"unknown"}, {"reboot","unknown"}, {"","unknown"}
        };
        for (String[] row: cases) equal(row[1], K4BootEvidence.reason(row[0]));
        equal("bootchecker",K4BootEvidence.reason("reboot","reboot,rescuehardy_by_coldchecker_r2"));
        // rr decides nothing (reset_reason patch): only a proven reset changes Android's own reason
        equal("unknown",K4BootEvidence.reason("KPON","reboot"));
        equal("watchdog",K4BootEvidence.why("reset_proven aop_arc_timeout","unknown"));
        equal("watchdog",K4BootEvidence.why("reset_proven tz_non_secure_wdt","unknown"));
        equal("watchdog",K4BootEvidence.why("reset_proven cpu_watchdog","unknown"));
        equal("hardware_reset",K4BootEvidence.why("reset_proven tz_rpm_err","unknown"));
        equal("kernel_panic",K4BootEvidence.why("reset_proven kernel_panic","user"));
        equal("user",K4BootEvidence.why("power_key_held keys","user"));
        equal("unknown",K4BootEvidence.why("unknown first_reading","unknown"));
        equal("unknown",K4BootEvidence.why("","unknown"));
        equal("user",K4BootEvidence.reason("NPON","reboot,userrequested"));
        equal("unknown",K4BootEvidence.reason("unavailable","reboot"));
        if(!K4BootEvidence.unexpected("hardware_reset")) throw new AssertionError("hardware_reset");
        equal("src=ap_health,rr=4,pon=0000000000001234,fault=0000000000000080",
              K4BootEvidence.raw("src=ap_health rr=4 pon=0000000000001234 fault=0000000000000080"));
        equal("invalid",K4BootEvidence.raw(pii));
        equal("unavailable",K4BootEvidence.raw(""));
        equal("unknown",K4BootEvidence.release(pii));
        equal("9.3.225",K4BootEvidence.release("9.3.225"));
        String log=pii+"\nreboot: Restarting system with command 'rescueparty_by_bootchecker R2'\n"+
                "FATAL EXCEPTION: "+pii+"\nKernel panic - not syncing: "+pii;
        equal("bootchecker,kernel_panic,crash",K4BootEvidence.scan(log));
        equal("no_signature",K4BootEvidence.scan(pii));
        equal("rescueparty",K4BootEvidence.scan("SecRescueParty: Attempting rescue level WARM_REBOOT(2)"));
        equal("no_signature",K4BootEvidence.scan("[sys.boot.reason.last]: [reboot,rescueparty_by_bootchecker_r2]"));
        String suspend="android.system.suspend-service: !@SystemSuspend: write mem";
        equal("suspend_unpaired",K4BootEvidence.scan(suspend+"-\n"+suspend+"+\n"));
        equal("no_signature",K4BootEvidence.scan(suspend+"+\n"+suspend+"-\n"));
        equal("no_signature",K4BootEvidence.scan(suspend+"+\n"+pii));
        equal("suspend_unpaired",K4BootEvidence.scan("android.system.suspend-service\0!@SystemSuspend: write mem+\0"));
        equal("no_signature",K4BootEvidence.scan("message=SystemSuspend: write mem+"));
        String timing="PowerManagerService: Screen on took ";
        equal("display_timeout",K4BootEvidence.scan(timing+"2134 ms\n"+pii));
        equal("display_timeout",K4BootEvidence.scan("PowerManagerService\0Screen on took 2001 ms\0"));
        equal("no_signature",K4BootEvidence.scan(timing+"2000 ms"));
        equal("no_signature",K4BootEvidence.scan(timing+"999999999999999 ms"));
        equal("no_signature",K4BootEvidence.scan("PhoneWindowManager: Keyguard drawn timeout. Setting mKeyguardDrawComplete"));
        equal("input_timeout",K4BootEvidence.scan("ActivityManager: Reason: Input dispatching timed out ("+pii+")."));
        equal("no_signature",K4BootEvidence.scan("message=Input dispatching timed out."));
        String atCap="x".repeat(262144-suspend.length()-1)+suspend+"+";
        equal("truncated",K4BootEvidence.read(new ByteArrayInputStream((atCap+"\n"+suspend+"-").getBytes(StandardCharsets.UTF_8))));
        ByteArrayInputStream stream=new ByteArrayInputStream(("x".repeat(524288)+log).getBytes(StandardCharsets.UTF_8));
        equal("truncated",K4BootEvidence.read(stream));
        if (stream.available()==0) throw new AssertionError("unbounded read");
        for (String reason:new String[]{"user","unknown","update"}) if(K4BootEvidence.unexpected(reason)) throw new AssertionError(reason);
        for (String reason:new String[]{"watchdog","rescueparty","bootchecker","battery","thermal","kernel_panic"})
            if(!K4BootEvidence.unexpected(reason)) throw new AssertionError(reason);
        equal("1700000000:user",K4BootEvidence.history("1700000000:user,"+pii+",1234:unknown",false));
        equal("1700000000:9.3.225",K4BootEvidence.history("1700000000:9.3.225,1700000001:"+pii,true));
        equal("none",K4BootEvidence.history(pii,false));
        String rows="1700000000:user,".repeat(32);
        if(K4BootEvidence.history(rows,false).split(",").length!=12) throw new AssertionError("history not bounded");
        // every label the collector can store is read back: a proven reset must not vanish from the history
        java.lang.reflect.Field causes = K4BootEvidence.class.getDeclaredField("CAUSE_NAMES");
        causes.setAccessible(true);
        java.util.Set<String> labels = new java.util.TreeSet<>();
        for (String cause : ((String) causes.get(null)).split("\\|"))
            labels.add(K4BootEvidence.why("reset_proven " + cause, "unknown"));
        for (String value : new String[]{"reboot", "reboot,bootchecker", "reboot,rescueparty", "kernel_panic", "watchdog",
                "shutdown,thermal", "shutdown,battery", "reboot,ota", "reboot,userrequested"})
            labels.add(K4BootEvidence.reason(value));
        if (labels.size() != 10) throw new AssertionError("labels " + labels);
        for (String label : labels) equal("1700000000:"+label, K4BootEvidence.history("1700000000:"+label+",", false));
        for (String root : args) {
            if ("--standby-last-log".equals(root)) {
                String got = K4BootEvidence.read(System.in);
                if (!java.util.Arrays.asList(got.split(",")).contains("suspend_unpaired"))
                    throw new AssertionError("missing terminal suspend cue");
                System.out.println("Standby log ended in suspend entry");
                continue;
            }
            String expected = root.contains("round5") ? "bootchecker" : "rescueparty";
            for (String path : new String[]{"console.txt", "logcat-last.txt"}) {
                try (java.io.InputStream input = new java.io.FileInputStream(root + "/" + path)) {
                    String got = K4BootEvidence.read(input);
                    System.out.println(path + " expected " + expected + " got " + got);
                    if (!java.util.Arrays.asList(got.split(",")).contains(expected)) throw new AssertionError(path);
                }
            }
        }
        System.out.println("Boot reason, privacy, history, notification policy and input limits passed");
    }
}
