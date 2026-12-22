package com.android.systemui.volume.oneui;

import android.util.SparseArray;

import com.android.systemui.plugins.VolumeDialogController;
import com.samsung.systemui.splugins.volume.VolumeInfraMediator;
import com.samsung.systemui.splugins.volume.VolumePanelState;

import java.util.ArrayList;
import java.util.LinkedHashMap;

/**
 * Port of IchthysOS domain/interactor/VolumeDialogStateInteractor.kt (+ data/repository/VolumeDialogStateRepository):
 * the controller state as a VolumeDialogStateModel, observable as a StateFlow (listeners get the current value at
 * once, then each distinct value). StateChanged copies the controller state in (copyIntoModel, through
 * SamsungStreams for One UI's fine media units), AccessibilityModeChanged sets shouldShowA11ySlider,
 * SubscribedToEvents asks the controller for its state. ShowSafetyWarning / ShowCsdWarning: One UI's own dialogs show
 * those (the visibility interactor reads One UI's flag for the timeout).
 */
public final class VolumeDialogStateInteractor implements VolumeDialogCallbacksInteractor.Listener {
    public interface Listener {
        void onState(VolumeDialogStateModel state);
    }

    private final ArrayList<Listener> listeners = new ArrayList<>();
    private VolumeDialogStateModel state = new VolumeDialogStateModel();

    VolumeDialogStateInteractor(VolumeDialogCallbacksInteractor callbacks, VolumeDialogController controller) {
        callbacks.observe(this);
        // VolumeDialogEventModel.SubscribedToEvents -> volumeDialogController.getState()
        controller.getState();
    }

    public VolumeDialogStateModel value() {
        return state;
    }

    public Runnable observe(Listener l) {
        listeners.add(l);
        l.onState(state);
        return () -> listeners.remove(l);
    }

    private void update(VolumeDialogStateModel next) {
        if (next.equals(state)) return;
        state = next;
        for (Listener l : new ArrayList<>(listeners)) l.onState(next);
    }

    public void setHovering(boolean isHovering) {
        update(state.withHovering(isHovering));
    }

    private boolean aodEnabled;

    /** One UI's State.aodEnabled (its AOD volume panel), not part of IchthysOS's model. */
    boolean aodEnabled() {
        return aodEnabled;
    }

    @Override
    public void onStateChanged(VolumeDialogController.State s) {
        aodEnabled = s.aodEnabled;
        update(copyIntoModel(s, state));
    }

    @Override
    public void onAccessibilityModeChanged(boolean showA11yStream) {
        update(state.withA11y(showA11yStream));
    }

    // Match SmartViewInteractor and VolumePanelReducer. Samsung owns the display and DLNA checks.
    private static boolean tvVolumeSynced() {
        VolumeInfraMediator mediator = OneUiVolume.infraMediator();
        try {
            return mediator != null && mediator.isSmartView() && mediator.isSupportTvVolumeSync();
        } catch (RuntimeException e) {
            // A display can disconnect during either query. Only confirmed sync blocks the slider.
            OneUiVolume.logError("Smart View volume sync", e);
            return false;
        }
    }

    /** Returns a copy of model filled with the values from VolumeDialogController.State. */
    static VolumeDialogStateModel copyIntoModel(VolumeDialogController.State s, VolumeDialogStateModel model) {
        LinkedHashMap<Integer, VolumeDialogStreamModel> streams = new LinkedHashMap<>();
        VolumePanelState panel = OneUiVolume.oneUiStoreState();
        boolean allSoundOff = panel != null && panel.isAllSoundOff();
        boolean quietRinger = s.ringerModeInternal == VolumeDialogSliderIconProvider.RINGER_MODE_VIBRATE
                || s.ringerModeInternal == VolumeDialogSliderIconProvider.RINGER_MODE_SILENT;
        boolean separateApp = panel != null && panel.isMultiSoundBt();
        int primary = separateApp ? SamsungStreams.SEM_STREAM_MULTI_SOUND : SamsungStreams.STREAM_MUSIC;
        SparseArray<VolumeDialogController.StreamState> states = s.states;
        for (int i = 0; i < states.size(); i++) {
            int stream = states.keyAt(i);
            VolumeDialogController.StreamState ss = states.valueAt(i);
            if (ss == null) continue;
            boolean secondary = stream == SamsungStreams.SEM_STREAM_DUAL_AUDIO;
            boolean dual = s.dualAudio && (stream == primary || secondary);
            String address = dual ? ss.bluetoothDeviceAddress : null;
            boolean missingAddress = address == null || address.isEmpty();
            boolean blocked = allSoundOff || (dual && missingAddress) || (secondary && !dual)
                    || (stream == SamsungStreams.SEM_STREAM_SMART_VIEW && tvVolumeSynced())
                    || (s.fixedSCOVolume && stream == SamsungStreams.STREAM_BLUETOOTH_SCO)
                    || (ss.remoteFixedVolume && stream >= SamsungStreams.DYNAMIC_STREAM_REMOTE_START_INDEX)
                    || (quietRinger && (stream == SamsungStreams.STREAM_NOTIFICATION
                            || stream == SamsungStreams.STREAM_SYSTEM));
            String label = dual && ss.bluetoothDeviceName != null && !ss.bluetoothDeviceName.isEmpty()
                    ? ss.bluetoothDeviceName : ss.remoteLabel;
            float displayLevel = SamsungStreams.isFineMedia(stream)
                    ? ss.level / (float) SamsungStreams.FINE_PER_STEP : ss.level;
            streams.put(stream, new VolumeDialogStreamModel(stream, ss.dynamic, stream == s.activeStream,
                    displayLevel, ss.levelMin, ss.levelMax, ss.muted, ss.muteSupported, ss.name, label,
                    ss.routedToBluetooth, blocked, missingAddress ? null : address,
                    separateApp && stream == SamsungStreams.SEM_STREAM_MULTI_SOUND,
                    ss.routedToBluetooth ? ss.bluetoothDeviceAddress : null));
        }
        return new VolumeDialogStateModel(model.shouldShowA11ySlider, model.isHovering, streams, s.ringerModeInternal,
                s.ringerModeExternal, s.zenMode, s.activeStream, s.disallowAlarms, s.disallowMedia, s.disallowSystem,
                s.disallowRinger, s.remoteMic);
    }
}
