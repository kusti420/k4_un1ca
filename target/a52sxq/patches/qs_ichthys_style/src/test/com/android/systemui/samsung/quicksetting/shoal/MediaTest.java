package com.android.systemui.samsung.quicksetting.shoal;

/** Host test (run.sh) of the media dock / full player maths (ShoalMediaMath). */
public final class MediaTest {
    private static int failures;

    private static void eq(Object got, Object want, String what) {
        if (!java.util.Objects.equals(got, want)) {
            failures++;
            System.out.println("FAIL " + what + ": got " + got + ", want " + want);
        }
    }

    public static void main(String[] args) {
        // position: extrapolated while playing, held while paused, clamped
        eq(ShoalMediaMath.position(10_000, 1_000, 1f, true, 3_000, 60_000), 12_000L, "playing moves on");
        eq(ShoalMediaMath.position(10_000, 1_000, 2f, true, 3_000, 60_000), 14_000L, "at 2x");
        eq(ShoalMediaMath.position(10_000, 1_000, 1f, false, 3_000, 60_000), 10_000L, "paused holds");
        eq(ShoalMediaMath.position(59_000, 1_000, 1f, true, 9_000, 60_000), 60_000L, "clamped to the duration");
        eq(ShoalMediaMath.position(-5, 0, 1f, false, 0, 60_000), 0L, "never negative");
        eq(ShoalMediaMath.fraction(30_000, 60_000), 0.5f, "half");
        eq(Float.isNaN(ShoalMediaMath.fraction(1, 0)), true, "no duration: no line");
        // the line glides 500 ms, linearly
        eq(ShoalMediaMath.glide(0.2f, 0.4f, 0), 0.2f, "glide start");
        eq(Math.abs(ShoalMediaMath.glide(0.2f, 0.4f, 250) - 0.3f) < 1e-6f, true, "glide half way");
        eq(ShoalMediaMath.glide(0.2f, 0.4f, 900), 0.4f, "glide done");
        // swipe to dismiss: 40 % or a 600 dp/s fling the same way; a locked session follows at 0.2
        float d = 2.625f, w = 1000f;
        eq(ShoalMediaMath.dismisses(401f, 0f, w, d), true, "40 % of the width");
        eq(ShoalMediaMath.dismisses(399f, 0f, w, d), false, "not quite");
        eq(ShoalMediaMath.dismisses(50f, 600f * d + 1f, w, d), true, "fling right");
        eq(ShoalMediaMath.dismisses(50f, -(600f * d + 1f), w, d), false, "fling back against the offset");
        eq(ShoalMediaMath.follow(100f, true), 100f, "dismissable follows the finger");
        eq(ShoalMediaMath.follow(100f, false), 20f, "playing resists");
        eq(ShoalMediaMath.dragAlpha(500f, w), 0.5f, "fades as it goes");
        eq(ShoalMediaMath.dragAlpha(-1500f, w), 0f, "gone");
        // the secondary slots
        eq(ShoalMediaMath.slot(true, 2, 0, false), ShoalMediaMath.SLOT_SKIP, "skip wins");
        eq(ShoalMediaMath.slot(false, 2, 0, false), ShoalMediaMath.SLOT_CUSTOM, "no skip: the app's custom action");
        eq(ShoalMediaMath.slot(false, 2, 0, true), ShoalMediaMath.SLOT_RESERVED, "the app reserves the slot");
        eq(ShoalMediaMath.slot(false, 0, 0, false), ShoalMediaMath.SLOT_NONE, "nothing to put there");
        eq(ShoalMediaMath.slot(false, 1, 1, false), ShoalMediaMath.SLOT_NONE, "the custom action is used already");
        // clock texts
        eq(ShoalMediaMath.clock(65_000), "1:05", "m:ss");
        eq(ShoalMediaMath.clock(3_725_000), "1:02:05", "h:mm:ss");
        eq(ShoalMediaMath.clock(-1), "0:00", "negative");
        // the digits of the locale, as the stock player's (DateUtils.formatElapsedTime)
        java.util.Locale before = java.util.Locale.getDefault();
        java.util.Locale.setDefault(java.util.Locale.forLanguageTag("ar-EG"));
        eq(ShoalMediaMath.clock(65_000), "\u0661:\u0660\u0665", "m:ss in Arabic digits");
        java.util.Locale.setDefault(before);
        System.out.println(failures == 0 ? "MediaTest: ok" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
