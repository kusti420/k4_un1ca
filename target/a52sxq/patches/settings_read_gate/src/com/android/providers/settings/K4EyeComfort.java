package com.android.providers.settings;

import android.util.Log;

/** Existing users of the old quick panel can have both ECS owners deselected.
 * Run once when loading this user's persisted System table, before publication.
 * Never intercept live writes: changing modes can pass through 0/0 legitimately.
 */
final class K4EyeComfort {
    private static String value(SettingsState state, String key) {
        SettingsState.Setting s = state.getSettingLocked(key);
        return s == null ? null : s.getValue();
    }

    static void restoreOwnerLocked(SettingsState state, long key) {
        if (!SettingsState.isSystemSettingsKey(key) || SettingsState.getDeviceIdFromKey(key) != 0) return;
        String scheduled = "blue_light_filter_scheduled";
        if (!"0".equals(value(state, "blue_light_filter_adaptive_mode"))
                || !"0".equals(value(state, scheduled))) return;
        String master = value(state, "blue_light_filter");
        String type = value(state, "blue_light_filter_type");
        if (!"0".equals(master) && !"1".equals(master)) return;
        if (!"0".equals(type) && !"1".equals(type) && !"2".equals(type)) return;

        // Both Samsung receivers consult this flag for every Custom type, even Always.
        // Leave the master off when disabled. The boot receiver owns mDNIe and alarms.
        // Force non-system default semantics: an ordinary update from android implicitly changes the reset default.
        if (!state.insertSettingLocked(scheduled, "1", null, false, true, "android", false))
            Log.w("SettingsProvider", "Could not restore Eye Comfort Shield custom mode");
    }
}
