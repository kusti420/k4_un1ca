package com.android.systemui.volume.oneui;

import com.android.systemui.plugins.VolumeDialogController;

/**
 * Port of IchthysOS sliders/domain/interactor/VolumeDialogSliderInteractor.kt (@VolumeDialogSliderScope).
 * isDisabledByZenMode: only a Stream slider of a stream Zen modes can block,
 * from the controller state (VolumeDialogSliderIconProvider.zenBlocksStream). slider: the stream's model with the
 * level coerced into its range. setStreamVolume: address dual Bluetooth devices explicitly and keep
 * Samsung's fine media precision for fractional steps.
 */
final class VolumeDialogSliderInteractor {
    final VolumeDialogSliderType sliderType;
    private final VolumeDialogController controller;
    private final VolumeDialogStateInteractor stateInteractor;

    VolumeDialogSliderInteractor(VolumeDialogSliderType sliderType, VolumeDialogController controller,
            VolumeDialogStateInteractor stateInteractor) {
        this.sliderType = sliderType;
        this.controller = controller;
        this.stateInteractor = stateInteractor;
    }

    static boolean canBeBlockedByZenMode(VolumeDialogSliderType t) {
        if (t.kind != VolumeDialogSliderType.STREAM) return false;
        int s = t.audioStream;
        return SamsungStreams.isFineMedia(s) || s == SamsungStreams.STREAM_NOTIFICATION
                || s == SamsungStreams.STREAM_ALARM
                || s == SamsungStreams.STREAM_SYSTEM || s == SamsungStreams.STREAM_ASSISTANT;
    }

    boolean isDisabledByZenMode(VolumeDialogStateModel state) {
        return canBeBlockedByZenMode(sliderType)
                && VolumeDialogSliderIconProvider.zenBlocksStream(sliderType.audioStream, state);
    }

    /** null while the state has no model for the stream (mapNotNull). */
    VolumeDialogStreamModel slider(VolumeDialogStateModel state) {
        VolumeDialogStreamModel m = state.streamModels.get(sliderType.audioStream);
        return m == null ? null : OneUiSliderMath.coerceLevel(m);
    }

    void setStreamVolume(float userLevel) {
        int stream = sliderType.audioStream;
        VolumeDialogStateModel state = stateInteractor.value();
        VolumeDialogStreamModel model = state.streamModels.get(stream);
        if (model == null || model.blocked || isDisabledByZenMode(state)) return;
        int target = SamsungStreams.isFineMedia(stream) ? Math.round(userLevel * 10) * 10
                : SamsungStreams.stepsToLevel(stream, Math.round(userLevel), state.remoteMic);
        if (model.dualAddress != null) {
            controller.setStreamVolumeDualAudio(stream, target, model.dualAddress);
        } else {
            controller.setStreamVolume(stream, target, true);
        }
        controller.setActiveStream(stream, true);
    }
}
