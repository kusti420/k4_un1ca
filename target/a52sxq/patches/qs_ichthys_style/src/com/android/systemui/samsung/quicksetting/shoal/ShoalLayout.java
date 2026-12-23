package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Layout maths of the Shoal honeycomb and junctions, ported from IchthysOS ShoalTileGrid.kt (honeycombRows,
 * honeycombGeometry, ShoalWideLayout, ShoalScoopedShape) and ShoalJunctions.kt.
 * No Android types: src/test runs it on the host.
 */
final class ShoalLayout {
    /** ShoalTileGrid.kt:119 ShoalQs.MAX_PER_ROW. */
    static final int MAX_PER_ROW = 6;
    /** Above this many circles the exhaustive row search is skipped for a plain alternating 6 / 5 plan. */
    static final int SEARCH_LIMIT = 48;

    private static int sCachedCount = -1;
    private static int[][] sCachedRows;

    private ShoalLayout() {}

    static boolean replaceTree(float bound, float current) {
        return current > 0 && Float.isFinite(current) && current != bound;
    }

    static int detailHeight(int pixels) {
        return Math.round(pixels * 0.6f);
    }

    /**
     * Whether the Edit cell is the last circle of the grid: only with one page, and only where it adds no row to the
     * honeycomb. Otherwise it is the footer row's button. From the tile counts and columns alone, never from the room.
     */
    static boolean editInGrid(int pages, int circles) {
        return pages == 1 && rows(circles + 1).length == rows(circles).length;
    }

    /** Rows for {@code count} circles as {size, halfOffset} pairs (cached for the last count; main thread only). */
    static int[][] rows(int count) {
        if (count != sCachedCount || sCachedRows == null) {
            sCachedRows = count > SEARCH_LIMIT ? alternating(count, MAX_PER_ROW) : honeycombRows(count, MAX_PER_ROW);
            sCachedCount = count;
        }
        return sCachedRows;
    }

    /** max, max - 1, max, ... each centred: adjacent rows always sit half a pitch apart. */
    static int[][] alternating(int count, int max) {
        java.util.ArrayList<int[]> out = new java.util.ArrayList<>();
        int left = count;
        for (int r = 0; left > 0; r++) {
            int size = Math.min(left, r % 2 == 0 ? max : max - 1);
            // a short last row keeps the parity of a full row at its place
            int offset = max - size;
            if (r > 0 && (offset - out.get(r - 1)[1]) % 2 == 0) offset += offset > 0 ? -1 : 1;
            out.add(new int[] {size, offset});
            left -= size;
        }
        return out.toArray(new int[0][]);
    }

    /**
     * Splits {@code count} circles into rows. Adjacent rows must sit half a pitch apart (their half-offsets differ in
     * parity). Preference: fewest rows; rows as even as possible; centred rows; no lone single circle; larger rows first.
     */
    static int[][] honeycombRows(int count, int max) {
        if (count <= 0) return new int[0][];
        int minRows = (count + max - 1) / max;
        Search s = new Search(count, max);
        for (int rows = minRows; rows <= minRows + 3; rows++) {
            s.run(rows);
            if (s.best != null && s.bestScore < (rows + 1) * 1000) break;
        }
        if (s.best != null) return s.best;
        int[][] out = new int[minRows][];
        for (int r = 0; r < minRows; r++) {
            int size = Math.min(max, count - r * max);
            out[r] = new int[] {size, max - size};
        }
        return out;
    }

    private static final class Search {
        final int count, max;
        int rows;
        int[] sizes, offs;
        int[][] cand, cost, from;
        int[] n;
        int shifts;
        int[][] best;
        int bestScore = Integer.MAX_VALUE;

        Search(int count, int max) {
            this.count = count;
            this.max = max;
        }

        void run(int rows) {
            this.rows = rows;
            sizes = new int[rows];
            offs = new int[rows];
            cand = new int[rows][3];
            cost = new int[rows][3];
            from = new int[rows][3];
            n = new int[rows];
            visit(0, count);
        }

