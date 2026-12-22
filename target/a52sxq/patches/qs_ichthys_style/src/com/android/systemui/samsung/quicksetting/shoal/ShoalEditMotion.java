package com.android.systemui.samsung.quicksetting.shoal;

/**
 * When the tile editor comes and goes, with no Android types (src/test EditTest): the 500 ms cross-fade of
 * QuickSettingsScene.kt:202-209 / QF/ui/ToEditMode.kt (the panel fades over the first half, the editor over the
 * second) and the end of edit mode as soon as Quick Settings is no longer fully expanded (QSFragmentCompose.kt:381-387).
 */
final class ShoalEditMotion {
    private ShoalEditMotion() {}

    static final long FADE_MS = 500L;
    /** The expansion settles at 1; a hair below (a settle in progress) still counts as fully expanded. */
    static final float FULLY_EXPANDED = 0.99f;

    /** {@code t}: 0 = the panel, 1 = the editor. */
    static float panelAlpha(float t) {
        return Math.max(0f, Math.min(1f, 1f - t * 2f));
    }

    static float editorAlpha(float t) {
        return Math.max(0f, Math.min(1f, t * 2f - 1f));
    }

    static boolean leavesEditing(float expansion) {
        return !(expansion >= FULLY_EXPANDED);
    }
}
