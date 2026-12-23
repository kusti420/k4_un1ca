package com.samsung.android.settings.extended.ui;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.os.PowerManager;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Export worker only. Emit enumerated observations, never a process list or a raw log. */
public final class K4State {
    private K4State() {}
    private static final String NA = "unavailable";
    private static final String RELEASE = "[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,5}(-degoogled)?";
    private static final String SETTINGS = "com.android.settings", UI = "com.android.systemui";
    private static final String[][] GOOD_LOCK = {
        {"goodlock","android.goodlock"}, {"quickstar","android.qstuner"},
        {"lockstar","systemui.lockstar"}, {"navstar","systemui.navillera"},
        {"registar","android.app.galaxyregistry"}, {"homeup","android.app.homestar"},
        {"themepark","android.themedesigner"}, {"notistar","systemui.notilus"},
        {"multistar","android.multistar"}, {"clockface","android.app.clockface"},
        {"routineplus","android.app.routineplus"}, {"pentastic","android.pentastic"},
        {"keyscafe","android.keyscafe"}, {"goodcatch","android.app.goodcatch"},
        {"edgelightingplus","android.edgelightingplus"}, {"displayassistant","android.displayassistant"},
        {"onehand","android.sidegesturepad"}, {"cameraassistant","android.app.cameraassistant"},
        {"wonderland","android.wonderland.wallpaper"}, {"edgetouch","android.app.edgetouch"},
        {"soundassistant","android.soundassistant"}, {"gts","android.gts"},
        {"dropship","dropship_client"}, {"recents","android.pluginrecents"},
        {"capture","android.app.captureplugin"}
    };

    private static void put(StringBuilder out, String key, String value) {
        out.append(key).append('=').append(value).append('\n');
    }

    private static String time(long stamp) {
        if (stamp < 946684800000L || stamp >= 4102444800000L) return NA;
        return Instant.ofEpochMilli(stamp).truncatedTo(ChronoUnit.MINUTES).toString();
    }

    // Reject oversized or partial input. No arbitrary path comes from a report.
    private static String read(File file, int limit) throws IOException {
        try (FileInputStream in = new FileInputStream(file)) {
            byte[] data = new byte[limit+1];
            int total = 0;
            while (total <= limit) {
                int n = in.read(data,total,data.length-total);
                if (n < 0) return new String(data,0,total,StandardCharsets.US_ASCII).trim();
                if (n == 0) break;
                total += n;
            }
            throw new IOException();
        }
    }

    static String kernel(String value) {
        if (value == null) return NA;
        Matcher m = Pattern.compile("^([0-9]{1,2}\\.[0-9]{1,3}\\.[0-9]{1,4})(?:[-+.]|$)").matcher(value);
        return m.find() ? m.group(1) : NA;
    }

    static String field(String data, String name, String allowed) {
        String found = NA;
        for (String line : data.split("\n")) {
            if (line.startsWith(name+"=")) {
                if (!NA.equals(found)) return NA;
                String value = line.substring(name.length()+1);
                if (!value.matches(allowed)) return NA;
                found = value;
            }
        }
        return found;
    }

    private static void install(Context c, StringBuilder out, File root) {
        String kernel = NA, rom = NA, first = NA, update = NA, state = "";
        try { kernel = kernel(read(new File(root,"proc/sys/kernel/osrelease"),256)); }
        catch (IOException | RuntimeException ignored) {}
        // Settings may lack access to proc. Keep only the same numeric prefix from uname.
        if (NA.equals(kernel)) {
            try { kernel = kernel(android.system.Os.uname().release); }
            catch (RuntimeException | LinkageError ignored) {}
        }
        try {
            String release = SemSystemProperties.get("ro.build.version.rom_release");
            if (release.matches(RELEASE)) rom=release;
        } catch (RuntimeException | LinkageError ignored) {}
        try {
            PackageInfo p = c.getPackageManager().getPackageInfo(SETTINGS,0);
            first = time(p.firstInstallTime);
            update = time(p.lastUpdateTime);
        } catch (PackageManager.NameNotFoundException | RuntimeException ignored) {}
        try { state = read(new File(root,"data/ota_package/kernel-switch.state"),4096); }
        catch (IOException | RuntimeException ignored) {}
        put(out,"kernel_release",kernel);
        put(out,"rom_release",rom);
        put(out,"settings_first_install_utc",first);
        put(out,"settings_update_utc",update);
        put(out,"kernel_selected",field(state,"selected","5\\.4|6\\.12(-susfs)?"));
        put(out,"kernel_keep_rom",field(state,"keepRom",RELEASE));
        put(out,"kernel_keep",field(state,"keepResult","kept|running|failed"));
    }

