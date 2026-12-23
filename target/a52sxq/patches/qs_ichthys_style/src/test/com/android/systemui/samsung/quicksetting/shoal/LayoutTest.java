package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Arrays;

/** Host test of ShoalLayout (run.sh): the documented row plans, and the lattice invariants for every count. */
public final class LayoutTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static String sizes(int[][] rows) {
        StringBuilder b = new StringBuilder();
        for (int[] r : rows) b.append(b.length() > 0 ? "/" : "").append(r[0]);
        return b.toString();
    }

    public static void main(String[] args) {
        // plans named in IchthysOS ShoalTileGrid.kt (honeycombRows doc) and the 6/5/6 look
        check(sizes(ShoalLayout.honeycombRows(17, 6)).equals("6/5/6"), "17 -> " + sizes(ShoalLayout.honeycombRows(17, 6)));
        check(sizes(ShoalLayout.honeycombRows(16, 6)).equals("5/6/5"), "16 -> " + sizes(ShoalLayout.honeycombRows(16, 6)));
        check(sizes(ShoalLayout.honeycombRows(13, 6)).equals("4/5/4"), "13 -> " + sizes(ShoalLayout.honeycombRows(13, 6)));
        check(sizes(ShoalLayout.honeycombRows(6, 6)).equals("6"), "6 -> " + sizes(ShoalLayout.honeycombRows(6, 6)));
        check(ShoalLayout.honeycombRows(0, 6).length == 0, "0 rows");

        float density = 2.625f;                                  // A52s at the default display size
        int gap = Math.round(8 * density);
        long worst = 0;
        for (int width : new int[] {Math.round(371 * density), Math.round(384 * density), Math.round(250 * density)}) {
            for (int count = 1; count <= 90; count++) {
                long t0 = System.nanoTime();
                int[][] rows = count > ShoalLayout.SEARCH_LIMIT
                        ? ShoalLayout.alternating(count, 6) : ShoalLayout.honeycombRows(count, 6);
                worst = Math.max(worst, System.nanoTime() - t0);
                int sum = 0;
                for (int r = 0; r < rows.length; r++) {
                    int size = rows[r][0], off = rows[r][1];
                    sum += size;
                    check(size >= 1 && size <= 6, count + ": row size " + size);
                    check(off >= 0 && off <= 2 * (6 - size), count + ": offset " + off + " for size " + size);
                    if (r > 0) check((off - rows[r - 1][1]) % 2 != 0, count + ": rows " + (r - 1) + "," + r + " same parity " + sizes(rows));
                }
                check(sum == count, count + ": sum " + sum);
                int[] g = ShoalLayout.honeycomb(rows, count, width, 48 * density, gap, 6.5f * density);
                int cell = g[0];
                check(g.length == 2 + 2 * count, count + ": geometry length");
                int maxBottom = 0;
                for (int i = 0; i < count; i++) {
                    int x = g[2 + 2 * i], y = g[3 + 2 * i];
                    check(x >= 0 && x + cell <= width, count + "@" + width + ": circle " + i + " x=" + x + " outside");
                    maxBottom = Math.max(maxBottom, y + cell);
                    for (int j = 0; j < i; j++) {
                        double dx = x - g[2 + 2 * j], dy = y - g[3 + 2 * j];
                        check(Math.sqrt(dx * dx + dy * dy) >= cell, count + "@" + width + ": circles " + j + "," + i + " overlap");
                    }
                }
                check(g[1] == maxBottom, count + ": height " + g[1] + " vs " + maxBottom);
            }
        }
        // the reference screenshot (ich_expanded.png): 11 circles + the edit cell = 4/4/4, middle row half a pitch left
        int[][] twelve = ShoalLayout.honeycombRows(12, 6);
        check(Arrays.deepEquals(twelve, new int[][] {{4, 2}, {4, 1}, {4, 2}}), "12 -> " + Arrays.deepToString(twelve));
        // junctions (ShoalJunctions.count with page seams, ShoalWideLayout centres, ShoalScoopedShape discs)
        int[][] junctionCounts = {{0, 0}, {1, 0}, {2, 0}, {3, 0}, {4, 1}, {5, 1}, {6, 2}, {8, 3}, {10, 4}, {12, 4},
                {20, 8}};
        for (int[] jc : junctionCounts) {
            check(ShoalJunctions.count(jc[0]) == jc[1], jc[0] + " wide -> " + ShoalJunctions.count(jc[0]) + " junctions");
        }
        check(ShoalJunctions.below(0) == 0 && ShoalJunctions.below(3) == 3 && ShoalJunctions.below(4) == -1
                && ShoalJunctions.below(5) == 4 && ShoalJunctions.below(-1) == -1, "below");
        check(ShoalJunctions.rowAbove(0) == 0 && ShoalJunctions.rowAbove(3) == 3 && ShoalJunctions.rowAbove(4) == 5,
                "rowAbove");
        check(ShoalLayout.scooped(0, new int[] {0}) && !ShoalLayout.scooped(-1, new int[] {0})
                && !ShoalLayout.scooped(1, new int[] {0}) && ShoalLayout.scooped(1, new int[] {1})
                && !ShoalLayout.scooped(0, new int[] {1}), "scooped follows the occupied junctions only");
        check(ShoalLayout.wideBlockHeight(3, 140, 22) == 2 * 140 + 22 && ShoalLayout.wideBlockHeight(0, 140, 22) == 0,
                "wide block height");
        // label / subtitle (LineHeightStyle Center + Trim.Both): one line is its font box centred; two lines are
        // (l1 + f1) / 2 + (l2 + f2) / 2 tall, centred, label centre f1 / 2 below the top
        float[] one = new float[2];
        ShoalLayout.textCentres(one, 146f, 48f, 46f, Float.NaN, 0f);
        check(one[0] == 73f && Float.isNaN(one[1]), "single line centred");
        float[] two = new float[2];
        ShoalLayout.textCentres(two, 146f, 48f, 46f, 39f, 40f);
        float block = (48f + 46f) / 2f + (39f + 40f) / 2f, top = (146f - block) / 2f;
        check(Math.abs(two[0] - (top + 23f)) < 1e-3 && Math.abs(two[1] - (top + 47f + 19.5f)) < 1e-3, "two lines");
        int tw = Math.round(178 * density), rh = Math.round(52 * density);
        for (int j = 0; j < 3; j++) {
            float[] c = ShoalLayout.junctionCentre(j, tw, rh, gap, gap);
            // the junction is equidistant from the four tiles around it
            check(Math.abs(c[0] - tw - gap / 2f) < 1e-3, "junction " + j + " x");
            float upperBottom = (j + 1) * rh + j * gap, lowerTop = (j + 1) * (rh + gap);
            check(Math.abs((c[1] - upperBottom) - (lowerTop - c[1])) < 1e-3, "junction " + j + " y between rows");
            // the scoops cut from the upper-left tile's bottom and the lower-left tile's top are that same point
            float[] upper = ShoalLayout.scoopCentres(tw, rh, gap, gap, true);
            float[] lower = ShoalLayout.scoopCentres(tw, rh, gap, gap, true);
            float upperTileTop = j * (rh + gap), lowerTileTop = (j + 1) * (rh + gap);
            check(Math.abs(upper[0] - c[0]) < 1e-3 && Math.abs(upperTileTop + upper[2] - c[1]) < 1e-3, "upper scoop " + j);
            check(Math.abs(lowerTileTop + lower[1] - c[1]) < 1e-3, "lower scoop " + j);
            // the right column's tiles: x measured from their own left edge
            float[] right = ShoalLayout.scoopCentres(tw, rh, gap, gap, false);
            check(Math.abs(tw + gap + right[0] - c[0]) < 1e-3, "right scoop " + j);
        }
        // a 46 dp scoop bites into the 22 dp corner but leaves the label area (from 56 dp in) alone
        float scoopR = 46 * density / 2f;
        check(scoopR > gap / 2f * Math.sqrt(2) && scoopR - gap / 2f < 56 * density, "scoop size");

        check(Arrays.deepEquals(ShoalLayout.rows(17), ShoalLayout.honeycombRows(17, 6)), "rows() cache");
        // the Edit cell is in the grid only on one page and only where it adds no row
        check(ShoalLayout.editInGrid(1, 16) && !ShoalLayout.editInGrid(1, 17) && !ShoalLayout.editInGrid(1, 0)
                && ShoalLayout.editInGrid(1, 9) && !ShoalLayout.editInGrid(2, 9), "editInGrid");
        check(ShoalLayout.rows(60).length == 11, "60 -> " + ShoalLayout.rows(60).length + " rows");
        System.out.println("slowest row search " + worst / 1000 + " us (host JVM, count <= " + ShoalLayout.SEARCH_LIMIT + " searched)");
        for (int c : new int[] {5, 11, 12, 14, 20, 23, 24, 30}) System.out.println("  " + c + " -> " + sizes(ShoalLayout.honeycombRows(c, 6)));
        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
