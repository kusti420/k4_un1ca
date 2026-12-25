package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The brightness block's maths with no Android types (src/test BrightnessTest runs it on the host):
 * <ul>
 * <li>The slider level is IchthysOS's: the position in GAMMA space (ShoalBrightnessSlider.kt:186, :334-344,
 * BrightnessSlider.kt: value = BrightnessUtils.convertLinearToGammaFloat(linear, min, max), percent = gamma /
 * GAMMA_SPACE_MAX), so a finger moves the perceived brightness evenly and the % reads as IchthysOS shows it. (One UI's
 * own slider shows the brightness normalised linearly between min and max, which crowds the useful range into the
 * first quarter of the track.)</li>
 * <li>The auto-brightness floor (ShoalBrightnessSlider.kt:164, :345-346, :407-455, :563-576, :596): shown only while it
 * is on and auto brightness is on; the main value never goes below it then; a drag that starts within 32 dp of the
 * DRAWN bar moves the floor.</li>
 * <li>The drag haptics (SliderHapticFeedbackProvider with BrightnessSlider.kt's config: maxVelocityToScale = 1 slider
 * progress per second, the other values the SliderHapticFeedbackConfig defaults).</li>
 * </ul>
 */
final class ShoalBrightnessMath {
    private ShoalBrightnessMath() {}

    /** BrightnessUtils.GAMMA_SPACE_MAX. */
    static final int GAMMA_MAX = 0xffff;
    /** ShoalBrightnessSlider.kt:596 FloorGrab. */
    static final float FLOOR_GRAB_DP = 32f;

    static float clamp01(float v) {
        return v != v ? 0f : v < 0f ? 0f : Math.min(v, 1f);
    }

    /** The slider level of a gamma value. */
    static float levelOfGamma(int gamma) {
        return clamp01(gamma / (float) GAMMA_MAX);
    }

    /** The gamma value of a slider level. */
    static int gammaOfLevel(float level) {
        return Math.round(clamp01(level) * GAMMA_MAX);
    }

    /** ShoalBrightnessSlider.kt:186: the % shown. */
    static int percent(float level) {
        return Math.round(clamp01(level) * 100f);
    }

    /** A percent as the locale writes it (sign, digits and side), as SystemUI's own sliders show it. */
    static String percentText(int percent) {
        return java.text.NumberFormat.getPercentInstance(java.util.Locale.getDefault()).format(percent / 100.0);
    }

    /** showFloor (:164). */
    static boolean showFloor(boolean floorEnabled, boolean autoMode) {
        return floorEnabled && autoMode;
    }

    /** clampToFloor (:345-346): the main value never below the floor while it shows. */
    static float clampToFloor(float level, float floor, boolean showFloor) {
        return showFloor ? Math.max(level, clamp01(floor)) : level;
    }

    /** drawnFloorX (:562-576): where the floor bar is drawn (between the knob stops). */
    static float floorX(float floor, float width, float edge, boolean rtl) {
        return ShoalTrack.xOf(clamp01(floor), width, edge, rtl);
    }

    /** A horizontal drag that starts this close to the drawn bar moves the floor (:416-417, :449-452). */
    static boolean grabsFloor(float x, float floor, float width, float edge, boolean rtl, float grabPx) {
        return Math.abs(x - floorX(floor, width, edge, rtl)) <= grabPx;
    }

    /** crDroid qs_brightness_slider_shape (QsSliderShape): default (the Shoal pill), circle, rounded square, square. */
    static final int SHAPE_DEFAULT = 0, SHAPE_CIRCLE = 1, SHAPE_ROUNDED_SQUARE = 2, SHAPE_SQUARE = 3;

    /** QsSliderShape.cornerDp, with ShoalBrightnessSlider.kt:165-173's rule that the default is the pill. */
    static float cornerDp(int shape, float heightDp) {
        float h = Math.max(heightDp, 0f), max = h / 2f;
        switch (shape) {
            case SHAPE_ROUNDED_SQUARE: return Math.min(h * 0.25f, max);
            case SHAPE_SQUARE: return 0f;
            default: return max;
        }
    }

    // --- drag haptics (SliderHapticFeedbackProvider / SliderHapticFeedbackConfig) --------------------------------------

    static final float MAX_VELOCITY = 1f;                 // BrightnessSlider.kt:616-617: progress per second
    static final float DRAG_MIN_SCALE = 0f, DRAG_MAX_SCALE = 0.2f, VELOCITY_MAX_BUMP = 0.15f;
    static final float DELTA_PROGRESS = 0.015f;
    static final int LOW_TICKS = 5;
    static final float LOWER_BOOKEND = 0.05f, UPPER_BOOKEND = 1f;
    static final float EXPONENT = 1f / 0.89f;

    /** AccelerateInterpolator(1): t^2. */
    private static float accelerate(float t) {
        return t * t;
    }

    /** scaleOnDragTexture: the drag tick's strength. */
    static float dragScale(float velocity, float progress) {
        float v = accelerate(Math.min(Math.abs(velocity) / MAX_VELOCITY, 1f));
        float position = (DRAG_MAX_SCALE - DRAG_MIN_SCALE) * accelerate(clamp01(progress)) + DRAG_MIN_SCALE;
        float scale = position + v * VELOCITY_MAX_BUMP;
        return clamp01((float) Math.pow(scale, EXPONENT));
    }

    /** scaleOnEdgeCollision: the bookend tick's strength. */
    static float edgeScale(float velocity) {
        float v = accelerate(Math.min(Math.abs(velocity) / MAX_VELOCITY, 1f));
        float scale = (UPPER_BOOKEND - LOWER_BOOKEND) * v + LOWER_BOOKEND;
        return clamp01((float) Math.pow(scale, EXPONENT));
    }

    /** A DC motor's tap lasts 45 to 70 ms (the touch intensity is its length): counted as one low tick while dragging. */
    static final long DC_TAP_MS = 45L;
    /** The shortest time between two taps of a DC motor, also at the ends, so that they never run into one buzz. */
    static final long DC_GAP_MS = 120L;

    /**
     * canVibrateOnDragTexture (continuous slider): after a bookend at once, otherwise only when both the time since the
     * last tick (LOW_TICKS low-tick durations) and the progress since it (1.5 %) have passed.
     */
    static boolean dragTick(long now, long lastTime, float progress, float lastProgress, long lowTickMs,
            boolean fromBookend) {
        if (fromBookend) return true;
        return now - lastTime >= lowTickMs * LOW_TICKS && Math.abs(progress - lastProgress) >= DELTA_PROGRESS;
    }
}
