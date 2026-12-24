package com.android.systemui.volume.oneui;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;

/**
 * Port of IchthysOS volume/dialog/VolumeDialog.kt (vertical dialog): a non-focusable, outside-touch-watching trusted
 * overlay of type TYPE_VOLUME_OVERLAY, WRAP_CONTENT x MATCH_PARENT at the END edge, no window animation, themed
 * Theme.SystemUI.Dialog.Volume (One UI's SystemUI has the same style with the same items). The content is
 * volume_dialog (VolumeDialogLayout); while it is attached a dialog scope runs VolumeDialogViewBinder
 * (repeatWhenAttached + componentFactory.create). A touch outside the touchable region dismisses with
 * DISMISS_REASON_TOUCH_OUTSIDE. Panel on left: One UI has no such setting, so the panel is at the END edge
 * (IchthysOS's default; LineageSettings VOLUME_PANEL_ON_LEFT = 0).
 */
final class VolumeDialog extends Dialog {
    static final boolean PANEL_ON_LEFT = false;

    private final VolumeDialogVisibilityInteractor visibilityInteractor;
    private VolumeDialogLayout root;
    private DialogScope scope;

    boolean dismissedFromModel;

    void dismissFromModel() {
        dismissedFromModel = true;
        dismiss();
    }

    VolumeDialog(Context context, VolumeDialogVisibilityInteractor visibilityInteractor) {
        super(context, themeId(context));
        this.visibilityInteractor = visibilityInteractor;
        Window window = getWindow();
        window.addFlags(WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                | WindowManager.LayoutParams.FLAG_WATCH_OUTSIDE_TOUCH
                | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED);
        Hidden.addTrustedOverlayFlag(window);
        window.setType(Hidden.TYPE_VOLUME_OVERLAY);
        window.setWindowAnimations(-1);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.setTitle("VolumeDialog"); // Not the same as Window#setTitle
        window.setAttributes(attributes);
        window.setLayout(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT);
        // Custom Options: crDroid "Volume panel on left": START when enabled, otherwise the default END placement.
        window.setGravity(PANEL_ON_LEFT ? Gravity.START : Gravity.END);
        setCancelable(false);
        setCanceledOnTouchOutside(false);
    }

    private static int themeId(Context context) {
        int id = context.getResources().getIdentifier("Theme.SystemUI.Dialog.Volume", "style",
                context.getPackageName());
        return id != 0 ? id : android.R.style.Theme_DeviceDefault_Dialog_NoActionBar;
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        root = new VolumeDialogLayout(getContext());
        // volume_dialog.xml: layout_width wrap_content, layout_height match_parent, layout_gravity right
        setContentView(root, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.MATCH_PARENT, Gravity.RIGHT));
        root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override
            public void onViewAttachedToWindow(View v) {
                OneUiVolume.safe(() -> {
                    endScope();
                    scope = new DialogScope();
                    new VolumeDialogViewBinder(scope, VolumeDialog.this, root, visibilityInteractor).bind();
                });
            }

            @Override
            public void onViewDetachedFromWindow(View v) {
                endScope();
            }
        });
    }

    /** The window's detach ends the scope, also the detach OneUiVolume.fail() causes: safe() runs nothing any more then. */
    private void endScope() {
        DialogScope ended = scope;
        scope = null;
        if (ended == null) return;
        try {
            ended.dispose();
        } catch (RuntimeException | LinkageError e) {
            OneUiVolume.logError("dialog scope", e);
        }
    }

    /**
     * NOTE: This will be called with ACTION_OUTSIDE MotionEvents for touches that occur outside of the touchable
     * region of the volume dialog (as returned by onComputeInternalInsets) even if those touches occurred within the
     * bounds of the volume dialog.
     */
    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (isShowing()) {
            if (event.getAction() == MotionEvent.ACTION_OUTSIDE) {
                OneUiVolume.safe(() ->
                        visibilityInteractor.dismissDialog(VolumeDialogVisibilityInteractor.DISMISS_REASON_TOUCH_OUTSIDE));
                return true;
            }
        }
        return false;
    }
}
