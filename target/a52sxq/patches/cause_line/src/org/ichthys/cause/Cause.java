package org.ichthys.cause;

import android.app.ApplicationExitInfo;
import android.util.Log;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Pattern;

/** One line that names the cause of a failure. Format and rules: K4CAUSE version 1 in ../README.md. Never throws, never blocks. */
public final class Cause {
    private static final String TAG = "K4CAUSE";
    private static final long REPEAT_NS = 600_000_000_000L, HOUR_NS = 3600_000_000_000L;
    private static final int PER_HOUR = 20, MAX = 120;

    /** Apart, so that Cause has no static initializer that could throw into a caller (see Dump.P). */
    private static final class Said {
        static final ConcurrentHashMap<String, Long> AT = new ConcurrentHashMap<>();
        static final AtomicInteger COUNT = new AtomicInteger();
        static volatile long hour = System.nanoTime();
    }

    /** Compiled at the first failure, not when a process starts. */
    private static final class Mask {
        static final Pattern QUOTED = Pattern.compile("\"[^\"]*\"|'[^']*'");
        static final Pattern MAC = Pattern.compile("(?i)(?<![0-9a-f:])[0-9a-f]{2}(?::[0-9a-f]{2}){5}(?![0-9a-f:])");
        static final Pattern IP6 = Pattern.compile("(?i)(?<![0-9a-z_:])(?:[0-9a-f]{1,4}:){3,7}(?::?[0-9a-f]{1,4})?(?![0-9a-z_])|(?<![0-9a-z_:])[0-9a-f]{1,4}::(?=[0-9a-f:]*\\d)[0-9a-f:]++(?![0-9a-z_])");
        static final Pattern IP4 = Pattern.compile("(?<![\\d.])\\d{1,3}(?:\\.\\d{1,3}){3}(?![\\d.])");
        static final Pattern MAIL = Pattern.compile("[\\w.+-]+@[A-Za-z][\\w-]*\\.[A-Za-z]\\w*");
        static final Pattern FILE = Pattern.compile("(?:/sdcard|/storage|/data/media|/mnt/user)/[^\\s:)]*");
        static final Pattern NUMBER = Pattern.compile("\\+?\\d[\\d ()-]{5,}\\d");
        static final Pattern OTHER = Pattern.compile("[^A-Za-z0-9._:/@+,()#>$-]+");
    }

    private Cause() {}

    static String clean(String v, boolean time) {
        if (v == null) return "unknown";
        if (v.length() > 1000) v = v.substring(0, 1000);
        v = Mask.QUOTED.matcher(v).replaceAll("#");
        v = Mask.FILE.matcher(v).replaceAll("/storage/#");
        v = Mask.MAIL.matcher(v).replaceAll("#mail");
        v = Mask.MAC.matcher(v).replaceAll("#mac");
        v = Mask.IP4.matcher(v).replaceAll("#ip");
        if (!time) {
            v = Mask.IP6.matcher(v).replaceAll("#ip");
            v = Mask.NUMBER.matcher(v).replaceAll("#");
        }
        v = Mask.OTHER.matcher(v.trim()).replaceAll("_");
        if (v.isEmpty()) return "unknown";
        return v.length() > MAX ? v.substring(0, MAX - 3) + "..." : v;
    }

    static String line(String action, String step, String expected, String got, String waitingOn, long sinceMs, String lastGood, String src) {
        return TAG + " action=" + clean(action, false) + " step=" + clean(step, false) + " expected=" + clean(expected, false)
                + " got=" + clean(got, false) + " waiting_on=" + clean(waitingOn, false) + " since=" + (sinceMs < 0 ? "unknown" : Long.toString(sinceMs))
                + " last_good=" + clean(lastGood, true) + " src=" + clean(src, false);
    }

    static boolean allowed(String action, String step, String src, long now) {
        if (now - Said.hour > HOUR_NS) { Said.hour = now; Said.COUNT.set(0); Said.AT.clear(); }
        String key = action + ' ' + step + ' ' + src;
        Long before = Said.AT.get(key);
        if (before != null && now - before < REPEAT_NS) return false;
        if (Said.COUNT.incrementAndGet() > PER_HOUR) return false;
        Said.AT.put(key, now);
        return true;
    }

    /** Writes the line, or nothing for a repeat. Returns what was written, null otherwise. */
    public static String say(String action, String step, String expected, String got, String waitingOn, long sinceMs, String lastGood, String src) {
        try {
            if (!allowed(action, step, src, System.nanoTime())) return null;
            String l = line(action, step, expected, got, waitingOn, sinceMs, lastGood, src);
            Log.w(TAG, l);
            return l;
        } catch (Throwable t) {
            return null; // a broken report must not break what it reports on
        }
    }

    /** A process that ends as "low memory" while the user sees it. Called before the reason is stored, so only once. */
    public static void exit(ApplicationExitInfo info, Integer reason) {
        try {
            if (reason == null || reason != ApplicationExitInfo.REASON_LOW_MEMORY || info.getReason() == ApplicationExitInfo.REASON_LOW_MEMORY) return;
            int seen = info.getImportance();
            if (seen != 100 && seen != 200) return; // RunningAppProcessInfo: foreground, visible
            say("low_memory_kill", info.getProcessName() + "/process", "running", "killed_by_lmkd(rss_" + info.getRss() / 1024 + "MB)",
                    "none", -1, null, "cause_line");
        } catch (Throwable t) { /* see say() */ }
    }
}
