package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Arrays;

/** Host test of ShoalPages (run.sh): page counts, every tile on exactly one page, pills before circles. */
public final class PagesTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static String show(int[][] pages) {
        StringBuilder b = new StringBuilder();
        for (int[] p : pages) b.append(b.length() > 0 ? " | " : "").append(p[1]).append("w+").append(p[3]).append("c");
        return b.toString();
    }

    private static void expect(int count, int wide, String want) {
        String got = show(ShoalPages.split(count, wide));
        check(got.equals(want), count + " tiles, " + wide + " wide -> " + got + " (want " + want + ")");
    }

    public static void main(String[] args) {
        expect(0, 4, "0w+0c");                       // empty panel: one page for the edit entry
        expect(3, 4, "3w+0c");                       // pills only
        expect(4, 4, "4w+0c");
        expect(21, 4, "4w+17c");                     // 4 + 17: one page
        expect(22, 4, "4w+17c | 0w+1c");             // 4 + 18: two pages
        expect(17, 0, "0w+17c");
        expect(18, 0, "0w+17c | 0w+1c");
        expect(60, 8, "8w+17c | 0w+17c | 0w+17c | 0w+1c");
        check(show(ShoalPages.split(25, 12)).equals("10w+13c | 2w+0c"), "wide over a page: " + show(ShoalPages.split(25, 12)));
        check(show(ShoalPages.split(5, -3)).equals("0w+5c"), "negative wide");
        check(show(ShoalPages.split(5, 9)).equals("5w+0c"), "wide above count");

        for (int count = 0; count <= 120; count++) {
            for (int wide = 0; wide <= 8; wide++) {
                int[][] pages = ShoalPages.split(count, wide);
                int w = Math.min(wide, count);
                int[] seen = new int[count];
                check(pages.length >= 1, count + "/" + wide + ": no page");
                int want = Math.max(1, Math.max((w + 9) / 10, (count - w + 16) / 17));
                check(pages.length == want, count + "/" + wide + ": " + pages.length + " pages, want " + want);
                for (int[] p : pages) {
                    check(p[1] <= ShoalPages.WIDE_PER_PAGE && p[3] <= ShoalPages.CIRCLES_PER_PAGE, count + "/" + wide + ": page too full " + Arrays.toString(p));
                    for (int i = 0; i < p[1]; i++) {
                        check(p[0] + i < w, count + "/" + wide + ": pill index " + (p[0] + i));
                        if (p[0] + i < count) seen[p[0] + i]++;
                    }
                    for (int i = 0; i < p[3]; i++) {
                        check(p[2] + i >= w && p[2] + i < count, count + "/" + wide + ": circle index " + (p[2] + i));
                        if (p[2] + i < count) seen[p[2] + i]++;
                    }
                }
                for (int i = 0; i < count; i++) check(seen[i] == 1, count + "/" + wide + ": tile " + i + " on " + seen[i] + " pages");
                if (pages.length > 1) check(pages[pages.length - 1][1] + pages[pages.length - 1][3] > 0, count + "/" + wide + ": empty last page");
            }
        }
        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
