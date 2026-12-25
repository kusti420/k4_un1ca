package com.android.systemui.doze;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemProperties;
import android.util.Log;
import com.samsung.android.hardware.context.K4AodIndex;
import java.util.function.IntConsumer;

/**
 * SystemUI helper for the a52sxq "AOD brightness" choice (src of AODBrightnessSlider.smali, regenerate with
 * src/build.sh). Called from com.android.systemui.doze.AODScreenBrightness.updateDozeBrightness(III)V with the platform
 * brightness AODService asked for (0-255 backlight level, or -1 = "no value"); returns the level SystemUI really sends
 * to PowerManager (DreamService.semSetDozeScreenBrightness).
 *
 * persist.sys.aod_brightness:
 *   0 / unset  Automatic
 *   1 2 3 4    always 2 / 10 / 30 / 60 nit (backlight 0 / 12 / 32 / 55)
 *   5          Automatic, one HLPM step brighter
 *
 * The backlight numbers are the "from" column of the S6E3FC3 samsung,aod_candela_map_table_revA (0-11 = 2 nit,
 * 12-31 = 10, 32-54 = 30, 55-255 = 60).
 *
 * Why -1 is not passed through any more (tester reports 9.3.116 and 9.3.140, "AOD manual brightness has no effect,
 * always minimum"): our AODService runs Samsung's platform-brightness mode (LCD_CONFIG_AOD_FULLSCREEN = 1) and only
 * computes a level - LockStar's manual level included - in BrightnessManager.updateLux, i.e. on a lux event. The A52s
 * sensor hub answers its carrying-detection request with index events that mode ignores, so at AOD start AODService
 * sends -1, PowerManager gets override -1 and the doze uses the last screen brightness ("reason=last_target"). Now -1
 * becomes: LockStar's manual level when its AOD auto brightness is off, else the last real value from this
 * automatic doze session, else 10 nit.
 *
 * The hub's index events (0-3, see K4AodIndex) go the way stock index mode goes: updateDozeBrightness(mode, index, -1)
 * picks config_aodBrightnessValues[index] = 0 / 12 / 32 / 55 and comes back through apply() as the session's last real value.
 */
public final class AODBrightnessSlider implements IntConsumer {
    private static final String TAG = "K4AodBrightness";
    private static final Uri LOCKSTAR =
            Uri.parse("content://com.samsung.systemui.lockstar.data.provider.LockEditorDataProvider");
    private static final int DEFAULT_LEVEL = 12;   // 10 nit

    private static int lastReal = -1;

    private final AODScreenBrightness host;

    private AODBrightnessSlider(AODScreenBrightness host) {
        this.host = host;
    }

    public static int apply(int b) {
        int mode = SystemProperties.getInt("persist.sys.aod_brightness", 0);
        if (mode >= 1 && mode <= 4) reset();
        switch (mode) {
            case 1: return 0;
            case 2: return 12;
            case 3: return 32;
            case 4: return 55;
            default: break;
        }
        boolean up = mode == 5;
        if (b >= 0) {
            lastReal = b;
            return step(up ? brighter(b) : b);
        }
        int ls = lockStarManualLevel();
        int r;
        if (ls >= 0) {
            reset();
            r = ls;
        } else if (lastReal >= 0) {
            r = up ? brighter(lastReal) : lastReal;
        } else {
            r = up ? brighter(DEFAULT_LEVEL) : DEFAULT_LEVEL;
        }
        r = step(r);
        Log.i(TAG, "no value from AODService: level " + r + (ls >= 0 ? " (LockStar manual)" : lastReal >= 0 ? " (last)" : " (default)"));
        return r;
    }

    /**
     * The panel has four AOD steps. In between, the same level is a different light in the panel's normal mode (level 6
     * is 5 nit, 20 is 17, 80 is 95) than in its low-power mode (2, 10, 60). Only the first level of each
     * step gives the same light in both, and it is the only one the display driver accepts without an error line.
     */
    private static int step(int b) {
        return b < 12 ? 0 : b < 32 ? 12 : b < 55 ? 32 : 55;
    }

    private static int brighter(int b) {
        if (b < 12) return 12;
        if (b < 32) return 32;
        if (b < 55) return 55;
        return b;
    }

    /** SystemUI resets brightness on INITIALIZED and FINISH. Never reuse another session's light reading. */
    public static void reset() {
        lastReal = -1;
    }

    /** LockStar's AOD brightness (0-100, used as backlight level) when its AOD auto brightness is off, else -1. */
    private static int lockStarManualLevel() {
        try {
            Object app = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            if (!(app instanceof Context)) return -1;
            ContentResolver cr = ((Context) app).getContentResolver();
            String auto = get(cr, "aod_auto_brightness_enabled_main");
            if (auto == null || !"false".equalsIgnoreCase(auto.trim())) return -1;
            String level = get(cr, "aod_brightness_level_main");
            if (level == null) return -1;
            int v = Integer.parseInt(level.trim());
            return v < 0 ? 0 : Math.min(v, 100);
        } catch (Throwable t) {
            return -1;   // LockStar not installed, provider gone, odd value: Automatic as before
        }
    }

    private static String get(ContentResolver cr, String key) {
        Bundle res = cr.call(LOCKSTAR, "simple_get", key, null);
        if (res == null) return null;
        Object v = res.get("simple_result");
        return v == null ? null : String.valueOf(v);
    }

    /** AODScreenBrightness.transitionTo: the light index belongs to one doze session, from INITIALIZED to FINISH. */
    public static void state(AODScreenBrightness host, DozeMachine.State to) {
        if (to == DozeMachine.State.INITIALIZED) K4AodIndex.sink = new AODBrightnessSlider(host);
        else if (to == DozeMachine.State.FINISH) K4AodIndex.sink = null;
    }

    /** Light index from the sensor hub. A manual level in LockStar wins, as in AODService. */
    @Override public void accept(int index) {
        if (lockStarManualLevel() < 0) host.updateDozeBrightness(host.dozeMode, index, -1);
    }
}
