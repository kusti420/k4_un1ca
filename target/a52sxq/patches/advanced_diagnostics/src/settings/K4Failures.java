package com.samsung.android.settings.extended.ui;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.os.DropBoxManager;

/**
 * Export worker only: how often known kinds of failure happened lately. Fixed words, counts and
 * times. From DropBox only tags and times are read, never an entry's text; package names stay here.
 * "0" means the source was read and held none. Anything else is "unknown", "off" or "unavailable".
 */
public final class K4Failures {
    private K4Failures() {}
    private static final String NA = "unavailable", UNKNOWN = "unknown";
    private static final long DAY = 86400000L, WEEK = 7 * DAY;
    static long waitMillis = 10000;   // a hung system service must not hang the export
    static final int ENTRIES = 2000;  // above the 1000 files DropBox keeps
    // Word to DropBox tag. SYSTEM_LAST_KMSG is left out: it is saved on ordinary restarts too.
    private static final String[][] TAGS = {
        {"server_crash","system_server_crash"}, {"server_native","system_server_native_crash"},
        {"server_watchdog","system_server_watchdog"}, {"server_pre_watchdog","system_server_pre_watchdog"},
        {"server_anr","system_server_anr"}, {"server_lowmem","system_server_lowmem"},
        {"server_restart","SYSTEM_RESTART"}, {"tombstone","SYSTEM_TOMBSTONE"},
        {"system_app_crash","system_app_crash"}, {"system_app_native","system_app_native_crash"},
        {"system_app_anr","system_app_anr"}, {"other_app_crash","data_app_crash"},
        {"other_app_native","data_app_native_crash"}, {"other_app_anr","data_app_anr"}
    };
    // Word to packages. Settings, SystemUI, launcher, camera and media have their own lines.
    private static final String[][] EXITS = {
        {"phone","com.android.phone"}, {"ims","com.sec.imsservice"},
        {"bluetooth","com.android.bluetooth"}, {"nfc","com.android.nfc","com.samsung.android.nfc"},
        {"wifi_app","com.samsung.android.net.wifi.wifiguider","com.samsung.android.wifi.intelligence"},
        {"permission","com.google.android.permissioncontroller","com.samsung.android.permissioncontroller"}
    };

    private static final class Count {
        private final long now;
        int day, week, ahead;
        long newest = -1;
        Count(long now) { this.now = now; }
        void add(long stamp) {
            newest = Math.max(newest, stamp);
            long age = now - stamp;
            if (age < 0) { ahead++; return; }   // the clock went back since
            if (age <= DAY) day++;
            if (age <= WEEK) week++;
        }
        String words() {
            return "24h:" + day + ",7d:" + week + ",ahead:" + ahead
                    + ",newest:" + (newest < 0 ? "none" : K4State.time(newest));
        }
    }

    private static void put(StringBuilder out, String key, String value) {
        out.append(key).append('=').append(value).append('\n');
    }

    public static String summary(Context c) {
        return summary(c,System.currentTimeMillis());
    }

    static String summary(Context c, final long now) {
        final StringBuffer done = new StringBuffer();
        Thread worker = new Thread(() -> {
            done.append(dropBox(c, now));
            done.append(exits(c, now));
        }, "k4-failures");
        worker.setDaemon(true);
        try {
            worker.start();
            worker.join(waitMillis);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        // Each block arrives whole. A missing one is unavailable, never zero.
        String found = done.toString();
        StringBuilder out = new StringBuilder("fail_time=").append(K4State.time(now)).append('\n');
        if (!found.startsWith("fail_box=")) put(out,"fail_box",NA);
        out.append(found);
        if (!found.contains("fail_exit_")) put(out,"fail_exits",NA);
        return out.toString();
    }

    private static String dropBox(Context c, long now) {
        StringBuilder out = new StringBuilder();
        DropBoxManager box;
        long since;
        try {
            box = c.getSystemService(DropBoxManager.class);
            try (DropBoxManager.Entry first = box.getNextEntry(null,0)) {
                since = first == null ? -1 : first.getTimeMillis();
            }
        } catch (RuntimeException | LinkageError failure) {
            put(out,"fail_box",NA);
            for (String[] row : TAGS) put(out,"fail_" + row[0],NA);
            return out.toString();
        }
        // A box that always holds the boot entry but returns nothing was cleared or is denied.
        put(out,"fail_box",since < 0 ? "empty" : "read");
        put(out,"fail_box_since",since < 0 ? UNKNOWN : K4State.time(since));
        int left = ENTRIES;
        for (String[] row : TAGS) {
            String value = UNKNOWN;
            if (since >= 0) {
                try {
                    Count count = new Count(now);
                    long after = 0;
                    boolean whole = false;
                    while (left > 0) {
                        try (DropBoxManager.Entry entry = box.getNextEntry(row[1],after)) {
                            if (entry == null) { whole = true; break; }
                            left--;
                            if (entry.getTimeMillis() <= after) break;
                            after = entry.getTimeMillis();
                            count.add(after);
                        }
                    }
                    // Oldest first: a walk that stopped early is missing the newest ones.
                    if (!whole) value = NA;
                    else if (count.newest < 0 && !box.isTagEnabled(row[1])) value = "off";
                    else value = count.words();
                } catch (RuntimeException | LinkageError failure) {
                    value = NA;
                }
            }
            put(out,"fail_" + row[0],value);
        }
        return out.toString();
    }

    // Android keeps the last exits of each package over restarts; "since" is the oldest it returned.
    private static String exits(Context c, long now) {
        StringBuilder out = new StringBuilder();
        for (String[] row : EXITS) {
            String value;
            try {
                ActivityManager am = c.getSystemService(ActivityManager.class);
                Count count = new Count(now);
                long since = -1;
                for (int p = 1; p < row.length; p++) {
                    long oldest = -1;
                    for (ApplicationExitInfo exit : am.getHistoricalProcessExitReasons(row[p],0,0)) {
                        long stamp = exit.getTimestamp();
                        if (oldest < 0 || stamp < oldest) oldest = stamp;
                        int reason = exit.getReason();
                        if (reason == ApplicationExitInfo.REASON_CRASH
                                || reason == ApplicationExitInfo.REASON_CRASH_NATIVE
                                || reason == ApplicationExitInfo.REASON_ANR) count.add(stamp);
                    }
                    since = Math.max(since,oldest);   // the shortest history of the two
                }
                value = since < 0 ? "no_records" : count.words() + ",since:" + K4State.time(since);
            } catch (RuntimeException | LinkageError failure) {
                value = NA;
            }
            put(out,"fail_exit_" + row[0],value);
        }
        return out.toString();
    }
}
