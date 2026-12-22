/*
 * Settings > UN1CA > UI settings > "Home screen depth clock" (a52sxq home_depth_clock patch).
 * Writes persist.sys.home_depth_clock and asks the wallpaper engine to rebuild itself (HomeDepthClock in
 * SpriteWallpaper). Generated into ../smali by ../build.sh; settings.sh checks every SecSettings member it uses.
 */
package com.samsung.android.settings.homeclock;

import android.content.Context;
import android.content.Intent;
import android.os.SemSystemProperties;
import android.util.Log;

import com.samsung.android.settings.extended.OwnerOnly;
import com.android.settings.core.TogglePreferenceController;

public class HomeDepthClockSwitchController extends TogglePreferenceController {
    static final String TAG = "SecHomeClockSettings";
    static final String PROP = "persist.sys.home_depth_clock";
    static final String WALLPAPER_PACKAGE = "com.samsung.android.wallpaper.live";
    static final String ACTION_RELOAD = "com.samsung.android.wallpaper.live.homeclock.action.RELOAD";

    public HomeDepthClockSwitchController(Context context, String key) {
        super(context, key);
    }

    /** Tell the layered wallpaper engine to rebuild with the new settings (in-process, no restart). */
    private static void reload(Context context) {
        try {
            context.sendBroadcast(new Intent(ACTION_RELOAD).setPackage(WALLPAPER_PACKAGE)
                    .addFlags(Intent.FLAG_RECEIVER_FOREGROUND));
        } catch (RuntimeException e) {
            Log.w(TAG, "reload broadcast failed", e);
        }
    }

    static boolean set(Context context, String prop, String value) {
        if (!OwnerOnly.isOwner(context)) return false;
        try {
            SemSystemProperties.set(prop, value);
            if (!value.equals(SemSystemProperties.get(prop))) {
                Log.w(TAG, "Write mismatch for " + prop);
                return false;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Failed to set " + prop, e);
            return false;
        }
        // A failed broadcast does not undo the saved preference.
        reload(context);
        return true;
    }

    @Override
    public int getAvailabilityStatus() {
        if (!OwnerOnly.isOwner(mContext)) return 4; // DISABLED_FOR_USER
        try {
            mContext.getPackageManager().getPackageInfo(WALLPAPER_PACKAGE, 0);
            return 0; // AVAILABLE
        } catch (Exception e) {
            return 3; // UNSUPPORTED_ON_DEVICE
        }
    }

    @Override
    public boolean isChecked() {
        String v = SemSystemProperties.get(PROP);
        return "1".equals(v) || "true".equalsIgnoreCase(v);
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (!OwnerOnly.isOwner(mContext)) return false;
        return set(mContext, PROP, checked ? "1" : "0");
    }

    @Override
    public boolean isControllable() {
        return false;
    }

    @Override
    public int getSliceHighlightMenuRes() {
        return 0;
    }
}