        private void visit(int row, int remaining) {
            if (row == rows) {
                if (remaining != 0 || !offsets()) return;
                int mx = sizes[0], mn = sizes[0];
                boolean single = false;
                for (int r = 0; r < rows; r++) {
                    mx = Math.max(mx, sizes[r]);
                    mn = Math.min(mn, sizes[r]);
                    single |= sizes[r] == 1;
                }
                int score = rows * 1000 + (mx - mn) * 10 + shifts * 15;
                if (count > 2 && single) score += 40;
                for (int r = 0; r < rows - 1; r++) if (sizes[r] < sizes[r + 1]) score += 1;
                if (score < bestScore) {
                    bestScore = score;
                    best = new int[rows][];
                    for (int r = 0; r < rows; r++) best[r] = new int[] {sizes[r], offs[r]};
                }
                return;
            }
            int rowsLeft = rows - row - 1;
            for (int s = max; s >= 1; s--) {
                int rest = remaining - s;
                if (rest < rowsLeft || rest > rowsLeft * max) continue;
                sizes[row] = s;
                visit(row + 1, rest);
            }
        }

        /** DP over the candidate offsets per row (centre, centre - 1, centre + 1); fills offs and shifts. */
        private boolean offsets() {
            final int inf = Integer.MAX_VALUE / 4;
            for (int r = 0; r < rows; r++) {
                int c = max - sizes[r];
                cand[r][0] = c;
                cand[r][1] = c - 1;
                cand[r][2] = c + 1;
                n[r] = c >= 1 ? 3 : 1;
            }
            for (int j = 0; j < n[0]; j++) cost[0][j] = j == 0 ? 0 : 1;
            for (int r = 1; r < rows; r++) {
                for (int j = 0; j < n[r]; j++) {
                    cost[r][j] = inf;
                    from[r][j] = -1;
                    int own = j == 0 ? 0 : 1;
                    for (int k = 0; k < n[r - 1]; k++) {
                        if (cost[r - 1][k] >= inf) continue;
                        if ((cand[r][j] - cand[r - 1][k]) % 2 == 0) continue;
                        int c = cost[r - 1][k] + own;
                        if (c < cost[r][j]) {
                            cost[r][j] = c;
                            from[r][j] = k;
                        }
                    }
                }
            }
            int bestJ = -1;
            for (int j = 0; j < n[rows - 1]; j++) {
                if (cost[rows - 1][j] < inf && (bestJ < 0 || cost[rows - 1][j] < cost[rows - 1][bestJ])) bestJ = j;
            }
            if (bestJ < 0) return false;
            shifts = cost[rows - 1][bestJ];
            int j = bestJ;
            for (int r = rows - 1; r >= 0; r--) {
                offs[r] = cand[r][j];
                j = from[r][j];
            }
            return true;
        }
    }

    /**
     * Where the circles go in a layout {@code maxWidth} wide: centred lattice, each row raised by the overlap into the
     * one above. Returns {cell, height, x0, y0, x1, y1, ...}.
     */
    static int[] honeycomb(int[][] rows, int count, int maxWidth, float cell, int gapPx, float overlap) {
        return honeycomb(rows, count, maxWidth, cell, gapPx, overlap, MAX_PER_ROW);
    }

    /** The same, {@code max} cells to a full row. */
    static int[] honeycomb(int[][] rows, int count, int maxWidth, float cell, int gapPx, float overlap, int max) {
        int cellPx = Math.max(1, Math.min(Math.round(cell), (maxWidth - (max - 1) * gapPx) / max));
        int overlapPx = (int) (overlap * cellPx / cell);
        int pitch = cellPx + gapPx;
        int startX = (maxWidth - (max * cellPx + (max - 1) * gapPx)) / 2;
        int rowStep = Math.max(1, cellPx - overlapPx);
        int[] out = new int[2 + 2 * count];
        int placed = 0, lastRow = -1;
        for (int r = 0; r < rows.length && placed < count; r++) {
            int rowX = startX + rows[r][1] * pitch / 2;
            for (int i = 0; i < rows[r][0] && placed < count; i++) {
                out[2 + 2 * placed] = rowX + i * pitch;
                out[3 + 2 * placed] = r * rowStep;
                placed++;
                lastRow = r;
            }
        }
        // anything the row plan did not cover (it always covers) goes on extra full rows
        int extraRow = rows.length, inRow = 0;
        while (placed < count) {
            int k = extraRow - rows.length;
            out[2 + 2 * placed] = startX + (k % 2 == 0 ? 0 : pitch / 2) + inRow * pitch;
            out[3 + 2 * placed] = extraRow * rowStep;
            placed++;
            lastRow = extraRow;
            if (++inRow == max - k % 2) {
                inRow = 0;
                extraRow++;
            }
        }
        out[0] = cellPx;
        out[1] = lastRow < 0 ? 0 : (lastRow + 1) * rowStep + overlapPx;
        return out;
    }

