package com.android.systemui.volume.oneui;

/**
 * The arithmetic of the IchthysOS slider, kept apart from the Views so the host test can run it. Every formula is the
 * Kotlin expression it comes from (file and statement named on each method).
 */
public final class OneUiSliderMath {
    static final int UPDATE_GRACE_MS = 1000;
    private OneUiSliderMath() {}

    /** Kotlin Float.roundToInt() (Math.round: half up). */
    static int roundToInt(float v) {
        return Math.round(v);
    }

    static float coerceIn(float v, float min, float max) {
        return v < min ? min : (v > max ? max : v);
    }

    /** OneUiVolumeSlider: span = (max - min).takeIf { it > 0f } ?: 1f */
    public static float span(float min, float max) {
        float s = max - min;
        return s > 0f ? s : 1f;
    }

    /** OneUiVolumeSlider: fraction = ((state.value - min) / span).coerceIn(0f, 1f) */
    public static float fraction(float value, float min, float max) {
        return coerceIn((value - min) / span(min, max), 0f, 1f);
    }

    /**
     * OneUiVolumeSlider relative drag: (startValue - (totalY / size.height) * span).roundToInt().toFloat()
     * .coerceIn(min, max).
     */
    public static float dragValue(float startValue, float totalY, int height, float min, float max) {
        return coerceIn(roundToInt(startValue - (totalY / height) * span(min, max)), min, max);
    }

    /** OneUiVolumeSlider: on the first drag delta, mode = if (abs(totalX) > abs(totalY)) 2 (swipe) else 1 (level). */
    public static int dragMode(float totalX, float totalY) {
        return Math.abs(totalX) > Math.abs(totalY) ? 2 : 1;
    }

    /** OneUiVolumeSlider: towardEdge = if (panelOnLeft) totalX < 0 else totalX > 0 */
    public static boolean towardEdge(float totalX, boolean panelOnLeft) {
        return panelOnLeft ? totalX < 0 : totalX > 0;
    }

    /**
     * OneUiVolumeSlider.toggleMute: returns {newRestoreValue, target}. Muting remembers the level; unmuting restores
     * it (coerced), or min + 1 when that is not above min.
     */
    public static float[] toggleMute(float current, float min, float max, float restoreValue) {
        if (current > min) {
            return new float[] {current, min};
        }
        float target = coerceIn(restoreValue, min, max);
        if (!(target > min)) target = min + 1f;
        return new float[] {restoreValue, target};
    }

    /**
     * VolumeDialogSliderViewModel.state value (VOLUME_UPDATE_GRACE_PERIOD 1000 ms): the user's own value while their
     * last change is younger than the grace period (levelMin when they set the minimum), else the model's level
     * (levelMin when muted). userVolume null = no user update yet.
     */
    public static float stateValue(VolumeDialogStreamModel model, Float userVolume, long userTimestampMillis,
            long nowMillis) {
        boolean isInGracePeriod = userVolume != null && nowMillis - userTimestampMillis < UPDATE_GRACE_MS;
        boolean isMinimumVolume = userVolume != null && model.levelMin == (SamsungStreams.isFineMedia(model.stream)
                ? userVolume : roundToInt(userVolume));
        if (userVolume != null && isInGracePeriod) {
            return isMinimumVolume ? model.levelMin : userVolume;
        }
        return model.muted ? model.levelMin : model.displayLevel;
    }

    /** VolumeDialogSliderInteractor.slider: level coerced into [levelMin, levelMax]. */
    public static VolumeDialogStreamModel coerceLevel(VolumeDialogStreamModel m) {
        if (m.displayLevel < m.levelMin || m.displayLevel > m.levelMax) {
            return m.withLevel(Math.max(m.levelMin, Math.min(m.levelMax, m.level)));
        }
        return m;
    }

    /** Compose's semantics: a scroll action moves a progress range by (max - min) / AccessibilitySliderStepsCount (20). */
    public static float a11yScrollTarget(float current, float min, float max, boolean forward) {
        float hi = Math.max(max, min);
        float lo = Math.min(min, max);
        // The controller accepts whole levels; a single accessibility action must reach the next one.
        float inc = Math.max(1f, (hi - lo) / 20f);
        return current + (forward ? inc : -inc);
    }

    /** VolumeDialogViewBinder.applyAnimationProgress: translationX = lerp(width, 0, fraction) (Int lerp). */
    public static int slideTranslation(int width, float fraction) {
        // androidx.compose.ui.util.lerp(Int, Int, Float) = start + ((stop - start) * fraction.toDouble()).roundToInt()
        return width + (int) Math.round((0 - width) * (double) fraction);
    }

    /** VolumeDialogViewBinder.applyAnimationProgress: alpha = ceil(fraction). */
    public static float slideAlpha(float fraction) {
        return (float) Math.ceil(fraction);
    }

    /** A step in tenths as the language writes it: 75 is "7.5", "7,5" in German, Arabic digits in Arabic. */
    static String stepLabel(int tenths, java.util.Locale locale) {
        java.text.NumberFormat f = java.text.NumberFormat.getInstance(locale);
        f.setGroupingUsed(false);
        f.setMaximumFractionDigits(1);
        return f.format(tenths / 10.0);
    }
}
