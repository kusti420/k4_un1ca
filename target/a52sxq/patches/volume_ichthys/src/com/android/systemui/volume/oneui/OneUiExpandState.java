package com.android.systemui.volume.oneui;

import java.util.ArrayList;

/**
 * Port of IchthysOS sliders/domain/OneUiExpandState.kt: the One UI volume panel expand/collapse state.
 *
 * A top-level singleton that bridges the per-slider tap handler and the dialog-wide stream filter. When
 * [expanded] is true the interactor shows ALL audio streams instead of only the active one, and the sliders
 * binder renders them as side-by-side One UI capsules.
 *
 * The Kotlin MutableStateFlow becomes a value plus listeners that are told about every change (a StateFlow
 * emits when expansion or its availability changes). Main thread only.
 */
public final class OneUiExpandState {
    public interface Listener {
        void onExpandedChanged(boolean expanded);
    }

    private static boolean sExpanded;
    private static boolean sKeyguardLocked;
    private static final ArrayList<Listener> sListeners = new ArrayList<>();

    private OneUiExpandState() {}

    public static boolean expanded() {
        return sExpanded;
    }

    /** Toggle between collapsed (single capsule) and expanded (all streams). */
    public static void toggle() {
        if (canExpand()) set(!sExpanded);
    }

    static boolean canExpand() {
        return !sKeyguardLocked;
    }

    static void setKeyguardLocked(boolean locked) {
        if (sKeyguardLocked == locked) return;
        sKeyguardLocked = locked;
        // A keyguard transition also changes the affordance on a collapsed slider.
        if (locked) sExpanded = false;
        notifyListeners();
    }

    /** Force-collapse (called when the dialog is re-bound / shown fresh). */
    public static void collapse() {
        set(false);
    }

    private static void set(boolean value) {
        if (sExpanded == value) return;
        sExpanded = value;
        notifyListeners();
    }

    private static void notifyListeners() {
        for (Listener l : new ArrayList<>(sListeners)) l.onExpandedChanged(sExpanded);
    }

    /**
     * Subscribes; like collecting a StateFlow, the listener is called with the current value at once.
     * Returns the unsubscribe action.
     */
    public static Runnable observe(Listener l) {
        sListeners.add(l);
        l.onExpandedChanged(sExpanded);
        return () -> sListeners.remove(l);
    }

    /** Subscribes without the initial call (a flow collected with drop(1), or onEach of later values only). */
    public static Runnable observeChanges(Listener l) {
        sListeners.add(l);
        return () -> sListeners.remove(l);
    }

    /** Host tests only. */
    static void resetForTest() {
        sExpanded = false;
        sKeyguardLocked = false;
        sListeners.clear();
    }
}
