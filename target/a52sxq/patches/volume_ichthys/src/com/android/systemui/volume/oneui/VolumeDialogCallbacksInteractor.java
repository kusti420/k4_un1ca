package com.android.systemui.volume.oneui;

import android.os.Handler;
import android.os.Looper;

import com.android.systemui.plugins.VolumeDialogController;

import java.util.ArrayList;

/**
 * Port of IchthysOS domain/interactor/VolumeDialogCallbacksInteractor.kt: one VolumeDialogController.Callbacks on
 * One UI's controller, turned into events for the interactors (the Kotlin callbackFlow / shareIn becomes a listener
 * list; events are delivered on the main thread, the handler the callbacks are registered with).
 *
 * Differences, all because One UI keeps its own volume panel next to this one:
 * - onShowRequested: not taken from here. One UI's own callback (SamsungVolumeDialogImpl$callbacks$1) decides
 *   whether One UI's panel or this dialog shows (OneUiVolume.onShowRequested) and posts the show here then.
 * - onShowVibrateHint / onShowSilentHint: IchthysOS's callbacks set the ringer mode there ("should've been handled
 *   inside the controller"); One UI's controller handles the ringer itself and its own callback leaves both empty,
 *   so this one does too (a second ringer change would fight One UI's).
 * - While the switch is off and no dialog of this port is visible, nothing but the state is followed (no event can
 *   reach the controller from here then).
 */
public final class VolumeDialogCallbacksInteractor implements VolumeDialogController.Callbacks {
    /** VolumeDialogEventModel, one method per event type. */
    public interface Listener {
        default void onShowRequested(int reason, boolean keyguardLocked, int lockTaskModeState) {}

        default void onDismissRequested(int reason) {}

        default void onStateChanged(VolumeDialogController.State state) {}

        default void onAccessibilityModeChanged(boolean showA11yStream) {}

        default void onVolumeChangedFromKey() {}

        default void onShowSafetyWarning(int flags) {}

        default void onScreenOff() {}
    }

    private final ArrayList<Listener> listeners = new ArrayList<>();
    final Handler mainHandler = new Handler(Looper.getMainLooper());

    VolumeDialogCallbacksInteractor(VolumeDialogController controller) {
        controller.addCallback(this, mainHandler);
    }

    Runnable observe(Listener l) {
        listeners.add(l);
        return () -> listeners.remove(l);
    }

    private ArrayList<Listener> snapshot() {
        return new ArrayList<>(listeners);
    }

    /** Called by OneUiVolume when One UI's own show callback hands the show to this dialog. */
    void dispatchShowRequested(int reason, boolean keyguardLocked, int lockTaskModeState) {
        for (Listener l : snapshot()) l.onShowRequested(reason, keyguardLocked, lockTaskModeState);
    }

    private static boolean live() {
        return OneUiVolume.isOn() || OneUiVolume.isDialogVisible();
    }

    @Override
    public void onShowRequested(int reason, boolean keyguardLocked, int lockTaskModeState) {
        // see the class comment: OneUiVolume.onShowRequested
    }

    @Override
    public void onDismissRequested(int reason) {
        OneUiVolume.safe(() -> {
            if (!live()) return;
            for (Listener l : snapshot()) l.onDismissRequested(reason);
        });
    }

    @Override
    public void onStateChanged(VolumeDialogController.State state) {
        OneUiVolume.safe(() -> {
            if (state == null) return;
            for (Listener l : snapshot()) l.onStateChanged(state);
        });
    }

    @Override
    public void onLayoutDirectionChanged(int layoutDirection) {
        // VolumeDialogEventModel.LayoutDirectionChanged: nothing in the One UI style listens to it
    }

    // Configuration change is never emitted by the VolumeDialogControllerImpl now.
    @Override
    public void onConfigurationChanged() {}

    @Override
    public void onScreenOff() {
        OneUiVolume.safe(() -> {
            if (!live()) return;
            for (Listener l : snapshot()) l.onScreenOff();
        });
    }

    @Override
    public void onShowSafetyWarning(int flags) {
        OneUiVolume.safe(() -> {
            if (!live()) return;
            for (Listener l : snapshot()) l.onShowSafetyWarning(flags);
        });
    }

    @Override
    public void onAccessibilityModeChanged(Boolean showA11yStream) {
        OneUiVolume.safe(() -> {
            boolean show = showA11yStream != null && showA11yStream;
            for (Listener l : snapshot()) l.onAccessibilityModeChanged(show);
        });
    }

    @Override
    public void onShowCsdWarning(int csdWarning, int durationMs) {
        // One UI shows its CSD dialogs itself (VolumePanelView), and IchthysOS's CSD dialog is not the slider
    }

    @Override
    public void onVolumeChangedFromKey() {
        OneUiVolume.safe(() -> {
            if (!live()) return;
            for (Listener l : snapshot()) l.onVolumeChangedFromKey();
        });
    }

    // This should've been handled in side the controller itself (and One UI's is): see the class comment.
    @Override
    public void onShowVibrateHint() {}

    @Override
    public void onShowSilentHint() {}

    // Captions button is remove from the Volume Dialog
    @Override
    public void onCaptionComponentStateChanged(Boolean isComponentEnabled, Boolean fromTooltip) {}

    @Override
    public void onCaptionEnabledStateChanged(Boolean isEnabled, Boolean checkBeforeSwitch) {}
}
