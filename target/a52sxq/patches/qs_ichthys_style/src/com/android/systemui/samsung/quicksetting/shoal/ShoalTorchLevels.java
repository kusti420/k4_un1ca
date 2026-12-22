package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The maths of the flashlight popup (ShoalFlashlightPopup): the stepped slider and where the card goes.
 * IchthysOS FlashlightSlider.kt:37-79: the slider runs 0..max, 0 is "off" (also what it shows while the torch is off),
 * any other step turns the torch on at that level. On One UI the levels are Samsung's
 * (SecFlashlightControllerImpl.FLASHLIGHT_VALUE: five).
 * No Android types: src/test runs it on the host.
 */
final class ShoalTorchLevels {
    private ShoalTorchLevels() {}

    /** Samsung's level count when its table cannot be read (SecFlashlightControllerImpl.FLASHLIGHT_VALUE.length). */
    static final int DEFAULT_LEVELS = 5;
    /** SecFlashlightControllerImpl$4.onChanged: the index taken for an unknown setting value (level 3). */
    static final int DEFAULT_INDEX = 2;
    /** FlashlightDetailAdapter$3.onProgressChanged: the burn warning shows from progress 3 (level 4) up. */
    static final int WARN_FROM_LEVEL = 4;

    /** The level (1..levels) of Samsung's 0-based saved index; its default for anything out of range. */
    static int levelOfIndex(int index, int levels) {
        if (levels < 1) return 1;
        if (index < 0 || index >= levels) index = Math.min(DEFAULT_INDEX, levels - 1);
        return index + 1;
    }

    /** The step (0 = off .. levels) under the finger at {@code x}, on ShoalTrack's geometry. */
    static int stepAt(float x, float width, float edge, boolean rtl, int levels) {
        if (levels < 1) return 0;
        int s = Math.round(ShoalTrack.fracAt(x, width, edge, rtl) * levels);
        return s < 0 ? 0 : Math.min(s, levels);
    }

    /** The track fraction of {@code step}. */
    static float frac(int step, int levels) {
        if (levels < 1 || step <= 0) return 0f;
        return step >= levels ? 1f : step / (float) levels;
    }

    /** What the slider shows: 0 while the torch is off, whatever the saved level is. */
    static int shownStep(boolean on, int level, int levels) {
        if (!on) return 0;
        return level < 1 ? 1 : Math.min(level, Math.max(levels, 1));
    }

    /**
     * Whether a tile state that arrives now is shown. While {@code holding} (just after a user action) the tile may
     * still report the state from before the action, so only a state that agrees with what the action asked for is
     * taken; a disagreeing one is looked at again when the hold is over.
     */
    static boolean takesState(boolean active, boolean wanted, boolean holding) {
        return !holding || active == wanted;
    }

    static boolean warns(int step) {
        return step >= WARN_FROM_LEVEL;
    }

    /**
     * The card's top: {@code gap} under the tile it belongs to; above the tile when it does not fit below; otherwise as
     * close to "below" as [minTop, maxBottom] allows (a card taller than that range starts at minTop).
     */
    static int cardTop(int anchorTop, int anchorBottom, int cardHeight, int minTop, int maxBottom, int gap) {
        int below = anchorBottom + gap;
        if (below >= minTop && below + cardHeight <= maxBottom) return below;
        int above = anchorTop - gap - cardHeight;
        if (above >= minTop && above + cardHeight <= maxBottom) return above;
        int top = Math.min(below, maxBottom - cardHeight);
        return Math.max(top, minTop);
    }
}
