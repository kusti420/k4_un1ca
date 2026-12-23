package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The media dock's and full player's maths with no Android types (src/test MediaTest): playback position, the dock's
 * gliding progress line, swipe-to-dismiss (ShoalMediaDock.kt:155-193, :366-425) and which button goes in each
 * secondary slot (MediaDataManager's rule: the system's skip, else an app's custom action, else an empty slot when the
 * app asks for it to be reserved).
 */
final class ShoalMediaMath {
    private ShoalMediaMath() {}

    /** ShoalMediaDock.kt:183 ProgressGlideMillis. */
    static final long GLIDE_MS = 500L;
    /** :186 DismissDistanceFraction, :188 DismissVelocity (dp/s), :190 LockedDragResistance, :191 SlideOutMillis. */
    static final float DISMISS_FRACTION = 0.4f, DISMISS_VELOCITY_DP = 600f, LOCKED_RESISTANCE = 0.2f;
    static final long SLIDE_OUT_MS = 180L, DISMISS_TIMEOUT_MS = 1000L;

    /** PlaybackState: position extrapolated to {@code now} while it advances (speed != 0), clamped to [0, duration]. */
    static long position(long position, long updateTime, float speed, boolean advancing, long now, long duration) {
        long p = position;
        if (advancing && updateTime > 0 && speed != 0f) p = position + (long) ((now - updateTime) * speed);
        if (p < 0) p = 0;
        if (duration > 0 && p > duration) p = duration;
        return p;
    }

    /** The progress fraction, NaN when there is no duration (no progress line then). */
    static float fraction(long position, long duration) {
        if (duration <= 0) return Float.NaN;
        float f = position / (float) duration;
        return f < 0f ? 0f : Math.min(f, 1f);
    }

    /** tween(500, Linear) from {@code from} to {@code to}, {@code t} ms in. */
    static float glide(float from, float to, long t) {
        if (t >= GLIDE_MS) return to;
        if (t <= 0) return from;
        return from + (to - from) * (t / (float) GLIDE_MS);
    }

    /** How far the strip follows the finger: fully when it can be dismissed, else with resistance. */
    static float follow(float dx, boolean dismissable) {
        return dismissable ? dx : dx * LOCKED_RESISTANCE;
    }

    /** onDragStopped: far enough (40 % of the width) or flung (600 dp/s, the same way as the offset). */
    static boolean dismisses(float offset, float velocity, float width, float density) {
        boolean far = Math.abs(offset) > width * DISMISS_FRACTION;
        boolean flung = Math.abs(velocity) > DISMISS_VELOCITY_DP * density && velocity * offset > 0f;
        return far || flung;
    }

    /** The strip's alpha while it is dragged away. */
    static float dragAlpha(float offset, float width) {
        if (width <= 0f) return 1f;
        float out = Math.abs(offset) / width;
        return Math.max(0f, Math.min(1f - out, 1f));
    }

    static final int SLOT_NONE = 0, SLOT_SKIP = 1, SLOT_CUSTOM = 2, SLOT_RESERVED = 3;

    /**
     * A secondary slot (previous or next): the system's skip when the session supports it, else the next custom action
     * of the app (index {@code customIndex} of {@code customs}), else an empty kept slot when the app reserved it
     * (MediaConstants.SESSION_EXTRAS_KEY_SLOT_RESERVATION_SKIP_TO_PREV / _NEXT), else nothing.
     */
    static int slot(boolean skipSupported, int customs, int customIndex, boolean reserved) {
        if (skipSupported) return SLOT_SKIP;
        if (reserved) return SLOT_RESERVED;
        if (customIndex < customs) return SLOT_CUSTOM;
        return SLOT_NONE;
    }

    /** "m:ss" or "h:mm:ss" (the media player's elapsed / total texts). */
    static String clock(long ms) {
        if (ms < 0) ms = 0;
        long s = ms / 1000, h = s / 3600, m = (s / 60) % 60, sec = s % 60;
        return h > 0 ? String.format(java.util.Locale.getDefault(), "%d:%02d:%02d", h, m, sec)
                : String.format(java.util.Locale.getDefault(), "%d:%02d", m, sec);
    }
}
