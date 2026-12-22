package com.android.providers.settings;

import android.util.Log;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Least-privilege read gate for this ROM's own Settings keys (the IchthysOS isIchthysAllowlist idea). A key that is
 * not declared in Settings.java is readable by every app by name and shows up in enumeration; the keys below hold
 * the state of optional ROM features, so to an app that is not a system app, not platform-signed and not a system
 * uid they read as ABSENT (a null value, and no row in a list), the same as a key that does not exist.
 * The decision is split in two so the host test can run it: {@link #isGated} (the name) and {@link #isUntrusted}
 * (the caller); SettingsProvider.smali (customize.sh) supplies the caller's uid and its ApplicationInfo flags.
 */
public final class K4ReadGate {
    private K4ReadGate() {}

    static final String[] PREFIXES = {"k4_", "ichthys_", "qs_notes_"};

    /**
     * Port-added keys that do not follow a prefix (absent from the stock SM-S942B_EUX firmware: framework.jar,
     * SettingsProvider, SystemUI, Settings, services.jar), hidden by exact name.
     */
    static final String[] EXACT = {
        "qqs_tiles_rows", "qs_tile_haptic", "qs_brightness_slider_haptic", "qs_brightness_slider_shape",
        "qs_footer_show_edit", "auto_brightness_min_floor", "auto_brightness_min_floor_enabled",
        "qs_show_auto_brightness", "qs_show_brightness_slider", "qs_brightness_slider_position",
    };

    private static final Set<String> EXACT_SET = new HashSet<>();
    static {
        for (String s : EXACT) {
            EXACT_SET.add(s);
        }
    }

    /** UserHandle.PER_USER_RANGE and Process.FIRST_APPLICATION_UID, spelled out (framework hidden API). */
    static final int PER_USER_RANGE = 100000;
    static final int FIRST_APPLICATION_UID = 10000;

    /** Whether {@code name} is one of the ROM's own keys that apps must not see. */
    public static boolean isGated(String name) {
        if (name == null) {
            return false;
        }
        for (String p : PREFIXES) {
            if (name.startsWith(p)) {
                return true;
            }
        }
        return EXACT_SET.contains(name);
    }

    /**
     * uid below the first application uid, in any user: root, system, shell (the {@code settings} command and adb),
     * phone, media... none of them is an app, so none needs a PackageManager lookup.
     */
    public static boolean isPrivilegedUid(int uid) {
        return uid >= 0 && (uid % PER_USER_RANGE) < FIRST_APPLICATION_UID;
    }

    /** True when the caller is an ordinary app: not a privileged uid, not a system app, not platform-signed. */
    public static boolean isUntrusted(int uid, boolean systemApp, boolean platformSigned) {
        return !isPrivilegedUid(uid) && !systemApp && !platformSigned;
    }

    /** Whether the read of {@code name} by this caller must come back absent. */
    public static boolean hides(String name, boolean untrusted) {
        return untrusted && isGated(name);
    }

    // --- settings_change_history (a stock Samsung Settings.System key, readable by every app): the Settings app logs
    // every preference toggle as "<millis>|<preference key>|<package>" entries joined with ';'. The ROM's own
    // preferences (sec_ext_*, ...) must not appear in it: not recorded (SettingsProvider.getSettingsChangeHistory),
    // not shown to an app (single read, cursor rows), and purged from the stored value on the next stock write. ---

    public static final String HISTORY_KEY = "settings_change_history";

    /** Preference-key prefixes of the ROM's own Settings entries (SecSettings XML android:key). */
    static final String[] PREF_PREFIXES = {"sec_ext_", "abyss_", "shoal_"};
    static final String[] PREF_EXACT = {"top_level_extended"};

    public static boolean isHistoryKey(String name) {
        return HISTORY_KEY.equals(name);
    }

    /** Whether {@code prefKey} is a preference that only exists on this ROM (never recorded, never shown). */
    public static boolean isRomPreferenceKey(String prefKey) {
        if (prefKey == null) {
            return false;
        }
        if (isGated(prefKey)) {
            return true;
        }
        for (String p : PREF_PREFIXES) {
            if (prefKey.startsWith(p)) {
                return true;
            }
        }
        for (String e : PREF_EXACT) {
            if (e.equals(prefKey)) {
                return true;
            }
        }
        return false;
    }

    /**
     * {@code value} (entries separated by ';', fields by '|', the preference key being field 1) without the entries of
     * ROM preferences. Everything else is kept byte for byte: stock entries, malformed entries (fewer than two
     * fields), empty entries and a trailing ';'. Returns the same instance when nothing was removed.
     */
    public static String scrubHistory(String value) {
        if (value == null || value.isEmpty()) {
            return value;
        }
        StringBuilder out = null;
        int n = value.length();
        int start = 0;
        int kept = 0;
        for (int i = 0; i <= n; i++) {
            if (i != n && value.charAt(i) != ';') {
                continue;
            }
            if (isRomEntry(value, start, i)) {
                if (out == null) {
                    // everything before this entry was kept: copy it (minus the separator that preceded this entry)
                    out = new StringBuilder(n);
                    out.append(value, 0, start > 0 ? start - 1 : 0);
                }
            } else {
                if (out != null) {
                    if (kept > 0) {
                        out.append(';');
                    }
                    out.append(value, start, i);
                }
                kept++;
            }
            start = i + 1;
        }
        return out == null ? value : out.toString();
    }

    private static boolean isRomEntry(String v, int from, int to) {
        int a = v.indexOf('|', from);
        if (a < 0 || a >= to) {
            return false;
        }
        int b = v.indexOf('|', a + 1);
        if (b < 0 || b >= to) {
            b = to; // "<millis>|<key>" without a package still names the key
        }
        return isRomPreferenceKey(v.substring(a + 1, b));
    }

    /** appendSettingToCursor hook: the value a row of {@code name} may carry for the current (list) caller. */
    public static String cursorValue(String name, String value) {
        if (sUntrusted.get() == null || !isHistoryKey(name)) {
            return value;
        }
        return scrubHistory(value);
    }

    // --- list paths: the caller is decided before SettingsProvider takes its lock (the package manager is asked
    // there, never under mLock), kept for the thread while the list is built, applied in getSettingsNamesLocked ---

    private static final ThreadLocal<Boolean> sUntrusted = new ThreadLocal<>();

    public static void begin(boolean untrusted) {
        if (untrusted) {
            sUntrusted.set(Boolean.TRUE);
        } else {
            sUntrusted.remove();
        }
    }

    public static void end() {
        sUntrusted.remove();
    }

    /** {@code names} without the gated keys while {@link #begin}(true) is in force on this thread. */
    public static List<String> filterNames(List<String> names) {
        if (names == null || sUntrusted.get() == null) {
            return names;
        }
        ArrayList<String> kept = new ArrayList<>(names.size());
        for (int i = 0; i < names.size(); i++) {
            String n = names.get(i);
            if (!isGated(n)) {
                kept.add(n);
            }
        }
        return kept;
    }

    // --- passive evidence for the on-phone check: one log line per (uid, key), at most MAX_NOTES in all ---

    private static final int MAX_NOTES = 64;
    private static final Set<String> sNoted = new HashSet<>();

    /** Logs (tag K4ReadGate, once per uid and key) that a single-key read was answered as absent. */
    public static void note(String name, int uid) {
        try {
            synchronized (sNoted) {
                if (sNoted.size() >= MAX_NOTES || !sNoted.add(uid + "/" + name)) {
                    return;
                }
            }
            Log.i("K4ReadGate", "hid " + name + " from uid " + uid);
        } catch (RuntimeException e) {
            // logging must never fail a settings read
        }
    }
}
