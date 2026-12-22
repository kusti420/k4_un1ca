package com.android.systemui.volume.oneui;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Objects;

/**
 * Port of IchthysOS shared/model/VolumeDialogStateModel.kt (data class, copied on every change). The safety warning
 * and CSD warning models are not carried: One UI shows those dialogs itself (VolumePanelView's WarningDialogController
 * keeps running), and the timeout reads One UI's "safety warning showing" flag directly (VolumeDialogVisibilityInteractor).
 */
public final class VolumeDialogStateModel {
    public static final int NO_ACTIVE_STREAM = -1;

    public final boolean shouldShowA11ySlider;
    public final boolean isHovering;
    /** Insertion order = One UI's SparseArray key order (ascending stream), as the Kotlin mapToMap. */
    public final Map<Integer, VolumeDialogStreamModel> streamModels;
    public final int ringerModeInternal;
    public final int ringerModeExternal;
    public final int zenMode;
    public final int activeStream;
    public final boolean disallowAlarms;
    public final boolean disallowMedia;
    public final boolean disallowSystem;
    public final boolean disallowRinger;
    /** One UI's State.remoteMic (SCO level offset, SamsungStreams). */
    public final boolean remoteMic;

    public VolumeDialogStateModel() {
        this(false, false, Collections.emptyMap(), 0, 0, 0, NO_ACTIVE_STREAM, false, false, false, false, false);
    }

    public VolumeDialogStateModel(boolean shouldShowA11ySlider, boolean isHovering,
            Map<Integer, VolumeDialogStreamModel> streamModels, int ringerModeInternal, int ringerModeExternal,
            int zenMode, int activeStream, boolean disallowAlarms, boolean disallowMedia, boolean disallowSystem,
            boolean disallowRinger, boolean remoteMic) {
        this.shouldShowA11ySlider = shouldShowA11ySlider;
        this.isHovering = isHovering;
        this.streamModels = Collections.unmodifiableMap(new LinkedHashMap<>(streamModels));
        this.ringerModeInternal = ringerModeInternal;
        this.ringerModeExternal = ringerModeExternal;
        this.zenMode = zenMode;
        this.activeStream = activeStream;
        this.disallowAlarms = disallowAlarms;
        this.disallowMedia = disallowMedia;
        this.disallowSystem = disallowSystem;
        this.disallowRinger = disallowRinger;
        this.remoteMic = remoteMic;
    }

    public VolumeDialogStateModel withA11y(boolean show) {
        return new VolumeDialogStateModel(show, isHovering, streamModels, ringerModeInternal, ringerModeExternal,
                zenMode, activeStream, disallowAlarms, disallowMedia, disallowSystem, disallowRinger, remoteMic);
    }

    public VolumeDialogStateModel withHovering(boolean hovering) {
        return new VolumeDialogStateModel(shouldShowA11ySlider, hovering, streamModels, ringerModeInternal,
                ringerModeExternal, zenMode, activeStream, disallowAlarms, disallowMedia, disallowSystem,
                disallowRinger, remoteMic);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof VolumeDialogStateModel)) return false;
        VolumeDialogStateModel m = (VolumeDialogStateModel) o;
        return shouldShowA11ySlider == m.shouldShowA11ySlider && isHovering == m.isHovering
                && streamModels.equals(m.streamModels) && ringerModeInternal == m.ringerModeInternal
                && ringerModeExternal == m.ringerModeExternal && zenMode == m.zenMode
                && activeStream == m.activeStream && disallowAlarms == m.disallowAlarms
                && disallowMedia == m.disallowMedia && disallowSystem == m.disallowSystem
                && disallowRinger == m.disallowRinger && remoteMic == m.remoteMic;
    }

    @Override
    public int hashCode() {
        return Objects.hash(shouldShowA11ySlider, isHovering, streamModels, ringerModeInternal, zenMode, activeStream);
    }
}
