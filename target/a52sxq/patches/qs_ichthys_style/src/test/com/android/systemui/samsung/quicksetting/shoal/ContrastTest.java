package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Map;
import java.util.TreeMap;

/**
 * Tiles must stand apart from the panel (owner, 2026-12-20: "the tiles and background blend together"). Composites the
 * panel's real layers over every grey and the saturated hues, with the shade's blur and with Reduce transparency, in
 * both modes and for several palettes, and reports the worst ratio of each role.
 */
public final class ContrastTest {
    private static final Map<String, double[]> WORST = new TreeMap<>();
    private static final Map<String, String> WHERE = new TreeMap<>();

    private static void need(String role, double min, int fg, int bg, String where) {
        double c = ShoalColor.contrast(ShoalColor.over(fg, bg), bg);
        double[] w = WORST.get(role);
        if (w == null || c < w[0]) {
            WORST.put(role, new double[] {c, min});
            WHERE.put(role, where);
        }
    }

    /** A surface is told from its ground by its fill or by its outline. */
    private static void surface(String role, double step, double line, int fill, int stroke, int bg, String where) {
        double f = ShoalColor.contrast(ShoalColor.over(fill, bg), bg);
        double s = ShoalColor.contrast(ShoalColor.over(stroke, bg), bg);
        double score = Math.max(f / step, s / line);
        double[] w = WORST.get(role);
        if (w == null || score < w[0]) {
            WORST.put(role, new double[] {score, 1.0});
            WHERE.put(role, String.format("fill %.2f (needs %.1f) or line %.2f (needs %.1f), ", f, step, s, line) + where);
        }
    }

    /** A colour the theme may not have yet (the test also runs on the one before the redesign), else {@code none}. */
    private static int role(ShoalTheme t, String name, int none) {
        try {
            return ShoalTheme.class.getDeclaredField(name).getInt(t);
        } catch (ReflectiveOperationException e) {
            return none;
        }
    }

