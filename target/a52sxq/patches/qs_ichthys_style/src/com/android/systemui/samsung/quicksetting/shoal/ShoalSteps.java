package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The maths of the IchthysOS slider dialogs (IchthysSliderDialog.kt IchthysPillSlider, IchthysNightLightController.kt,
 * IchthysExtraDimController.kt) with no Android types, so src/test runs it on the host.
 */
final class ShoalSteps {
    private ShoalSteps() {}

    /** IchthysSliderDialog.kt:496 MAX_TICKS: at most this many haptic ticks over the whole range. */
    static final int MAX_TICKS = 40;

    /** quantize (:309-312): to the step grid from min, clamped. */
    static int quantize(int v, int min, int max, int step) {
        int q = Math.max(step, 1);
        int steps = Math.round((v - min) / (float) q);
        int out = min + steps * q;
        return Math.max(min, Math.min(out, max));
    }

    /** valueAt (:372-378): the value under x on a track {@code width} wide with {@code pad} at each end. */
    static int valueAt(float x, float width, float pad, boolean rtl, int min, int max) {
        int range = Math.max(max - min, 1);
        return min + Math.round(ShoalTrack.fracAt(x, width, pad, rtl) * range);
    }

    /** update (:314-323): whether moving from {@code old} to {@code now} plays SEGMENT_FREQUENT_TICK. */
    static boolean tick(int old, int now, int min, int max, int step) {
        if (now == old) return false;
        int q = Math.max(step, 1);
        int total = Math.max((Math.max(max - min, 1)) / q, 1);
        int every = Math.max(total / MAX_TICKS, 1);
        return (now - min) / q / every != (old - min) / q / every || now == min || now == max;
    }

    // --- tile toggle haptics (TileHapticsViewModel.kt:57-73, :88-99) -----------------------------------------------

    static final int HAPTIC_NONE = 0, HAPTIC_SWITCH_ON = 1, HAPTIC_SWITCH_OFF = 2;
    /** How long after a tap a state change still counts as its result (the tile answers asynchronously). */
    static final long TOGGLE_WINDOW_MS = 1500L;

    /**
     * SWITCH_ON / SWITCH_OFF only when the tap moved the tile from inactive to active or back (Tile.STATE_* 0
     * unavailable, 1 inactive, 2 active); nothing for an unavailable result, no change, or a late state.
     */
    static int toggleHaptic(boolean wasActive, int newState, long sinceTapMs) {
        if (sinceTapMs < 0 || sinceTapMs > TOGGLE_WINDOW_MS || newState == 0) return HAPTIC_NONE;
        boolean active = newState == 2;
        if (active == wasActive) return HAPTIC_NONE;
        return active ? HAPTIC_SWITCH_ON : HAPTIC_SWITCH_OFF;
    }

    // --- Night Light (IchthysNightLightController.kt) on One UI's Eye comfort shield ----------------------------------

    static final int MODE_OFF = 0, MODE_ON = 1, MODE_SCHEDULED = 2;

    /** A saved timing preference does not turn the master switch on. */
    static int nightMode(boolean on, boolean scheduled) {
        return !on ? MODE_OFF : scheduled ? MODE_SCHEDULED : MODE_ON;
    }

    /**
     * The Eye comfort pill's text in the Brightness row: names the schedule, never "auto". The row's own auto pill is
     * auto brightness; "auto" beside Samsung's sun-shaped Eye comfort glyph read as that control, so a tap meant for
     * auto brightness toggled Eye comfort (owner report, 9.3.236). English key for ShoalBrightnessLabels.text.
     */
    static String nightPillText(int mode) {
        return mode == MODE_SCHEDULED ? "Scheduled" : null;
    }

    /** Dark theme tap cycle (:157-165): Off -> On -> Scheduled -> Off. */
    static int nextNightMode(int mode) {
        return mode == MODE_OFF ? MODE_ON : mode == MODE_ON ? MODE_SCHEDULED : MODE_OFF;
    }

    // --- Extra dim (IchthysExtraDimController.kt:51-57, :109-117) ----------------------------------------------------

    /** The intensity the dialog shows: 100 - Settings.Secure reduce_bright_colors_level. */
    static int dimPercent(int level) {
        return 100 - Math.max(0, Math.min(level, 100));
    }

    /** The level written for an intensity percent. */
    static int dimLevel(int percent) {
        return 100 - Math.max(0, Math.min(percent, 100));
    }
}
