package com.android.systemui.samsung.quicksetting.shoal;

import android.os.SystemClock;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.util.Log;
import android.view.HapticFeedbackConstants;
import android.view.View;

/**
 * The brightness slider's drag haptics, AOSP's SliderHapticFeedbackProvider as BrightnessSlider.kt configures it
 * (ShoalBrightnessMath has the maths): a low tick at most every five low-tick durations and 1.5 % of progress, scaled
 * by the position and the drag velocity, and a stronger tick when the handle hits either end. MSDL plays these as
 * PRIMITIVE_LOW_TICK / PRIMITIVE_TICK compositions; where the vibrator has no primitives the View's own segment ticks
 * stand in (unscaled). A DC motor plays neither: there every tick is One UI's own tap (ShoalTileActions.tick), which is
 * longer, so the ticks are further apart. Off with crDroid's qs_brightness_slider_haptic (ShoalHaptics.SLIDER). Main thread.
 */
final class ShoalSliderHaptics {
    private final View view;
    private Vibrator vibrator;
    private boolean primitives, dcMotor;
    private long lowTickMs = 12;
    private long lastTime, lastTap;
    private float lastProgress = -1f;
    private boolean atLower, atUpper;
    private boolean enabled = true;

    ShoalSliderHaptics(View view) {
        this.view = view;
        try {
            vibrator = view.getContext().getSystemService(Vibrator.class);
            if (vibrator != null && vibrator.areAllPrimitivesSupported(VibrationEffect.Composition.PRIMITIVE_LOW_TICK,
                    VibrationEffect.Composition.PRIMITIVE_TICK)) {
                primitives = true;
                int[] d = vibrator.getPrimitiveDurations(VibrationEffect.Composition.PRIMITIVE_LOW_TICK);
                if (d.length > 0 && d[0] > 0) lowTickMs = d[0];
            } else if (ShoalTileActions.dcMotor(view.getContext())) {
                dcMotor = true;
                lowTickMs = ShoalBrightnessMath.DC_TAP_MS;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "slider haptics: vibrator", t);
        }
    }

    /** A drag starts (SliderStateTracker: handle acquired). */
    void start() {
        enabled = ShoalHaptics.sliderHaptics(view.getContext());
        lastTime = 0L;
        lastProgress = -1f;
        atLower = atUpper = false;
    }

    /** The value moved to {@code progress} (0..1) at {@code velocity} (progress per second). */
    void onProgress(float progress, float velocity) {
        if (!enabled) return;
        if (progress <= 0f) {
            if (!atLower) {
                atLower = true;
                play(VibrationEffect.Composition.PRIMITIVE_TICK, ShoalBrightnessMath.edgeScale(velocity),
                        HapticFeedbackConstants.SEGMENT_TICK);
            }
            return;
        }
        if (progress >= 1f) {
            if (!atUpper) {
                atUpper = true;
                play(VibrationEffect.Composition.PRIMITIVE_TICK, ShoalBrightnessMath.edgeScale(velocity),
                        HapticFeedbackConstants.SEGMENT_TICK);
            }
            return;
        }
        boolean fromBookend = !dcMotor && (atLower || atUpper);
        atLower = atUpper = false;
        long now = SystemClock.elapsedRealtime();
        if (!ShoalBrightnessMath.dragTick(now, lastTime, progress, lastProgress, lowTickMs, fromBookend)) return;
        play(VibrationEffect.Composition.PRIMITIVE_LOW_TICK, ShoalBrightnessMath.dragScale(velocity, progress),
                HapticFeedbackConstants.SEGMENT_FREQUENT_TICK);
        lastTime = now;
        lastProgress = progress;
    }

    private void play(int primitive, float scale, int fallback) {
        try {
            if (primitives) {
                vibrator.vibrate(VibrationEffect.startComposition().addPrimitive(primitive, scale).compose(),
                        VibrationAttributes.createForUsage(VibrationAttributes.USAGE_TOUCH));
            } else {
                if (dcMotor) {
                    long now = SystemClock.elapsedRealtime();
                    if (now - lastTap < ShoalBrightnessMath.DC_GAP_MS) return;
                    lastTap = lastTime = now;
                }
                ShoalTileActions.tick(view, fallback);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "slider haptics", t);
        }
    }
}
