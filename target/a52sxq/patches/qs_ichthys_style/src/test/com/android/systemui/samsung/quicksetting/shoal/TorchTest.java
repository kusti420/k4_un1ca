package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Host test of ShoalTorchLevels and ShoalTorchDrag (run.sh): Samsung's level index, the stepped slider, the popup
 * card's placement, and the slider gesture: which torch calls a tap, a drag, a cancelled drag and the switch make.
 */
public final class TorchTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static void eq(int got, int want, String what) {
        check(got == want, what + ": " + got + " (want " + want + ")");
    }

    /** The popup's side of the gesture: records the torch calls in order ("set 3", "save 3", "off"). */
    private static final class Rec implements ShoalTorchDrag.Host {
        final StringBuilder calls = new StringBuilder();
        boolean usable = true;
        int ticks, keeps, changes, asked;

        @Override
        public boolean usable() {
            asked++;
            return usable;
        }

        @Override
        public void set(int level, boolean persist) {
            calls.append(calls.length() > 0 ? " " : "").append(persist ? "save " : "set ").append(level);
        }

        @Override
        public void off() {
            calls.append(calls.length() > 0 ? " " : "").append("off");
        }

        @Override
        public void tick() {
            ticks++;
        }

        @Override
        public void keep() {
            keeps++;
        }

        @Override
        public void changed() {
            changes++;
        }
    }

    private static void calls(Rec r, String want, String what) {
        check(r.calls.toString().equals(want), what + ": torch calls \"" + r.calls + "\" (want \"" + want + "\")");
    }

    /** The slider as the popup lays it out: W px wide, 56 dp pill (stops 28 px in at density 1), track from y 38. */
    private static final float W = 300f, EDGE = 28f, TRACK_TOP = 38f, Y = 60f, SLOP = 8f;

    private static float xOf(int step, boolean rtl) {
        return ShoalTrack.xOf(ShoalTorchLevels.frac(step, 5), W, EDGE, rtl);
    }

    private static ShoalTorchDrag slider(Rec r, boolean on, int level) {
        ShoalTorchDrag d = new ShoalTorchDrag(5, level, r);
        d.on = on;
        return d;
    }

    /** A drag from step {@code from}'s x through each of {@code via}'s, in small moves, without lifting. */
    private static void drag(ShoalTorchDrag d, boolean rtl, int from, int... via) {
        float x = xOf(from, rtl);
        d.down(x, Y, TRACK_TOP);
        for (int to : via) {
            float end = xOf(to, rtl);
            int n = Math.max(1, (int) (Math.abs(end - x) / 3f));
            for (int i = 1; i <= n; i++) d.move(x + (end - x) * i / n, Y + (i % 2), SLOP, W, EDGE, rtl);
            x = end;
        }
    }

    private static void gestures() {
        // torch on at level 2, dragged up to 5: every step passed is set live, the last one saved on release
        Rec r = new Rec();
        ShoalTorchDrag d = slider(r, true, 2);
        drag(d, false, 2, 5);
        check(d.dragging, "dragging after the slop");
        calls(r, "set 3 set 4 set 5", "drag up, before release");
        d.up(xOf(5, false), W, EDGE, false);
        calls(r, "set 3 set 4 set 5 save 5", "drag up");
        check(!d.dragging && d.on && d.level == 5 && d.step() == 5, "ends on at 5");
        check(r.ticks == 3 && r.keeps == 1 && r.asked == 1, "three ticks, parents told once, usable asked once: "
                + r.ticks + "/" + r.keeps + "/" + r.asked);
        check(r.changes == 4, "the popup hears every change (" + r.changes + ")");

        // dragged down to off: the torch goes off, nothing is saved, the level for the next turn-on stays the last one
        r = new Rec();
        d = slider(r, true, 3);
        drag(d, false, 3, 0);
        d.up(xOf(0, false), W, EDGE, false);
        calls(r, "set 2 set 1 off", "drag to off");
        check(!d.on && d.step() == 0 && d.level == 1, "off, next turn-on at the last level passed");

        // down to off and back up in one gesture
        r = new Rec();
        d = slider(r, true, 2);
        drag(d, false, 2, 0, 3);
        d.up(xOf(3, false), W, EDGE, false);
        calls(r, "set 1 off set 1 set 2 set 3 save 3", "off and back");

        // from off (the slider shows 0 whatever the saved level is): the first step turns the torch on
        r = new Rec();
        d = slider(r, false, 4);
        drag(d, false, 0, 2);
        d.up(xOf(2, false), W, EDGE, false);
        calls(r, "set 1 set 2 save 2", "drag from off");
        check(d.on && d.level == 2, "on at 2, the old saved level is replaced");

        // a drag that stays on its step still saves on release (Samsung's onStopTrackingTouch always does)
        r = new Rec();
        d = slider(r, true, 3);
        d.down(xOf(3, false), Y, TRACK_TOP);
        d.move(xOf(3, false) + SLOP + 2f, Y, SLOP, W, EDGE, false);
        d.up(xOf(3, false) + SLOP + 2f, W, EDGE, false);
        calls(r, "save 3", "drag within a step");
        check(r.ticks == 0, "no tick without a step change");

        // past the ends: clamped, no call beyond the last step
        r = new Rec();
        d = slider(r, true, 4);
        drag(d, false, 4, 5);
        d.move(W + 400f, Y, SLOP, W, EDGE, false);
        d.move(W + 900f, Y - 300f, SLOP, W, EDGE, false);   // once dragging, the finger may leave the track
        d.up(W + 900f, W, EDGE, false);
        calls(r, "set 5 save 5", "past the end");

        // right to left: the same steps mirrored
        r = new Rec();
        d = slider(r, true, 1);
        drag(d, true, 1, 4);
        d.up(xOf(4, true), W, EDGE, true);
        calls(r, "set 2 set 3 set 4 save 4", "rtl drag");
        check(xOf(4, true) < xOf(1, true), "rtl: higher steps are to the left");

        // a tap jumps there and saves; a tap on 0 turns the torch off; a tap on the step shown saves it again
        r = new Rec();
        d = slider(r, true, 1);
        d.down(xOf(4, false), Y, TRACK_TOP);
        d.up(xOf(4, false), W, EDGE, false);
        calls(r, "save 4", "tap");
        check(r.ticks == 1 && r.keeps == 0, "tap ticks once and takes nothing from the parents");
        d.down(xOf(0, false), Y, TRACK_TOP);
        d.up(xOf(0, false), W, EDGE, false);
        calls(r, "save 4 off", "tap on 0");
        d.down(xOf(0, false), Y, TRACK_TOP);
        d.up(xOf(0, false), W, EDGE, false);
        calls(r, "save 4 off", "tap on 0 while off does nothing");
        r = new Rec();
        d = slider(r, true, 3);
        d.down(xOf(3, false), Y, TRACK_TOP);
        d.up(xOf(3, false), W, EDGE, false);
        calls(r, "save 3", "tap on the step shown");
        // a tap between two steps takes the nearer one
        r = new Rec();
        d = slider(r, true, 1);
        float between = (xOf(2, false) + xOf(3, false)) / 2f;
        d.down(between - 2f, Y, TRACK_TOP);
        d.up(between - 2f, W, EDGE, false);
        calls(r, "save 2", "tap just below the middle");
        d.down(between + 2f, Y, TRACK_TOP);
        d.up(between + 2f, W, EDGE, false);
        calls(r, "save 2 save 3", "tap just above the middle");

        // the label row above the track sets nothing, tapped or dragged
        r = new Rec();
        d = slider(r, true, 2);
        d.down(xOf(5, false), TRACK_TOP - 1f, TRACK_TOP);
        d.up(xOf(5, false), W, EDGE, false);
        d.down(xOf(1, false), TRACK_TOP - 1f, TRACK_TOP);
        d.move(xOf(5, false), TRACK_TOP - 1f, SLOP, W, EDGE, false);
        d.up(xOf(5, false), W, EDGE, false);
        calls(r, "", "label row");
        check(r.asked == 0, "the label row does not even ask");

        // a vertical drag is not the slider's: nothing is set, also when it turns sideways afterwards
        r = new Rec();
        d = slider(r, true, 2);
        d.down(xOf(2, false), Y, TRACK_TOP);
        d.move(xOf(2, false) + 2f, Y + SLOP + 5f, SLOP, W, EDGE, false);
        d.move(xOf(5, false), Y + SLOP + 5f, SLOP, W, EDGE, false);
        d.up(xOf(5, false), W, EDGE, false);
        calls(r, "", "vertical drag");
        check(!d.dragging && r.keeps == 0, "no drag started");
        // under the slop nothing moves; it ends as a tap where the finger lifts
        r = new Rec();
        d = slider(r, true, 2);
        d.down(xOf(2, false), Y, TRACK_TOP);
        d.move(xOf(2, false) + SLOP - 1f, Y, SLOP, W, EDGE, false);
        calls(r, "", "under the slop");
        d.up(xOf(2, false) + SLOP - 1f, W, EDGE, false);
        calls(r, "save 2", "a small move is a tap");

        // the torch cannot be used (camera open, too hot: Samsung's message): no drag, no tap, nothing is called
        r = new Rec();
        r.usable = false;
        d = slider(r, false, 3);
        drag(d, false, 0, 4);
        d.up(xOf(4, false), W, EDGE, false);
        d.down(xOf(4, false), Y, TRACK_TOP);
        d.up(xOf(4, false), W, EDGE, false);
        calls(r, "", "unusable torch");
        check(!d.dragging && !d.on && r.asked == 2, "asked once per gesture (" + r.asked + ")");

        // the gesture is taken away mid-drag (the popup is dismissed, the shade closes): it ends where it is, saved
        r = new Rec();
        d = slider(r, true, 1);
        drag(d, false, 1, 3);
        d.cancel();
        calls(r, "set 2 set 3 save 3", "cancelled drag");
        check(!d.dragging, "drag over after cancel");
        d.cancel();
        calls(r, "set 2 set 3 save 3", "a second cancel does nothing");
        // a move that arrives after the gesture ended must not start a drag nobody will end (the popup would wait
        // for it for ever before following the tile again)
        d.move(xOf(5, false), Y, SLOP, W, EDGE, false);
        calls(r, "set 2 set 3 save 3", "a move after cancel does nothing");
        check(!d.dragging, "no drag without a down");
        d.up(xOf(5, false), W, EDGE, false);
        calls(r, "set 2 set 3 save 3", "an up without a down does nothing");
        r = new Rec();
        d = slider(r, true, 1);
        d.move(xOf(5, false), Y, SLOP, W, EDGE, false);
        d.up(xOf(5, false), W, EDGE, false);
        calls(r, "", "a fresh slider ignores moves and ups before any down");
        d = slider(r, true, 1);
        drag(d, false, 1, 2);
        d.up(xOf(2, false), W, EDGE, false);
        d.move(xOf(5, false), Y, SLOP, W, EDGE, false);
        calls(r, "set 2 save 2", "a move after up does nothing");
        // cancelled at off: nothing to save
        r = new Rec();
        d = slider(r, true, 2);
        drag(d, false, 2, 0);
        d.cancel();
        calls(r, "set 1 off", "cancelled at off");
        // cancelled before it became a drag: nothing at all
        r = new Rec();
        d = slider(r, true, 2);
        d.down(xOf(4, false), Y, TRACK_TOP);
        d.cancel();
        calls(r, "", "cancelled press");

        // the switch: on at the level kept, off, and not on while the torch cannot be used
        r = new Rec();
        d = slider(r, false, 4);
        d.toggle();
        calls(r, "set 4", "switch on");
        check(d.on && d.step() == 4, "on at the kept level");
        d.toggle();
        calls(r, "set 4 off", "switch off");
        check(!d.on && d.level == 4, "the level is kept while off");
        r.usable = false;
        d.toggle();
        calls(r, "set 4 off", "switch on refused");
        r.usable = true;
        // off by the slider, on by the switch: back at the last level the slider had
        r = new Rec();
        d = slider(r, true, 5);
        drag(d, false, 5, 0);
        d.up(xOf(0, false), W, EDGE, false);
        d.toggle();
        calls(r, "set 4 set 3 set 2 set 1 off set 1", "slider off, switch on");

        // accessibility steps go through choose: clamped at both ends
        r = new Rec();
        d = slider(r, true, 5);
        d.choose(6, true);
        calls(r, "save 5", "past the top");
        d.choose(-3, true);
        calls(r, "save 5 off", "below 0 is off");
        d.choose(-1, true);
        calls(r, "save 5 off", "already off");

        // a short table (two levels) and none
        r = new Rec();
        d = new ShoalTorchDrag(2, 2, r);
        d.down(W, Y, TRACK_TOP);
        d.up(W, W, EDGE, false);
        calls(r, "save 2", "two levels: the end is 2");
        r = new Rec();
        d = new ShoalTorchDrag(0, 1, r);
        d.down(W, Y, TRACK_TOP);
        d.up(W, W, EDGE, false);
        calls(r, "", "no levels: nothing to set");

        // tile states right after a user action: one that agrees is shown at once, a stale one waits for the hold
        check(ShoalTorchLevels.takesState(true, true, true), "agreeing state during the hold");
        check(!ShoalTorchLevels.takesState(false, true, true), "stale off after turning on");
        check(!ShoalTorchLevels.takesState(true, false, true), "stale on after turning off");
        check(ShoalTorchLevels.takesState(false, true, false) && ShoalTorchLevels.takesState(true, false, false),
                "after the hold the tile is right");
    }

    public static void main(String[] args) {
        gestures();
        // Samsung keeps a 0-based index of FLASHLIGHT_VALUE; levels are 1-based (setFlashlightLevel)
        for (int i = 0; i < 5; i++) eq(ShoalTorchLevels.levelOfIndex(i, 5), i + 1, "index " + i);
        eq(ShoalTorchLevels.levelOfIndex(-1, 5), 3, "unknown index = Samsung's default level 3");
        eq(ShoalTorchLevels.levelOfIndex(5, 5), 3, "index past the table");
        eq(ShoalTorchLevels.levelOfIndex(7, 2), 2, "default clamped to a short table");
        eq(ShoalTorchLevels.levelOfIndex(0, 0), 1, "no table");

        // the slider: 0 = off, 1..5 on a 300 px track with 28 px stops (ShoalTrack)
        float w = 300f, edge = 28f;
        eq(ShoalTorchLevels.stepAt(0f, w, edge, false, 5), 0, "start = off");
        eq(ShoalTorchLevels.stepAt(edge, w, edge, false, 5), 0, "start stop = off");
        eq(ShoalTorchLevels.stepAt(w, w, edge, false, 5), 5, "end = max");
        eq(ShoalTorchLevels.stepAt(w - edge, w, edge, false, 5), 5, "end stop = max");
        eq(ShoalTorchLevels.stepAt(-50f, w, edge, false, 5), 0, "before the track");
        eq(ShoalTorchLevels.stepAt(900f, w, edge, false, 5), 5, "past the track");
        eq(ShoalTorchLevels.stepAt(0f, w, edge, true, 5), 5, "rtl start = max");
        eq(ShoalTorchLevels.stepAt(w, w, edge, true, 5), 0, "rtl end = off");
        eq(ShoalTorchLevels.stepAt(100f, w, edge, false, 0), 0, "no levels");
        for (int s = 0; s <= 5; s++) {
            // every step's own x reads back as that step, in both directions
            float f = ShoalTorchLevels.frac(s, 5);
            eq(ShoalTorchLevels.stepAt(ShoalTrack.xOf(f, w, edge, false), w, edge, false, 5), s, "round trip " + s);
            eq(ShoalTorchLevels.stepAt(ShoalTrack.xOf(f, w, edge, true), w, edge, true, 5), s, "rtl round trip " + s);
        }
        check(ShoalTorchLevels.frac(0, 5) == 0f && ShoalTorchLevels.frac(5, 5) == 1f, "frac ends");
        check(ShoalTorchLevels.frac(9, 5) == 1f && ShoalTorchLevels.frac(-1, 5) == 0f, "frac clamps");
        check(Math.abs(ShoalTorchLevels.frac(2, 5) - 0.4f) < 1e-6f, "frac 2/5");
        // the fill covers the whole pill at the top step and nothing when off
        float[] full = ShoalTrack.fill(ShoalTorchLevels.frac(5, 5), w, edge, false);
        float[] none = ShoalTrack.fill(ShoalTorchLevels.frac(0, 5), w, edge, false);
        check(full[0] == 0f && full[1] == w, "max fills the pill");
        check(none[0] == none[1], "off fills nothing");

        // off shows 0 whatever the saved level is (FlashlightSlider.kt:39-44)
        eq(ShoalTorchLevels.shownStep(false, 4, 5), 0, "off shows 0");
        eq(ShoalTorchLevels.shownStep(true, 4, 5), 4, "on shows the level");
        eq(ShoalTorchLevels.shownStep(true, 0, 5), 1, "on is at least 1");
        eq(ShoalTorchLevels.shownStep(true, 9, 5), 5, "on is at most max");

        // Samsung's warning: from level 4
        check(!ShoalTorchLevels.warns(0) && !ShoalTorchLevels.warns(3), "no warning up to 3");
        check(ShoalTorchLevels.warns(4) && ShoalTorchLevels.warns(5), "warning from 4");

        // the card: under its tile, else above it, else inside the range
        eq(ShoalTorchLevels.cardTop(100, 150, 200, 20, 800, 8), 158, "below the tile");
        eq(ShoalTorchLevels.cardTop(600, 650, 200, 20, 800, 8), 392, "above when it does not fit below");
        eq(ShoalTorchLevels.cardTop(300, 350, 400, 20, 600, 8), 200, "neither fits: up against the bottom");
        eq(ShoalTorchLevels.cardTop(300, 350, 900, 20, 600, 8), 20, "taller than the range: at its top");
        eq(ShoalTorchLevels.cardTop(-80, -30, 200, 20, 800, 8), 20, "tile scrolled out above: at the top");
        eq(ShoalTorchLevels.cardTop(100, 150, 200, 20, 358, 8), 158, "exactly fits below");

        System.out.println(failures == 0 ? "TorchTest: all passed" : "TorchTest: " + failures + " FAILED");
        if (failures != 0) System.exit(1);
    }
}
