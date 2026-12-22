package com.android.systemui.volume.oneui;

/**
 * Port of IchthysOS sliders/ui/viewmodel/VolumeDialogOverscrollViewModel.kt (@VolumeDialogSliderScope, vertical
 * dialog). The flow
 *   sliderValue.filterNotNull().map { direction }.distinctUntilChanged().flatMapLatest { direction ->
 *       if (direction == 0f) flowOf(Animate(0f)) else overscrollEvents(direction) }
 * becomes {@link #setSlider} (direction changes restart the touch tracking: flatMapLatest) and {@link #onTouch}
 * (inputEventsInteractor.event filtered to touches, while the direction is not 0).
 */
public final class VolumeDialogOverscrollViewModel {
    /** Pure function of t (PathInterpolator(0.15, 0, 0.2, 1) on the device). */
    public interface Curve {
        float getInterpolation(float t);
    }

    /** OverscrollEventModel: Move(touchOffsetPx) or Animate(targetOffsetPx). */
    public interface Sink {
        void move(float touchOffsetPx);

        void animate(float targetOffsetPx);
    }

    public static final int TOUCH_START = 0;
    public static final int TOUCH_MOVE = 1;
    public static final int TOUCH_END = 2;

    /**
     * This is the ratio between the pointer distance and the dialog offset. The pointer has to travel this distance
     * for a single point of an offset. When greater than 1 this makes the dialog to follow the touch behind.
     */
    static final float OFFSET_TO_TRANSLATION_RATIO = 3f;

    private final float maxDeviation;
    private final Curve offsetInterpolator;
    private final Sink sink;
    private Float direction;          // null until the first setSlider (sliderValue.filterNotNull)
    private Float startPosition;

    public VolumeDialogOverscrollViewModel(float maxDeviationPx, Curve offsetInterpolator, Sink sink) {
        this.maxDeviation = maxDeviationPx;
        this.offsetInterpolator = offsetInterpolator;
        this.sink = sink;
    }

    /** setSlider(value, min, max) */
    public void setSlider(float value, float min, float max) {
        float d = directionForVertical(value, min, max);
        if (direction != null && direction == d) return;   // distinctUntilChanged
        direction = d;
        startPosition = null;                                // flatMapLatest: a fresh overscrollEvents()
        if (d == 0f) {
            sink.animate(0f);
        } else if (lastTouchType >= 0) {
            // the touch events come from a StateFlow (VolumeDialogSliderTouchEventsRepository): the new
            // overscrollEvents() collection starts with the latest touch
            track(lastTouchType, lastTouchY);
        }
    }

    private int lastTouchType = -1;
    private float lastTouchY;

    /** A touch of the slider (SliderInputEvent.Touch, positions in the slider's own coordinates). */
    public void onTouch(int type, float y) {
        if (type == lastTouchType && y == lastTouchY && type != TOUCH_END) return;   // StateFlow: distinct values
        lastTouchType = type;
        lastTouchY = y;
        track(type, y);
    }

    private void track(int type, float y) {
        if (direction == null || direction == 0f) return;
        // Skip events from inside the slider bounds for the case when the user adjusts slider towards max when the
        // slider is already on max value.
        if (type == TOUCH_END) {
            startPosition = null;
            sink.animate(0f);
            return;
        }
        Float currentStartPosition = startPosition;
        float newPosition = y;
        if (currentStartPosition == null) {
            startPosition = newPosition;
        } else {
            sink.move(interpolatedOffset(newPosition, currentStartPosition, direction, maxDeviation,
                    offsetInterpolator));
        }
    }

    static float directionForVertical(float value, float min, float max) {
        if (value == min) return 1f;
        if (value == max) return -1f;
        return 0f;
    }

    static float interpolatedOffset(float newPosition, float startPosition, float direction, float maxDeviation,
            Curve interpolator) {
        float offset = (newPosition - startPosition) / OFFSET_TO_TRANSLATION_RATIO;
        if (areOfTheSameSign(direction, offset)) {
            return Math.signum(offset) * (maxDeviation * interpolator.getInterpolation(Math.abs(offset) / maxDeviation));
        }
        return 0f;
    }

    static boolean areOfTheSameSign(float lhs, float rhs) {
        if (lhs < 0) return rhs < 0;
        if (lhs > 0) return rhs > 0;
        return rhs == 0f;
    }
}
