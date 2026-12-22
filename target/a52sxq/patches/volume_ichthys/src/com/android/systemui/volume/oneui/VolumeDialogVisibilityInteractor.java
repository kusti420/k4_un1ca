package com.android.systemui.volume.oneui;

import android.content.ContentResolver;
import android.os.Handler;
import android.view.accessibility.AccessibilityManager;

import com.android.systemui.plugins.VolumeDialogController;

import java.util.ArrayList;
import java.util.function.BooleanSupplier;

/**
 * Port of IchthysOS domain/interactor/VolumeDialogVisibilityInteractor.kt (+ data/VolumeDialogVisibilityRepository and
 * shared/model/VolumeDialogVisibilityModel): Invisible / Visible / Dismissed, only a change of the model's class is
 * a change; the controller hears notifyVisible(it is Visible) on every change; a show resets the dismiss timeout; the
 * timeout dismisses with DISMISS_REASON_TIMEOUT; the One UI expand state restarts the timer.
 *
 * Not ported: the QS-shade suppression branch (showVolumeSliderInQsShade = the horizontal "expanded audio tile"
 * dialog, which the vertical One UI style never is). The safety-warning flag of computeTimeout is One UI's own
 * (its safety dialog is One UI's), read through {@link #safetyWarningShowing}.
 */
public final class VolumeDialogVisibilityInteractor implements VolumeDialogCallbacksInteractor.Listener {
    /** VolumeDialogVisibilityModel */
    public static final class Model {
        public static final int INVISIBLE = 0;
        public static final int VISIBLE = 1;
        public static final int DISMISSED = 2;

        public final int kind;
        public final int reason;

        Model(int kind, int reason) {
            this.kind = kind;
            this.reason = reason;
        }
    }

    public interface Listener {
        void onVisibility(Model model);

        default void onScreenOff() {}
    }

    // Events (com.android.systemui.volume.Events)
    public static final int DISMISS_REASON_UNKNOWN = 0;
    public static final int DISMISS_REASON_TOUCH_OUTSIDE = 1;
    public static final int DISMISS_REASON_TIMEOUT = 3;

    /** @see #computeTimeout */
    static final int DEFAULT_TIMEOUT_MS = 3000;
    /**
     * IchthysOS: One UI's expanded panel timeout (VolumePanelState: 5 s; any touch on the panel reschedules it, and
     * accessibility's recommended timeout still applies on top).
     */
    static final int EXPANDED_TIMEOUT_MS = 5000;
    static final String VOLUME_DIALOG_DISMISS_TIMEOUT = "volume_dialog_dismiss_timeout";

    private final VolumeDialogController controller;
    private final VolumeDialogStateInteractor stateInteractor;
    private final ContentResolver resolver;
    private final AccessibilityManager accessibilityManager;
    private final BooleanSupplier safetyWarningShowing;
    private final Handler handler;
    private final ArrayList<Listener> listeners = new ArrayList<>();
    private Model model = new Model(Model.INVISIBLE, 0);
    private final Runnable timeout = () -> OneUiVolume.safe(() -> dismissDialog(DISMISS_REASON_TIMEOUT));

    VolumeDialogVisibilityInteractor(VolumeDialogCallbacksInteractor callbacks, VolumeDialogController controller,
            VolumeDialogStateInteractor stateInteractor, ContentResolver resolver,
            AccessibilityManager accessibilityManager, BooleanSupplier safetyWarningShowing) {
        this.controller = controller;
        this.stateInteractor = stateInteractor;
        this.resolver = resolver;
        this.accessibilityManager = accessibilityManager;
        this.safetyWarningShowing = safetyWarningShowing;
        this.handler = callbacks.mainHandler;
        callbacks.observe(this);
        // IchthysOS: when the One UI expand state changes, restart the dismiss timer so the freshly computed (longer
        // or shorter) timeout takes effect immediately.
        OneUiExpandState.observeChanges(expanded -> OneUiVolume.safe(this::resetDismissTimeout));
    }

    public Model value() {
        return model;
    }

    public boolean isVisible() {
        return model.kind == Model.VISIBLE;
    }

    public Runnable observe(Listener l) {
        listeners.add(l);
        l.onVisibility(model);
        return () -> listeners.remove(l);
    }

    @Override
    public void onShowRequested(int reason, boolean keyguardLocked, int lockTaskModeState) {
        OneUiExpandState.setKeyguardLocked(keyguardLocked);
        updateVisibility(new Model(Model.VISIBLE, reason));
        resetDismissTimeout();
    }

    @Override
    public void onDismissRequested(int reason) {
        updateVisibility(new Model(Model.DISMISSED, reason));
    }

    @Override
    public void onScreenOff() {
        if (model.kind == Model.INVISIBLE) return;
        dismissDialog(DISMISS_REASON_UNKNOWN);
        // Even a previously dismissed window may still be sliding out at suspend.
        for (Listener l : new ArrayList<>(listeners)) l.onScreenOff();
    }

    /** Dismisses the dialog with a given reason. */
    public void dismissDialog(int reason) {
        updateVisibility(new Model(Model.DISMISSED, reason));
    }

    /** Resets current dialog timeout. */
    public void resetDismissTimeout() {
        if (!isVisible()) return;
        controller.userActivity();
        handler.removeCallbacks(timeout);
        handler.postDelayed(timeout, computeTimeout());
    }

    private void updateVisibility(Model next) {
        // Don't update if the visibility is of the same type
        if (model.kind == next.kind) return;
        model = next;
        if (!isVisible()) handler.removeCallbacks(timeout);
        controller.notifyVisible(next.kind == Model.VISIBLE);
        for (Listener l : new ArrayList<>(listeners)) l.onVisibility(next);
    }

    private int computeTimeout() {
        int setting = VolumeUserSettings.timeout(resolver, VOLUME_DIALOG_DISMISS_TIMEOUT, DEFAULT_TIMEOUT_MS);
        VolumeDialogStateModel s = stateInteractor.value();
        boolean safety = false;
        try {
            safety = safetyWarningShowing.getAsBoolean();
        } catch (RuntimeException ignored) {
        }
        return computeTimeout(OneUiExpandState.expanded(), setting, s.isHovering, safety,
                accessibilityManager::getRecommendedTimeoutMillis);
    }

    interface RecommendedTimeout {
        int get(int originalTimeout, int uiContentFlags);
    }

    static final int FLAG_CONTENT_TEXT = 2;      // AccessibilityManager.FLAG_CONTENT_TEXT
    static final int FLAG_CONTENT_CONTROLS = 4;  // AccessibilityManager.FLAG_CONTENT_CONTROLS

    /**
     * computeTimeout: while the One UI panel is expanded it stays at least the longer One UI timeout, but never less
     * than the user's "Volume panel timeout"; then accessibility's recommended timeout (controls, + text while the
     * safety warning shows).
     */
    static int computeTimeout(boolean isExpanded, int settingMs, boolean isHovering, boolean safetyWarning,
            RecommendedTimeout a11y) {
        int defaultDialogTimeoutMillis = isExpanded ? Math.max(EXPANDED_TIMEOUT_MS, settingMs) : settingMs;
        if (isHovering) {
            return a11y.get(defaultDialogTimeoutMillis, FLAG_CONTENT_CONTROLS);
        } else if (safetyWarning) {
            return a11y.get(defaultDialogTimeoutMillis, FLAG_CONTENT_TEXT | FLAG_CONTENT_CONTROLS);
        } else {
            return a11y.get(defaultDialogTimeoutMillis, FLAG_CONTENT_CONTROLS);
        }
    }
}
