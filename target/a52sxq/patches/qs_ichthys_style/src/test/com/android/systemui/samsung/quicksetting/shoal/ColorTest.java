package com.android.systemui.samsung.quicksetting.shoal;

/** Host test of ShoalColor / ShoalContrast (run.sh): on-fill, CAM16 contrast guard, Oklab lerp, spring, seeds. */
public final class ColorTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static String hex(int c) {
        return String.format("#%08X", c);
    }

    public static void main(String[] args) {
        // WCAG reference points
        check(Math.abs(ShoalColor.contrast(ShoalColor.BLACK, ShoalColor.WHITE) - 21.0) < 1e-6, "black/white 21:1");
        check(Math.abs(ShoalColor.contrast(0xFF777777, 0xFFFFFFFF) - 4.48) < 0.01, "#777 on white ~4.48");

        // onFill: koi #ff6b3d takes black (the old luminance > 0.4 rule gave it light text), deep blue takes white
        check(ShoalColor.onFill(0xFFFF6B3D) == ShoalColor.BLACK, "koi -> " + hex(ShoalColor.onFill(0xFFFF6B3D)));
        check(ShoalColor.onFill(0xFF1A237E) == ShoalColor.WHITE, "indigo -> white");
        check(ShoalColor.onFill(0xFFFFFFFF) == ShoalColor.BLACK, "white -> black");
        for (int c = 0; c <= 0xFFFFFF; c += 0x010307) {
            int fill = 0xFF000000 | c;
            check(ShoalColor.contrast(ShoalColor.onFill(fill), fill) >= 4.58, "onFill floor " + hex(fill));
        }

        // readable: unchanged when it already reads, else reaches the ratio, alpha kept, lighter on dark ground
        int ink = 0xFF07090B, light = 0xFFF8F9FA;
        check(ShoalColor.forGraphic(0xFFFF6B3D, ink) == 0xFFFF6B3D, "koi on ink unchanged");
        int dim = ShoalColor.forGraphic(0xFF402010, ink);
        check(ShoalColor.contrast(dim, ink) >= ShoalColor.GRAPHIC, "dark accent lifted " + hex(dim));
        check(ShoalColor.luminance(dim) > ShoalColor.luminance(0xFF402010), "lifted means lighter");
        int pale = ShoalColor.forText(0x80FFD0A0, light);
        check(ShoalColor.contrast(pale, light) >= ShoalColor.TEXT, "pale accent darkened " + hex(pale));
        check(ShoalColor.alpha(pale) == 0x80, "alpha kept");
        int multi = ShoalColor.forGraphic(0xFF305080, 0xFF101418, 0xFF1C2630, 0xFF22303C);
        for (int bg : new int[] {0xFF101418, 0xFF1C2630, 0xFF22303C}) {
            check(ShoalColor.contrast(multi, bg) >= ShoalColor.GRAPHIC, "all grounds " + hex(multi) + " on " + hex(bg));
        }

        // ShoalContrast walks the CAM16 (HCT) tone: hue kept, the result reaches the ratio, indigo on ink is lifted
        int indigo = 0xFF3949AB;
        int lifted = ShoalContrast.forText(indigo, ink);
        check(ShoalContrast.contrast(lifted, ink) >= ShoalContrast.TEXT, "indigo text on ink " + hex(lifted));
        check(lifted != indigo && ShoalColor.luminance(lifted) > ShoalColor.luminance(indigo), "indigo lifted");
        float h0 = ShoalCam.Cam.fromInt(indigo).getHue(), h1 = ShoalCam.Cam.fromInt(lifted).getHue();
        check(Math.abs(h0 - h1) < 3f, "indigo hue kept " + h0 + " -> " + h1);
        check(ShoalContrast.forText(indigo, ink) == lifted, "cached result identical");
        // dimmed: quieter than the mark, never below 3:1
        int dimmedMark = ShoalContrast.dimmed(lifted, ink);
        check(ShoalContrast.contrast(dimmedMark, ink) >= ShoalContrast.DIMMED, "dimmed floor " + hex(dimmedMark));
        check(ShoalContrast.contrast(dimmedMark, ink) < ShoalContrast.contrast(lifted, ink), "dimmed is quieter");
        // CAM round trip of AOSP's solver (ShoalCam is generated verbatim) and Oklab round trip
        for (int c : new int[] {0xFFFF6B3D, 0xFF172125, 0xFF00FF00, 0xFF808080, 0xFF3949AB}) {
            ShoalCam.Cam cam = ShoalCam.Cam.fromInt(c);
            int back = ShoalCam.Cam.getInt(cam.getHue(), cam.getChroma(), ShoalCam.CamUtils.lstarFromInt(c));
            check(close(back, c), "cam round trip " + hex(c) + " -> " + hex(back));
            double[] ok = ShoalColor.oklab(c);
            check(close(ShoalColor.fromOklab(ok[0], ok[1], ok[2]), c), "oklab round trip " + hex(c));
        }
        check(ShoalColor.lerp(0xFF172125, 0xFFFF6B3D, 0f) == 0xFF172125, "lerp 0");
        check(ShoalColor.lerp(0xFF172125, 0xFFFF6B3D, 1f) == 0xFFFF6B3D, "lerp 1");
        int mid = ShoalColor.lerp(0x00000000, 0xFFFFFFFF, 0.5f);
        check(Math.abs(ShoalColor.alpha(mid) - 128) <= 1, "alpha lerps linearly " + hex(mid));
        double l0 = ShoalColor.oklab(0xFF172125)[0], l1 = ShoalColor.oklab(0xFFFF6B3D)[0];
        check(Math.abs(ShoalColor.oklab(ShoalColor.lerp(0xFF172125, 0xFFFF6B3D, 0.5f))[0] - (l0 + l1) / 2) < 0.01,
                "lerp is linear in Oklab L");

        // spring: monotone, 0 -> 1, decelerating, ~95 % by 60 % of the time
        float prev = 0f;
        for (int i = 1; i <= 100; i++) {
            float v = ShoalColor.spring(i / 100f);
            check(v >= prev, "spring monotone at " + i);
            prev = v;
        }
        check(ShoalColor.spring(0f) == 0f && ShoalColor.spring(1f) == 1f, "spring ends");
        check(ShoalColor.spring(0.99f) > 0.999f, "spring settled " + ShoalColor.spring(0.99f));
        check(ShoalColor.spring(0.6f) > 0.95f, "spring fast " + ShoalColor.spring(0.6f));

        // seed parsing (ShoalQsTheme readAccent)
        check(Integer.valueOf(0xFFFF6B3D).equals(ShoalColor.parseHex("ff6b3d")), "rrggbb");
        check(Integer.valueOf(0x80FF6B3D).equals(ShoalColor.parseHex("#80ff6b3d")), "#aarrggbb");
        check(ShoalColor.parseHex("") == null && ShoalColor.parseHex("zzzzzz") == null && ShoalColor.parseHex(null) == null,
                "bad seeds");

        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }

    private static boolean close(int a, int b) {
        for (int s = 0; s < 24; s += 8) {
            if (Math.abs(((a >> s) & 0xFF) - ((b >> s) & 0xFF)) > 1) return false;
        }
        return true;
    }
}
