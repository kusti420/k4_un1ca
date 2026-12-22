package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Colour maths of the Shoal panel: the IchthysOS ShoalContrast guards (ShoalContrast.java, CAM16 exactly as SettingsLib
 * ShoalContrast.kt) under their old names, and the Compose colour animation the Shoal tiles use (animateColorAsState:
 * Oklab interpolation on a critically damped spring). Plain ARGB ints and no Android types, so src/test runs it on the
 * host. The palette itself (every ichthys_* role) is ShoalTheme.
 */
final class ShoalColor {
    /** ShoalContrast.TEXT: WCAG 4.5:1 plus a margin for low screen brightness. */
    static final double TEXT = ShoalContrast.TEXT;
    /** ShoalContrast.GRAPHIC: icons, outlines, rings, thin bars (3:1 plus the same margin). */
    static final double GRAPHIC = ShoalContrast.GRAPHIC;

    static final int BLACK = 0xFF000000;
    static final int WHITE = 0xFFFFFFFF;

    /** animateColorAsState's default spring (Spring.StiffnessMedium, DampingRatioNoBouncy). */
    static final double SPRING_STIFFNESS = 1500.0;
    /** Long enough for that spring to be within 0.1 % of its target. */
    static final long SPRING_DURATION_MS = 250L;

    private ShoalColor() {}

    static int alpha(int c) {
        return c >>> 24;
    }

    static int withAlpha(int c, float factor) {
        int a = Math.round(alpha(c) * Math.max(0f, Math.min(1f, factor)));
        return (a << 24) | (c & 0x00FFFFFF);
    }