    private static String bounded(int value, int lo, int hi) {
        return value<lo || value>hi ? NA : Integer.toString(value);
    }

    private static void power(Context c, StringBuilder out) {
        String thermal = NA, pct = NA, deci = NA, status = NA, plug = NA;
        try {
            thermal = bounded(c.getSystemService(PowerManager.class).getCurrentThermalStatus(),0,6);
        } catch (RuntimeException ignored) {}
        try {
            Intent b = c.registerReceiver(null,new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                int level=b.getIntExtra("level",-1), scale=b.getIntExtra("scale",0);
                if (scale>0 && scale<=10000 && level>=0 && level<=scale)
                    pct = Integer.toString(level*100/scale);
                deci = bounded(b.getIntExtra("temperature",-999),-500,1200);
                status = bounded(b.getIntExtra("status",-1),1,5);
                plug = bounded(b.getIntExtra("plugged",-1),0,15);
            }
        } catch (RuntimeException ignored) {}
        put(out,"thermal_status",thermal);
        put(out,"battery_percent",pct);
        put(out,"battery_deci_c",deci);
        put(out,"battery_status",status);
        put(out,"battery_plugged_mask",plug);
    }

    // The kernel's own one-value nodes. A node this process cannot open is "unavailable".
    private static String lastFailed(File root, String node, String allowed) {
        try (FileInputStream in = new FileInputStream(new File(root,"sys/power/suspend_stats/"+node))) {
            byte[] data = new byte[96];
            int n = Math.max(0,in.read(data));
            String value = new String(data,0,n,StandardCharsets.US_ASCII).trim();
            return n < data.length && value.matches(allowed) && value.equals(kernelName(value,"unknown"))
                    ? value : "unknown";
        } catch (IOException | RuntimeException unavailable) { return NA; }
    }

    private static final Pattern PACKAGE_LIKE = Pattern.compile(
            "(?i)(?<![a-z0-9])(com|org|net|io|me|de|kr|ru|in|app|tv|co|uk|cn|jp|br|fr|it|pl|es|nl|be|ch|at|se"
            + "|no|fi|ee|dk|cz|dev|xyz|eu|android)\\.[a-z_]"
            + "|[a-z][a-z0-9_]*\\.[a-z][a-z0-9_]*\\.[a-z]|([0-9a-f]{2}[:_-]){5}[0-9a-f]{2}");

    // Wakelock names are chosen by drivers and native services. One that could name
    // a package or app, or an address, gets a neutral label. Long numbers are masked.
    static String kernelName(String raw, String neutral) {
        if (!raw.matches("[A-Za-z0-9\\[][A-Za-z0-9 _.:,%()\\[\\]+-]{0,95}")
                || PACKAGE_LIKE.matcher(raw).find()) return neutral;
        return raw.replaceAll("(?<![0-9A-Fa-f])[0-9]{7,}(?![0-9A-Fa-f.])","N");
    }

    private static final long STATS_BOX_MS = 3000;
    private static final int STATS_CAP = 8 << 20;

    // "--charged" prints the statistics since the last charge as text. "-c" and a bare
    // dump print the whole history first, which passes any cap after a few days, and
    // "--checkin" would consume stored statistics. Permission: BatteryStatsService
    // accepts uid 1000, which Settings runs as.
    private static void battery(StringBuilder out, File root) {
        Stats stats = new Stats();
        boolean[] complete = {false};
        Process dump = null;
        try {
            Process started = new ProcessBuilder(new File(root,"system/bin/dumpsys").getAbsolutePath(),
                    "-t","3","batterystats","--charged").redirectErrorStream(true).start();
            dump = started;
            Thread reader = new Thread(() -> {
                try (Reader in = new InputStreamReader(started.getInputStream(),StandardCharsets.UTF_8)) {
                    StringBuilder line = new StringBuilder();
                    char[] buffer = new char[8192];
                    int total = 0, n;
                    while ((n = in.read(buffer)) >= 0) {
                        if ((total += n) > STATS_CAP) return;
                        for (int i=0;i<n;i++) {
                            if (buffer[i] != '\n') {
                                if (line.length() <= 1024) line.append(buffer[i]);
                                continue;
                            }
                            String row = line.toString();
                            line.setLength(0);
                            if (row.contains("DUMP TIMEOUT")) return;
                            // Everything wanted is near the top. Stop there.
                            if (stats.row(row)) { complete[0] = true; return; }
                        }
                    }
                    complete[0] = started.waitFor() == 0;
                } catch (IOException | RuntimeException | InterruptedException ignored) {}
            },"k4-batterystats");
            reader.setDaemon(true);
            reader.start();
            reader.join(STATS_BOX_MS);
            // join() publishes what the reader wrote only once it has ended.
            if (!reader.isAlive() && complete[0]) { stats.write(out); return; }
        } catch (IOException | RuntimeException failure) {}
        catch (InterruptedException interrupted) { Thread.currentThread().interrupt(); }
        finally { if (dump != null) dump.destroyForcibly(); }
        put(out,"batterystats",NA);
    }

