package com.android.systemui.samsung.quicksetting.shoal;

/**
 * How tall the parts of the expanded panel are, so that everything shows without scrolling when there is a lot in it
 * (a full page of tiles and the media dock). One of a few fixed steps, the roomiest that fits; when none fits the panel
 * scrolls at its normal sizes. ShoalPanelView owns the step and changes it on events (size, tiles, dock, slider), never
 * per frame. Nothing here goes under a 48 dp touch height and no text gets smaller.
 * No Android types: src/test runs it on the host.
 */
final class ShoalFit {
    /** The normal sizes (dp), IchthysOS's; ShoalPanelView, ShoalBrightnessSlider and ShoalMediaDock take them from here. */
    static final float ROW_GAP = 8f, TILES_GAP = 12f, SECTION_GAP = 12f, LABEL_GAP = 10f, SLIDER = 56f, DOCK = 60f,
            WIDE = 52f;
    /** A step is only taken with this much room to spare (dp). */
    static final float MARGIN = 4f;

    /** Step 1: smaller gaps. 2: also the dock and the slider. 3: also the big tiles. */
    private static final float[][] STEPS = {
        {ROW_GAP, TILES_GAP, SECTION_GAP, LABEL_GAP, SLIDER, DOCK, WIDE},
        {6f, 8f, 8f, 6f, SLIDER, DOCK, WIDE},
        {6f, 8f, 8f, 6f, 48f, 48f, WIDE},
        {6f, 8f, 8f, 6f, 48f, 48f, 48f},
    };
    static final int NORMAL = 0, SMALL_TILES = 3;

    /** The sizes in px: between two rows of big tiles, slider and tiles, big tiles and circles, slider's label and track. */
    final int rowGap, tilesGap, sectionGap, labelGap, slider, dock, wide;

    private ShoalFit(int[] v) {
        rowGap = v[0];
        tilesGap = v[1];
        sectionGap = v[2];
        labelGap = v[3];
        slider = v[4];
        dock = v[5];
        wide = v[6];
    }

    private int[] values() {
        return new int[] {rowGap, tilesGap, sectionGap, labelGap, slider, dock, wide};
    }

    static ShoalFit of(int step, float density) {
        float[] dp = STEPS[step];
        int[] v = new int[dp.length];
        for (int i = 0; i < v.length; i++) v[i] = Math.round(dp[i] * density);
        return new ShoalFit(v);
    }

    /** On the way from {@code a} to {@code b}, t 0..1 (the step changes while the panel is open). */
    static ShoalFit between(ShoalFit a, ShoalFit b, float t) {
        int[] v = a.values(), w = b.values();
        for (int i = 0; i < v.length; i++) v[i] = Math.round(v[i] + (w[i] - v[i]) * t);
        return new ShoalFit(v);
    }

    /** One page of tiles: {@code wideCount} big ones over circles {@code circles} px tall (0 = none). */
    int page(int wideCount, int circles) {
        int big = ShoalLayout.wideBlockHeight(wideCount, wide, rowGap);
        return big + (big > 0 && circles > 0 ? sectionGap : 0) + circles;
    }

    /** What the panel asks to fit, in px. */
    static final class Room {
        /** Between the header and the footer row: the scrolling part and the dock share it. */
        int height;
        /** The slider's label row, and the gap on its far side from the tiles; ignored without a slider. */
        int sliderLabel, sliderEdge;
        boolean sliderShown, dockShown;
        /** The gap above the dock. */
        int dockGap;
        /** Per page: big tiles, height of its circles. */
        int[][] pages = new int[0][];
        /** Two lines of tile text fit the small big tile at the current text size. */
        boolean textFitsSmallTile;
    }

    int needed(Room r) {
        int tallest = 0;
        for (int[] p : r.pages) tallest = Math.max(tallest, page(p[0], p[1]));
        return tallest + (r.sliderShown ? r.sliderEdge + r.sliderLabel + labelGap + slider + tilesGap : 0)
                + (r.dockShown ? r.dockGap + dock : 0);
    }

    /** The roomiest step that fits with MARGIN to spare, NORMAL when none does (then the tiles scroll). */
    static int choose(Room r, float density) {
        for (int step = NORMAL; step < STEPS.length; step++) {
            if (step == SMALL_TILES && !r.textFitsSmallTile) continue;
            if (of(step, density).needed(r) + Math.round(MARGIN * density) <= r.height) return step;
        }
        return NORMAL;
    }
}
