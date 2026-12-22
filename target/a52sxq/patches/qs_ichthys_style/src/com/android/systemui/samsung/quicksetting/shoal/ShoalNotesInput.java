package com.android.systemui.samsung.quicksetting.shoal;

import android.util.Log;

/**
 * Keyboard focus for the notes composer (IchthysNotesViewModel.setTextInputActive): the shade window takes key focus
 * only while the composer has it, through the switch One UI's own inline notification replies use,
 * NotificationShadeWindowControllerImpl.onRemoteInputActive (NotificationShadeWindowState.remoteInputActive, which
 * apply() turns into a focusable window). The controller comes from SystemUI's component
 * (notificationShadeWindowControllerImplProvider); names checked in customize.sh. Main thread.
 */
final class ShoalNotesInput {
    private static boolean active;

    private ShoalNotesInput() {}

    static void setActive(boolean on) {
        if (on == active) return;
        active = on;
        try {
            Object impl = ShoalDialogs.provided("notificationShadeWindowControllerImplProvider");
            if (impl == null) return;
            Class.forName("com.android.systemui.shade.NotificationShadeWindowControllerImpl")
                    .getMethod("onRemoteInputActive", boolean.class).invoke(impl, on);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: window key focus", t);
        }
    }

    static boolean active() {
        return active;
    }
}
