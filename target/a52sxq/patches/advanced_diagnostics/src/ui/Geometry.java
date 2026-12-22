package com.android.systemui.k4;

/** Diagnostic observations only. Never changes the layout or assumes an icon is square. */
final class Geometry {
    private Geometry() {}

    static final int WIDTH_DRIFT = 1;
    static final int HEIGHT_DRIFT = 2;
    static final int OUTSIDE_X = 4;
    static final int OUTSIDE_Y = 8;
    static final int CLIPPED_Y = 16;
    static final int UNEQUAL_SCALE = 32;
    static final int ZERO_EXTENT = 64;
    static final int OFF_CENTER_Y = 128;

    /**
     * x and y are rounded translated origins in physical parent coordinates, also in RTL.
     * Dimensions are pixels. Invalid measured or actual extents suppress all other flags.
     * A zero visible height indicates full clipping. Negative means unknown. Horizontal clipping
     * is already recorded separately by the row sampler, so seenW is for call-site symmetry.
     * sx and sy are signed thousandths. Mirrors do not change scale magnitude.
     */
    static int flags(int parentW, int parentH, int measuredW, int measuredH,
                     int width, int height, int x, int y, int seenW, int seenH, int sx, int sy) {
        int bits = 0;
        if (measuredW <= 0 || measuredH <= 0 || width <= 0 || height <= 0) return ZERO_EXTENT;
        if (Math.abs((long) width - measuredW) > 1) bits |= WIDTH_DRIFT;
        if (Math.abs((long) height - measuredH) > 1) bits |= HEIGHT_DRIFT;
        if (parentW > 0 && (x < -1 || (long) x + width > parentW + 1L)) bits |= OUTSIDE_X;
        if (parentH > 0) {
            if (y < -1 || (long) y + height > parentH + 1L) bits |= OUTSIDE_Y;
            // Keep half-pixel offsets exact. The tolerance is in whole pixels.
            if (Math.abs(2L * y + height - parentH) > 2L * Math.max(2, parentH / 8)) bits |= OFF_CENTER_Y;
        }
        if (seenH >= 0 && seenH < height - 1) bits |= CLIPPED_Y;
        if (Math.abs(Math.abs((long) sx) - Math.abs((long) sy)) > 20) bits |= UNEQUAL_SCALE;
        return bits;
    }

    /** Require an intersection at least two pixels wide and two pixels high. */
    static boolean overlaps(int x, int y, int w, int h, int x2, int y2, int w2, int h2) {
        if (w <= 0 || h <= 0 || w2 <= 0 || h2 <= 0) return false;
        return Math.min((long) x + w, (long) x2 + w2) - Math.max(x, x2) > 1
                && Math.min((long) y + h, (long) y2 + h2) - Math.max(y, y2) > 1;
    }
}