    private static final String DURATION =
            "((?:[0-9]{1,5}d )?(?:[0-9]{1,2}h )?(?:[0-9]{1,2}m )?(?:[0-9]{1,2}s )?[0-9]{1,3}ms) ";
    private static final Pattern TOTALS = Pattern.compile("  Time on battery screen off: "
            + DURATION + "\\([^)]*\\) realtime, " + DURATION + "\\([^)]*\\) uptime");
    private static final Pattern NAMED = Pattern.compile(
            "  (Kernel Wake lock|Wakeup reason) (.*): " + DURATION + "\\(([0-9]{1,9}) times\\).* realtime");
    private static final Pattern PART = Pattern.compile("([0-9]+)(ms|d|h|m|s)");

    static long millis(String duration) {
        long total = 0;
        Matcher m = PART.matcher(duration);
        while (m.find()) {
            String unit = m.group(2);
            total += Long.parseLong(m.group(1)) * ("d".equals(unit) ? 86400000L
                    : "h".equals(unit) ? 3600000L : "m".equals(unit) ? 60000L
                    : "s".equals(unit) ? 1000L : 1L);
        }
        return total;
    }

    // Lines count only inside the two summary blocks. Per-app blocks have other
    // headings, and an app's own wakelock tag cannot add a row from there.
    private static final class Stats {
        private String realtime, uptime, block;
        private boolean lockBlock, reasonBlock, ending;
        private final List<String[]> locks = new ArrayList<>(), reasons = new ArrayList<>();

        // True once the last wanted block has ended.
        boolean row(String row) {
            if (ending) return !row.isEmpty();
            Matcher m = TOTALS.matcher(row);
            if (realtime == null && m.matches()) {
                realtime = Long.toString(millis(m.group(1))/1000);
                uptime = Long.toString(millis(m.group(2))/1000);
            }
            if (block != null) {
                m = NAMED.matcher(row);
                if (m.matches() && block.equals(m.group(1))) {
                    boolean lock = "Kernel Wake lock".equals(block);
                    String name = kernelName(m.group(2),lock ? "other_kernel_lock" : "other_wakeup_reason");
                    List<String[]> rows = lock ? locks : reasons;
                    if (rows.size() < 4096) rows.add(new String[]{name.replaceAll("[^A-Za-z0-9_.-]","_"),
                            Long.toString(millis(m.group(3))),m.group(4)});
                    return false;
                }
                if (row.startsWith("  "+block+" ")) return false;
                ending = "Wakeup reason".equals(block);
                block = null;
            }
            if (!lockBlock && "  All kernel wake locks:".equals(row)) {
                lockBlock = true;
                block = "Kernel Wake lock";
            } else if (!reasonBlock && "  All wakeup reasons:".equals(row)) {
                reasonBlock = true;
                block = "Wakeup reason";
            }
            return false;
        }

        void write(StringBuilder out) {
            put(out,"batterystats",realtime == null ? NA : "ok");
            if (realtime == null) return;
            put(out,"batterystats_scope","unplugged_time_only");
            put(out,"screen_off_realtime_seconds",realtime);
            put(out,"screen_off_uptime_seconds",uptime);
            // name:milliseconds:count, locks by time held, wakeup reasons by count.
            put(out,"kernel_wakelocks",top(locks,1,5));
            put(out,"wakeup_reasons",top(reasons,2,3));
        }
    }

    private static String top(List<String[]> rows, int by, int limit) {
        rows.sort((a,b) -> Long.compare(Long.parseLong(b[by]),Long.parseLong(a[by])));
        StringBuilder result = new StringBuilder();
        for (String[] row : rows.subList(0,Math.min(limit,rows.size()))) {
            if (result.length() > 0) result.append('+');
            result.append(row[0]).append(':').append(row[1]).append(':').append(row[2]);
        }
        return result.length() == 0 ? "none" : result.toString();
    }

