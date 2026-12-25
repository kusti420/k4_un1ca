package com.android.server.display;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.os.Binder;
import android.os.Bundle;
import android.os.SystemClock;
import android.os.SystemProperties;
import android.provider.Settings;
import android.util.Log;

import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/**
 * Auto-brightness minimum floor (IchthysOS AutomaticBrightnessController semantics), called by
 * AutomaticBrightnessController.updateAutoBrightness(Z) right after the mapped auto value is constrained to the
 * current brightness range (patch: qs_ichthys_style/services/services.sh). Runs in system_server: nothing here may
 * throw out of apply(), and the class has no static initializer.
 *
 * Settings.System, per user (current user until the display receives a specific user ID): auto_brightness_min_floor_enabled (int, 0/1) and
 * auto_brightness_min_floor (float, linear brightness 0..1, the same space as mScreenAutoBrightness). The floor is
 * bounded by the range (HighBrightnessModeController.mBrightnessMin .. BrightnessRangeController
 * .getCurrentBrightnessMax()) and raises the auto value only. Disabled, 0 or NaN = the value passes through unchanged.
 *
 * The floor belongs to the Shoal quick panel, which shows and sets it: it is in force only while that panel is wanted
 * (persist.sys.qs_panel_style "shoal" and not turned off by ShoalGuard's Settings.Global k4_shoal_forced_off), as
 * ShoalQs decides it. This class never writes the keys, so the stored floor returns with the panel.
 *
 * One observer per AutomaticBrightnessController instance (DisplayPowerController rebuilds it), registered lazily on
 * the first apply(), for both keys (all users), the crash guard and the panel switch's restart signal. The observer holds the controller weakly (ContentService keeps
 * observers alive; it has no handler of its own, since mHandler references the controller) and posts itself to the
 * controller's mHandler, which re-reads the keys and recomputes so a change applies at once.
 */
public final class K4AutoBrightnessFloor extends ContentObserver implements Runnable {
    static final String KEY = "auto_brightness_min_floor";
    static final String KEY_ENABLED = "auto_brightness_min_floor_enabled";
    private static final String TAG = "K4AutoBrightnessFloor";
    private static final String PROP_STYLE = "persist.sys.qs_panel_style", STYLE_ON = "shoal"; // ShoalQs
    private static final String FORCED_OFF = "k4_shoal_forced_off"; // ShoalGuard
    private static final String RESTART_KEY = "k4_qs_style_restart"; // bumped after PROP_STYLE (the Settings switch)
    private static final int USER_ALL = -1;
    private static final int USER_CURRENT = -2;
    private static final long RETRY_MS = 1000;

    // Guarded by K4AutoBrightnessFloor.class. Created lazily (no <clinit>).
    private static WeakHashMap<AutomaticBrightnessController, K4AutoBrightnessFloor> sWatched;
    private boolean mRegistered;
    private int mUserId = USER_CURRENT;
    private boolean mReadOk;
    private long mNextTry;
    private float mFloor;

    private final WeakReference<AutomaticBrightnessController> mAbc;
    private final ContentResolver mResolver;

    private K4AutoBrightnessFloor(AutomaticBrightnessController abc, ContentResolver resolver) {
        super(null);
        mAbc = new WeakReference<>(abc);
        mResolver = resolver;
    }

    /** The patched call: value = the constrained auto brightness. Returns it unchanged on any problem. */
    public static float apply(AutomaticBrightnessController abc, BrightnessRangeController range, float value) {
        try {
            float floor = watch(abc);
            // Read here, not cached: a property has no observer.
            if (!(floor > 0f) || !STYLE_ON.equals(SystemProperties.get(PROP_STYLE, ""))) return value;
            return clamp(floor, value, range.mHbmController.mBrightnessMin, range.getCurrentBrightnessMax());
        } catch (Throwable t) {
            if (!sSaid) { // called with every light sample
                sSaid = true;
                Log.w("K4CAUSE", "K4CAUSE action=auto_brightness step=minimum/apply expected=minimum_applied got=" + t.getClass().getSimpleName()
                        + " waiting_on=none since=unknown last_good=unknown src=qs_ichthys_style", t);
            }
            return value;
        }
    }

    private static boolean sSaid; // this boot's one line about a minimum that is not applied

    private static K4AutoBrightnessFloor state(AutomaticBrightnessController abc) {
        if (sWatched == null) sWatched = new WeakHashMap<>();
        K4AutoBrightnessFloor o = sWatched.get(abc);
        if (o == null) {
            o = new K4AutoBrightnessFloor(abc, abc.mContext.getContentResolver());
            sWatched.put(abc, o);
        }
        return o;
    }

