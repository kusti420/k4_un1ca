package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.List;

import k4.shot.Case;

/**
 * The setups, about 40 and not the full product: one axis at a time from the owner's panel with music, a few without,
 * and a few combinations of the axes that share the height. The part of a name before "-" is its contact sheet.
 */
final class Matrix {
    private static final int[][] SCREENS = {{1080, 2400, 450}, {720, 1600, 300}, {540, 1200, 225}, {1080, 2400, 510}};

    private static final List<Case> out = new ArrayList<>();
    private static final Case MUSIC = new Case("").set("big", 9).set("small", 20).set("music", 1);

    private static Case add(String name) {
        Case c = MUSIC.copy(name);
        out.add(c);
        return c;
    }

    private static Case screen(Case c, int w, int h, int dpi) {
        c.width = w; c.height = h; c.dpi = dpi;
        return c;
    }

    static List<Case> cases() {
        out.clear();
        for (int b : new int[] {0, 4, 8, 9, 10, 12, 16}) add("big-" + b).set("big", b);
        add("big-4quiet").set("big", 4).set("music", 0);
        add("big-9quiet").set("music", 0);
        for (int s : new int[] {6, 40, 110}) add("small-" + s).set("small", s);
        add("small-40quiet").set("small", 40).set("music", 0);
        for (float t : new float[] {1f, 1.3f, 1.7f, 2f}) add("text-" + t).fontScale = t;
        add("text-1.7quiet").set("music", 0).fontScale = 1.7f;
        for (String l : new String[] {"en-US", "de-DE", "fr-FR", "ru-RU", "ar-EG", "ja-JP"}) {
            Case c = add("lang-" + l.substring(0, 2));
            c.locale = l; c.fontScale = 1.3f;
        }
        for (int[] s : SCREENS) screen(add("screen-" + s[0] + "-" + s[2]), s[0], s[1], s[2]);
        screen(add("screen-540-225quiet").set("music", 0), 540, 1200, 225);
        screen(add("screen-720big12text1.3").set("big", 12), 720, 1600, 300).fontScale = 1.3f;
        screen(add("land-9"), 2400, 1080, 450);
        screen(add("land-4quiet").set("big", 4).set("music", 0), 2400, 1080, 450);
        screen(add("land-10text1.7").set("big", 10), 2400, 1080, 450).fontScale = 1.7f;
        for (boolean night : new boolean[] {false, true}) for (int m = 1; m >= 0; m--) {
            add("theme-" + (night ? "dark" : "light") + (m == 1 ? "" : "quiet")).set("big", 4).set("junction", 1).set("music", m).night = night;
        }
        for (String s : new String[] {"top", "below", "off"}) add("slider-" + s).set("slider", s);
        add("slider-belowquiet").set("slider", "below").set("music", 0);
        add("slider-offtext1.3").set("slider", "off").fontScale = 1.3f;
        add("extra-longtitle").set("title", "Symphony No. 9 in D minor, Op. 125 \"Choral\": IV. Finale")
                .set("artist", "Berliner Philharmoniker & Herbert von Karajan");
        Case c = screen(add("extra-ru2.0-large").set("big", 10).set("small", 110), 1080, 2400, 510);
        c.locale = "ru-RU"; c.fontScale = 2f;
        c = screen(add("extra-ar-land2.0").set("slider", "below"), 1200, 540, 225);
        c.locale = "ar-EG"; c.fontScale = 2f; c.night = false;
        // the owner's phone picture this renderer is held against (before-d6a3t-223.png: text 1.08)
        for (int m = 1; m >= 0; m--) {
            add("phone-" + (m == 1 ? "music" : "quiet")).set("small", 17).set("junction", 1).set("weather", 0).set("music", m)
                    .set("fit", 1).fontScale = 1.08f;
        }
        // the owner's real layout: two pages
        add("phone-pages").set("weather", 0).set("fit", 1).fontScale = 1.08f;
        // landscape at the phone's own sheet width (666 dp): the usual layout, 10 big and 17 circles, without scrolling
        for (float t : new float[] {1f, 1.3f}) for (int m = 1; m >= 0; m--) {
            Case l = screen(add("side-usual" + (m == 1 ? "" : "quiet") + t).set("big", 10).set("small", 17).set("music", m)
                    .set("junction", 1).set("fit", 1), 1873, 1080, 450);
            l.fontScale = t;
        }
        for (String s : new String[] {"below", "off"}) {
            screen(add("side-slider" + s).set("big", 10).set("small", 17).set("slider", s).set("fit", 1), 1873, 1080, 450);
        }
        screen(add("side-pages").set("big", 10).set("small", 27).set("fit", 1), 1873, 1080, 450);
        screen(add("side-rtl").set("big", 10).set("small", 9).set("junction", 1).set("fit", 1), 1873, 1080, 450).locale = "ar-EG";
        screen(add("side-720").set("big", 10).set("small", 17).set("fit", 1), 1248, 720, 300);
        screen(add("side-540").set("big", 10).set("small", 17).set("fit", 1), 936, 540, 225);
        screen(add("side-510").set("big", 10).set("small", 17), 1873, 1080, 510);
        screen(add("side-510quiet").set("big", 4).set("small", 17).set("music", 0), 1873, 1080, 510);
        // too few dp for two columns: one, with a full row of tiles before anything is scrolled
        for (float t : new float[] {1.3f, 2f}) screen(add("side-510text" + t).set("big", 10).set("small", 17), 1873, 1080, 510).fontScale = t;
        screen(add("side-510below").set("big", 10).set("small", 17).set("slider", "below"), 1873, 1080, 510);
        screen(add("side-510pages").set("big", 10).set("small", 58), 1873, 1080, 510);
        screen(add("side-510rtl").set("big", 10).set("small", 17), 1873, 1080, 510).locale = "ar-EG";
        // the largest display size Settings offers (420, 450, 480, 510, 540 at 1080 wide): the sound pill stands beside the clock
        for (float t : new float[] {1f, 1.3f, 1.7f, 2f}) for (int m = 1; m >= 0; m--) {
            screen(add("side-d540" + (m == 1 ? "music" : "quiet") + t).set("big", 10).set("small", 17).set("music", m).set("pill", 1),
                    1873, 1080, 540).fontScale = t;
        }
        for (float t : new float[] {1f, 2f}) {
            screen(add("side-d540rtl" + t).set("big", 10).set("small", 17).set("pill", 1), 1873, 1080, 540).fontScale = t;
            out.get(out.size() - 1).locale = "ar-EG";
            screen(add("side-d540noweather" + t).set("big", 10).set("small", 17).set("weather", 0).set("pill", 1), 1873, 1080, 540).fontScale = t;
        }
        screen(add("side-d540de").set("big", 10).set("small", 17).set("pill", 1), 1873, 1080, 540).locale = "de-DE";
        screen(add("side-d540ru").set("big", 10).set("small", 17).set("pill", 1), 1873, 1080, 540).locale = "ru-RU";
        screen(add("side-d540pages").set("big", 10).set("small", 58).set("pill", 1), 1873, 1080, 540);
        screen(add("side-d540nobig").set("big", 0).set("small", 17).set("pill", 1), 1873, 1080, 540);
        screen(add("side-d540below").set("big", 10).set("small", 17).set("slider", "below"), 1873, 1080, 540);
        screen(add("side-d540off").set("big", 10).set("small", 17).set("slider", "off"), 1873, 1080, 540);
        screen(add("side-d540stop").set("big", 10).set("small", 17).set("stop", 1).set("pill", 1), 1873, 1080, 540);
        screen(add("side-d540turn1").set("big", 10).set("small", 17).set("turn", 1).set("pill", 1), 1873, 1080, 540);
        screen(add("side-d540turn2").set("big", 10).set("small", 17).set("turn", 2).set("pill", 1), 1873, 1080, 540);
        // upright again after landscape (no circles: 320 dp are too narrow for six of 48 dp, with or without the pill)
        screen(add("side-d540port").set("big", 4).set("small", 0).set("turn", 1), 1080, 2400, 540);
        screen(add("side-d540rescale").set("big", 10).set("small", 17).set("from", "1.0").set("pill", 1), 1873, 1080, 540).fontScale = 2f;
        // the same size at the two lower screen resolutions
        screen(add("side-d540at720").set("big", 10).set("small", 17).set("pill", 1), 1248, 720, 360);
        screen(add("side-d540at540").set("big", 10).set("small", 17).set("pill", 1), 936, 540, 270);
        for (int d : new int[] {420, 480}) for (float t : new float[] {1f, 2f}) {
            screen(add("side-d" + d + "text" + t).set("big", 10).set("small", 17), 1873, 1080, d).fontScale = t;
        }
        // the largest text: still two columns, with and without music
        for (float t : new float[] {1.7f, 2f}) for (int m = 1; m >= 0; m--) {
            screen(add("side-big" + (m == 1 ? "" : "quiet") + t).set("big", 10).set("small", 17).set("music", m).set("fit", 1),
                    1873, 1080, 450).fontScale = t;
        }
        screen(add("side-bigbelow2.0").set("big", 10).set("small", 17).set("slider", "below").set("fit", 1), 1873, 1080, 450).fontScale = 2f;
        screen(add("side-big720").set("big", 10).set("small", 17).set("fit", 1), 1248, 720, 300).fontScale = 2f;
        screen(add("side-big540").set("big", 10).set("small", 17).set("fit", 1), 936, 540, 225).fontScale = 2f;
        // the text size changes while the panel stands: the same sizes as in a panel built with it ("from": built with that)
        String[][] sizes = {{"1.0", "1.3"}, {"1.0", "1.7"}, {"2.0", "1.0"}, {"1.3", "2.0"}};
        for (String[] s : sizes) {
            screen(add("rescale-" + s[0] + "to" + s[1]).set("big", 10).set("small", 17).set("from", s[0]), 1873, 1080, 450)
                    .fontScale = Float.parseFloat(s[1]);
        }
        add("rescale-port").set("from", "1.0").fontScale = 2f;
        screen(add("stop-510").set("big", 10).set("small", 17).set("stop", 1), 1873, 1080, 510);
        screen(add("rescale-510").set("big", 10).set("small", 17).set("from", "1.0"), 1873, 1080, 510).fontScale = 2f;
        // turned upright with the player's lines still small from the side column
        add("rescale-turned").set("from", "2.0").set("turn", 1).fontScale = 2f;
        // no big tiles, no circles: the one block takes the width
        screen(add("side-nobig").set("big", 0).set("small", 17).set("fit", 1), 1873, 1080, 450);
        // landscape with something open over the two columns, and turned while open
        for (String what : new String[] {"edit", "notes", "player"}) {
            for (float t : new float[] {1f, 1.3f}) for (boolean night : new boolean[] {false, true}) {
                Case o = screen(add("open-" + what + t + (night ? "d" : "l")).set("big", 10).set("small", 17).set("open", what), 1873, 1080, 450);
                o.fontScale = t; o.night = night;
            }
            screen(add("open-" + what + "-rtl").set("big", 10).set("small", 17).set("open", what), 1873, 1080, 450).locale = "ar-EG";
            for (int turn = 1; turn <= 2; turn++) {
                screen(add("turn-" + what + turn + "land").set("big", 10).set("small", 17).set("open", what).set("turn", turn), 1873, 1080, 450);
                add("turn-" + what + turn + "port").set("big", 10).set("small", 17).set("open", what).set("turn", turn);
            }
        }
        screen(add("open-editport").set("big", 10).set("small", 17).set("open", "edit"), 1080, 2400, 450);
        // three, four and five pages, on every page
        int[][] pages = {{45, 3}, {58, 4}, {70, 5}};     // circles, pages
        for (int[] n : pages) for (int page = 0; page < n[1]; page++) {
            int small = n[0];
            screen(add("pages-" + small + "p" + page).set("big", 10).set("small", small).set("page", page), 1873, 1080, 450);
        }
        for (float t : new float[] {1f, 1.3f}) {
            for (String s : new String[] {"below", "off"}) {
                screen(add("pages-slider" + s + t).set("big", 10).set("small", 45).set("slider", s).set("page", 1), 1873, 1080, 450).fontScale = t;
            }
            screen(add("pages-quiet" + t).set("big", 10).set("small", 45).set("music", 0).set("page", 1), 1873, 1080, 450).fontScale = t;
            screen(add("pages-nobig" + t).set("big", 0).set("small", 70).set("page", 1), 1873, 1080, 450).fontScale = t;
            screen(add("pages-nosmall" + t).set("big", 24).set("small", 0).set("page", 1), 1873, 1080, 450).fontScale = t;
        }
        Case dark = screen(add("pages-darkrtl").set("big", 10).set("small", 45).set("page", 1), 1873, 1080, 450);
        dark.locale = "ar-EG"; dark.night = true;
        for (int small : new int[] {58, 70}) {
            screen(add("pages-rtl" + small).set("big", 10).set("small", small).set("page", 1), 1873, 1080, 450).locale = "ar-EG";
        }
        screen(add("pages-turn1").set("big", 10).set("small", 45).set("page", 2).set("turn", 2), 1873, 1080, 450);
        // right-to-left with one page: the circles and the edit cell
        add("lang-ar1").set("small", 9).locale = "ar-EG";
        return out;
    }
}
