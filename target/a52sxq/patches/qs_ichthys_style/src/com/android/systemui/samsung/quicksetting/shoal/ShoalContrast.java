package com.android.systemui.samsung.quicksetting.shoal;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * IchthysOS SettingsLib ShoalContrast.kt (commit 1370b6338dc7 "adaptive accent contrast: text 5:1, marks 3.5:1, onFill"),
 * line for line: adaptive contrast for the accent (or any colour) used as a FOREGROUND on a Shoal surface. A colour
 * that already reaches the ratio against every background is returned unchanged; otherwise only its tone moves (CAM16
 * hue and chroma kept, L* moved: HCT tone), lighter on a dark surface and darker on a light one, until it does.
 * The CAM16 maths is AOSP's own (ShoalCam, generated from com.android.internal.graphics.cam), the WCAG maths
 * ColorUtils.calculateLuminance / calculateContrast; no Android types, so src/test runs it on the host.
 */
final class ShoalContrast {
    /** ShoalContrast.kt:49 text in the accent: WCAG 4.5:1 plus a margin for low screen brightness. */
    static final double TEXT = 5.0;
    /** ShoalContrast.kt:52 icons, outlines, rings, thin bars: WCAG 3:1 plus the same margin. */
    static final double GRAPHIC = 3.5;
    /** ShoalContrast.kt:58 floor for a deliberately dimmed (disabled-looking) accent mark, see dimmed. */
    static final double DIMMED = 3.0;

    private static final int BLACK = 0xFF000000;
    private static final int WHITE = 0xFFFFFFFF;
    private static final int CACHE_SIZE = 64;

    /** ShoalContrast.kt:64-68: results are cached, so a per-second clock tick or a draw pass can call this. */
    private static final LinkedHashMap<String, Integer> CACHE = new LinkedHashMap<String, Integer>(CACHE_SIZE, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, Integer> eldest) {
            return size() > CACHE_SIZE;
        }
    };

    private ShoalContrast() {}

    /** ShoalContrast.kt:71. */
    static int forText(int fg, int... bgs) {
        return readable(fg, TEXT, bgs);
    }

    /** ShoalContrast.kt:74. */
    static int forGraphic(int fg, int... bgs) {
        return readable(fg, GRAPHIC, bgs);
    }

    /**
     * ShoalContrast.kt:83-98: fg unchanged when it reaches ratio against every one of bgs; otherwise fg with its tone
     * moved away from them at the first tone that does, white / black as the last resort. The alpha of fg is kept; the
     * contrast is measured on its opaque colour; bgs are treated as opaque. No backgrounds: fg unchanged.
     */
    static int readable(int fg, double ratio, int... bgs) {
        if (bgs == null || bgs.length == 0) return fg;
        int alpha = fg & BLACK;
        int opaqueFg = opaque(fg);
        if (minContrast(opaqueFg, bgs) >= ratio) return fg;
        StringBuilder key = new StringBuilder().append(opaqueFg).append('/').append(ratio);
        for (int bg : bgs) key.append('/').append(opaque(bg));
        String k = key.toString();
        Integer cached;
        synchronized (CACHE) {
            cached = CACHE.get(k);
        }
        int solved;
        if (cached != null) {
            solved = cached;
        } else {
            solved = solve(opaqueFg, ratio, bgs);
            synchronized (CACHE) {
                CACHE.put(k, solved);
            }
        }
        return alpha | (solved & 0x00FFFFFF);
    }

    /** ShoalContrast.kt:105-110, default amount 0.45 (the @JvmOverloads default). */
    static int dimmed(int fg, int bg) {
        return dimmed(fg, bg, 0.45f);
    }

    /**
     * ShoalContrast.kt:105-110: a quieter fg for a disabled or inactive mark on bg: fg pulled amount of the way towards
     * bg (ColorUtils.blendARGB), but never below DIMMED:1.
     */
    static int dimmed(int fg, int bg, float amount) {
        int blended = blendARGB(opaque(fg), opaque(bg), Math.max(0f, Math.min(1f, amount)));
        return readable(blended, DIMMED, bg);
    }

    /** ShoalContrast.kt:116-120: black or white, whichever contrasts more with a surface filled with fill. */
    static int onFill(int fill) {
        int f = opaque(fill);
        return contrast(BLACK, f) >= contrast(WHITE, f) ? BLACK : WHITE;
    }

    /** ShoalContrast.kt:124: WCAG 2.x contrast ratio of the opaque colours, in [1, 21] (ColorUtils.calculateContrast). */
    static double contrast(int a, int b) {
        double l1 = luminance(opaque(a)) + 0.05;
        double l2 = luminance(opaque(b)) + 0.05;
        return Math.max(l1, l2) / Math.min(l1, l2);
    }

    /** ColorUtils.calculateLuminance: the Y of ColorUtils.RGBToXYZ / 100. */
    static double luminance(int c) {
        double sr = ShoalCam.red(c) / 255.0;
        sr = sr < 0.04045 ? sr / 12.92 : Math.pow((sr + 0.055) / 1.055, 2.4);
        double sg = ShoalCam.green(c) / 255.0;
        sg = sg < 0.04045 ? sg / 12.92 : Math.pow((sg + 0.055) / 1.055, 2.4);
        double sb = ShoalCam.blue(c) / 255.0;
        sb = sb < 0.04045 ? sb / 12.92 : Math.pow((sb + 0.055) / 1.055, 2.4);
        return 100 * (sr * 0.2126 + sg * 0.7152 + sb * 0.0722) / 100;
    }

    /** ShoalContrast.kt:126-142. */
    private static int solve(int fg, double ratio, int[] bgs) {
        // direction: away from the backgrounds. Lighten when white beats black against their mean luminance (the
        // crossover is at a relative luminance of ~0.18).
        double lum = 0.0;
        for (int bg : bgs) lum += luminance(opaque(bg));
        boolean lighten = lum / bgs.length < 0.179;
        ShoalCam.Cam cam = ShoalCam.Cam.fromInt(fg);
        float hue = cam.getHue();
        float chroma = cam.getChroma();
        float tone = ShoalCam.CamUtils.lstarFromInt(fg);
        while (lighten ? tone < 100f : tone > 0f) {
            tone = lighten ? Math.min(100f, tone + 1f) : Math.max(0f, tone - 1f);
            int c = opaque(ShoalCam.Cam.getInt(hue, chroma, tone));
            if (minContrast(c, bgs) >= ratio) return c;
        }
        return lighten ? WHITE : BLACK;
    }

    private static double minContrast(int fg, int[] bgs) {
        double min = Double.MAX_VALUE;
        for (int bg : bgs) min = Math.min(min, contrast(fg, bg));
        return min;
    }

    private static int opaque(int argb) {
        return BLACK | (argb & 0x00FFFFFF);
    }

    /** ColorUtils.blendARGB. */
    static int blendARGB(int color1, int color2, float ratio) {
        float inverseRatio = 1 - ratio;
        float a = (color1 >>> 24) * inverseRatio + (color2 >>> 24) * ratio;
        float r = ShoalCam.red(color1) * inverseRatio + ShoalCam.red(color2) * ratio;
        float g = ShoalCam.green(color1) * inverseRatio + ShoalCam.green(color2) * ratio;
        float b = ShoalCam.blue(color1) * inverseRatio + ShoalCam.blue(color2) * ratio;
        return ((int) a << 24) | ((int) r << 16) | ((int) g << 8) | (int) b;
    }
}
