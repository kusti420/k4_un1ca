package com.android.systemui.samsung.quicksetting.shoal;

/** Scene sampled from Samsung's live shade and QS fractions. The native gesture owns settling and interruption. */
final class ShoalMotion {
    private ShoalMotion() {}

    static final float HEADER_TRAVEL_DP = 50f;
    static final float CONTENT_TRAVEL_DP = 120f;

    static float clean(float p) {
        return p > 0f ? Math.min(p, 1f) : 0f;
    }

    static float range(float p, float start, float end) {
        return clean((p - start) / (end - start));
    }

    /** Continuous velocity at both ends, with the same pose on drag, reversal, and fling. */
    static float ramp(float p, float start, float end) {
        float t = range(p, start, end);
        return t * t * (3f - 2f * t);
    }

    static float lerp(float a, float b, float t) { return a + (b - a) * t; }

    static float travel(float e) { return ramp(e, 0f, 1f); }

    static float contentAlpha(float e, float s) {
        return Math.min(ramp(e, .18f, .84f), ramp(s, .10f, .88f));
    }

    static float headerAlpha(float e, float s) {
        return Math.min(ramp(e, .32f, .96f), ramp(s, .16f, .90f));
    }

    static float contentY(float e, float s, float gridTravel, float fallback) {
        float distance = gridTravel >= 0f ? gridTravel : fallback;
        // A two-finger pull can advance both fractions in the same frame. Each describes the
        // same motion in a different coordinate system. Applying both offsets doubles travel.
        return -Math.max((1f - travel(e)) * distance, (1f - travel(s)) * fallback);
    }

    static float headerY(float e, float s, float distance) {
        return -(1f - Math.min(travel(e), travel(s))) * distance;
    }
    /** The leading edge of the opening shade sweeps through the measured collapsed row. */
    static float rowReveal(float shade, float top, float height, float lead, float panelHeight) {
        if (!(panelHeight > 0f) || !(height > 0f)) return travel(shade);
        float start = Math.max(0f, top - lead);
        float end = Math.min(panelHeight, Math.max(start + 1f, top + height + lead));
        if (!(end > start)) return travel(shade);
        return ramp(clean(shade) * panelHeight, start, end);
    }

    static boolean visible(float e, float s) {
        return contentAlpha(e, s) > 0f || headerAlpha(e, s) > 0f;
    }
}
