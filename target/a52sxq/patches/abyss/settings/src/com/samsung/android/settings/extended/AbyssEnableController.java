package com.samsung.android.settings.extended;

import android.app.ActivityManager;
import android.content.Context;
import android.os.SemSystemProperties;
import android.os.UserManager;
import android.util.Log;

import com.android.settings.core.TogglePreferenceController;

/**
 * K4_UN1CA Settings > "Abyss" master switch (patch abyss, fragment settings_entry.sh). On = persist.abyss.enabled "1",
 * off = "0"; never written = off. init (abyss.rc, "DORMANT BY DEFAULT") arms Abyss the moment the property becomes 1
 * (creates /data/misc/abyss, sets sys.abyss.state=off) and disarms it on 0, no reboot. While it is not 1 nothing of
 * Abyss runs or leaves a trace, the power menu item is not built (AbyssPowerMenuAction.isAvailable) and the "Abyss
 * control center" row under this switch is greyed out (android:dependency on this switch's key).
 * <p>
 * abyss_config_prop: Settings (system_app) may read and set it (sepolicy/abyss_entry.cil). The logic is in
 * {@link #checked} / {@link #valueFor} so the host test (settings/test/run.sh) runs it without Android.
 */
public class AbyssEnableController extends TogglePreferenceController {
    private static final String TAG = "AbyssEnable";
    static final String PROP = "persist.abyss.enabled";

    public AbyssEnableController(Context context, String key) {
        super(context, key);
    }

    // The property arms init for the entire phone. Match Enter.owner and recheck
    // on write so a stale Settings page cannot change it for another user.
    private boolean owner() {
        try {
            UserManager users = mContext.getSystemService(UserManager.class);
            return users != null && users.isSystemUser() && users.isUserForeground()
                    && ActivityManager.getCurrentUser() == 0;
        } catch (RuntimeException e) {
            Log.w(TAG, "user check failed", e);
            return false;
        }
    }

    @Override
    public int getAvailabilityStatus() {
        return owner() ? 0 : 5; // AVAILABLE or DISABLED_DEPENDENT_SETTING. Keep the dependency key.
    }

    /** Only "1" is on: unset, "", "0" and anything else are off (the same rule as abyss.rc and the power menu). */
    static boolean checked(String stored) {
        return "1".equals(stored);
    }

    /**
     * What to write for a switch change, or null for nothing: turning off a switch that was never on must not create
     * the property (an unset property is the "never used" state that leaves nothing behind).
     */
    static String valueFor(boolean on, String stored) {
        if (on) return "1";
        return stored == null || stored.isEmpty() ? null : "0";
    }

    @Override
    public boolean isChecked() {
        if (!owner()) return false;
        try {
            return checked(SemSystemProperties.get(PROP));
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    public boolean setChecked(boolean on) {
        if (!owner()) return false;
        try {
            String value = valueFor(on, SemSystemProperties.get(PROP));
            // The property read can span a user switch. Check again at the write boundary.
            if (!owner()) return false;
            if (value != null) SemSystemProperties.set(PROP, value);
            return true;
        } catch (Throwable t) {
            // the switch stays where it was
            Log.w(TAG, "could not set " + PROP, t);
            return false;
        }
    }
}