    /**
     * The wide tile's label / subtitle centres in a tile {@code h} tall (ShoalTileGrid.kt:585-614): a Column centred
     * vertically, each line {@code lineHeight} tall with LineHeightStyle(Center, Trim.Both) (:392-393). Center puts the
     * font box (height {@code fontHeight}, ascent to descent) in the middle of its line; Trim.Both drops the space
     * above the first line's font box and below the last one's. So one line is just its font box, centred; two lines
     * are (l1 + f1) / 2 + (l2 + f2) / 2 tall. Returns {label centre y, subtitle centre y (NaN when l2 is NaN: no
     * subtitle)}.
     */
    static void textCentres(float[] out, float h, float l1, float f1, float l2, float f2) {
        if (Float.isNaN(l2)) {
            out[0] = h / 2f;
            out[1] = Float.NaN;
            return;
        }
        float top = (h - ((l1 + f1) / 2f + (l2 + f2) / 2f)) / 2f;
        out[0] = top + f1 / 2f;
        out[1] = top + (l1 + f1) / 2f + l2 / 2f;
    }

    // --- junctions (IchthysOS ShoalWideLayout / ShoalScoopedShape; the numbering is ShoalJunctions) -----------------

    /** ShoalTileGrid.kt:293-294: height of the wide block, {@code rows * rowHeight + (rows - 1) * gap}. */
    static int wideBlockHeight(int wideCount, int rowHeight, int gap) {
        int rows = (Math.max(wideCount, 0) + 1) / 2;
        return rows == 0 ? 0 : rows * rowHeight + (rows - 1) * gap;
    }

    /**
     * ShoalTileGrid.kt:306-308: centre of junction {@code junction} relative to the wide block's top-left: half a gutter
     * beyond the first column's end edge and the bottom edge of the row above it (ShoalJunctions.rowAbove). {x, y}.
     */
    static float[] junctionCentre(int junction, int tileWidth, int rowHeight, int gap, int rowGap) {
        int row = ShoalJunctions.rowAbove(junction);
        return new float[] {tileWidth + gap / 2f, (row + 1) * rowHeight + row * rowGap + rowGap / 2f};
    }

    /** ShoalTileGrid.kt:208-209: whether the junction on the boundary below {@code row} is one of {@code occupied}. */
    static boolean scooped(int row, int[] occupied) {
        int j = ShoalJunctions.below(row);
        if (j == ShoalJunctions.NONE || occupied == null) return false;
        for (int o : occupied) if (o == j) return true;
        return false;
    }

    /**
     * ShoalTileGrid.kt:349-362: centres of the scoops cut out of a wide tile {@code tileWidth} wide, in the tile's own
     * coordinates: {x, yAbove, yBelow}. {@code innerOnRight}: the junctions are on the tile's right edge (the first
     * tile of a row in left-to-right). yBelow is measured from the full tile height, not the current one.
     * {@code gap} is WIDE_GAP rounded to px; halfGap is gap / 2f as there. {@code rowGap} is the gap between rows.
     */
    static float[] scoopCentres(int tileWidth, int fullHeight, int gap, int rowGap, boolean innerOnRight) {
        float half = gap / 2f, rowHalf = rowGap / 2f;
        return new float[] {innerOnRight ? tileWidth + half : -half, -rowHalf, fullHeight + rowHalf};
    }

    /**
     * The footer row's middle, centred on the panel: what is left between Settings + Power at one end and as much at the
     * other, one button gap clear of them.
     */
    static int footerMiddle(int width, int side, int button, int pad) {
        return Math.max(0, width - 2 * (side + 2 * button + 4 * pad));
    }

    // == GEOMETRY ==
    // --- insets ------------------------------------------------------------------------------------------------------

    /**
     * How much of a system bar {@code inset} px deep still covers a view whose edge is {@code distance} px in from that
     * screen edge: {@code max(0, inset - distance)}. Samsung's Quick Settings root already starts below its status row,
     * so the status inset must not be added again (QuickSettingsScene.kt:437-441 pads nothing at the top).
     */
    static int insetOverlap(int inset, int distance) {
        return Math.max(0, inset - Math.max(0, distance));
    }

    // --- glyphs ------------------------------------------------------------------------------------------------------

    /**
     * The share of its icon box an IchthysOS QS glyph fills: Material icons on the 24-unit grid keep their art in the
     * 20-unit live area, and SmallTileContent (CommonTile.kt:431-502) draws the whole 24-unit box at the icon size
     * (CIRCLE_ICON / WIDE_ICON 20 dp, JUNCTION_ICON 18 dp, ShoalTileGrid.kt:121/131/152). Measured on IchthysOS
     * (shoal_ref/ich_expanded.png): longest glyph side 41-56 px, median 47 px = 20 dp x 20/24 at 2.8125 px/dp.
     */
    static final float MATERIAL_LIVE = 20f / 24f;