    private static double lin(int channel) {
        double c = channel / 255.0;
        return c <= 0.04045 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4);
    }

    private static int gamma(double l) {
        l = Math.max(0.0, Math.min(1.0, l));
        double c = l <= 0.0031308 ? l * 12.92 : 1.055 * Math.pow(l, 1 / 2.4) - 0.055;
        return (int) Math.round(Math.max(0.0, Math.min(1.0, c)) * 255.0);
    }

    /** WCAG relative luminance of the opaque colour (ShoalContrast / ColorUtils.calculateLuminance). */
    static double luminance(int c) {
        return ShoalContrast.luminance(c);
    }

    /** WCAG 2.x contrast ratio of the opaque colours, in [1, 21] (ShoalContrast.contrast). */
    static double contrast(int a, int b) {
        return ShoalContrast.contrast(a, b);
    }

    /** ShoalContrast.onFill: black or white, whichever contrasts more with a surface filled with {@code fill}. */
    static int onFill(int fill) {
        return ShoalContrast.onFill(fill);
    }

    /** ShoalContrast.readable (CAM16 tone walk, exactly as IchthysOS). */
    static int readable(int fg, double ratio, int... bgs) {
        return ShoalContrast.readable(fg, ratio, bgs);
    }

    static int forText(int fg, int... bgs) {
        return ShoalContrast.forText(fg, bgs);
    }

    static int forGraphic(int fg, int... bgs) {
        return ShoalContrast.forGraphic(fg, bgs);
    }

    /** ShoalContrast.dimmed (45 % towards bg, never below 3:1). */
    static int dimmed(int fg, int bg) {
        return ShoalContrast.dimmed(fg, bg);
    }

    // --- animation ------------------------------------------------------------------------------------------------

    /**
     * {@code from} to {@code to} at {@code t} (0..1), interpolated in Oklab with a linear alpha, as Compose's colour
     * VectorConverter does for animateColorAsState.
     */
    static int lerp(int from, int to, float t) {
        if (t <= 0f) return from;
        if (t >= 1f) return to;
        double[] a = oklab(from), b = oklab(to);
        double l = a[0] + (b[0] - a[0]) * t, aa = a[1] + (b[1] - a[1]) * t, bb = a[2] + (b[2] - a[2]) * t;
        int alpha = (int) Math.round(alpha(from) + (alpha(to) - alpha(from)) * (double) t);
        return (Math.max(0, Math.min(255, alpha)) << 24) | (fromOklab(l, aa, bb) & 0x00FFFFFF);
    }

    static double[] oklab(int c) {
        double r = lin((c >> 16) & 0xFF), g = lin((c >> 8) & 0xFF), b = lin(c & 0xFF);
        double l = Math.cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
        double m = Math.cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
        double s = Math.cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
        return new double[] {
                0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
                1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
                0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s};
    }

    static int fromOklab(double lL, double a, double b) {
        double l = lL + 0.3963377774 * a + 0.2158037573 * b;
        double m = lL - 0.1055613458 * a - 0.0638541728 * b;
        double s = lL - 0.0894841775 * a - 1.2914855480 * b;
        l = l * l * l;
        m = m * m * m;
        s = s * s * s;
        int r = gamma(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s);
        int g = gamma(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s);
        int bl = gamma(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s);
        return BLACK | (r << 16) | (g << 8) | bl;
    }

    /**
     * Progress (0..1) of a critically damped spring of {@link #SPRING_STIFFNESS} at {@code fraction} of
     * {@link #SPRING_DURATION_MS}: x(t) = 1 - (1 + wt) e^(-wt). Exactly 1 at the end.
     */
    static float spring(float fraction) {
        if (fraction <= 0f) return 0f;
        if (fraction >= 1f) return 1f;
        double wt = Math.sqrt(SPRING_STIFFNESS) * fraction * (SPRING_DURATION_MS / 1000.0);
        return (float) (1.0 - (1.0 + wt) * Math.exp(-wt));
    }

    // --- One UI container maths (ColoredBackgroundWallpaperInteractor / ColoredBackgroundRepository) ---------------

    /**
     * android.graphics.Color.colorToHSV + HSVToColor with V multiplied by {@code factor}: ColoredBackgroundWallpaperInteractor
     * .adjustLegibility (x1/3 in night, x1/2 in day). The result is opaque, as HSVToColor's is.
     */
    static int scaleValue(int c, float factor) {
        float r = ((c >> 16) & 0xFF) / 255f, g = ((c >> 8) & 0xFF) / 255f, b = (c & 0xFF) / 255f;
        float max = Math.max(r, Math.max(g, b)), min = Math.min(r, Math.min(g, b)), d = max - min;
        float h;
        if (d == 0f) h = 0f;
        else if (max == r) h = 60f * (((g - b) / d) % 6f);
        else if (max == g) h = 60f * ((b - r) / d + 2f);
        else h = 60f * ((r - g) / d + 4f);
        if (h < 0f) h += 360f;
        float s = max == 0f ? 0f : d / max;
        float v = Math.max(0f, Math.min(1f, max * factor));
        float cc = v * s, x = cc * (1f - Math.abs((h / 60f) % 2f - 1f)), m = v - cc;
        float rr, gg, bb;
        int sector = (int) (h / 60f) % 6;
        switch (sector) {
            case 0: rr = cc; gg = x; bb = 0; break;
            case 1: rr = x; gg = cc; bb = 0; break;
            case 2: rr = 0; gg = cc; bb = x; break;
            case 3: rr = 0; gg = x; bb = cc; break;
            case 4: rr = x; gg = 0; bb = cc; break;
            default: rr = cc; gg = 0; bb = x; break;
        }
        return BLACK | (Math.round((rr + m) * 255f) << 16) | (Math.round((gg + m) * 255f) << 8) | Math.round((bb + m) * 255f);
    }

    /** Color.argb(alpha, red(c), green(c), blue(c)). */
    static int withAlphaByte(int c, int alpha) {
        return ((alpha & 0xFF) << 24) | (c & 0x00FFFFFF);
    }

    /** {@code fg} source-over an opaque {@code bg}: what the eye sees of a translucent colour (an opaque result). */
    static int over(int fg, int bg) {
        float a = alpha(fg) / 255f;
        int r = Math.round(((fg >> 16) & 0xFF) * a + ((bg >> 16) & 0xFF) * (1 - a));
        int g = Math.round(((fg >> 8) & 0xFF) * a + ((bg >> 8) & 0xFF) * (1 - a));
        int b = Math.round((fg & 0xFF) * a + (bg & 0xFF) * (1 - a));
        return BLACK | (r << 16) | (g << 8) | b;
    }

    /** "#RRGGBB" or "#AARRGGBB" (with or without the '#'); null when it is neither. */
    static Integer parseHex(String raw) {
        if (raw == null) return null;
        String hex = raw.startsWith("#") ? raw.substring(1) : raw;
        try {
            if (hex.length() == 6) return (int) (0xFF000000L | Long.parseLong(hex, 16));
            if (hex.length() == 8) return (int) Long.parseLong(hex, 16);
        } catch (NumberFormatException e) {
            return null;
        }
        return null;
    }
}
