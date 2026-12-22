package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Geometry of the Shoal brightness track (IchthysOS ShoalBrightnessSlider.kt fracAt / drawShoalTrack). The level's x
 * runs between two stops {@code edge} px in from the pill's ends (a corner radius in), so 0 % and 100 % are in reach
 * of a finger; the fill runs from the start edge to that x, all of the pill at 100 % and nothing at 0 %.
 * No Android types: src/test runs it on the host.
 */
final class ShoalTrack {
    private ShoalTrack() {}

    /** The level (0..1) under the finger at {@code x} on a track {@code width} px wide. */
    static float fracAt(float x, float width, float edge, boolean rtl) {
        float span = Math.max(width - 2f * edge, 1f);
        float f = (x - edge) / span;
        f = f < 0f ? 0f : Math.min(f, 1f);
        return rtl ? 1f - f : f;
    }

    /** The x of {@code level} between the stops. */
    static float xOf(float level, float width, float edge, boolean rtl) {
        float f = level < 0f ? 0f : Math.min(level, 1f);
        float x = edge + f * Math.max(width - 2f * edge, 0f);
        return rtl ? width - x : x;
    }

    /** {left, right} of the filled part, empty (left == right) at 0. */
    static float[] fill(float level, float width, float edge, boolean rtl) {
        float[] bounds = new float[2];
        fill(level, width, edge, rtl, bounds);
        return bounds;
    }

    static void fill(float level, float width, float edge, boolean rtl, float[] bounds) {
        float end;
        if (level >= 0.999f) end = rtl ? 0f : width;
        else if (level <= 0.001f) end = rtl ? width : 0f;
        else end = xOf(level, width, edge, rtl);
        bounds[0] = rtl ? end : 0f;
        bounds[1] = rtl ? width : end;
    }
}
