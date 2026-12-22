package com.android.systemui.samsung.quicksetting.shoal;

/** Host test of ShoalMotion (run.sh): the IchthysOS transition ramps the Shoal panel follows. */
public final class MotionTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static boolean near(float a, float b) {
        return Math.abs(a - b) < 1e-4f;
    }

    public static void main(String[] args) {
        check(ShoalMotion.travel(Float.NaN) == 0 && ShoalMotion.travel(2) == 1, "invalid expansion");
        check(!ShoalMotion.visible(0, 1) && !ShoalMotion.visible(1, 0), "collapsed endpoints hidden");
        check(ShoalMotion.headerAlpha(1, 1) == 1 && ShoalMotion.contentAlpha(1, 1) == 1, "fully expanded");
        float last = -1;
        for (int i = 0; i <= 240; i++) {
            float e = i / 240f;
            float t = ShoalMotion.travel(e);
            check(t >= last && near(t, 1f - ShoalMotion.travel(1f - e)), "reversible travel " + i);
            last = t;
            float row = 120f, grid = 425f, d = grid - row;
            float movingGrid = grid + ShoalMotion.contentY(e, 1f, d, 90);
            check(near(movingGrid, ShoalMotion.lerp(row, grid, t)), "shared grid anchor " + i);
            for (float shade : new float[]{0f, .25f, .5f, .75f, 1f}) {
                float y = ShoalMotion.contentY(e, shade, d, 90);
                check(y <= 0 && y >= -d, "direct pull stays within anchor travel");
                check(ShoalMotion.headerY(e, shade, 50) >= -50, "header stays in travel");
                check(ShoalMotion.headerAlpha(e, shade) <= ShoalMotion.contentAlpha(e, shade) + 1e-5,
                        "header follows content");
            }
        }
        check(near(ShoalMotion.contentY(.5f, .5f, Float.NaN, 90), -45), "direct pull applies travel once");
        check(ShoalMotion.rowReveal(.06f, 180, 90, 20, 2000) == 0, "row ahead of shade");
        check(ShoalMotion.rowReveal(.15f, 180, 90, 20, 2000) == 1, "row fully revealed as edge passes");
        check(ShoalMotion.rowReveal(.5f, 180, 90, 20, 0) == .5f, "unmeasured shade follows gesture");
        check(ShoalMotion.rowReveal(1f, 2000, 90, 0, 1900) == 1, "short landscape window");
        if (failures > 0) {
            System.out.println("MotionTest: " + failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("MotionTest: ok");
    }
}