    private static synchronized float watch(AutomaticBrightnessController abc) {
        K4AutoBrightnessFloor o = state(abc);
        if (o.mReadOk || SystemClock.uptimeMillis() < o.mNextTry) return o.mFloor;
        if (!o.mRegistered) {
            ContentResolver cr = o.mResolver;
            try {
                cr.registerContentObserver(Settings.System.getUriFor(KEY_ENABLED), false, o, USER_ALL);
                cr.registerContentObserver(Settings.System.getUriFor(KEY), false, o, USER_ALL);
                cr.registerContentObserver(Settings.Global.getUriFor(FORCED_OFF), false, o, USER_ALL);
                cr.registerContentObserver(Settings.Global.getUriFor(RESTART_KEY), false, o, USER_ALL);
            } catch (Throwable t) {
                try {
                    cr.unregisterContentObserver(o);
                } catch (Throwable ignored) {
                }
                o.mNextTry = SystemClock.uptimeMillis() + RETRY_MS;
                return 0f; // early boot: tried again on an apply() RETRY_MS later
            }
            o.mRegistered = true;
        }
        o.read();
        return o.mFloor;
    }

    // DisplayPowerController switches users without necessarily changing either key.
    // Invalidate immediately, then post a refresh after the controller finishes switching.
    public static void userSwitched(AutomaticBrightnessController abc, int userId) {
        try {
            K4AutoBrightnessFloor o;
            synchronized (K4AutoBrightnessFloor.class) {
                if (abc == null || userId < 0) return;
                o = state(abc);
                o.mUserId = userId;
                o.mFloor = 0f;
                o.mReadOk = false;
                o.mNextTry = 0;
                if (!o.mRegistered) return; // first apply will read the assigned user
            }
            o.onChange(false);
        } catch (Throwable ignored) {
        }
    }

    // Settings.System's typed getters collapse a failed call and an absent key to the same
    // default. GET_system returns a bundle even for an absent key, with a null "value".
    private String setting(String key) {
        return query(Settings.System.getUriFor(key), "GET_system", key);
    }

    private String query(android.net.Uri uri, String method, String key) {
        Bundle args = new Bundle();
        args.putInt("_user", mUserId);
        // Match Settings.NameValueCache in system_server, including calls on a binder thread.
        long token = Binder.clearCallingIdentity();
        try {
            Bundle result = mResolver.call(uri, method, key, args);
            if (result == null) throw new IllegalStateException("Settings unavailable");
            return result.getString("value");
        } finally {
            Binder.restoreCallingIdentity(token);
        }
    }

    private float readFloor() {
        try {
            String enabled = setting(KEY_ENABLED);
            if (enabled == null || Integer.parseInt(enabled) == 0) return 0f;
            if ("1".equals(query(Settings.Global.getUriFor(FORCED_OFF), "GET_global", FORCED_OFF))) return 0f;
            String value = setting(KEY);
            return value == null ? 0f : sanitize(true, Float.parseFloat(value));
        } catch (NumberFormatException malformed) {
            return 0f; // match the typed getters for malformed preferences
        }
    }

    // Caller holds the class lock. Even queued notifications use the latest user.
    private void read() {
        try {
            float floor = readFloor();
            if (!mReadOk || floor != mFloor) Log.i(TAG, "floor " + floor);
            mFloor = floor;
            mReadOk = true;
        } catch (Throwable t) {
            mReadOk = false; // preserve only a same-user cached floor
            mNextTry = SystemClock.uptimeMillis() + RETRY_MS;
        }
    }

    @Override
    public void onChange(boolean selfChange) {
        try {
            AutomaticBrightnessController abc = mAbc.get();
            if (abc == null) {
                mResolver.unregisterContentObserver(this);
                return;
            }
            abc.mHandler.post(this);
        } catch (Throwable ignored) {
        }
    }

    /** On the controller's handler thread: re-read and recompute (only while the light sensor drives brightness). */
    @Override
    public void run() {
        try {
            AutomaticBrightnessController abc = mAbc.get();
            if (abc == null) return;
            synchronized (K4AutoBrightnessFloor.class) {
                if (!mRegistered) return;
                read();
            }
            if (abc.mLightSensorEnabled) abc.updateAutoBrightness(true);
        } catch (Throwable ignored) {
        }
    }

    // ---- pure maths (host-tested by src/test/run.sh) ----

    /** The cached floor: 0 unless enabled; NaN -> 0; constrained to [0, 1]. */
    static float sanitize(boolean enabled, float raw) {
        if (!enabled || Float.isNaN(raw)) return 0f;
        return raw < 0f ? 0f : (raw > 1f ? 1f : raw);
    }

    /** value raised to the floor, the floor itself constrained to [min, max] (MathUtils.constrain order). */
    static float clamp(float floor, float value, float min, float max) {
        if (!(floor > 0f) || Float.isNaN(value) || Float.isNaN(min) || Float.isNaN(max)) return value;
        float f = floor < min ? min : (floor > max ? max : floor);
        return value < f ? f : value;
    }

    static float floor(boolean enabled, float raw, float value, float min, float max) {
        return clamp(sanitize(enabled, raw), value, min, max);
    }
}
