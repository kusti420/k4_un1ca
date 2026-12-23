package com.android.systemui.samsung.quicksetting.shoal;

/** ShoalFit: a full panel shows whole while music plays, at the roomiest sizes that fit. */
public class FitTest {
    static int checks;

    static void check(boolean ok, String what) {
        checks++;
        if (!ok) throw new AssertionError(what);
    }

    /**
     * Header to footer row, measured on a 1080x2400 / 450 dpi phone with three buttons and the owner's tiles
     * (review/ui1222/qsfit, 2026-12-22): the header ends at 402 / 406 / 417 px at text size 1.0 / 1.08 / 1.3, the
     * footer row starts at 2107.
     */
    static ShoalFit.Room room(int px, float density, boolean dock, boolean smallText, int[]... pages) {
        ShoalFit.Room r = new ShoalFit.Room();
        r.height = px;
        r.sliderShown = true;
        r.sliderLabel = Math.round(28 * density);
        r.sliderEdge = Math.round(10 * density);
        r.dockShown = dock;
        r.dockGap = Math.round(8 * density);
        r.textFitsSmallTile = smallText;
        r.circle = Math.round(48 * density);
        r.pages = pages;
        return r;
    }

    static int circles(int n, float density) {
        int inner = Math.round(1080 / 2.8125f * density) - 2 * Math.round(16 * density);
        return n == 0 ? 0 : ShoalLayout.honeycomb(ShoalLayout.rows(n), n, inner, 48 * density, Math.round(8 * density),
                6.5f * density)[1];
    }

    static void fits(ShoalFit.Room r, float d, int step, String what) {
        int got = ShoalFit.choose(r, d);
        check(got == step, what + ": step " + got + ", expected " + step);
        check(ShoalFit.of(got, d).needed(r) + Math.round(ShoalFit.MARGIN * d) <= r.height, what + " scrolls");
    }

    public static void main(String[] a) {
        for (float scale : new float[] {1f, 720 / 1080f, 540 / 1080f}) {
            float d = 2.8125f * scale;
            String at = " at " + Math.round(1080 * scale);
            int[] nine = {9, circles(17, d)}, ten = {10, circles(17, d)}, second = {2, circles(3, d)};
            for (int[] first : new int[][] {nine, ten}) {
                ShoalFit.Room r = room(Math.round(1705 * scale), d, true, true, first, second);
                check(ShoalFit.of(ShoalFit.NORMAL, d).needed(r) > r.height, "the normal sizes no longer overflow" + at);
                fits(r, d, 1, "music, text 1.0" + at);
                fits(room(Math.round(1701 * scale), d, true, true, first, second), d, 1, "music, the owner's text 1.08" + at);
                fits(room(Math.round(1690 * scale), d, true, false, first, second), d, 2, "music, text 1.3" + at);
                fits(room(Math.round(1705 * scale), d, false, true, first, second), d, 0, "no music" + at);
            }
            // few tiles: nothing gets smaller for music
            fits(room(Math.round(1705 * scale), d, true, true, new int[] {4, circles(12, d)}), d, 0, "few tiles" + at);
            // the big tiles only shrink where their text fits as it is; else the panel scrolls at its normal sizes
            fits(room(Math.round(1610 * scale), d, true, true, ten), d, 3, "tight" + at);
            check(ShoalFit.choose(room(Math.round(1610 * scale), d, true, false, ten), d) == 0, "text would shrink" + at);
            // landscape: no step fits, and the normal one shows a row of tiles
            check(ShoalFit.choose(room(Math.round(700 * scale), d, true, true, ten), d) == 0, "landscape" + at);
            check(ShoalFit.choose(room(Math.round(1705 * scale), d, true, true), d) == 0, "no pages yet" + at);

            // lower: the roomiest step that shows a full row of tiles before scrolling, the normal one when none does
            ShoalFit.Room low = room(0, d, true, true, ten);
            for (int s = 0; s < 4; s++) {
                low.height = ShoalFit.of(s, d).firstRow(low);
                check(ShoalFit.choose(low, d) == s, "a row of tiles needs step " + s + ", chose " + ShoalFit.choose(low, d) + at);
            }
            low.height--;
            check(ShoalFit.firstRowStep(low, d) == -1 && ShoalFit.choose(low, d) == 0, "no step shows a row" + at);
            low.textFitsSmallTile = false;
            low.height++;
            check(ShoalFit.firstRowStep(low, d) == -1, "small tiles for text that does not fit them" + at);
            low.sliderBelow = true;
            check(ShoalFit.choose(low, d) == 0, "a slider under the tiles takes nothing from their first row" + at);

            for (int s = 1; s < 4; s++) {
                ShoalFit f = ShoalFit.of(s, d);
                int touch = Math.round(48 * d);
                check(f.slider >= touch && f.dock >= touch && f.wide >= touch, "touch target under 48 dp, step " + s);
                ShoalFit.Room r = room(9999, d, true, true, ten);
                check(f.needed(r) < ShoalFit.of(s - 1, d).needed(r), "step " + s + " saves nothing");
            }
            // on the way between two steps the panel is never taller than at both ends
            ShoalFit from = ShoalFit.of(0, d), to = ShoalFit.of(2, d);
            ShoalFit.Room r = room(9999, d, true, true, ten);
            int last = from.needed(r);
            for (int i = 0; i <= 20; i++) {
                int n = ShoalFit.between(from, to, i / 20f).needed(r);
                check(n <= last, "the glide goes back");
                last = n;
            }
            check(last == to.needed(r), "the glide does not arrive");
            // footer row: pin, dots, three buttons
            int middle = ShoalLayout.footerMiddle(Math.round(1080 * scale), Math.round(16 * d), Math.round(44 * d), Math.round(4 * d));
            float notes = (14 + 6 + 6) * d, pages = 0;
            while (notes + (18 + 12 * pages) * d <= middle) pages++;
            check(pages >= 5, "only " + pages + " pages fit between the buttons" + at);
            check(ShoalLayout.footerMiddle(100, 16, 44, 4) == 0, "narrow footer");
        }
        System.out.println("Fit: " + checks + " checks passed");
    }
}
