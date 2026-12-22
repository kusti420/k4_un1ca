package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Arrays;
import java.util.List;

/** Host test of ShoalCollapsedTiles (run.sh): IchthysOS's collapsed tile list, columns, rows, cells and fade. */
public final class CollapsedTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static String sel(String stored, List<String> current, int cols, int rows) {
        int[] idx = ShoalCollapsedTiles.select(ShoalCollapsedTiles.decode(stored), current, cols, rows);
        StringBuilder b = new StringBuilder();
        for (int i : idx) b.append(b.length() > 0 ? "," : "").append(current.get(i));
        return b.toString();
    }

    public static void main(String[] args) {
        // decodeCollapsedTiles
        check(ShoalCollapsedTiles.decode(null).isEmpty(), "null = none");
        check(ShoalCollapsedTiles.decode("").isEmpty(), "empty = none");
        check(ShoalCollapsedTiles.decode(" , ,").isEmpty(), "blanks = none");
        check(ShoalCollapsedTiles.decode(" wifi ,bt,,wifi,custom(a/.B)").equals(Arrays.asList("wifi", "bt", "custom(a/.B)")),
                "trim, blanks, distinct: " + ShoalCollapsedTiles.decode(" wifi ,bt,,wifi,custom(a/.B)"));

        // columns / rows
        check(ShoalCollapsedTiles.columns(-1) == 7, "columns unset = 7");
        check(ShoalCollapsedTiles.columns(1) == 3 && ShoalCollapsedTiles.columns(12) == 8 && ShoalCollapsedTiles.columns(5) == 5,
                "columns clamp 3..8");
        check(ShoalCollapsedTiles.rows(-1) == 1, "rows unset = 1");
        check(ShoalCollapsedTiles.rows(0) == 1 && ShoalCollapsedTiles.rows(9) == 5 && ShoalCollapsedTiles.rows(2) == 2,
                "rows clamp 1..5");

        // selection
        List<String> cur = Arrays.asList("wifi", "bt", "flashlight", "rotation", "dnd", "airplane", "location", "hotspot",
                "cast");
        check(sel(null, cur, 7, 1).equals("wifi,bt,flashlight,rotation,dnd,airplane,location"), "unset = first 7: " + sel(null, cur, 7, 1));
        check(sel("cast,dnd,bt", cur, 7, 1).equals("cast,dnd,bt"), "picked order kept");
        check(sel("nope,cast,gone", cur, 7, 1).equals("cast"), "not current = skipped");
        check(sel("nope,gone", cur, 3, 1).equals("wifi,bt,flashlight"), "none current = first tiles");
        check(sel("cast,dnd,bt,wifi", cur, 3, 1).equals("cast,dnd,bt"), "cut to columns x rows");
        check(sel(null, cur, 4, 2).equals("wifi,bt,flashlight,rotation,dnd,airplane,location,hotspot"), "two rows of 4");
        check(sel(null, Arrays.asList(), 7, 1).isEmpty(), "no tiles");

        // cells: 1080 px wide screen @ 2.8125 px/dp, 16 dp margins -> 990 px, 7 columns, 4 dp (11 px) spacing
        int[] c = ShoalCollapsedTiles.cells(990, 7, 11);
        check(c[7] == 132, "cell width " + c[7]);
        check(c[0] == 0 && c[6] + c[7] <= 990 && c[6] + c[7] >= 988, "cells span the row: " + Arrays.toString(c));
        int[] one = ShoalCollapsedTiles.cells(100, 1, 11);
        check(one[0] == 0 && one[1] == 100, "one column");

        for (int step = 0; step <= 100; step++) {
            float e = step / 100f;
            float sum = ShoalCollapsedTiles.alphaFor(e) + ShoalMotion.contentAlpha(e, 1f);
            check(Math.abs(1f - sum) < .00001f, "unmatched tile handover at " + e);
        }

        if (failures > 0) {
            System.out.println("CollapsedTest: " + failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("CollapsedTest: ok");
    }
}
