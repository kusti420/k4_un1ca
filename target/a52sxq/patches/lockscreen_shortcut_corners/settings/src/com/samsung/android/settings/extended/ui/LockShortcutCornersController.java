/*
 * Settings > K4_UN1CA > UI settings > "Lock screen shortcuts near the corners" (a52sxq lockscreen_shortcut_corners).
 * SystemUI (LockShortcutPosition) watches the value, so nothing has to restart. The page belongs to the owner, who
 * decides for every user of the phone (ProfileSwitch, as Hide installed apps does). Only 0 is off.
 */
package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.provider.Settings;
import android.util.Log;

import com.android.settings.core.TogglePreferenceController;
import com.samsung.android.settings.extended.OwnerOnly;
import com.samsung.android.settings.extended.ProfileSwitch;

public class LockShortcutCornersController extends TogglePreferenceController {
    public LockShortcutCornersController(Context context, String key) {
        super(context, key);
    }

    @Override
    public int getAvailabilityStatus() {
        return OwnerOnly.isOwner(mContext) ? 0 : 4; // AVAILABLE : DISABLED_FOR_USER
    }

    @Override
    public boolean isChecked() {
        return Settings.System.getInt(mContext.getContentResolver(), "sec_ext_lock_shortcut_corners", 1) != 0;
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (!OwnerOnly.isOwner(mContext)) return false;
        try {
            return ProfileSwitch.write(mContext, "sec_ext_lock_shortcut_corners", checked ? 1 : 0);
        } catch (RuntimeException e) {
            Log.w("LockShortcutCorners", "not saved", e);
            return false;
        }
    }
}
