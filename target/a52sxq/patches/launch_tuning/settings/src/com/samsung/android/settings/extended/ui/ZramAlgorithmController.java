package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SemSystemProperties;

import com.samsung.android.settings.extended.OwnerOnly;
import com.android.settings.core.TogglePreferenceController;

import java.io.BufferedReader;
import java.io.FileReader;

/**
 * K4_UN1CA Settings > System settings > "Stronger RAM compression (zstd)" (patch launch_tuning, fragment settings.sh).
 * On = persist.sys.zram_algorithm "zstd", off = "lz4" (the default; anything but "zstd" is off, unset and "" included).
 * a52sxq_launch_tuning.rc reads the property at boot, before zram is sized and switched on, so a change takes effect
 * after a restart; its zstd action fires only on "zstd", every other value keeps the lz4 written before it. Off is an
 * explicit value, never "": an empty value may not replace the stored one in /data/property (zstd would come back).
 * Host test: settings/test/run.sh.
 *
 * The kernel lists its zram compressors in /sys/block/zram0/comp_algorithm ("lzo-rle lzo [lz4] zstd", the one in
 * use in brackets; label sysfs_zram, readable by apps). A kernel without zstd: the switch is shown disabled and off
 * with a summary that says so. If the file cannot be read the switch stays usable (boot falls back to lz4 by itself).
 */
public class ZramAlgorithmController extends TogglePreferenceController {
    static final String PROP = "persist.sys.zram_algorithm";
    static final String NODE = "/sys/block/zram0/comp_algorithm";
    static final String ZSTD = "zstd";
    static final String OFF = "lz4";
    static final String SUMMARY = "Fits more apps in memory but uses more CPU. Takes effect after a restart.";
    static final String NO_ZSTD = "The current kernel has no zstd RAM compression.";
    static final String IN_USE = " In use now: ";

    public ZramAlgorithmController(Context context, String key) {
        super(context, key);
    }

    @Override
    public int getAvailabilityStatus() {
        if (!OwnerOnly.isOwner(mContext)) return 4; // DISABLED_FOR_USER
        return supported(readNode()) ? 0 : 5;   // AVAILABLE : DISABLED_DEPENDENT_SETTING (shown, greyed out)
    }

    @Override
    public boolean isChecked() {
        return checked(SemSystemProperties.get(PROP), readNode());
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (!OwnerOnly.isOwner(mContext)) return false;
        if (checked && !supported(readNode())) return false;
        SemSystemProperties.set(PROP, checked ? ZSTD : OFF);
        return true;
    }

    @Override
    public CharSequence getSummary() {
        return summary(readNode());
    }

    /** The first line of the kernel's list, or null when it cannot be read. */
    static String readNode() {
        try (BufferedReader r = new BufferedReader(new FileReader(NODE))) {
            return r.readLine();
        } catch (Throwable t) {
            return null;
        }
    }

    /** False only when the kernel's list was read and has no zstd. */
    static boolean supported(String list) {
        if (list == null || list.trim().isEmpty()) return true;
        for (String s : list.trim().split("\\s+")) {
            if (ZSTD.equals(strip(s))) return true;
        }
        return false;
    }

    /** The compressor in use (the bracketed entry), or null when unknown. */
    static String active(String list) {
        if (list == null) return null;
        for (String s : list.trim().split("\\s+")) {
            if (s.length() > 2 && s.startsWith("[") && s.endsWith("]")) return strip(s);
        }
        return null;
    }

    static boolean checked(String prop, String list) {
        return ZSTD.equals(prop) && supported(list);
    }

    static String summary(String list) {
        String a = active(list);
        return (supported(list) ? SUMMARY : NO_ZSTD) + (a == null ? "" : IN_USE + a);
    }

    private static String strip(String s) {
        return s.length() >= 2 && s.startsWith("[") && s.endsWith("]") ? s.substring(1, s.length() - 1) : s;
    }
}
