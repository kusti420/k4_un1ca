package com.samsung.android.settings.extended.ui;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.DropBoxManager;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

/** Owner only. The disabled manifest component is the opt-in flag. */
public final class K4Boot extends BroadcastReceiver {
    private static final String TAG = "K4Boot";
    private static final String CHANNEL = "k4_restart_reminder";
    private static final int NOTICE = 0x4b3401;
    // apply.py turns this on for owner products (K4_DIAGNOSTICS_OWNER or LAB): the manifest then
    // enables the receiver, and an untouched component counts as on. Stop and Clear still disable it.
    static final boolean OWNER_DEFAULT = Boolean.parseBoolean("owner_default_off");
    private static final int CONSOLE = 12000;
    // Direct console read. The shipped policy refuses it to system_app; savedConsole() is the usual source.
    static String[] consoles = {"/sys/fs/pstore/console-ramoops-0", "/sys/fs/pstore/console-ramoops"};

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("k4_restart_history", Context.MODE_PRIVATE);
    }

    static boolean enabled(Context c) {
        if (android.os.Process.myUid() != 1000) return false;
        int state = c.getPackageManager().getComponentEnabledSetting(new ComponentName(c, K4Boot.class));
        return state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                || (OWNER_DEFAULT && state == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT);
    }

    static synchronized void enable(Context c, boolean on) {
        if (android.os.Process.myUid() != 1000) throw new IllegalStateException("Owner only");
        c.getPackageManager().setComponentEnabledSetting(new ComponentName(c, K4Boot.class),
                on ? PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                   : PackageManager.COMPONENT_ENABLED_STATE_DISABLED, PackageManager.DONT_KILL_APP);
        if (!on) {
            try {
                c.getSystemService(NotificationManager.class).cancel(TAG, NOTICE);
            } catch (RuntimeException e) {
                Log.w(TAG, "Reminder cancellation unavailable");
            }
        }
    }

    /** K4Paths reads what changed between starts. */
    static SharedPreferences history(Context c) { return prefs(c); }

    static synchronized void clear(Context c) {
        enable(c, false);
        if (!prefs(c).edit().clear().commit()) throw new IllegalStateException("History clear failed");
    }

    private static int count(Context c) {
        return Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
    }

    private static long bootTime() {
        return System.currentTimeMillis() - SystemClock.elapsedRealtime();
    }

    private static String property(String key) {
        try {
            String value = SemSystemProperties.get(key);
            return value == null ? "" : value;
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Restart property unavailable");
            return "";
        }
    }

    private static String reason() {
        // Android's own reason, unless k4_reset_reason proved a reset: on 6.12 it says "reboot" for every reset.
        return K4BootEvidence.why(property("sys.k4.reset_verdict"),
                K4BootEvidence.reason(property("sys.boot.reason"), property("ro.boot.bootreason")));
    }

    @Override public void onReceive(Context c, Intent i) {
        if (i == null || !Intent.ACTION_BOOT_COMPLETED.equals(i.getAction())) return;
        try {
            record(c);
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Restart capture failed");
        }
    }

    // Small counters plus one bounded read of the previous boot's kernel console for fixed
    // Wi-Fi and subsystem restart signatures, so a report exported after a reboot still shows
    // what happened before it. No work scheduled, no raw lines kept.
    private static synchronized void record(Context c) {
        if (!enabled(c)) return;
        SharedPreferences p = prefs(c);
        int boot = count(c);
        if (boot >= 0 && boot == p.getInt("boot", -1)) return;
        String why = reason();
        String version = K4BootEvidence.release(property("ro.build.version.rom_release"));
        String stamp = bootTime() / 1000 + ":";
        String events = K4BootEvidence.history(stamp + why + "," + p.getString("events", ""), false);
        String versions = K4BootEvidence.history(stamp + version + "," + p.getString("versions", ""), true);
        String notice = K4BootEvidence.unexpected(why) ? remind(c) : "not_needed";
        Console console = savedConsole(c);
        String wlan = previousWlan(console);
        String tail = console == null ? "" : K4BootEvidence.console(console.text, CONSOLE);
        String raw = K4BootEvidence.raw(property("sys.k4.reset_raw"));
        // Rotate alongside the twelve history entries, never on report export.
        SharedPreferences.Editor editor = p.edit();
        for (int n = 11; n > 0; n--) {
            editor.putString("device_" + n, storedFacts(p, n - 1));
        }
        // Bound to this boot by "boot" below; DropBox drops its copy after a few days of uptime.
        editor.putString("device_0", captureFacts(c))
                .putString("console", tail).putString("console_tag", console == null ? "" : console.tag)
                .putInt("boot", boot).putString("boot_release", version).putString("events", events)
                .putString("versions", versions).putString("notice", notice)
                .putString("prev_wlan", wlan).putString("prev_reset_raw", raw).apply();
    }

    // Empty denotes a boot before this collector existed. Failed captures keep
    // their position with an explicit unknown, so comparisons cannot skip gaps.
    private static String checkedFacts(String text) {
        return text != null && !text.isEmpty() && text.length() <= 8192
                && K4DeviceFacts.valid(text) ? text : "unknown";
    }

    private static String captureFacts(Context c) {
        try {
            return checkedFacts(K4DeviceFacts.summary(c));
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Boot device facts unavailable");
            return "unknown";
        }
    }

    private static String storedFacts(SharedPreferences p, int index) {
        try {
            String text = p.getString("device_" + index, "");
            return "".equals(text) ? "" : checkedFacts(text);
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Stored boot device facts unavailable");
            return "unknown";
        }
    }

    private static String factsBlock(SharedPreferences p, int index, String status) {
        String text = storedFacts(p, index);
        String prefix = index == 0 ? "boot_device_" : "previous_boot_device_";
        if (text.isEmpty()) return prefix + "capture=not_captured\n";
        if ("unknown".equals(text)) return prefix + "capture=unknown\n";
        StringBuilder out = new StringBuilder(prefix).append("capture=").append(status).append('\n');
        for (String line : text.split("\n")) {
            if (line.startsWith("device.param_byte0=")) continue; // stored by an older build
            out.append(prefix).append(line.substring("device.".length())).append('\n');
        }
        return out.toString();
    }

    private static String[] reminderText(Context c) {
        java.util.Locale locale = c.getResources().getConfiguration().getLocales().get(0);
        switch (locale == null ? "" : locale.getLanguage()) {
            case "ar": return new String[]{"عمليات إعادة التشغيل غير المتوقعة", "إعادة تشغيل غير متوقعة", "هل تريد حفظ تقرير تشخيصي؟"};
            case "de": return new String[]{"Unerwartete Neustarts", "Unerwarteter Neustart", "Diagnosebericht speichern?"};
            case "es": return new String[]{"Reinicios inesperados", "Reinicio inesperado", "¿Guardar un informe de diagnóstico?"};
            case "fr": return new String[]{"Redémarrages inattendus", "Redémarrage inattendu", "Enregistrer un rapport de diagnostic ?"};
            case "ja": return new String[]{"予期しない再起動", "予期しない再起動", "診断レポートを保存しますか？"};
            case "ru": return new String[]{"Неожиданные перезагрузки", "Неожиданная перезагрузка", "Сохранить диагностический отчёт?"};
            case "tr": return new String[]{"Beklenmeyen yeniden başlatmalar", "Beklenmeyen yeniden başlatma", "Tanılama raporu kaydedilsin mi?"};
            default: return new String[]{"Unexpected restarts", "Unexpected restart", "Save a diagnostic report?"};
        }
    }

    private static String remind(Context c) {
        try {
            NotificationManager m = c.getSystemService(NotificationManager.class);
            if (!m.areNotificationsEnabled()) return "blocked";
            String[] text = reminderText(c);
            NotificationChannel channel = new NotificationChannel(CHANNEL,
                    text[0], NotificationManager.IMPORTANCE_LOW);
            channel.setSound(null, null);
            channel.enableVibration(false);
            channel.setShowBadge(false);
            m.createNotificationChannel(channel);
            if (m.getNotificationChannel(CHANNEL).getImportance() == NotificationManager.IMPORTANCE_NONE)
                return "blocked";
            Intent open = new Intent().setClassName(c,
                    "com.samsung.android.settings.extended.ui.K4DiagnosticsActivity");
            PendingIntent action = PendingIntent.getActivity(c, NOTICE, open, PendingIntent.FLAG_IMMUTABLE);
            Notification n = new Notification.Builder(c, CHANNEL)
                    .setSmallIcon(android.R.drawable.stat_notify_error)
                    .setContentTitle(text[1])
                    .setContentText(text[2])
                    .setContentIntent(action).setAutoCancel(true).setOnlyAlertOnce(true)
                    .setVisibility(Notification.VISIBILITY_SECRET).build();
            m.notify(TAG, NOTICE, n);
            return "posted";
        } catch (RuntimeException e) {
            Log.w(TAG, "Reminder unavailable");
            return "unavailable";
        }
    }

    private static String previousWlan(Console console) {
        for (String path : consoles) {
            try (InputStream input = new FileInputStream(path)) {
                return K4BootEvidence.wlan(input);
            } catch (IOException | RuntimeException e) {
                // try the next name
            }
        }
        if (console != null) {
            try {
                return K4BootEvidence.wlan(new ByteArrayInputStream(console.text.getBytes(StandardCharsets.UTF_8)));
            } catch (IOException | RuntimeException e) {
                Log.w(TAG, "Saved console unreadable");
            }
        }
        return "unavailable";
    }

    private static final class Console {
        final String tag, text;

        Console(String tag, String text) {
            this.tag = tag;
            this.text = text;
        }
    }

    /**
     * The kernel console of the boot before this one. pstore and last_kmsg are closed to system_app, but system_server
     * copies their end to DropBox as SYSTEM_LAST_KMSG_<date>_<reason>, right after this boot's SYSTEM_BOOT. DropBox
     * stamps increase in the order of writing, so only an entry just after the newest SYSTEM_BOOT of this boot counts:
     * an older one belongs to an earlier reset. Null means unknown.
     */
    private static Console savedConsole(Context c) {
        try {
            DropBoxManager box = c.getSystemService(DropBoxManager.class);
            long started = -1, after = bootTime() - 2000;
            for (int n = 0; n < 16; n++) {
                try (DropBoxManager.Entry entry = box.getNextEntry("SYSTEM_BOOT", after)) {
                    if (entry == null) break;
                    started = after = entry.getTimeMillis();
                }
            }
            if (started < 0) return null;
            after = started;
            for (int n = 0; n < 64; n++) {
                try (DropBoxManager.Entry entry = box.getNextEntry(null, after)) {
                    if (entry == null || entry.getTimeMillis() > started + 60000) break;
                    after = entry.getTimeMillis();
                    String tag = entry.getTag();
                    if (!tag.startsWith("SYSTEM_LAST_KMSG")) continue;
                    try (InputStream stream = entry.getInputStream()) {
                        String text = stream == null ? "" : whole(stream);
                        if (!text.isEmpty()) {
                            tag = tag.replaceAll("\\s", "");
                            return new Console(tag.matches("[A-Za-z0-9_]{1,80}") ? tag : "unknown", text);
                        }
                    }
                }
            }
        } catch (IOException | RuntimeException e) {
            Log.w(TAG, "Saved console unavailable");
        }
        return null;
    }

    private static String whole(InputStream stream) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] block = new byte[8192];
        for (int n; (n = stream.read(block)) >= 0;) {
            // system_server keeps at most 192 KiB; anything far larger is not its entry.
            if (out.size() + n > 1024 * 1024) return "";
            out.write(block, 0, n);
        }
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }

    private static String file(String path) {
        try (InputStream input = new FileInputStream(path)) {
            return K4BootEvidence.read(input);
        } catch (IOException | RuntimeException e) {
            return "unavailable";
        }
    }

    private static String signatures(Console console) {
        try {
            return K4BootEvidence.read(new ByteArrayInputStream(console.text.getBytes(StandardCharsets.UTF_8)));
        } catch (IOException | RuntimeException e) {
            return "unavailable";
        }
    }

    private static String lastLog(Console console) {
        String result = file("/sys/fs/pstore/pmsg-ramoops-0");
        if (!"unavailable".equals(result) && !"empty".equals(result)) return result + "\nlast_log_source=pmsg";
        return console == null ? result : signatures(console) + "\nlast_log_source=system_last_kmsg";
    }

    /** Called only by the explicit report worker. Never inspect a boot outside capture. */
    static String summary(Context c) {
        boolean on = enabled(c);
        SharedPreferences p = prefs(c);
        int boot = count(c);
        boolean captured = boot >= 0 && p.getInt("boot", -1) == boot;
        String status = !on ? "off" : captured ? "unavailable" : "not_captured";
        String pstore = status, last = status;
        // Exporting is the owner's request. After Stop only the boot already captured is still read; after Clear nothing.
        boolean stopped = c.getPackageManager().getComponentEnabledSetting(new ComponentName(c, K4Boot.class))
                == PackageManager.COMPONENT_ENABLED_STATE_DISABLED;
        Console console = (stopped && !captured) || android.os.Process.myUid() != 1000 ? null : savedConsole(c);
        // Stop preserves evidence for sharing. Clear removes the matching boot marker.
        if (captured) {
            pstore = file("/sys/fs/pstore/console-ramoops-0");
            if ("unavailable".equals(pstore)) pstore = file("/sys/fs/pstore/console-ramoops");
            if ("unavailable".equals(pstore) && console != null) {
                pstore = signatures(console) + "\npstore_source=system_last_kmsg";
            }
            last = lastLog(console);
        }
        String wlan = captured ? safe(p.getString("prev_wlan", "")) : "not_captured";
        // The capture can run before system_server has saved the console.
        if (console != null && "unavailable".equals(wlan)) wlan = previousWlan(console);
        String notice = p.getString("notice", "");
        if (!captured || !notice.matches("not_needed|blocked|posted|unavailable")) notice = "not_captured";
        String out = "boot_capture=" + (on ? "on" : "off")
                + "\nboot_reason=" + (captured ? reason() : "unknown")
                + "\nboot_history=" + K4BootEvidence.history(p.getString("events", ""), false)
                + "\nboot_releases=" + K4BootEvidence.history(p.getString("versions", ""), true)
                + "\nboot_notice=" + notice + "\npstore=" + pstore + "\nlast_log=" + last
                + "\nprevious_boot_wlan=" + wlan
                + "\nprevious_boot_reset_raw=" + (captured ? safe(p.getString("prev_reset_raw", "")) : "not_captured")
                + "\n" + factsBlock(p, 0, captured ? "current" : "last_recorded")
                + factsBlock(p, 1, "previous_recorded")
                + K4BootEvidence.resetFacts(K4Boot::property,
                        System.getProperty("os.version", ""));   // uname -r
        // K4Report refuses a boot section over 32768 characters: the console takes only what is left.
        int room = Math.min(CONSOLE, 32000 - out.length());
        String tail = captured ? p.getString("console", "") : "";
        String tag = captured ? p.getString("console_tag", "") : "";
        if (tail.isEmpty() && console != null) {
            tail = K4BootEvidence.console(console.text, room);
            tag = console.tag;
        }
        return out + consoleBlock(tag, tail, room, stopped);
    }

    private static String consoleBlock(String tag, String tail, int room, boolean stopped) {
        StringBuilder lines = new StringBuilder();
        // console() puts the number of lines it left out first.
        String[] stored = tail.split("\n");
        String omitted = stored[0].matches("[0-9]{1,7}") ? stored[0] : "unknown";
        int first = stored.length, used = 0;
        while (first > 1 && stored[first - 1].matches("[a-zA-Z0-9._,:@=-]+")
                && used + stored[first - 1].length() + 22 <= room) used += stored[--first].length() + 22;
        for (int n = first; n < stored.length; n++) {
            lines.append("previous_console_").append(n - first + 1).append('=').append(stored[n]).append('\n');
        }
        String state = !"unknown".equals(omitted) ? "captured" : stopped ? "off" : "unknown";
        return "last_kmsg_entry=" + (tag.matches("[A-Za-z0-9_]{1,80}") ? tag : "unknown")
                + "\nprevious_console=" + state
                + ("unknown".equals(omitted) ? "" : "\nconsole_lines_omitted=" + omitted)
                + (lines.length() > 0 ? "\nprevious_console_encoding=space:_,slash::,plus:@,other:-" : "")
                + "\n" + lines;
    }

    private static String safe(String v) {
        return v != null && v.matches("[a-z0-9_:,=]{1,600}") ? v : "unknown";
    }
}
