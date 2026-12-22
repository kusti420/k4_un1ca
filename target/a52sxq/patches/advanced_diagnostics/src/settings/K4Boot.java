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
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

/** Owner only. The disabled manifest component is the opt-in flag. */
public final class K4Boot extends BroadcastReceiver {
    private static final String TAG = "K4Boot";
    private static final String CHANNEL = "k4_restart_reminder";
    private static final int NOTICE = 0x4b3401;
    // apply.py turns this on for owner products (K4_DIAGNOSTICS_OWNER or LAB): the manifest then
    // enables the receiver, and an untouched component counts as on. Stop and Clear still disable it.
    static final boolean OWNER_DEFAULT = Boolean.parseBoolean("owner_default_off");
    // Previous boot's kernel console, readable by the system uid on this ROM.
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
        // The bootloader's own reason (reset_reason patch) first: on 6.12 sys.boot.reason says "reboot" for every reset.
        return K4BootEvidence.reason(property("sys.k4.reset_reason"), property("sys.boot.reason"),
                property("ro.boot.bootreason"));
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
        String wlan = previousWlan();
        String raw = K4BootEvidence.raw(property("sys.k4.reset_raw"));
        // Rotate alongside the twelve history entries, never on report export.
        SharedPreferences.Editor editor = p.edit();
        for (int n = 11; n > 0; n--) {
            editor.putString("device_" + n, storedFacts(p, n - 1));
        }
        editor.putString("device_0", captureFacts(c))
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

    private static String previousWlan() {
        for (String path : consoles) {
            try (InputStream input = new FileInputStream(path)) {
                return K4BootEvidence.wlan(input);
            } catch (IOException | RuntimeException e) {
                // try the next name
            }
        }
        return "unavailable";
    }

    private static String file(String path) {
        try (InputStream input = new FileInputStream(path)) {
            return K4BootEvidence.read(input);
        } catch (IOException | RuntimeException e) {
            return "unavailable";
        }
    }

    private static String lastLog(Context c) {
        String result = file("/sys/fs/pstore/pmsg-ramoops-0");
        if (!"unavailable".equals(result) && !"empty".equals(result)) return result + "\nlast_log_source=pmsg";
        try (DropBoxManager.Entry entry = c.getSystemService(DropBoxManager.class)
                .getNextEntry("SYSTEM_LAST_KMSG", bootTime() - 1)) {
            if (entry == null) return result;
            try (InputStream stream = entry.getInputStream()) {
                return (stream == null ? "empty" : K4BootEvidence.read(stream)) + "\nlast_log_source=system_last_kmsg";
            }
        } catch (IOException | RuntimeException e) {
            return result;
        }
    }

    /** Called only by the explicit report worker. Never inspect a boot outside capture. */
    static String summary(Context c) {
        boolean on = enabled(c);
        SharedPreferences p = prefs(c);
        int boot = count(c);
        boolean captured = boot >= 0 && p.getInt("boot", -1) == boot;
        String status = !on ? "off" : captured ? "unavailable" : "not_captured";
        String pstore = status, last = status;
        // Stop preserves evidence for sharing. Clear removes the matching boot marker.
        if (captured) {
            pstore = file("/sys/fs/pstore/console-ramoops-0");
            if ("unavailable".equals(pstore)) pstore = file("/sys/fs/pstore/console-ramoops");
            last = lastLog(c);
        }
        String notice = p.getString("notice", "");
        if (!captured || !notice.matches("not_needed|blocked|posted|unavailable")) notice = "not_captured";
        return "boot_capture=" + (on ? "on" : "off")
                + "\nboot_reason=" + (captured ? reason() : "unknown")
                + "\nreset_raw=" + (captured ? K4BootEvidence.raw(property("sys.k4.reset_raw")) : "unknown")
                + "\nboot_history=" + K4BootEvidence.history(p.getString("events", ""), false)
                + "\nboot_releases=" + K4BootEvidence.history(p.getString("versions", ""), true)
                + "\nboot_notice=" + notice + "\npstore=" + pstore + "\nlast_log=" + last
                + "\nprevious_boot_wlan=" + (captured ? safe(p.getString("prev_wlan", "")) : "not_captured")
                + "\nprevious_boot_reset_raw=" + (captured ? safe(p.getString("prev_reset_raw", "")) : "not_captured")
                + "\n" + factsBlock(p, 0, captured ? "current" : "last_recorded")
                + factsBlock(p, 1, "previous_recorded");
    }

    private static String safe(String v) {
        return v != null && v.matches("[a-z0-9_:,=]{1,600}") ? v : "unknown";
    }
}
