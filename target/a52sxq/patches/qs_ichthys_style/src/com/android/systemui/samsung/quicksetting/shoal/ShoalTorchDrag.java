package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The flashlight popup's state and its slider gesture (ShoalFlashlightPopup.Level), without Android types so that
 * src/test can drag it on the host: what the slider shows, and which torch calls a tap, a drag, a cancelled drag and
 * the switch make. The calls are Samsung's own slider's (FlashlightDetailAdapter$3): setFlashlightLevel(level, false)
 * for every step passed while the finger moves, setFlashlightLevel(level, true) when it lifts (that one saves the
 * level); step 0 is "off" (IchthysOS FlashlightSlider.kt:37-79), which Samsung's slider does not have.
 */
final class ShoalTorchDrag {
    /** What the gesture needs from the popup. */
    interface Host {
        /** Samsung's "the torch can be used now" (shows Samsung's message when not). */
        boolean usable();

        /** Torch on at {@code level} (1..levels); {@code persist} also saves the level. */
        void set(int level, boolean persist);

        /** Torch off; the saved level stays. */
        void off();

        /** A step was passed (haptic tick). */
        void tick();

        /** The drag has started: the parents must leave the gesture alone. */
        void keep();

        /** on / level changed by the user: redraw, and hold tile states that may still be the old one. */
        void changed();
    }

    private final Host host;
    final int levels;
    /** The level a turn-on uses (1..levels): Samsung's saved one, then whatever the slider last chose. */
    int level;
    boolean on;
    boolean dragging;
    /** The gesture sets nothing (any more): label row, vertical drag, unusable torch, and after it has ended. */
    private boolean gaveUp = true;
    private float downX, downY;

    ShoalTorchDrag(int levels, int level, Host host) {
        this.levels = levels;
        this.level = level;
        this.host = host;
    }

    /** The step the slider shows (0 = off). */
    int step() {
        return ShoalTorchLevels.shownStep(on, level, levels);
    }

    /**
     * The slider or the switch chose {@code step}: 0 = off, else on at that level. {@code persist}: the end of the
     * gesture (Samsung saves the level then). Nothing is called for the step already shown, except to save it.
     */
    void choose(int step, boolean persist) {
        step = step < 0 ? 0 : Math.min(step, levels);
        boolean changed = step != step();
        if (!changed && !(persist && step > 0)) return;
        if (step > 0) {
            level = step;
            on = true;
            host.set(step, persist);
        } else {
            on = false;
            host.off();
        }
        host.changed();
    }

    /** The switch. */
    void toggle() {
        boolean want = !on;
        if (want && !host.usable()) return;
        choose(want ? level : 0, false);
    }

    /** Finger down at (x, y); {@code trackTop}: where the track starts under the label row, which sets nothing. */
    void down(float x, float y, float trackTop) {
        dragging = false;
        gaveUp = y < trackTop;
        downX = x;
        downY = y;
    }

    /** Finger moved to (x, y) on a track {@code width} wide with stops {@code edge} in (ShoalTrack). */
    void move(float x, float y, float slop, float width, float edge, boolean rtl) {
        if (gaveUp) return;
        if (!dragging) {
            float dx = Math.abs(x - downX), dy = Math.abs(y - downY);
            if (dx > slop && dx > dy) {
                if (!host.usable()) {
                    gaveUp = true;
                    return;
                }
                dragging = true;
                host.keep();
            } else if (dy > slop) {
                gaveUp = true;          // a vertical drag is not the slider's
            }
        }
        if (dragging) {
            int s = ShoalTorchLevels.stepAt(x, width, edge, rtl, levels);
            if (s != step()) {
                host.tick();
                choose(s, false);       // live, as Samsung's slider while tracking
            }
        }
    }

    /** Finger up at x: the end of a drag saves the level; a tap jumps there and saves. */
    void up(float x, float width, float edge, boolean rtl) {
        boolean wasDrag = dragging, tap = !dragging && !gaveUp;
        dragging = false;
        gaveUp = true;                  // a move without a new down belongs to no gesture
        if (wasDrag) {
            choose(step(), true);       // Samsung's onStopTrackingTouch
        } else if (tap && host.usable()) {
            int s = ShoalTorchLevels.stepAt(x, width, edge, rtl, levels);
            if (s != step()) host.tick();
            choose(s, true);
        }
    }

    /** The gesture was taken away (the popup went, a parent took it): a drag ends where it is. */
    void cancel() {
        boolean wasDrag = dragging;
        dragging = false;
        gaveUp = true;
        if (wasDrag) choose(step(), true);
    }
}
