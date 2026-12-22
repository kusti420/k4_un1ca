package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Splits the Shoal tiles into panel pages, as IchthysOS shoalPages (ShoalJunctions.kt) does: the wide pills are
 * chunked by {@link #WIDE_PER_PAGE}, the circles by {@link #CIRCLES_PER_PAGE}, and page p holds wide chunk p and circle
 * chunk p. The pills are the first tiles (persist.sys.qs_panel_wide, at most 8 here), so with the property capped
 * below WIDE_PER_PAGE they all land on page 0. No Android types: src/test runs it on the host.
 */
final class ShoalPages {
    /** IchthysOS ShoalJunctions.WIDE_PER_PAGE: 5 rows of 2 pills. */
    static final int WIDE_PER_PAGE = 10;
    /** IchthysOS ShoalJunctions.SMALL_PER_PAGE: the 6 / 5 / 6 honeycomb. */
    static final int CIRCLES_PER_PAGE = 17;

    private ShoalPages() {}

    /**
     * Pages for {@code count} tiles of which the first {@code wide} are pills. Each page is {firstWide, wideCount,
     * firstCircle, circleCount}, the firsts being indices into the tile list. Always at least one page (an empty panel
     * still has one, for the edit entry).
     */
    static int[][] split(int count, int wide, int widePerPage, int circlesPerPage) {
        count = Math.max(0, count);
        wide = Math.max(0, Math.min(wide, count));
        widePerPage = Math.max(1, widePerPage);
        circlesPerPage = Math.max(1, circlesPerPage);
        int circles = count - wide;
        int pages = Math.max(1, Math.max(ceil(wide, widePerPage), ceil(circles, circlesPerPage)));
        int[][] out = new int[pages][];
        for (int p = 0; p < pages; p++) {
            int w0 = Math.min(wide, p * widePerPage);
            int wn = Math.min(widePerPage, wide - w0);
            int c0 = Math.min(circles, p * circlesPerPage);
            int cn = Math.min(circlesPerPage, circles - c0);
            out[p] = new int[] {w0, wn, wide + c0, cn};
        }
        return out;
    }

    static int[][] split(int count, int wide) {
        return split(count, wide, WIDE_PER_PAGE, CIRCLES_PER_PAGE);
    }

    private static int ceil(int a, int b) {
        return a <= 0 ? 0 : (a + b - 1) / b;
    }
}