    /**
     * Whether art of this intrinsic size (dp) is a Material 24 dp icon (AOSP ic_qs_*, measured fill 0.836): IchthysOS
     * draws those as they are, box = icon size, canvas-centred. Everything else (Samsung's 42 / 46 dp vectors, fill
     * 0.40-0.69, and 672 dp Lottie / vector art, fill 0.32-0.62) is placed by its measured glyph box instead.
     */
    static boolean materialCanvas(float widthDp, float heightDp) {
        return widthDp >= 16f && widthDp <= 32f && Math.abs(widthDp - heightDp) < 0.5f;
    }

    /**
     * Places art whose glyph covers the box fractions [l, r] x [t, b] of its square canvas so the glyph's longest side
     * is {@code glyph} px and the glyph box's centre is (cx, cy): returns {canvas left, canvas top, canvas size}.
     * Material glyphs are centred in their grid, so this is where IchthysOS's glyph of the same size would land; art that
     * sits off-centre in its own canvas (Samsung's quick_panel_icon_wifi: centre (0.509, 0.534)) is corrected.
     * An empty or degenerate box returns null (the caller falls back to drawing the canvas at the icon size).
     */
    static boolean glyphPlacement(float[] out, float l, float t, float r, float b, float cx, float cy, float glyph) {
        float w = r - l, h = b - t, side = Math.max(w, h);
        if (!(side > 0f) || glyph <= 0f) return false;
        float size = glyph / side;
        out[0] = cx - size * (l + r) / 2f;
        out[1] = cy - size * (t + b) / 2f;
        out[2] = size;
        return true;
    }

    /**
     * The box of the pixels with alpha above {@code alphaMin} in ARGB {@code px} ({@code w} x {@code h}), as fractions
     * {l, t, r, b} of the image (r / b exclusive), or null when there are none.
     */
    static float[] alphaBox(int[] px, int w, int h, int alphaMin) {
        int l = w, t = h, r = -1, b = -1;
        for (int y = 0; y < h; y++) {
            int row = y * w;
            for (int x = 0; x < w; x++) {
                if ((px[row + x] >>> 24) > alphaMin) {
                    if (x < l) l = x;
                    if (x > r) r = x;
                    if (y < t) t = y;
                    b = y;
                }
            }
        }
        if (r < 0) return null;
        return new float[] {l / (float) w, t / (float) h, (r + 1) / (float) w, (b + 1) / (float) h};
    }

    // --- the header's text lines ------------------------------------------------------------------------------------

    /**
     * Vertical metrics (em) of the IchthysOS Shoal faces (ShoalShade.java:61-62 DEFAULT_TEXT "instrument-sans",
     * DEFAULT_MONO "jetbrains-mono"; data/fonts/ichthys/*.ttf, unitsPerEm 1000): JetBrainsMono-VF hhea 1020 / -300,
     * InstrumentSans-VF hhea 970 / -250. The header's clock is a TextView with includeFontPadding = false
     * (IchthysHeaderClock.kt:84) and the date a Compose text: both lines are ascent..descent tall. One UI has neither
     * face (ShoalTheme falls back to "monospace" / the default face), so the lines are laid out with these metrics and
     * our glyphs land on IchthysOS's baselines whatever face draws them.
     */
    static final float MONO_ASCENT = 1.02f, MONO_DESCENT = 0.30f;
    static final float TEXT_ASCENT = 0.97f, TEXT_DESCENT = 0.25f;

    /**
     * ShadeHeader.kt:484-509 (Box padding top {@code padTop}; a Row, CenterVertically, of the Column clock-over-date and
     * the weather / icons row {@code sideHeight} tall): {clock baseline, date baseline, content height}, px from the
     * header's top, for a clock of {@code clockPx} and a date of {@code datePx} text size.
     */
    static float[] headerLines(float padTop, float clockPx, float datePx, float sideHeight) {
        float clockLine = (MONO_ASCENT + MONO_DESCENT) * clockPx;
        float dateLine = (TEXT_ASCENT + TEXT_DESCENT) * datePx;
        float column = clockLine + dateLine;
        float content = Math.max(column, sideHeight);
        float top = padTop + (content - column) / 2f;
        return new float[] {top + MONO_ASCENT * clockPx, top + clockLine + TEXT_ASCENT * datePx, content};
    }
    // == /GEOMETRY ==
}
