package com.android.systemui.samsung.quicksetting.shoal;

import android.app.ActivityManager;
import android.content.ContentResolver;
import android.content.Context;
import android.provider.Settings;

/**
 * The panel's haptics switches, IchthysOS / crDroid's own keys (Settings.System, current user, unset = on):
 * {@link #TILE} (QSTileCustomization.kt:202-203, tile toggle and long-press haptics) and {@link #SLIDER}
 * (BrightnessSlider.kt:357, :371, the brightness slider's drag haptics).
 */
final class ShoalHaptics {
    static final String TILE = "qs_tile_haptic";
    static final String SLIDER = "qs_brightness_slider_haptic";

    private ShoalHaptics() {}

    static boolean tileHaptics(Context c) {
        return on(c, TILE);
    }

    static boolean sliderHaptics(Context c) {
        return on(c, SLIDER);
    }

    private static boolean on(Context c, String key) {
        // A retained SystemUI panel can still have the system user's resolver.
        try {
            int user = (Integer) ActivityManager.class.getMethod("getCurrentUser").invoke(null);
            if (user >= 0) {
                return (Integer) Settings.System.class.getMethod("getIntForUser", ContentResolver.class,
                        String.class, int.class, int.class).invoke(null, c.getContentResolver(), key, 1, user) != 0;
            }
        } catch (ReflectiveOperationException | RuntimeException ignored) {
            // Keep the original resolver semantics when foreground lookup is unavailable.
        }
        try {
            return Settings.System.getInt(c.getContentResolver(), key, 1) != 0;
        } catch (Throwable t) {
            return true;
        }
    }
}
