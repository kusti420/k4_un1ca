package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Host test of the geometry maths in ShoalLayout (run.sh): bar clearance, glyph placement by measured glyph box, and the
 * header's line boxes, checked against what IchthysOS draws (shoal_ref/ich_expanded.png, 1080x2400 at 2.8125 px/dp).
 */
public final class GeometryTest {
    private static int failures;
    private static final float D = 2.8125f;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static boolean near(float a, float b, float tol) {
        return Math.abs(a - b) <= tol;
    }

    public static void main(String[] args) {
        // --- bar clearance: the root below Samsung's 156 px status row needs none of the ~87 px status inset
        check(ShoalLayout.insetOverlap(87, 156) == 0, "root below the status row");
        check(ShoalLayout.insetOverlap(87, 0) == 87, "root at the top");
        check(ShoalLayout.insetOverlap(87, 40) == 47, "root partly under the status bar");
        check(ShoalLayout.insetOverlap(87, -10) == 87, "negative distance counts as none");
        check(ShoalLayout.insetOverlap(0, 0) == 0, "no inset");

        // --- which art is Material
        check(ShoalLayout.materialCanvas(24f, 24f), "24 dp Material");
        check(!ShoalLayout.materialCanvas(42f, 42f), "Samsung 42 dp");
        check(!ShoalLayout.materialCanvas(46f, 46f), "Samsung 46 dp");
        check(!ShoalLayout.materialCanvas(672f, 672f), "Samsung 672 dp");
        check(!ShoalLayout.materialCanvas(-1f / D, -1f / D), "no intrinsic size");
        check(!ShoalLayout.materialCanvas(24f, 18f), "not square");

        // --- glyph placement: the glyph's longest side is 20 dp x 20/24 (IchthysOS median 47 px), centred on the slot
        float icon = 20f * D, glyph = icon * ShoalLayout.MATERIAL_LIVE, cx = 540f, cy = 1001f;
        check(near(glyph, 46.875f, 0.01f), "glyph size " + glyph);
        float[][] boxes = {
                {0.301f, 0.234f, 0.697f, 0.791f},   // quick_panel_icon_bluetooth (42 dp)
                {0.182f, 0.287f, 0.836f, 0.781f},   // quick_panel_icon_wifi (42 dp, off-centre)
                {0.248f, 0.285f, 0.754f, 0.719f},   // quick_panel_icon_data_connection (42 dp)
                {0.312f, 0.182f, 0.688f, 0.812f},   // quick_panel_icon_flashlight_off (672 dp)
                {0.230f, 0.230f, 0.770f, 0.770f},   // quick_panel_icon_airplane_mode_off (672 dp)
        };
        for (float[] b : boxes) {
            float[] p = new float[3];
            check(ShoalLayout.glyphPlacement(p, b[0], b[1], b[2], b[3], cx, cy, glyph), "valid glyph box");
            float gl = p[0] + b[0] * p[2], gr = p[0] + b[2] * p[2], gt = p[1] + b[1] * p[2], gb = p[1] + b[3] * p[2];
            check(near(Math.max(gr - gl, gb - gt), glyph, 0.01f), "longest side " + (gr - gl) + "x" + (gb - gt));
            check(near((gl + gr) / 2f, cx, 0.01f) && near((gt + gb) / 2f, cy, 0.01f), "glyph centred");
            check(gr - gl <= glyph + 0.01f && gb - gt <= glyph + 0.01f, "glyph inside the icon box");
        }
        // Material art (fill 0.836, ic_qs_dnd_on) comes out as IchthysOS draws it: the 24-unit box at the icon size
        float[] m = new float[3];
        check(ShoalLayout.glyphPlacement(m, 0.082f, 0.082f, 0.918f, 0.918f, cx, cy, glyph), "valid glyph box");
        check(near(m[2], icon, icon * 0.005f) && near(m[0], cx - icon / 2f, 0.5f), "Material box " + m[2] + " vs " + icon);
        // the old rule drew 42 dp art as Material: a 20 dp box, so bluetooth's glyph was 0.557 x 20 dp
        check(0.557f * icon < 0.7f * glyph, "42 dp art was too small");
        check(!ShoalLayout.glyphPlacement(m, 0.5f, 0.5f, 0.5f, 0.5f, cx, cy, glyph), "empty box");

        // --- alpha box
        int w = 10, h = 8;
        int[] px = new int[w * h];
        px[2 * w + 3] = 0xff000000;
        px[5 * w + 7] = 0x40000000;
        px[0] = 0x05000000;                 // below the threshold
        float[] a = ShoalLayout.alphaBox(px, w, h, 8);
        check(a != null && near(a[0], 0.3f, 1e-5f) && near(a[1], 0.25f, 1e-5f) && near(a[2], 0.8f, 1e-5f)
                && near(a[3], 0.75f, 1e-5f), "alpha box");
        check(ShoalLayout.alphaBox(new int[w * h], w, h, 8) == null, "empty alpha box");

        // --- the header on IchthysOS's line boxes, against ich_expanded.png (header top = screen top there):
        // clock digits bottom (baseline) 113-114, date baseline ~175 (cap top 147 + 0.72 em), pill bottom 244-245
        float padTop = 10f * D, clock = 30f * D, date = 13f * D;
        float[] lines = ShoalLayout.headerLines(padTop, clock, date, 0f);
        check(near(lines[0], 113.5f, 1.5f), "clock baseline " + lines[0]);
        check(near(lines[1], 147f + 0.72f * date, 2f), "date baseline " + lines[1]);
        float pillBottom = padTop + lines[2] + 22f * D;
        check(near(pillBottom, 244.5f, 2f), "pill bottom " + pillBottom);
        // a taller right-hand row (the weather) centres the clock + date column on it
        float[] tall = ShoalLayout.headerLines(padTop, clock, date, lines[2] + 20f);
        check(near(tall[0] - lines[0], 10f, 1e-3f) && near(tall[2], lines[2] + 20f, 1e-3f), "centred on a taller row");

        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
