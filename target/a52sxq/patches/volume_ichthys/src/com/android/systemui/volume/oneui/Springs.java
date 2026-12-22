package com.android.systemui.volume.oneui;

import android.view.Choreographer;

/**
 * Frame-driven runners for {@link SpringMath}: {@link ComposeAnimatable} behaves as Compose's Animatable(Float) /
 * animateFloatAsState (an animation is evaluated from its start value, start velocity and play time, ends after the
 * estimated duration and lands on the target; a new animateTo starts from the current value and velocity), and
 * {@link DynSpring} as androidx.dynamicanimation's SpringAnimation (integrated frame by frame, the first frame only
 * records the time, ends at equilibrium; animateToFinalPosition while running retargets, half of the frame at the old
 * target and half at the new one). Main thread only.
 */
final class Springs {
    private Springs() {}

    /** Both engines run on the system animator duration scale (0 = jump to the end). */
    static long scaled(long ms) {
        float scale = android.animation.ValueAnimator.getDurationScale();
        return scale == 0f ? Integer.MAX_VALUE : (long) (ms / scale);
    }

    interface Setter {
        void set(float value);
    }

    /** Compose Animatable(Float) with spring specs (visibilityThreshold 0.01). */
    static final class ComposeAnimatable implements Choreographer.FrameCallback {
        private final Setter setter;
        private float value;
        private float velocity;
        // running animation
        private boolean running;
        private float startValue;
        private float startVelocity;
        private float target;
        private float stiffness;
        private float damping;
        private long durationMs;
        private long startFrameNanos = -1;
        private Runnable onEnd;

        ComposeAnimatable(float initial, Setter setter) {
            this.value = initial;
            this.setter = setter;
        }

        float value() {
            return value;
        }

        boolean isRunning() {
            return running;
        }

        /** animateTo(target, spring(dampingRatio, stiffness)); onEnd runs when it finishes (not when interrupted). */
        void animateTo(float targetValue, float dampingRatio, float stiff, Runnable whenDone) {
            // a new animateTo interrupts the running one and starts from the current value and velocity
            Choreographer.getInstance().removeFrameCallback(this);
            startValue = value;
            startVelocity = velocity;
            target = targetValue;
            stiffness = stiff;
            damping = dampingRatio;
            durationMs = SpringMath.composeDurationMillis(stiffness, damping, startValue, target, startVelocity,
                    SpringMath.COMPOSE_DEFAULT_THRESHOLD);
            onEnd = whenDone;
            startFrameNanos = -1;
            running = true;
            Choreographer.getInstance().postFrameCallback(this);
        }

        /** snapTo / the snap() spec: the value jumps, nothing runs. */
        void snapTo(float v) {
            stop();
            value = v;
            velocity = 0f;
            setter.set(v);
        }

        /** An interrupted animation (its coroutine cancelled): value stays, velocity is cleared. */
        void stop() {
            if (running) {
                Choreographer.getInstance().removeFrameCallback(this);
                running = false;
                velocity = 0f;
                onEnd = null;
            }
        }

        @Override
        public void doFrame(long frameTimeNanos) {
            OneUiVolume.safe(() -> {
                if (!running) return;
                if (startFrameNanos < 0) startFrameNanos = frameTimeNanos;
                long playMs = scaled((frameTimeNanos - startFrameNanos) / 1_000_000L);
                if (playMs >= durationMs) {
                    value = target;
                    velocity = 0f;
                    running = false;
                    setter.set(value);
                    Runnable r = onEnd;
                    onEnd = null;
                    if (r != null) r.run();
                    return;
                }
                float[] mv = SpringMath.updateValues(target, stiffness, damping, startValue, startVelocity, playMs);
                value = mv[0];
                velocity = mv[1];
                setter.set(value);
                Choreographer.getInstance().postFrameCallback(this);
            });
        }
    }

    /** androidx.dynamicanimation SpringAnimation on a FloatValueHolder. */
    static final class DynSpring implements Choreographer.FrameCallback {
        interface EndListener {
            void onEnd(boolean canceled);
        }

        private final Setter setter;
        private float stiffness;
        private float damping;
        private float minimumVisibleChange = 1f;   // DynamicAnimation.MIN_VISIBLE_CHANGE_PIXELS for a value holder
        private float finalPosition;
        private Float pendingPosition;
        private float value;
        private float velocity;
        private boolean running;
        private long lastFrameNanos;
        private EndListener endListener;

        DynSpring(float initialValue, float stiffness, float dampingRatio, Setter setter) {
            this.value = initialValue;
            this.stiffness = stiffness;
            this.damping = dampingRatio;
            this.setter = setter;
        }

        DynSpring setMinimumVisibleChange(float change) {
            minimumVisibleChange = change;
            return this;
        }

        float value() {
            return value;
        }

        /** FloatValueHolder.setValue while not animating (the overscroll Move). */
        void setHolderValue(float v) {
            value = v;
        }

        boolean isRunning() {
            return running;
        }

        void setEndListener(EndListener l) {
            endListener = l;
        }

        void animateToFinalPosition(float position) {
            if (running) {
                pendingPosition = position;
            } else {
                finalPosition = position;
                running = true;
                lastFrameNanos = 0;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }

        /** cancel(): stops where it is; the velocity is kept (DynamicAnimation does not clear it). */
        void cancel() {
            if (!running) return;
            Choreographer.getInstance().removeFrameCallback(this);
            running = false;
            lastFrameNanos = 0;
            EndListener l = endListener;
            if (l != null) l.onEnd(true);
        }

        @Override
        public void doFrame(long frameTimeNanos) {
            OneUiVolume.safe(() -> {
                if (!running) return;
                if (lastFrameNanos == 0) {
                    // First frame.
                    lastFrameNanos = frameTimeNanos;
                    setter.set(value);
                    Choreographer.getInstance().postFrameCallback(this);
                    return;
                }
                long deltaT = scaled((frameTimeNanos - lastFrameNanos) / 1_000_000L);
                lastFrameNanos = frameTimeNanos;
                boolean finished;
                if (pendingPosition != null) {
                    // Approximate by considering half of the time spring position stayed at the old position, half
                    // of the time it's at the new position.
                    float[] m = SpringMath.updateValues(finalPosition, stiffness, damping, value, velocity, deltaT / 2);
                    finalPosition = pendingPosition;
                    pendingPosition = null;
                    m = SpringMath.updateValues(finalPosition, stiffness, damping, m[0], m[1], deltaT / 2);
                    value = m[0];
                    velocity = m[1];
                } else {
                    float[] m = SpringMath.updateValues(finalPosition, stiffness, damping, value, velocity, deltaT);
                    value = m[0];
                    velocity = m[1];
                }
                finished = SpringMath.dynAtEquilibrium(value, velocity, finalPosition, minimumVisibleChange);
                if (finished) {
                    value = finalPosition;
                    velocity = 0f;
                }
                setter.set(value);
                if (finished) {
                    running = false;
                    lastFrameNanos = 0;
                    EndListener l = endListener;
                    if (l != null) l.onEnd(false);
                } else {
                    Choreographer.getInstance().postFrameCallback(this);
                }
            });
        }
    }
}
