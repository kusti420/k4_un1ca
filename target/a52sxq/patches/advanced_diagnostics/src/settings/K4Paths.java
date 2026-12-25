package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.DropBoxManager;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.provider.Settings;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;

/**
 * Owner of the kept result of all action paths. Works only when SystemUI hands over its steps while
 * recording, or when the user opens the page or makes a report. Never on main, one at a time.
 */
final class K4Paths {
    private K4Paths() {}
    private static final String STORE = "k4_paths", TOMBS = "SYSTEM_TOMBSTONE_PROTO_WITH_HEADERS";
    private static final long WINDOW = 10*60000L;   // a crash record belongs to a try this long after it
    static long limitMillis = 20000;
    static String logcat = "/system/bin/logcat";

    private static SharedPreferences store(Context c) {
        return c.createDeviceProtectedStorageContext().getSharedPreferences(STORE,Context.MODE_PRIVATE);
    }

    interface Lines<T> { T read(BufferedReader reader) throws IOException; }
    /** Half a log would make a try look failed: one that did not end well counts as not read, and the book says so. */
    private static <T> T log(K4PathBook book, String what, Lines<T> to, T none, String... command) {
        try {
            Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
            Thread limit = new Thread(() -> {
                try { if (!process.waitFor(limitMillis,TimeUnit.MILLISECONDS)) process.destroyForcibly(); }
                catch (InterruptedException finished) { /* the read is over */ }
            },"k4paths-limit");
            limit.start();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream(),StandardCharsets.UTF_8))) {
                T got = to.read(reader);
                if (reader.readLine() != null) { book.unread.add("the end of "+what); return got; }
                if (process.waitFor(5,TimeUnit.SECONDS) && process.exitValue() == 0) return got;
            } finally { limit.interrupt(); process.destroy(); }
        } catch (InterruptedException stopped) { Thread.currentThread().interrupt();   // not read: said below
        } catch (IOException | RuntimeException unavailable) { /* not read: said below */ }
        book.unread.add(what);
        return none;
    }

    /** -1: not installed, -2: could not be asked, which the book says. */
    private static int appId(Context c, String name, K4PathBook book, String what) {
        try { return c.getPackageManager().getPackageUid(name,0)%100000; }
        catch (PackageManager.NameNotFoundException absent) { return -1; }   // it cannot have written anything
        catch (RuntimeException unavailable) { book.unread.add(what); return -2; }   // said in the report
    }

    private static String rom() {
        String v = SemSystemProperties.get("ro.build.version.rom_release");
        return v != null && v.matches("[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?") ? v : "unknown";
    }

    /** Adds what is new since the last time and stores the result. */
    static synchronized K4PathBook update(Context c, Bundle steps) {
        SharedPreferences p = store(c);
        long now = SystemClock.elapsedRealtime(), boot = System.currentTimeMillis()-now, slept = now-SystemClock.uptimeMillis();
        int count = Math.max(0,Settings.Global.getInt(c.getContentResolver(),Settings.Global.BOOT_COUNT,0));
        K4PathBook book = K4PathBook.parse(p.getString("book",null));
        if (steps == null) { book.unread.add("the steps SystemUI recorded and the logs that belong to them"); return book; }
        if (steps.getInt("paths_lost",0) > 0) book.unread.add("steps that SystemUI could not store or read back");
        if (steps.getString("paths") == null) return book;   // nothing recorded since the start
        long before = steps.getLong("paths_previous_start",-1);
        String older = steps.getString("paths_previous");
        if (before <= 0 && older != null && !older.isEmpty()) book.unread.add("the steps from before the last start");
        if (before > 0) book.add(K4PathLog.journal(steps.getString("paths_previous"),
            new K4PathLog.Clock(steps.getString("paths_previous"),Math.max(0,count-1),before*1000),-1,0),"unknown");
        K4PathLog.Clock clock = new K4PathLog.Clock(steps.getString("paths"),count,boot);
        book.add(K4PathLog.journal(steps.getString("paths"),clock,now,slept),rom());
        // What the user did while recording was off is none of the report's business.
        long since = K4PathLog.recordingSince(steps.getString("paths"));
        SharedPreferences.Editor edit = p.edit();
        if (since < 0) { edit.putString("book",book.text()).apply(); return book; }
        // Only what the last read has not seen. After a change of the clock "since" means nothing to logcat: read all once.
        long from = Math.max(since,p.getLong("camera_boot",-1) == clock.count ? p.getLong("camera_next",0) : 0), wall = Math.max(0,clock.base(from)+from-2000);
        List<String> command = new ArrayList<>(List.of(logcat,"-d","-b","main","-v","epoch","-v","uid"));
        if (!clock.changedAfter(from)) command.addAll(List.of("-T",String.format(Locale.ROOT,"%d.%03d",wall/1000,wall%1000)));
        command.add("-s");
        command.addAll(List.of(K4PathLog.TAGS));
        int app = appId(c,"com.sec.android.app.camera",book,"the camera log");
        // Without a result nothing is marked as seen, so the next time reads the same part again.
        K4PathLog.Shots shots = app == -2 ? null : log(book,"the camera log",r -> K4PathLog.camera(r,clock,from,now,app),null,command.toArray(new String[0]));
        if (shots != null) {
            book.add(shots.runs,rom());
            edit.putLong("camera_boot",clock.count).putLong("camera_next",shots.next);
        }
        if (p.getInt("boot_read",-1) != count) {
            List<K4PathRun> starts = log(book,"the log of this start",r -> K4PathLog.boot(r,boot,count),null,logcat,"-d","-b","events","-v","epoch");
            if (starts != null) {
                for (K4PathRun r : starts) if (r.open()) r.close(K4PathRun.UNKNOWN,"none",r.last());
                book.add(starts,rom());
                edit.putInt("boot_read",count);
            }
        }
        edit.putString("book",book.text()).apply();
        return book;
    }

    static synchronized void clear(Context c) {
        if (!store(c).edit().clear().commit()) throw new IllegalStateException("Action paths not cleared");
    }

    private static Bundle ask(Context c) {
        try { return K4Report.request(c,"paths"); }
        catch (android.os.RemoteException | RuntimeException | LinkageError unavailable) { return null; }   // update() says it
    }

    /** The card "What happened": the lead, then the steps. */
    static String page(Context c, String language) {
        try {
            K4PathBook book = update(c,ask(c));
            String steps = K4PathText.steps(book,language);
            return K4PathText.lead(book,language,java.time.ZoneId.systemDefault())+(steps.isEmpty() ? "" : "\n\n"+steps
                +(steps.contains("(") ? "\n"+K4PathText.word("s_brackets",language) : "")
                +(book.unread.isEmpty() ? "" : "\n\n"+K4PathText.word("s_unread",language)));
        } catch (RuntimeException | LinkageError unavailable) { return K4PathText.word("s_unread",language); }   // not "nothing recorded"
    }

    /** what_happened.txt and paths.txt. */
    static String[] export(Context c) {
        K4PathBook book = update(c,ask(c));
        StringBuilder open = new StringBuilder(book.text());
        open.setLength(open.length()-"END\n".length());
        for (K4PathRun r : book.open) open.append("open ").append(r.line()).append('\n');
        K4PathRun r = book.headline();
        if (r != null) open.append(book.cause(r)).append('\n');
        return new String[]{K4PathText.report(book,facts(c),r == null ? "" : crash(c,book,r),causes(c,book)),open+"END\n"};
    }

    /** The record of a process that served one of the recorded pictures: joined by its process number. */
    private static String crash(Context c, K4PathBook book, K4PathRun r) {
        Set<Integer> pids = new HashSet<>();
        if ("photo".equals(r.action.name) || "text_scan".equals(r.action.name)) {
            pids.add(r.pid);
            for (K4PathRun h : book.entries.get("camera_hal").bad) pids.add(h.pid);
            for (K4PathRun h : book.open) if ("camera_hal".equals(h.action.name)) pids.add(h.pid);
        }
        pids.remove(0);
        if (pids.isEmpty()) return "";
        try {
            DropBoxManager box = c.getSystemService(DropBoxManager.class);
            long after = r.begin();
            int damaged = 0;
            for (int i = 0; i < 10; i++) try (DropBoxManager.Entry entry = box.getNextEntry(TOMBS,after)) {
                if (entry == null || entry.getTimeMillis() > r.begin()+WINDOW)
                    return damaged == 0 ? "" : "none readable for this action; damaged or empty records of that time: "+damaged+"\n";
                after = Math.max(after+1,entry.getTimeMillis());
                K4Tomb t = entry.getInputStream() == null ? null : K4Tomb.entry(entry.getInputStream());
                if (t == null) damaged++;
                if (t != null && pids.contains(t.pid)) return "time="+K4PathBook.time(entry.getTimeMillis())+" "+(t.pid == r.pid ? "process=camera_app " : "process=camera_service ")+t.text();
            }
        } catch (IOException | RuntimeException | LinkageError unavailable) { return "could not be read\n"; }   // stands in the report
        return "none among the first ten records of that time, the others were not looked at\n";
    }

    private static String causes(Context c, K4PathBook book) {
        // SystemUI is ours and has a user id of its own.
        int ours = appId(c,"com.android.systemui",book,"SystemUI's cause lines");
        return log(book,"the system's cause lines",r -> K4PathLog.causes(r,ours),"could not be read\n",logcat,"-d","-b","main,system","-v","epoch","-v","uid","-s","K4CAUSE:W");
    }

    private static final String[] CHANGES = {"kernel_running","kernel_selected","module_count","bootloader","baseband","csc"};
    /** The questions a person would be asked first. */
    private static String facts(Context c) {
        Map<String,String> device = fields(K4DeviceFacts.summary(c));
        StringBuilder s = new StringBuilder("Phone\nrom="+rom()+"\n");
        for (String key : new String[]{"kernel_running","kernel_variant","firmware_family","bit","csc","omc","country","sim_mode","module_count"})
            s.append(key).append('=').append(device.getOrDefault(key,"unknown")).append('\n');
        s.append("\nWhat changed before (newest first, only starts while recording was on)\n");
        int before = s.length();
        try {
            SharedPreferences p = K4Boot.history(c);
            String[] versions = p.getString("versions","").split(",");
            for (int i = 0; i+1 < 12; i++) {
                String when = i < versions.length ? versions[i] : "", then = i+1 < versions.length ? versions[i+1] : "";
                String a = after(when), b = after(then), at = when.matches("[0-9]{9,11}:.*") ? K4PathBook.time(Long.parseLong(when.substring(0,when.indexOf(':')))*1000) : "unknown";
                if (!a.isEmpty() && !b.isEmpty() && !a.equals(b)) s.append(at).append(" rom ").append(b).append(" -> ").append(a).append('\n');
                Map<String,String> x = fields(p.getString("device_"+i,"")), y = fields(p.getString("device_"+(i+1),""));
                for (String key : CHANGES) if (x.containsKey(key) && y.containsKey(key) && !x.get(key).equals(y.get(key)))
                    s.append(at).append(' ').append(key).append(' ').append(y.get(key)).append(" -> ").append(x.get(key)).append('\n');
            }
        } catch (RuntimeException | LinkageError unavailable) { s.append("start history could not be read\n"); }   // stands in the report
        for (String[] row : K4State.GOOD_LOCK) {
            try {
                PackageInfo info = c.getPackageManager().getPackageInfo("com.samsung."+row[1],0);
                s.append(K4PathBook.time(info.lastUpdateTime)).append(" goodlock_").append(row[0])
                    .append(info.lastUpdateTime == info.firstInstallTime ? " installed\n" : " updated\n");
            } catch (PackageManager.NameNotFoundException | RuntimeException absent) { /* not there */ }
        }
        if (s.length() == before) s.append("no change recorded\n");
        return s.toString();
    }
    private static String after(String version) {
        String v = version.substring(version.indexOf(':')+1);
        return v.matches("[0-9.]{3,20}(-degoogled)?") ? v : "";
    }
    private static Map<String,String> fields(String text) {
        Map<String,String> out = new HashMap<>();
        for (String line : text == null ? new String[0] : text.split("\n")) {
            int cut = line.indexOf('=');
            if (cut > 7 && line.startsWith("device.") && line.substring(cut+1).matches("[A-Za-z0-9._,:/ -]{1,80}")) out.put(line.substring(7,cut),line.substring(cut+1));
        }
        return out;
    }
}
