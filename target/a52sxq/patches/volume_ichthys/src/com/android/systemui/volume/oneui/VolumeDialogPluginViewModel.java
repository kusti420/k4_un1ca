package com.android.systemui.volume.oneui;

import android.content.Context;

/**
 * Port of IchthysOS ui/viewmodel/VolumeDialogPluginViewModel.kt (launchVolumeDialog + showDialog), the vertical dialog
 * only. The collector suspends in showDialog() until the dialog is dismissed and then sees the newest (conflated)
 * visibility. Only an unexpected window close publishes a new dismissal. The brightness-dialog receiver is horizontal-only.
 */
final class VolumeDialogPluginViewModel implements VolumeDialogVisibilityInteractor.Listener {
    private final Context context;
    private final VolumeDialogVisibilityInteractor visibility;
    private VolumeDialog showing;

    VolumeDialogPluginViewModel(Context context, VolumeDialogVisibilityInteractor visibility) {
        this.context = context;
        this.visibility = visibility;
        visibility.observe(this);
    }

    boolean hasDialog() {
        return showing != null;
    }

    @Override
    public void onVisibility(VolumeDialogVisibilityInteractor.Model model) {
        if (showing != null) return;   // suspended in showDialog()
        if (model.kind == VolumeDialogVisibilityInteractor.Model.VISIBLE) showDialog();
    }

    @Override
    public void onScreenOff() {
        if (showing != null) showing.dismissFromModel();
    }

    private void showDialog() {
        VolumeDialog dialog = new VolumeDialog(context, visibility);
        showing = dialog;
        dialog.setOnDismissListener(d -> OneUiVolume.safe(() -> {
            if (showing != dialog) return;
            if (!dialog.dismissedFromModel) {
                visibility.dismissDialog(VolumeDialogVisibilityInteractor.DISMISS_REASON_UNKNOWN);
            }
            showing = null;
            // continuation.resume(Unit): the collector goes on with the newest visibility
            onVisibility(visibility.value());
        }));
        dialog.show();
    }

    /** OneUiVolume.fail: take the dialog down at once. */
    void dismissNow() {
        VolumeDialog d = showing;
        showing = null; // the dismiss listener runs nothing after a failure
        if (d != null) {
            try {
                d.dismiss();
            } catch (RuntimeException ignored) {
            }
        }
    }
}
