package com.android.systemupdater;

import android.content.Context;
import android.os.BatteryManager;

/**
 * The one battery rule for writing to the boot partitions. Compiled into this app and into SecSettings (kernel selector,
 * unica/mods/settings/src/build.sh), so the two cannot disagree.
 */
public final class InstallPower {
    public static final int MIN_PERCENT = 30;

    public static boolean ok(Context c) {
        BatteryManager battery = c.getSystemService(BatteryManager.class);
        return battery != null && (battery.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY) >= MIN_PERCENT
                || battery.isCharging());
    }
}
