package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ContentResolver;
import android.content.Context;
import android.database.ContentObserver;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.UserManager;
import android.provider.Settings;
import android.util.Log;
import android.view.Display;

import com.android.settingslib.display.BrightnessUtils;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Display brightness for the Shoal slider, along the same path as Samsung's own Quick Settings slider
 * (SecBrightBarViewModel -> ScreenBrightnessInteractorImpl -> ScreenBrightnessDisplayManagerRepository):
 * <ul>
 * <li>The slider level is IchthysOS's (ShoalBrightnessMath): the position in gamma space, level =
 * linearToGamma(brightness, min, max) / 65535 with SystemUI's own settingslib BrightnessUtils, min / max from
 * Display.getBrightnessInfo(). (Samsung's own slider shows gammaToLinear(0, 1, that gamma): the brightness normalised
 * linearly, which IchthysOS does not.)</li>
 * <li>While dragging: DisplayManager.setTemporaryBrightness(displayId, linear); on release
 * DisplayManager.setBrightness(displayId, linear), which the framework persists (screen_brightness_float).
 * linear = gammaToLinear(min, max, level x 65535), clamped to min..max, as BrightnessSliderViewModel and the
 * repository do. With auto brightness on Samsung makes the same two calls and the framework takes the value as the
 * user's adjustment of the auto curve. A drag begun in one mode must not be delivered in the other.</li>
 * <li>The auto-brightness floor is stored linear (Settings.System auto_brightness_min_floor, as IchthysOS): {@link
 * #levelOf} / {@link #linearOf} convert it with the same min / max.</li>
 * <li>External changes: a DisplayListener for brightness events (Samsung's flag 0x20, EVENT_TYPE_DISPLAY_BRIGHTNESS)
 * plus a ContentObserver on screen_brightness_float / screen_brightness / screen_brightness_mode, while the panel
 * is visible.</li>
 * </ul>
 * The framework calls are hidden API (reached by reflection; SystemUI is platform signed and Samsung's SystemUI
 * links the same methods) and are binder calls, so they all run on one background thread, in order. Callbacks to
 * the slider are posted to the main thread. Nothing thrown here gets out.
 */
final class ShoalBrightnessController {
    /** Main thread. */
    interface Listener {
        void onBrightness(float level, boolean overriddenByWindow);
    }

    private static final int GAMMA_MAX = 0xffff;
    /** DisplayManager.EVENT_TYPE_DISPLAY_BRIGHTNESS (whitelisted on this framework, not in the public SDK). */
    private static final long EVENT_TYPE_DISPLAY_BRIGHTNESS = 0x20L;
    private static final String[] SETTINGS = {"screen_brightness_float", "screen_brightness", "screen_brightness_mode"};

    private static HandlerThread sThread;

    private static synchronized Handler background() {
        if (sThread == null) {
            sThread = new HandlerThread("ShoalBrightness");
            sThread.start();
        }
        return new Handler(sThread.getLooper());
    }

    private final Handler main = new Handler(Looper.getMainLooper());
    private final Handler bg;
    private final ContentResolver resolver;
    private final DisplayManager dm;
    private final int displayId;
    private final Method setTemporaryBrightness, setBrightness, getBrightnessInfo;
    private final Field fBrightness, fMinimum, fMaximum, fOverride;
    /** False when any framework method or field is missing: the slider is not shown. */
    final boolean available;

    private volatile Listener listener;
    private volatile int binding;           // advanced on main, sampled before the background display read
    private volatile boolean listening;     // written on main, checked by retry on background

    // background thread only
    private volatile boolean haveRange;
    private volatile float minLinear, maxLinear;
    private ContentObserver observer;
    private DisplayManager.DisplayListener displayListener;

    private Gesture gesture;                 // main thread, detached when committed or cleared
    private Runnable pendingRead;            // guarded by this

    ShoalBrightnessController(Context context, int displayId) {
        this.displayId = displayId;
        resolver = context.getContentResolver();
        DisplayManager d = null;
        Method temp = null, perm = null, info = null;
        Field b = null, lo = null, hi = null, ov = null;
        boolean ok = false;
        try {
            d = context.getSystemService(DisplayManager.class);
            temp = DisplayManager.class.getMethod("setTemporaryBrightness", int.class, float.class);
            perm = DisplayManager.class.getMethod("setBrightness", int.class, float.class);
            info = Display.class.getMethod("getBrightnessInfo");
            Class<?> bi = Class.forName("android.hardware.display.BrightnessInfo");
            b = bi.getField("brightness");
            lo = bi.getField("brightnessMinimum");
            hi = bi.getField("brightnessMaximum");
            try {
                ov = bi.getField("isBrightnessOverrideByWindow");
            } catch (Throwable ignored) {
                ov = null;                      // optional
            }
            ok = d != null;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: framework API missing, no slider", t);
        }
        dm = d;
        setTemporaryBrightness = temp;
        setBrightness = perm;
        getBrightnessInfo = info;
        fBrightness = b;
        fMinimum = lo;
        fMaximum = hi;
        fOverride = ov;
        available = ok;
        bg = background();
    }

    void setListener(Listener l) {
        listener = l;
    }

    // --- following the brightness (main thread) ----------------------------------------------------------------

    void setListening(boolean on) {
        if (!available || listening == on) return;
        listening = on;
        if (!on) {
            cancelReads();
            clearTemporary();
        }
        bg.post(on ? this::register : this::unregister);
    }

    /** Main thread. Discard in-flight reads, including results already queued on main. */
    void refreshForUser() {
        cancelReads();
        refresh();
    }

    private synchronized void cancelReads() {
        binding++;
        if (pendingRead != null) bg.removeCallbacks(pendingRead);
        pendingRead = null;
    }

    /** A real event or touch always supersedes a delayed retry. Any thread. */
    synchronized void refresh() {
        if (!available) return;
        if (pendingRead != null) bg.removeCallbacks(pendingRead);
        queueRead(0);
    }

    // Called with the controller lock. Never hold it over a display service call.
    private void queueRead(int attempt) {
        int session = binding;
        pendingRead = new Runnable() {
            @Override
            public void run() {
                if (session != binding || readInfo(true, session)) return;
                // During attach BrightnessInfo may be unavailable, with no later event.
                // Retry after 100 then 300 ms, only while this is still the newest read.
                synchronized (ShoalBrightnessController.this) {
                    if (pendingRead == this && listening && attempt < 2) queueRead(attempt + 1);
                }
            }
        };
        if (attempt == 0) bg.post(pendingRead);
        else bg.postDelayed(pendingRead, attempt == 1 ? 100L : 300L);
    }

    void release() {
        listener = null;
        clearTemporary();
        if (listening) {
            listening = false;
            bg.post(this::unregister);
        }
        cancelReads();
    }

    // Event delivery can race with hide before unregister runs on the background thread.
    private synchronized void refreshWhileListening() {
        if (listening) refresh();
    }

    private void register() {
        try {
            if (observer == null) {
                observer = new ContentObserver(bg) {
                    @Override
                    public void onChange(boolean selfChange) {
                        if (this == observer) refreshWhileListening();
                    }
                };
                for (String key : SETTINGS) {
                    resolver.registerContentObserver(Settings.System.getUriFor(key), false, observer);
                }
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: settings observer", t);
        }
        try {
            if (displayListener == null) {
                displayListener = new DisplayManager.DisplayListener() {
                    @Override
                    public void onDisplayAdded(int id) {}

                    @Override
                    public void onDisplayRemoved(int id) {}

                    @Override
                    public void onDisplayChanged(int id) {
                        if (id == displayId && this == displayListener) refreshWhileListening();
                    }
                };
                dm.registerDisplayListener(bg::post, EVENT_TYPE_DISPLAY_BRIGHTNESS, displayListener);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: display listener", t);
            displayListener = null;
        }
    }

    private void unregister() {
        try {
            if (observer != null) resolver.unregisterContentObserver(observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: settings observer off", t);
        }
        observer = null;
        try {
            if (displayListener != null) dm.unregisterDisplayListener(displayListener);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: display listener off", t);
        }
        displayListener = null;
    }

    /** Background thread: BrightnessInfo -> min / max (kept for the setters) and the slider level. */
    private boolean readInfo(boolean report, int session) {
        try {
            Display display = dm.getDisplay(displayId);
            Object info = display != null ? getBrightnessInfo.invoke(display) : null;
            if (info == null) return false;
            float brightness = fBrightness.getFloat(info);
            float lo = fMinimum.getFloat(info), hi = fMaximum.getFloat(info);
            boolean overridden = fOverride != null && fOverride.getBoolean(info);
            if (!(hi > lo)) return false;
            minLinear = lo;
            maxLinear = hi;
            haveRange = true;
            if (report) {
                // BrightnessSliderViewModel: the gamma value; the level is its place in gamma space
                int gamma = BrightnessUtils.convertLinearToGammaFloat(brightness, lo, hi);
                float level = ShoalBrightnessMath.levelOfGamma(gamma);
                main.post(() -> {
                    Listener l = listener;
                    if (l == null || session != binding) return;
                    try {
                        l.onBrightness(level, overridden);
                    } catch (Throwable t) {
                        Log.e(ShoalQs.TAG, "brightness: listener", t);
                    }
                });
            }
            return true;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: read failed", t);
            return false;
        }
    }

    // --- setting the brightness (main thread) ------------------------------------------------------------------

    /** One pending preview per gesture. A later gesture must never overtake an earlier queued commit. */
    void setTemporary(float level, ShoalDialogs.DialogUser user, boolean automatic) {
        if (!available) return;
        if (gesture == null) gesture = new Gesture(user, automatic);
        gesture.preview(level);
    }

    /** End a floor preview or abandon an unfinished gesture without changing the saved brightness. */
    void clearTemporary() {
        if (gesture != null) {
            gesture.preview(Float.NaN);
            gesture = null;
        }
    }

    /** A valid release still commits if the shade closes before the background handler runs. */
    void commit(float level, ShoalDialogs.DialogUser user, boolean automatic) {
        if (!available) return;
        Gesture ending = gesture != null ? gesture : new Gesture(user, automatic);
        gesture = null;
        bg.post(() -> ending.apply(level, true));
    }

    private final class Gesture implements Runnable {
        // Pin the account and mode shown at the first input. Do not recapture after a switch.
        private final ShoalDialogs.DialogUser user;
        private final int mode;
        private float latest;
        private boolean posted;
        private boolean showing;         // background thread only
        private boolean stale;

        Gesture(ShoalDialogs.DialogUser user, boolean automatic) {
            this.user = user;
            mode = automatic ? Settings.System.SCREEN_BRIGHTNESS_MODE_AUTOMATIC
                    : Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL;
        }

        synchronized void preview(float level) {
            latest = level;
            if (posted) return;
            posted = bg.post(this);
        }

        @Override
        public void run() {
            float level;
            synchronized (this) {
                level = latest;
                posted = false;
            }
            apply(level, false);
        }

        private boolean allowed() {
            if (user == null) return false;
            try {
                UserManager manager = user.context.getSystemService(UserManager.class);
                if (manager == null || manager.hasUserRestriction(UserManager.DISALLOW_CONFIG_BRIGHTNESS)) return false;
                int current = Settings.System.getInt(user.context.getContentResolver(),
                        Settings.System.SCREEN_BRIGHTNESS_MODE, Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL);
                return mode == current && user.active();
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "brightness: gesture policy", t);
                return false;
            }
        }

        // DisplayManager addresses a display, not a user. Recheck after the potentially blocking bounds query.
        void apply(float level, boolean save) {
            if (!save && Float.isNaN(level)) {
                clear();
                return;
            }
            float linear = stale ? Float.NaN : toLinear(level);
            if (!stale && !allowed()) stale = true;
            if (!stale && !Float.isNaN(linear)) {
                try {
                    if (save) {
                        setBrightness.invoke(dm, displayId, linear);
                        showing = false;
                    } else {
                        setTemporaryBrightness.invoke(dm, displayId, linear);
                        showing = true;
                    }
                    return;
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "brightness: display write failed", t);
                }
            }
            clear();
            if (save) refresh();
        }

        private void clear() {
            if (!showing) return;
            try {
                setTemporaryBrightness.invoke(dm, displayId, Float.NaN);
                showing = false;
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "brightness: preview clear failed", t);
            }
        }
    }

    /** Background thread. Slider level -> linear brightness (gamma space, as BrightnessSliderViewModel). */
    private float toLinear(float level) {
        // min / max as last read (every brightness event re-reads them); read now if nothing came in yet
        if (!haveRange && !readInfo(false, binding)) return Float.NaN;
        return linearOf(level);
    }

    /** A slider level's linear brightness with the last display bounds; NaN before the first read. Any thread. */
    float linearOf(float level) {
        if (!haveRange) return Float.NaN;
        float lo = minLinear, hi = maxLinear;
        int gamma = Math.max(0, Math.min(ShoalBrightnessMath.gammaOfLevel(level), GAMMA_MAX));
        float linear = BrightnessUtils.convertGammaToLinearFloat(lo, hi, gamma);
        return linear < lo ? lo : Math.min(linear, hi);
    }

    /** A linear brightness's slider level with the last display bounds; NaN before the first read. Any thread. */
    float levelOf(float linear) {
        if (!haveRange || linear != linear) return Float.NaN;
        return ShoalBrightnessMath.levelOfGamma(BrightnessUtils.convertLinearToGammaFloat(linear, minLinear, maxLinear));
    }
}
