package com.android.systemui.volume.oneui;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.Region;
import android.view.View;

import java.util.LinkedHashSet;
import java.util.function.Consumer;

/**
 * Port of IchthysOS ui/viewmodel/VolumeDialogViewModel.kt (@VolumeDialogScope): the dialog title ("%s volume
 * controls" of the main slider's stream), the touchable region (union of the registered views' bounds in the
 * window), hover (setHovering + a timeout reset). isHalfOpened (foldable posture) is not ported: the A52s has no hinge.
 */
final class VolumeDialogViewModel {
    private final Context context;
    private final VolumeDialogVisibilityInteractor visibilityInteractor;
    private final VolumeDialogStateInteractor stateInteractor;
    private final VolumeDialogSlidersInteractor slidersInteractor;
    private final LinkedHashSet<View> touchableBoundsViews = new LinkedHashSet<>();
    private String dialogTitle = "";

    VolumeDialogViewModel(Context context, VolumeDialogVisibilityInteractor visibilityInteractor,
            VolumeDialogStateInteractor stateInteractor, VolumeDialogSlidersInteractor slidersInteractor) {
        this.context = context;
        this.visibilityInteractor = visibilityInteractor;
        this.stateInteractor = stateInteractor;
        this.slidersInteractor = slidersInteractor;
    }

    String dialogTitle() {
        return dialogTitle;
    }

    /** dialogTitle: combine(volumeDialogState, sliders.map { it.slider }); empty titles are filtered by the binder. */
    void observeTitle(DialogScope scope, Consumer<String> onTitle) {
        Runnable update = () -> {
            VolumeDialogSlidersInteractor.VolumeDialogSlidersModel sliders = slidersInteractor.value();
            if (sliders == null) return;
            VolumeDialogStreamModel model = stateInteractor.value().streamModels.get(sliders.slider.audioStream);
            String title = model == null ? "" : titleFor(context, model);
            if (title.equals(dialogTitle)) return;
            dialogTitle = title;
            onTitle.accept(title);
        };
        scope.add(stateInteractor.observe(s -> OneUiVolume.safe(update)));
        scope.add(slidersInteractor.observe(m -> OneUiVolume.safe(update)));
    }

    static String titleFor(Context context, VolumeDialogStreamModel model) {
        int res = context.getResources().getIdentifier("volume_dialog_title", "string", context.getPackageName());
        String label = streamLabel(context, model);
        return res != 0 ? context.getString(res, label) : label;
    }

    /** VolumeDialogStreamModel.streamLabel */
    static String streamLabel(Context context, VolumeDialogStreamModel model) {
        if (model.remoteLabel != null) return model.remoteLabel;
        try {
            return model.name > 0 ? context.getResources().getString(model.name) : "";
        } catch (RuntimeException e) {
            return "";
        }
    }

    void fillTouchableBounds(Object internalInsetsInfo) {
        for (View child : touchableBoundsViews) {
            Rect boundsRect = new Rect();
            Hidden.setTouchableInsetsRegion(internalInsetsInfo);
            Hidden.getBoundsInWindow(child, boundsRect);
            Region region = Hidden.touchableRegion(internalInsetsInfo);
            if (region != null) region.op(boundsRect, Region.Op.UNION);
        }
    }

    /** addTouchableBounds: the views count until the scope ends. */
    void addTouchableBounds(DialogScope scope, View... views) {
        for (View v : views) touchableBoundsViews.add(v);
        scope.add(() -> {
            for (View v : views) touchableBoundsViews.remove(v);
        });
    }

    void onHover(boolean isHovering) {
        stateInteractor.setHovering(isHovering);
        resetDialogTimeout();
    }

    void resetDialogTimeout() {
        visibilityInteractor.resetDismissTimeout();
    }
}
