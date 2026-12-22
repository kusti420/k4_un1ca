package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.os.UserManager;
import android.provider.Settings;
import java.io.IOException;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.Map;

/** Capture only observations available to Settings. No root calls or changes to user state. */
final class K4InstallFacts {
    private static final String UNKNOWN = "unknown";
    private static final String[][] MANAGERS = {
        {"com.resukisu.resukisu", "resukisu"}, {"me.weishu.kernelsu", "kernelsu"},
        {"com.topjohnwu.magisk", "magisk"}, {"me.bmax.apatch", "apatch"}
    };

    private K4InstallFacts() {}

    // Visibility of a manager package says nothing about whether root is active.
    private static String manager(PackageManager pm) {
        String found = UNKNOWN;
        for (String[] entry : MANAGERS) {
            try {
                if (pm.getPackageInfo(entry[0], 0) == null) continue;
                if (!UNKNOWN.equals(found)) return "multiple";
                found = entry[1];
            } catch (PackageManager.NameNotFoundException hidden) {
                // An absent or hidden manager is indistinguishable here.
            }
        }
        return found;
    }

    // Count installed module descriptors, including disabled ones. A failed directory
    // read must never become a zero count. Do not follow links or read module contents.
    static String modules(Path root) throws IOException {
        if (!Files.readAttributes(root, BasicFileAttributes.class,
                LinkOption.NOFOLLOW_LINKS).isDirectory()) return UNKNOWN;
        int scanned = 0, count = 0;
        try (DirectoryStream<Path> entries = Files.newDirectoryStream(root)) {
            for (Path entry : entries) {
                if (++scanned > 1024) return UNKNOWN;
                if (entry.getFileName().toString().startsWith(".")) continue;
                BasicFileAttributes dir = Files.readAttributes(entry, BasicFileAttributes.class,
                        LinkOption.NOFOLLOW_LINKS);
                if (dir.isSymbolicLink()) return UNKNOWN;
                if (!dir.isDirectory()) continue;
                try {
                    if (!Files.readAttributes(entry.resolve("module.prop"), BasicFileAttributes.class,
                            LinkOption.NOFOLLOW_LINKS).isRegularFile()) return UNKNOWN;
                    if (++count > 999) return UNKNOWN;
                } catch (NoSuchFileException missing) {
                    // For example, an update placeholder without an installed module.
                }
            }
        }
        return Integer.toString(count);
    }

    // The timestamp-filtered history can skip an entry. Use only the release
    // stored atomically with the immediately preceding boot counter.
    static String previous(int boot, int saved, String release) {
        if (boot < 1 || saved != boot - 1 || release == null) return UNKNOWN;
        return release.matches("[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?")
                ? release : UNKNOWN;
    }

    // After K4Boot commits this boot, versions[0] is the current release. Reuse
    // only the previous release captured before that commit, never versions[1]
    // (there may have been unobserved intervening boots).
    private static String capturedPrevious(String text) {
        if (text == null || text.length() > 8192 || !K4DeviceFacts.valid(text)) return UNKNOWN;
        String prefix = "device.previous_boot_release=";
        for (String line : text.split("\n")) {
            if (line.startsWith(prefix)) {
                String value = line.substring(prefix.length());
                return value.matches("[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?")
                        ? value : UNKNOWN;
            }
        }
        return UNKNOWN;
    }

    static void collect(Context c, Map<String,String> m) {
        for (String key : new String[]{"install_type", "update_from", "previous_boot_release",
                "root_manager", "module_count", "data_state", "language", "font_scale",
                "dark_mode", "navigation"}) m.put(key, UNKNOWN);

        // A normal boot is not evidence that the installation was clean.
        try {
            if (c.getPackageManager().isDeviceUpgrading()) m.put("install_type", "update");
        } catch (RuntimeException | LinkageError unavailable) {}
        try {
            int boot = Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
            SharedPreferences p = c.getSharedPreferences("k4_restart_history", Context.MODE_PRIVATE);
            int saved = p.getInt("boot", -1);
            String old = boot > 0 && saved == boot ? capturedPrevious(p.getString("device_0", ""))
                    : previous(boot, saved, p.getString("boot_release", ""));
            if (p.getInt("boot", -1) != saved) old = UNKNOWN;
            m.put("previous_boot_release", old);
            if ("update".equals(m.get("install_type"))) m.put("update_from", old);
        } catch (RuntimeException | LinkageError unavailable) {}
        try {
            m.put("root_manager", manager(c.getPackageManager()));
        } catch (RuntimeException | LinkageError unavailable) {}
        try {
            m.put("module_count", modules(Paths.get("/data/adb/modules")));
        } catch (IOException | RuntimeException | LinkageError unavailable) {}
        try {
            // Credential-encrypted storage for this user, independent of screen lock.
            boolean unlocked = c.getSystemService(UserManager.class).isUserUnlocked();
            m.put("data_state", unlocked ? "unlocked" : "locked");
        } catch (RuntimeException | LinkageError unavailable) {}
        try {
            Configuration config = c.getResources().getConfiguration();
            int night = config.uiMode & Configuration.UI_MODE_NIGHT_MASK;
            if (night == Configuration.UI_MODE_NIGHT_YES) m.put("dark_mode", "on");
            if (night == Configuration.UI_MODE_NIGHT_NO) m.put("dark_mode", "off");
            String scale = Float.toString(config.fontScale);
            if (config.fontScale > 0 && scale.matches("[0-4][.][0-9]{1,6}"))
                m.put("font_scale", scale);
            String language = config.getLocales().get(0).getLanguage();
            if (language.matches("[a-z]{2,3}")) m.put("language", language);
        } catch (RuntimeException | LinkageError unavailable) {}
        try {
            switch (Settings.Secure.getInt(c.getContentResolver(), "navigation_mode", -1)) {
                case 0: m.put("navigation", "buttons"); break;
                case 1: m.put("navigation", "two_button"); break;
                case 2: m.put("navigation", "gestures"); break;
                default: break;
            }
        } catch (RuntimeException | LinkageError unavailable) {}
    }
}