    public static void main(String[] args) {
        int[] hues = {0xFFFF0000, 0xFF00FF00, 0xFF0000FF, 0xFFFFFF00, 0xFFFF00FF, 0xFF00FFFF, 0xFFFF8000};
        int[] backdrops = new int[256 + hues.length];
        for (int i = 0; i < 256; i++) backdrops[i] = 0xFF000000 | i * 0x010101;
        System.arraycopy(hues, 0, backdrops, 256, hues.length);
        // seed, then Material's primary / secondary container by night and by day
        int[][] palettes = {
                {0xFFFF6B3D, 0xFF7A2E10, 0xFF5D4037, 0xFFFFDBCF, 0xFFFFDBCF}, {0xFF8290B5, 0xFF234EA5, 0xFF3C4664, 0xFFD9E2FF, 0xFFDCE2F9},
                {0xFF2E7D32, 0xFF00531C, 0xFF3A4B39, 0xFF9DF79F, 0xFFD5E8D0}, {0xFFFFD54F, 0xFF574500, 0xFF4E4631, 0xFFFFE08B, 0xFFF2E1BB},
                {0xFF101010, 0xFF474747, 0xFF474747, 0xFFE2E2E2, 0xFFE2E2E2}, {0xFFFAFAFA, 0xFF474747, 0xFF474747, 0xFFE2E2E2, 0xFFE2E2E2}};
        for (boolean night : new boolean[] {true, false}) for (boolean reduced : new boolean[] {false, true})
            for (boolean accent : new boolean[] {true, false}) for (int[] p : palettes) {
                ShoalTheme t = new ShoalTheme();
                t.night = night;
                java.util.Arrays.fill(t.qs, 0xFFFAFAFF);
                t.qs[ShoalTheme.SLIDER_ON] = night ? 0xFFE5E5E5 : 0xFFFFFFFF;
                t.qs[ShoalTheme.SUN] = 0xFF252525;
                t.useAccent = accent;
                t.seed = p[0];
                t.seedFill = night ? p[1] : p[3];
                t.seedTint = night ? p[2] : p[4];
                t.reducedShade = reduced ? 0xFF0F0F0F : 0;
                t.derive();
                for (int b : backdrops) {
                    String k = (night ? "dark" : "light") + (reduced ? " reduced" : " blur")
                            + (accent ? String.format(" seed %06X", p[0] & 0xFFFFFF) : " no accent")
                            + String.format(" over %06X", b & 0xFFFFFF);
                    int ground = ShoalColor.over(t.ink, reduced ? ShoalColor.over(0xF20F0F0F, b) : b);
                    int off = ShoalColor.over(t.tileInactiveFill, ground), on = ShoalColor.over(t.tileActiveFill, ground);
                    int dim = ShoalColor.over(t.tileUnavailableFill, ground), box = ShoalColor.over(t.container, ground);
                    int track = ShoalColor.over(t.brightnessTrack, ground);
                    surface("off tile / panel", 1.3, 3, t.tileInactiveFill, t.tileInactiveStroke, ground, k);
                    surface("off tile / editor tray", 1.3, 3, t.tileInactiveFill, t.tileInactiveStroke, box, k);
                    surface("on tile / panel", 3, 3, t.tileActiveFill, t.tileActiveStroke, ground, k);
                    surface("on tile / off tile", 2, 2, t.tileActiveFill, t.tileActiveStroke, off, k);
                    need("on fill / unavailable fill", 1.95, on, dim, k);
                    need("active dot, ringer thumb / panel", 1.95, t.dotActive, ground, k);
                    surface("unavailable tile / panel", 1.3, 3, t.tileUnavailableFill, t.tileUnavailableStroke, ground, k);
                    // the collapsed row: Samsung's shade is the backdrop, no panel ground in between
                    int rowOff = role(t, "rowInactiveFill", t.tileInactiveFill);
                    int rowDim = role(t, "rowUnavailableFill", t.tileUnavailableFill);
                    surface("row, off tile / shade", 1.3, 2, rowOff, role(t, "rowInactiveStroke", 0), b, k);
                    int offB = ShoalColor.over(rowOff, b), dimB = ShoalColor.over(rowDim, b);
                    // white contrasts least with the brightest: off must be that one, unavailable the quieter
                    boolean quieter = ShoalColor.contrast(0xFFFFFFFF, dimB) > ShoalColor.contrast(0xFFFFFFFF, offB);
                    need("row, unavailable quieter than off", 1.3, quieter ? offB : dimB, dimB, k);
                    need("row, unavailable glyph", 3, t.tileUnavailableContent, dimB, k);
                    need("row, off glyph", 4.5, t.tileInactiveContent, offB, k);
                    surface("row, on tile / shade", 1.3, 2, t.tileActiveFill, role(t, "rowActiveStroke", 0), b, k);
                    surface("row, unavailable tile / shade", 1.3, 2, rowDim, role(t, "rowUnavailableStroke", 0), b, k);
                    // cards, chips, buttons and sliders drawn on another container are told apart by their outline
                    surface("container / container", 1.3, 2, t.track, t.hairline, box, k);
                    surface("slider / card", 1.3, 3, t.brightnessTrack, t.brightnessHairline, box, k);
                    need("dialog slider fill / track", 2, t.accentFill, ShoalColor.over(t.track, ground), k);
                    surface("container / panel", 1.3, 2, t.container, t.containerBorder, ground, k);
                    surface("slider / panel", 1.3, 3, t.brightnessTrack, t.brightnessHairline, ground, k);
                    need("outlined pill / panel", 3, t.brightnessHairline, ground, k);
                    need("ringer pill / panel", 3, t.ringerOutline, ground, k);
                    need("text off tile", 4.5, t.tileInactiveLabel, off, k);
                    need("text off tile, second line", 4.5, t.tileInactiveSub, off, k);
                    need("text unavailable tile", 4.5, t.tileUnavailableLabel, dim, k);
                    need("text unavailable, second line", 4.5, t.tileUnavailableSub, dim, k);
                    need("text on tile", 4.5, t.tileActiveLabel, on, k);
                    need("text header date, brightness value", 4.5, t.muted, ground, k);
                    need("text header clock", 4.5, t.headerText, ground, k);
                    need("text header seconds", 4.5, t.headerSeconds, ground, k);
                    need("text notes and media, second line", 4.5, t.muted, box, k);
                    need("inactive page dot", 3, t.dotInactive, ground, k);
                    need("slider fill / track", 2, t.brightnessFill, track, k);
                    if (accent) {
                        need("sun / slider fill", 3, t.brightnessAccentGraphic, ShoalColor.over(t.brightnessFill, track), k);
                        need("sun / track", 3, t.brightnessAccentGraphic, track, k);
                    }
                }
            }
        int bad = 0;
        for (Map.Entry<String, double[]> e : WORST.entrySet()) {
            double[] w = e.getValue();
            boolean ok = w[0] >= w[1];
            if (!ok) bad++;
            System.out.printf("%s %-36s %5.2f of %.1f  %s%n", ok ? "ok  " : "FAIL", e.getKey(), w[0], w[1], WHERE.get(e.getKey()));
        }
        System.out.println("Contrast: " + WORST.size() + " roles, " + bad + " fail");
        if (bad != 0) System.exit(1);
    }
}
