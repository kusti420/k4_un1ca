package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Host test of the brightness slider maths (run.sh): ShoalTrack, ShoalBrightnessMath (IchthysOS's gamma-space level,
 * the auto-brightness floor, the drag haptics) and what the shipped code relies on about the mapping. The device calls
 * SystemUI's own BrightnessUtils; G2L / L2G below are a line-by-line copy of its decoded smali (same hex constants,
 * MathUtils float semantics), so the level <-> linear round trip of ShoalBrightnessController is checked, and so is
 * the difference from One UI's own slider (the brightness normalised linearly).
 */
public final class BrightnessTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static final float R = 0.5f;
    private static final float A = Float.intBitsToFloat(0x3e371ff0);
    private static final float B = Float.intBitsToFloat(0x3e91c020);
    private static final float C = Float.intBitsToFloat(0x3f0f564f);

    private static float norm(float start, float stop, float v) { return (v - start) / (stop - start); }
    private static float lerp(float start, float stop, float t) { return start + (stop - start) * t; }

    /** BrightnessUtils.convertGammaToLinearFloat(FFI)F (min, max, gamma). */
    static float g2l(float min, float max, int val) {
        float n = norm(0f, 65535f, val);
        float ret = n <= R ? (n / R) * (n / R) : (float) Math.exp((n - C) / A) + B;
        ret = Math.max(0f, Math.min(ret, 12f));
        return lerp(min, max, ret / 12f);
    }

    /** BrightnessUtils.convertLinearToGammaFloat(FFF)I (value, min, max). */
    static int l2g(float val, float min, float max) {
        float n = norm(min, max, val) * 12f;
        float ret = n <= 1f ? (float) Math.sqrt(n) * R : A * (float) Math.log(n - B) + C;
        return Math.round(lerp(0f, 65535f, ret));
    }

    public static void main(String[] args) {
        // the decoded constants are AOSP's
        check(Math.abs(A - 0.17883277f) < 1e-7f && Math.abs(B - 0.28466892f) < 1e-7f && Math.abs(C - 0.55991073f) < 1e-7f,
                "BrightnessUtils constants");

        float[][] ranges = {{0f, 1f}, {0.0039f, 1f}, {0.002f, 0.8f}, {0.05f, 0.47f}};
        for (float[] r : ranges) {
            float min = r[0], max = r[1];
            float worstSet = 0f, worstRead = 0f, last = -1f;
            boolean monotonic = true;
            for (int i = 0; i <= 1000; i++) {
                float level = i / 1000f;
                // the setters: ShoalBrightnessController.linearOf (gamma space, BrightnessSliderViewModel)
                int gamma = Math.max(0, Math.min(ShoalBrightnessMath.gammaOfLevel(level), 0xffff));
                float linear = Math.max(min, Math.min(g2l(min, max, gamma), max));
                worstSet = Math.max(worstSet, Math.abs(gamma / 65535f - level));
                if (linear < last) monotonic = false;
                last = linear;
                // the reader: ShoalBrightnessController.readInfo / levelOf, the level shown for that brightness
                float back = ShoalBrightnessMath.levelOfGamma(l2g(linear, min, max));
                worstRead = Math.max(worstRead, Math.abs(back - level));
            }
            String tag = "[" + min + ", " + max + "]";
            check(worstSet < 1e-4f, tag + " the level is the gamma position, worst " + worstSet);
            check(worstRead < 2e-3f, tag + " linear -> level round trip, worst " + worstRead);
            check(monotonic, tag + " monotonic");
            check(g2l(min, max, l2g(0f, 0f, 1f)) == min && Math.abs(g2l(min, max, l2g(1f, 0f, 1f)) - max) < 1e-6f,
                    tag + " ends");
        }

        // the gamma level is not One UI's linear one: half the screen's range reads high, not 50 %
        float halfLinear = lerp(0.0039f, 1f, 0.5f);
        int pctGamma = ShoalBrightnessMath.percent(ShoalBrightnessMath.levelOfGamma(l2g(halfLinear, 0.0039f, 1f)));
        int pctSamsung = Math.round(g2l(0f, 1f, l2g(halfLinear, 0.0039f, 1f)) * 100f);
        check(pctSamsung == 50, "One UI's own slider shows half the range as 50 % (" + pctSamsung + ")");
        check(pctGamma > 80 && pctGamma < 95, "IchthysOS shows it in gamma space (" + pctGamma + " %)");
        int pctLow = ShoalBrightnessMath.percent(ShoalBrightnessMath.levelOfGamma(l2g(lerp(0.0039f, 1f, 0.05f), 0.0039f, 1f)));
        check(pctLow > 30 && pctLow < 45, "5 % of the range reads about 39 % (" + pctLow + ")");
        check(ShoalBrightnessMath.percent(0f) == 0 && ShoalBrightnessMath.percent(1f) == 100, "percent ends");
        check(ShoalBrightnessMath.gammaOfLevel(2f) == 65535 && ShoalBrightnessMath.gammaOfLevel(-1f) == 0
                && ShoalBrightnessMath.levelOfGamma(70000) == 1f, "gamma clamps");

        // the floor (ShoalBrightnessSlider.kt:164, :345-346, :407-455, :562-576)
        check(!ShoalBrightnessMath.showFloor(true, false) && !ShoalBrightnessMath.showFloor(false, true)
                && ShoalBrightnessMath.showFloor(true, true), "floor shows only when on and in auto");
        check(ShoalBrightnessMath.clampToFloor(0.2f, 0.4f, true) == 0.4f, "main value held at the floor");
        check(ShoalBrightnessMath.clampToFloor(0.6f, 0.4f, true) == 0.6f, "above the floor: unchanged");
        check(ShoalBrightnessMath.clampToFloor(0.2f, 0.4f, false) == 0.2f, "hidden floor: no clamp");
        float tw = 1000f, te = 28f * 2.625f;         // 56 dp track (pill corner) at 2.625 px / dp
        float fx = ShoalBrightnessMath.floorX(0f, tw, te, false);
        check(fx == te, "floor at 0 is drawn at the knob stop, not the edge");
        check(ShoalBrightnessMath.grabsFloor(te + 80f, 0f, tw, te, false, 84f), "within 32 dp of the drawn bar grabs");
        check(!ShoalBrightnessMath.grabsFloor(te + 90f, 0f, tw, te, false, 84f), "farther does not");
        check(ShoalBrightnessMath.grabsFloor(tw - te, 0f, tw, te, true, 1f), "RTL: the bar mirrors");
        // the floor round trip: linear (the key) -> level -> linear stays put
        for (float lin : new float[] {0.01f, 0.1f, 0.3f, 0.7f}) {
            int g = l2g(lin, 0.0039f, 1f);
            float lvl = ShoalBrightnessMath.levelOfGamma(g);
            float again = g2l(0.0039f, 1f, ShoalBrightnessMath.gammaOfLevel(lvl));
            check(Math.abs(again - lin) < 2e-3f, "floor round trip " + lin + " -> " + again);
        }
        // the track shapes (QsSliderShape)
        check(ShoalBrightnessMath.cornerDp(0, 56f) == 28f && ShoalBrightnessMath.cornerDp(1, 56f) == 28f,
                "default and circle: the pill");
        check(ShoalBrightnessMath.cornerDp(2, 56f) == 14f && ShoalBrightnessMath.cornerDp(3, 56f) == 0f,
                "rounded square, square");
        check(ShoalBrightnessMath.cornerDp(9, 56f) == 28f, "unknown = default");

        // the drag haptics (SliderHapticFeedbackProvider with BrightnessSlider.kt's config)
        check(ShoalBrightnessMath.dragScale(0f, 0f) == 0f, "still at the start: silent scale");
        float top = ShoalBrightnessMath.dragScale(0f, 1f);
        check(Math.abs(top - (float) Math.pow(0.2f, 1f / 0.89f)) < 1e-5f, "position scale at the end " + top);
        float fast = ShoalBrightnessMath.dragScale(5f, 1f);
        check(Math.abs(fast - (float) Math.pow(0.35f, 1f / 0.89f)) < 1e-5f, "velocity bump capped at 1 progress/s");
        check(ShoalBrightnessMath.dragScale(0.5f, 0.5f) > ShoalBrightnessMath.dragScale(0.2f, 0.5f), "faster is stronger");
        check(Math.abs(ShoalBrightnessMath.edgeScale(0f) - (float) Math.pow(0.05f, 1f / 0.89f)) < 1e-6f, "bookend low");
        check(ShoalBrightnessMath.edgeScale(3f) == 1f, "bookend full");
        check(!ShoalBrightnessMath.dragTick(100, 90, 0.5f, 0.4f, 12, false), "too soon (5 low ticks = 60 ms)");
        check(!ShoalBrightnessMath.dragTick(200, 90, 0.41f, 0.4f, 12, false), "too little progress (< 1.5 %)");
        check(ShoalBrightnessMath.dragTick(200, 90, 0.42f, 0.4f, 12, false), "both passed");
        check(ShoalBrightnessMath.dragTick(91, 90, 0.4f, 0.4f, 12, true), "right after a bookend");

        // ShoalTrack: the stops, clamping, RTL mirror, the fill
        float w = 1000f, e = 73.5f;
        check(ShoalTrack.fracAt(e, w, e, false) == 0f && ShoalTrack.fracAt(w - e, w, e, false) == 1f, "stops");
        check(ShoalTrack.fracAt(0f, w, e, false) == 0f && ShoalTrack.fracAt(w, w, e, false) == 1f, "clamped");
        check(ShoalTrack.fracAt(e, w, e, true) == 1f && ShoalTrack.fracAt(w - e, w, e, true) == 0f, "rtl stops");
        for (int i = 0; i <= 100; i++) {
            float l = i / 100f;
            for (boolean rtl : new boolean[] {false, true}) {
                float back = ShoalTrack.fracAt(ShoalTrack.xOf(l, w, e, rtl), w, e, rtl);
                check(Math.abs(back - l) < 1e-5f, "xOf/fracAt " + l + " rtl=" + rtl + " -> " + back);
            }
        }
        float[] f0 = ShoalTrack.fill(0f, w, e, false), f1 = ShoalTrack.fill(1f, w, e, false);
        float[] h = ShoalTrack.fill(0.5f, w, e, false), hr = ShoalTrack.fill(0.5f, w, e, true);
        check(f0[1] <= f0[0], "fill empty at 0");
        check(f1[0] == 0f && f1[1] == w, "fill full at 1");
        check(h[0] == 0f && Math.abs(h[1] - w / 2f) < 1e-3f, "fill half");
        check(hr[1] == w && Math.abs(hr[0] - w / 2f) < 1e-3f, "fill half rtl");
        float[] r0 = ShoalTrack.fill(0f, w, e, true);
        check(r0[1] <= r0[0], "fill empty at 0 rtl");

        if (failures > 0) {
            System.out.println(failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("BrightnessTest: ok");
    }
}
