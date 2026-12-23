package com.android.systemui.samsung.quicksetting.shoal;

/**
 * How tall the parts of the expanded panel are, so that everything shows without scrolling when there is a lot in it
 * (a full page of tiles and the media dock). One of a few fixed steps, the roomiest that fits; when none fits the panel
 * scrolls at the roomiest that shows a full row of tiles first. ShoalPanelView owns the step and changes it on events (size, tiles, dock, slider), never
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
    /**
     * A sheet at least this wide (dp) and wider than tall (landscape) stands in two columns: header, slider, player and
     * footer in one of SIDE dp, the tiles in the other with the circles beside the big tiles.
     * Only while every big tile has room for its name there (ShoalGrid.namesFit), else stacked.
     */
    static final float BESIDE_WIDTH = 560f, SIDE = 232f;
    /** Circles per row beside the big tiles: the first that fits the height. */
    static final int[] CIRCLES_BESIDE = {3, 4};
    /** 0: stacked. Else two columns, with this many circles per row. */
    int perRow;

    /** The same sizes, standing in two columns. */
    ShoalFit beside(int circlesPerRow) {
        ShoalFit f = new ShoalFit(values());
        f.perRow = circlesPerRow;
        return f;
    }

    static boolean wideEnough(int width, int height, float density) {
        return width > height && width >= Math.round(BESIDE_WIDTH * density);
    }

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
        ShoalFit f = new ShoalFit(v);
        f.perRow = b.perRow;
        return f;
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
        /** Two columns: what the tiles give up to their margin at top and bottom; the side column does not. */
        int tileInset;
        /** The slider's label row, and the gap on its far side from the tiles; ignored without a slider. */
        int sliderLabel, sliderEdge;
        /** The slider stands under the tiles: it takes nothing from their first row. */
        boolean sliderBelow;
        boolean sliderShown, dockShown;
        /** Two columns: the header and the footer row, as tall as they are in the side column. */
        int sideFixed;
        /** The gap above the tiles when the slider is not there to give it (ShoalPanelView.tilesTop). */
        int tilesTop;
        /** The least height the dock's two lines of text need at the current text size; no step goes under it. */
        int dockText;
        /** The gap above the dock. */
        int dockGap;
        /** Per page: big tiles, height of its circles. */
        int[][] pages = new int[0][];
        /** One row of circles: the first row of a page without big tiles. */
        int circle;
        /** Two lines of tile text fit the small big tile at the current text size. */
        boolean textFitsSmallTile;
    }

    int needed(Room r) {
        int tallest = 0;
        for (int[] p : r.pages) tallest = Math.max(tallest, page(p[0], p[1]));
        return tallest + r.tilesTop + (r.sliderShown ? r.sliderEdge + r.sliderLabel + labelGap + slider + tilesGap : 0)
                + (r.dockShown ? r.dockGap + Math.max(dock, r.dockText) : 0);
    }

    /** The room in which the first row of tiles of every page shows whole before anything is scrolled. */
    int firstRow(Room r) {
        int row = 0;
        for (int[] p : r.pages) row = Math.max(row, p[0] > 0 ? wide : Math.min(p[1], r.circle));
        return row + r.tilesTop
                + (r.sliderShown && !r.sliderBelow ? r.sliderEdge + r.sliderLabel + labelGap + slider + tilesGap : 0)
                + (r.dockShown ? r.dockGap + Math.max(dock, r.dockText) : 0);
    }

    /** The roomiest step at which the panel scrolls but shows a full row of tiles first, -1 when there is none. */
    static int firstRowStep(Room r, float density) {
        for (int step = NORMAL; step < STEPS.length; step++) {
            if (step == SMALL_TILES && !r.textFitsSmallTile) continue;
            if (of(step, density).firstRow(r) <= r.height) return step;
        }
        return -1;
    }

    /** The tallest page in two columns: the big tiles and the circles stand side by side. */
    int besideTiles(Room r) {
        int tallest = 0;
        for (int[] p : r.pages) tallest = Math.max(tallest, Math.max(page(p[0], 0), p[1]));
        return tallest;
    }

    /** The other column: what ShoalColumn stacks there. */
    int besideSide(Room r) {
        return r.sideFixed + (r.sliderShown ? r.sliderEdge + r.sliderLabel + labelGap + slider : 0)
                + (r.dockShown ? r.dockGap + Math.max(dock, r.dockText) : 0);
    }

    /**
     * The step for two columns: the roomiest at which both fit, else the roomiest at which the side column does (the
     * tiles then scroll in theirs), else -1: the side column has no scroll of its own, so the panel stays stacked.
     */
    static int chooseBeside(Room r, float density) {
        int side = -1;
        for (int step = NORMAL; step < STEPS.length; step++) {
            if (step == SMALL_TILES && !r.textFitsSmallTile) continue;
            ShoalFit f = of(step, density);
            if (f.besideSide(r) > r.height) continue;
            if (f.besideTiles(r) <= r.height - r.tileInset) return step;
            if (side < 0) side = step;
        }
        return side;
    }

    /**
     * The roomiest step that fits with MARGIN to spare. When none does the tiles scroll, at the roomiest step that still
     * shows their first row whole: NORMAL in every upright panel, a lower one in a low landscape panel.
     */
    static int choose(Room r, float density) {
        for (int step = NORMAL; step < STEPS.length; step++) {
            if (step == SMALL_TILES && !r.textFitsSmallTile) continue;
            if (of(step, density).needed(r) + Math.round(MARGIN * density) <= r.height) return step;
        }
        return Math.max(NORMAL, firstRowStep(r, density));
    }
}
