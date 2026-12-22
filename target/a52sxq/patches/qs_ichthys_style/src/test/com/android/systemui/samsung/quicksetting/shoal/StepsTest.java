package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Host test (run.sh) of the slider dialogs' maths (ShoalSteps): IchthysPillSlider's step grid, touch mapping and haptic
 * thinning, the Night Light mode rules and the Extra dim intensity mapping.
 */
public final class StepsTest {
    private static int failures;

    private static void eq(Object got, Object want, String what) {
        if (!java.util.Objects.equals(got, want)) {
            failures++;
            System.out.println("FAIL " + what + ": got " + got + ", want " + want);
        }
    }

    public static void main(String[] args) {
        // quantize: the step grid from min, clamped
        eq(ShoalSteps.quantize(7, 0, 10, 1), 7, "quantize step 1");
        eq(ShoalSteps.quantize(74, 0, 100, 5), 75, "quantize to 5s (rounds)");
        eq(ShoalSteps.quantize(2625, 2596, 4082, 50), 2596 + 50, "quantize from min");
        eq(ShoalSteps.quantize(-5, 0, 10, 1), 0, "quantize clamps low");
        eq(ShoalSteps.quantize(99, 0, 10, 1), 10, "quantize clamps high");
        // valueAt: 16 dp pad at each end, RTL mirrored
        eq(ShoalSteps.valueAt(16f, 232f, 16f, false, 0, 100), 0, "x at the start stop = min");
        eq(ShoalSteps.valueAt(216f, 232f, 16f, false, 0, 100), 100, "x at the end stop = max");
        eq(ShoalSteps.valueAt(116f, 232f, 16f, false, 0, 100), 50, "middle");
        eq(ShoalSteps.valueAt(116f + 50f, 232f, 16f, true, 0, 100), 25, "RTL mirrored");
        eq(ShoalSteps.valueAt(0f, 232f, 16f, false, 0, 10), 0, "inside the pad = min");
        // haptic ticks: every step on short ranges, at most 40 over a long one, always at the ends
        eq(ShoalSteps.tick(4, 5, 0, 10, 1), true, "10 steps: every step ticks");
        eq(ShoalSteps.tick(5, 5, 0, 10, 1), false, "no change, no tick");
        int ticks = 0;
        for (int v = 1; v <= 100; v++) if (ShoalSteps.tick(v - 1, v, 0, 100, 1)) ticks++;
        eq(ticks <= 51 && ticks >= 40, true, "0..100: thinned to every 2nd step (" + ticks + ")");
        eq(ShoalSteps.tick(98, 99, 0, 99, 1), true, "reaching max ticks");
        // the header clock's locale pattern without AM/PM
        eq(ShoalClockFormat.stripAmPm("h:mm a"), "h:mm", "en-US 12 h");
        eq(ShoalClockFormat.stripAmPm("a h:mm"), "h:mm", "ko / zh 12 h (marker first)");
        eq(ShoalClockFormat.stripAmPm("h:mm a"), "h:mm", "narrow no-break space");
        eq(ShoalClockFormat.stripAmPm("H:mm"), "H:mm", "hu 24 h: no leading zero");
        eq(ShoalClockFormat.stripAmPm("HH.mm"), "HH.mm", "fi: a '.' separator");
        eq(ShoalClockFormat.stripAmPm("h 'a' mm a"), "h 'a' mm", "quoted a kept");
        // tile toggle haptics
        eq(ShoalSteps.toggleHaptic(false, 2, 200), ShoalSteps.HAPTIC_SWITCH_ON, "off -> on");
        eq(ShoalSteps.toggleHaptic(true, 1, 200), ShoalSteps.HAPTIC_SWITCH_OFF, "on -> off");
        eq(ShoalSteps.toggleHaptic(true, 2, 200), ShoalSteps.HAPTIC_NONE, "no change");
        eq(ShoalSteps.toggleHaptic(false, 0, 200), ShoalSteps.HAPTIC_NONE, "became unavailable");
        eq(ShoalSteps.toggleHaptic(false, 2, 2000), ShoalSteps.HAPTIC_NONE, "too late to be the tap's");
        // Night Light
        eq(ShoalSteps.nightMode(false, false), ShoalSteps.MODE_OFF, "off");
        eq(ShoalSteps.nightMode(true, false), ShoalSteps.MODE_ON, "on");
        eq(ShoalSteps.nightMode(false, true), ShoalSteps.MODE_OFF, "saved schedule with master off");
        eq(ShoalSteps.nightMode(true, true), ShoalSteps.MODE_SCHEDULED, "scheduled wins");
        eq(ShoalSteps.nextNightMode(ShoalSteps.MODE_OFF), ShoalSteps.MODE_ON, "cycle off -> on");
        eq(ShoalSteps.nextNightMode(ShoalSteps.MODE_ON), ShoalSteps.MODE_SCHEDULED, "cycle on -> scheduled");
        eq(ShoalSteps.nextNightMode(ShoalSteps.MODE_SCHEDULED), ShoalSteps.MODE_OFF, "cycle scheduled -> off");
        // The Eye comfort pill never reads like the row's auto-brightness pill
        for (int m : new int[]{ShoalSteps.MODE_OFF, ShoalSteps.MODE_ON, ShoalSteps.MODE_SCHEDULED}) {
            String t = ShoalSteps.nightPillText(m);
            eq(t != null && (t.toLowerCase().contains("auto") || t.toLowerCase().contains("adaptive")), false,
                    "Eye comfort pill text in mode " + m + " is not an auto-brightness word");
        }
        eq(ShoalSteps.nightPillText(ShoalSteps.MODE_SCHEDULED), "Scheduled", "scheduled names the schedule");
        eq(ShoalSteps.nightPillText(ShoalSteps.MODE_ON), null, "on: glyph only");
        // Extra dim: intensity = 100 - level, and back
        eq(ShoalSteps.dimPercent(0), 100, "level 0 = 100 %");
        eq(ShoalSteps.dimPercent(30), 70, "level 30 = 70 %");
        eq(ShoalSteps.dimLevel(70), 30, "70 % = level 30");
        eq(ShoalSteps.dimLevel(140), 0, "clamped");
        for (int p = 0; p <= 100; p++) eq(ShoalSteps.dimPercent(ShoalSteps.dimLevel(p)), p, "round trip " + p);
        System.out.println(failures == 0 ? "StepsTest: ok" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