    private static void sleep(StringBuilder out, File root) {
        long elapsed=SystemClock.elapsedRealtime();
        put(out,"elapsed_seconds",Long.toString(elapsed/1000));
        put(out,"asleep_seconds",Long.toString(Math.max(0,elapsed-SystemClock.uptimeMillis())/1000));
        for (String key : new String[]{"success","fail"}) {
            String v = NA;
            try {
                String s=read(new File(new File(root,"sys/power/suspend_stats"),key),32);
                if (s.matches("0|[1-9][0-9]{0,6}")) v=s;
            } catch (IOException | RuntimeException ignored) {}
            put(out,"suspend_"+key,v);
        }
        put(out,"suspend_last_failed_dev",lastFailed(root,"last_failed_dev",
                "[A-Za-z0-9][A-Za-z0-9_.:,+-]{0,63}"));
        put(out,"suspend_last_failed_step",lastFailed(root,"last_failed_step",
                "freeze|prepare|suspend|suspend_late|suspend_noirq|resume_noirq|resume_early|resume"));
        // /sys/class/wakeup stays closed to Settings. What kept the kernel awake comes from
        // batterystats (kernel_wakelocks), which also has the time held.
    }

    @SuppressWarnings("deprecation")
    private static void modules(Context c, StringBuilder out) {
        Set<String> live = new HashSet<>();
        String visibility=NA;
        try {
            List<ActivityManager.RunningServiceInfo> services=c.getSystemService(ActivityManager.class)
                    .getRunningServices(256);
            for (int i=0;i<Math.min(256,services.size());i++) {
                ActivityManager.RunningServiceInfo service=services.get(i);
                if (service != null && service.service != null && service.pid>0 && service.uid>=0
                        && service.uid<100000 && (service.started || service.clientCount>0))
                    live.add(service.service.getPackageName());
            }
            visibility="partial";
        } catch (RuntimeException ignored) {}
        put(out,"goodlock_service_visibility",visibility);
        // Loaded plugin code may run in a host without a service. Never infer disabled from absence.
        for (String[] row: GOOD_LOCK) {
            String pkg="com.samsung."+row[1];
            String value=NA;
            if (live.contains(pkg)) value="active_service";
            else try {
                if (c.getPackageManager().getPackageInfo(pkg,0)!=null) value="installed_activity_unknown";
            } catch (PackageManager.NameNotFoundException e) {
                value="not_visible";
            } catch (RuntimeException ignored) {}
            put(out,"goodlock_"+row[0],value);
        }
    }

    private static void exits(Context c, StringBuilder out, String host, String key) {
        String result=NA, helpers=NA, limit=NA;
        try {
            List<ApplicationExitInfo> records = c.getSystemService(ActivityManager.class)
                    .getHistoricalProcessExitReasons(host,0,0);
            StringBuilder events=new StringBuilder(), others=new StringBuilder();
            int main=0, helper=0;
            for (ApplicationExitInfo r:records) {
                String kind;
                switch (r.getReason()) {
                    case ApplicationExitInfo.REASON_CRASH: kind="crash"; break;
                    case ApplicationExitInfo.REASON_CRASH_NATIVE: kind="native"; break;
                    case ApplicationExitInfo.REASON_ANR: kind="anr"; break;
                    case ApplicationExitInfo.REASON_LOW_MEMORY: kind="low_memory"; break;
                    default: continue;
                }
                String name=K4Exits.helper(r,host);
                if ((name==null ? main++ : helper++)>=32) continue;
                StringBuilder list=name==null ? events : others;
                if (list.length()>0) list.append(',');
                if (name!=null) list.append(name).append(':');
                list.append(kind).append('@').append(time(r.getTimestamp()));
            }
            result=events.length()==0 ? "none_returned" : events.toString();
            helpers=others.length()==0 ? "none_returned" : others.toString();
            // Android keeps a fixed number of exits per app, helpers included.
            Resources system=Resources.getSystem();
            int id=system.getIdentifier("config_app_exit_info_history_list_size","integer","android");
            if (id!=0) limit=records.size()>=system.getInteger(id) ? "at_limit" : "below_limit";
        } catch (RuntimeException ignored) {}
        put(out,key,result);
        put(out,key.replace("_exits","_helper_exits"),helpers);
        put(out,key+"_window",limit);
    }

    public static String summary(Context c) {
        return summary(c,new File("/"));
    }

    static String summary(Context c, File root) {
        StringBuilder out=new StringBuilder();
        install(c,out,root);
        power(c,out);
        sleep(out,root);
        battery(out,root);
        modules(c,out);
        K4Wifi.summary(c,out);
        exits(c,out,SETTINGS,"settings_exits");
        exits(c,out,UI,"systemui_exits");
        exits(c,out,"com.sec.android.app.launcher","launcher_exits");
        exits(c,out,"com.sec.android.app.camera","camera_exits");
        return out.length()<=12288 ? out.toString() : "state=oversize\n";
    }
}
