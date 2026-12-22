package com.android.systemui.samsung.quicksetting.shoal;

import java.util.HashSet;

/**
 * Host test of ShoalTheme.derive (run.sh): every role comes from the Samsung resource it is mapped to
 * (ONEUI_COLORS.md), fed with One UI 9 SystemUI's literal day and night values (res/values/colors.xml,
 * res/values-night/colors.xml), and the container follows Samsung's live colour or its resource rule.
 */
public final class ThemeTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    /** SystemUI's stock values, as Context.getColor answers them in day / night. */
    private static ShoalTheme samsung(boolean night) {
        ShoalTheme t = new ShoalTheme();
        t.night = night;
        int[] q = t.qs;
        q[ShoalTheme.ON] = night ? 0xFFD5D5D5 : 0xFFFCFCFF;
        q[ShoalTheme.OFF] = night ? 0x40FFFFFF : 0x40000000;
        q[ShoalTheme.DIM] = night ? 0x66D5D5D5 : 0x66FCFCFF;
        q[ShoalTheme.ON_STROKE] = night ? 0x14000000 : 0x0F000000;
        q[ShoalTheme.OFF_STROKE] = night ? 0x14000000 : 0x4D000000;
        q[ShoalTheme.ICON_ON] = 0xD9252528;
        q[ShoalTheme.ICON_OFF] = 0x80FCFCFF;
        q[ShoalTheme.LABEL] = night ? 0xBFFFFAFF : 0xCCFFFAFF;
        q[ShoalTheme.SUB_LABEL] = night ? 0x8CFAFAFF : 0x99FAFAFF;
        q[ShoalTheme.BASE_WHITE] = 0xFFFCFCFF;
        q[ShoalTheme.CONTAINER_RES] = 0x3D000000;
        q[ShoalTheme.CONTAINER_BORDER] = 0x0DFFFFFF;
        q[ShoalTheme.SLIDER_ON] = night ? 0xFFE5E5E5 : 0xFFFFFFFF;
        q[ShoalTheme.SUN] = 0xFF252525;
        q[ShoalTheme.CLOCK] = 0xFFFFFFFF;
        q[ShoalTheme.HEADER_TINT] = 0xFFFFFFFF;
        q[ShoalTheme.RIPPLE] = 0x33FFFFFF;
        q[ShoalTheme.TILES_RIPPLE] = 0x1AFFFFFF;
        q[ShoalTheme.DOT_ON] = 0xFFFFFFFF;
        q[ShoalTheme.DOT_OFF] = 0x66FFFFFF;
        q[ShoalTheme.EDIT_TEXT] = 0xFFFAFAFF;
        q[ShoalTheme.EDIT_SUB] = 0xB2FAFAFF;
        q[ShoalTheme.EDIT_LABEL] = 0xFFFAFAFF;
        q[ShoalTheme.EDIT_ICON] = 0xFFFFFFFF;
        return t;
    }

    private static int shown(ShoalTheme t, int seed) {
        boolean visible = Math.min(ShoalColor.contrast(seed, t.groundLow), ShoalColor.contrast(seed, t.groundHigh)) >= 2.0;
        return visible ? seed : ShoalColor.forGraphic(seed, t.groundLow, t.groundHigh);
    }

    public static void main(String[] args) {
        // the name table: one per index, no duplicates, the indices where the code expects them
        HashSet<String> names = new HashSet<>();
        for (String n : ShoalTheme.NAMES) check(n != null && names.add(n), "unique name " + n);
        check(ShoalTheme.NAMES.length == ShoalTheme.EDIT_ICON + 1, "one name per index");
        check(ShoalTheme.NAMES[ShoalTheme.ON].equals("qs_tile_round_background_on"), "ON name");
        check(ShoalTheme.NAMES[ShoalTheme.ICON_ON].equals("qs_tile_icon_on_dim_tint_color"), "ICON_ON name");
        check(ShoalTheme.NAMES[ShoalTheme.CONTAINER_BORDER].equals("qs_tile_container_bg_border_color"), "border name");
        check(ShoalTheme.NAMES[ShoalTheme.DOT_OFF].equals("sec_qs_page_indicator_tint_color_unselected"), "dot name");
        check(ShoalTheme.NAMES[ShoalTheme.EDIT_ICON].equals("qs_edit_tile_icon_available"), "last name");

        // ColoredBackgroundWallpaperInteractor.adjustLegibility maths
        check(ShoalColor.scaleValue(0xFF808080, 0.5f) == 0xFF404040, "V x0.5 of grey");
        check(ShoalColor.scaleValue(0xFFFF0000, 1f / 3f) == 0xFF550000, "V x1/3 of red keeps the hue");
        check(ShoalColor.scaleValue(0x3D3366CC, 1f) == 0xFF3366CC, "HSVToColor answers opaque");
        check(ShoalColor.over(0x40FFFFFF, 0xFF667E95) == 0xFF8C9EB0, "off circle over the screenshot's ground (sampled #8b9daf)");

        for (boolean night : new boolean[] {true, false}) {
            String k = night ? "night: " : "day: ";
            ShoalTheme t = samsung(night);
            t.derive();
            int[] q = t.qs;
            // The panel follows the system night flag (owner report 9.3.228: light in dark mode, dark in light mode):
            // over any shade backdrop, black or white, the ground and every surface on it are dark by night and light
            // by day, and the text on them is the opposite and reads.
            for (int backdrop : new int[] {0xFF000000, 0xFFFFFFFF}) {
                String kb = k + String.format("backdrop %08X: ", backdrop);
                int ground = ShoalColor.over(t.ink, backdrop);
                int box = ShoalColor.over(t.container, ground);
                int circle = ShoalColor.over(t.tileInactiveFill, box);
                int[][] pairs = {
                        {t.headerText, ground}, {t.brightnessLabel, ground}, {t.footerGlyph, ShoalColor.over(t.footerFill, ground)},
                        {t.tileInactiveLabel, box}, {t.tileInactiveContent, circle}, {t.dockText, box},
                        {t.editText, box}, {t.text, box}};
                for (int[] p : pairs) {
                    int fg = ShoalColor.over(p[0], p[1]);
                    check(night ? ShoalColor.luminance(fg) > ShoalColor.luminance(p[1])
                            : ShoalColor.luminance(fg) < ShoalColor.luminance(p[1]), kb + "text is the mode's ink "
                            + String.format("%08X on %08X", p[0], p[1]));
                    check(ShoalColor.contrast(fg, p[1]) >= 4.5, kb + String.format("text reads %08X on %08X", p[0], p[1]));
                }
                check(night ? ShoalColor.luminance(ground) < 0.2 && ShoalColor.luminance(circle) < 0.2
                        : ShoalColor.luminance(ground) > 0.4 && ShoalColor.luminance(circle) > 0.4,
                        kb + String.format("surfaces follow the mode ground %08X circle %08X", ground, circle));
                int muted = ShoalColor.over(t.muted, box);
                check(ShoalColor.contrast(muted, box) >= 3.0, kb + "muted reads");
            }
            check(t.notesCard == (night ? 0xFF0C1013 : 0xFFFFFFFF), k + "composer card = ichthys_card");
            check(ShoalColor.contrast(t.notesCardText, t.notesCard) >= 4.5
                    && ShoalColor.contrast(t.notesCardMuted, t.notesCard) >= 4.5, k + "composer text reads on its card");
            check((!night || t.brightnessFill == q[ShoalTheme.SLIDER_ON]) && t.brightnessAccentGraphic == 0xFF252525
                    && ShoalColor.contrast(t.brightnessAccentGraphic, t.brightnessFill) >= 4.5, k + "slider fill and sun");
            check(t.tileActiveFill != t.tileInactiveFill
                    && ShoalColor.contrast(t.tileActiveFill, t.tileInactiveFill) >= 3.0, k + "active stands out from off");
        }

        // IchthysOS's accent (k4_shoal_accent, unset = on): the accent roles take the theme seed, guarded on the ground
        int[] seeds = {0xFFFF6B3D, 0xFF2B5BD7, 0xFFF2E14C, 0xFF101010, 0xFFFAFAFA};
        for (boolean night : new boolean[] {true, false}) {
            for (int seedColor : seeds) {
                String k = (night ? "night" : "day") + String.format(" seed %08X: ", seedColor);
                ShoalTheme t = samsung(night);
                t.useAccent = true;
                t.seed = seedColor;
                t.seedFill = 0xFF334455;
                t.seedTint = 0xFF223344;
                t.derive();
                int ground = t.accentGround();
                // the seed itself, unless it is nearly the panel's own colour (then only its tone moves)
                int want = shown(t, seedColor);
                check(t.tileActiveFill == want && t.dotActive == want && t.headerAccent == want
                        && t.brightnessAccent == want && t.dockAccent == want, k + "accent everywhere");
                check(ShoalColor.contrast(t.tileActiveContent, t.tileActiveFill) >= 4.5, k + "glyph on the accent reads");
                check(ShoalColor.contrast(t.headerSeconds, ground) >= 4.5, k + "seconds read on the ground");
                check(ShoalColor.contrast(t.editRing, ground) >= 3.0 && ShoalColor.contrast(t.dockAccentMark, ground) >= 3.0,
                        k + "accent graphics read on the ground");
                check(ShoalColor.contrast(t.brightnessFill, t.brightnessTrack) >= 2.0
                        && ShoalColor.contrast(t.brightnessBelowFloor, t.brightnessTrack) >= 1.3,
                        k + "Material accent containers stand out from the track");
                int circle = ShoalColor.over(t.tileInactiveFill, ShoalColor.over(t.container, night ? 0xFF000000 : 0xFFFFFFFF));
                check(night ? ShoalColor.luminance(circle) < 0.2 : ShoalColor.luminance(circle) > 0.4,
                        k + "surfaces follow the mode");
            }
        }
        // A fully expanded reduced-transparency panel uses open_theme_qp_bg_color
        // at 95% opacity. Test the actual layers rather than t.accentGround().
        for (boolean night : new boolean[] {false, true}) for (int shade : new int[] {0xFF0F0F0F, 0xFFF9F9F9}) {
            ShoalTheme t = samsung(night);
            t.liveContainer = 0x3D565656;
            t.useAccent = true;
            t.reducedShade = shade;
            for (int seed : seeds) {
                t.seed = seed;
                t.derive();
                for (int backdrop : new int[] {0xFF000000, 0xFFFFFFFF}) {
                    int panel = ShoalColor.over(t.ink, ShoalColor.over(ShoalColor.withAlpha(shade, 0.95f), backdrop));
                    int edit = ShoalColor.over(t.editFill, panel);
                    int compact = ShoalColor.over(t.editCompactFill, panel);
                    String k = String.format("night %s shade %08X seed %08X panel %08X: ", night, shade, seed, panel);
                    check(ShoalColor.contrast(t.headerSeconds, panel) >= 5, k + "seconds");
                    check(ShoalColor.contrast(t.brightnessAccentText, panel) >= 5, k + "active pill");
                    check(ShoalColor.contrast(t.brightnessAccentDimmed, panel) >= 3, k + "dimmed pill");
                    check(ShoalColor.contrast(t.editRing, edit) >= 3.5, k + "edit ring");
                    check(ShoalColor.contrast(t.editGlyph, edit) >= 3.5, k + "edit glyph");
                    check(ShoalColor.contrast(t.editGlyph, compact) >= 3.5, k + "compact glyph");
                    check(t.tileActiveFill == shown(t, seed), k + "preserve active seed");
                }
            }
            t.useAccent = false;
            t.derive();
            check(t.headerSeconds == t.muted && t.editGlyph == t.text, "accent disabled: the mode's ink");
        }
        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
