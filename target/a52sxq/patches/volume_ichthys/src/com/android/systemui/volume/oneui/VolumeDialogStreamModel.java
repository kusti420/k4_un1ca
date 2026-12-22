package com.android.systemui.volume.oneui;

import java.util.Objects;

/**
 * Port of IchthysOS shared/model/VolumeDialogStreamModel.kt (a data class: value equality). Built from One UI's
 * VolumeDialogController.StreamState by {@link VolumeDialogStateInteractor}. Keep fractional media steps for display and restore.
 */
public final class VolumeDialogStreamModel {
    public final int stream;
    public final boolean isDynamic;
    public final boolean isActive;
    public final int level;
    final float displayLevel;
    final boolean blocked;
    final String dualAddress;
    // Identity only. Only dualAddress selects the dual-audio controller API.
    final String routeAddress;
    final boolean separateApp;
    public final int levelMin;
    public final int levelMax;
    public final boolean muted;
    public final boolean muteSupported;
    /** You likely need to use streamLabel instead. A SystemUI string resource id, or 0 / -1. */
    public final int name;
    /** You likely need to use streamLabel instead. */
    public final String remoteLabel;
    public final boolean routedToBluetooth;

    public VolumeDialogStreamModel(int stream, boolean isDynamic, boolean isActive, int level, int levelMin,
            int levelMax, boolean muted, boolean muteSupported, int name, String remoteLabel,
            boolean routedToBluetooth) {
        this(stream, isDynamic, isActive, level, levelMin, levelMax, muted, muteSupported, name, remoteLabel,
                routedToBluetooth, false, null, false);
    }

    VolumeDialogStreamModel(int stream, boolean isDynamic, boolean isActive, float displayLevel, int levelMin,
            int levelMax, boolean muted, boolean muteSupported, int name, String remoteLabel,
            boolean routedToBluetooth, boolean blocked, String dualAddress, boolean separateApp) {
        this(stream, isDynamic, isActive, displayLevel, levelMin, levelMax, muted, muteSupported, name, remoteLabel,
                routedToBluetooth, blocked, dualAddress, separateApp, dualAddress);
    }

    VolumeDialogStreamModel(int stream, boolean isDynamic, boolean isActive, float displayLevel, int levelMin,
            int levelMax, boolean muted, boolean muteSupported, int name, String remoteLabel,
            boolean routedToBluetooth, boolean blocked, String dualAddress, boolean separateApp, String routeAddress) {
        this.routeAddress = routeAddress;
        this.stream = stream;
        this.isDynamic = isDynamic;
        this.isActive = isActive;
        this.displayLevel = displayLevel;
        this.level = Math.round(displayLevel);
        this.blocked = blocked;
        this.dualAddress = dualAddress;
        this.separateApp = separateApp;
        this.levelMin = levelMin;
        this.levelMax = levelMax;
        this.muted = muted;
        this.muteSupported = muteSupported;
        this.name = name;
        this.remoteLabel = remoteLabel;
        this.routedToBluetooth = routedToBluetooth;
    }

    public VolumeDialogStreamModel withLevel(int newLevel) {
        return new VolumeDialogStreamModel(stream, isDynamic, isActive, newLevel, levelMin, levelMax, muted,
                muteSupported, name, remoteLabel, routedToBluetooth, blocked, dualAddress, separateApp, routeAddress);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof VolumeDialogStreamModel)) return false;
        VolumeDialogStreamModel m = (VolumeDialogStreamModel) o;
        return stream == m.stream && isDynamic == m.isDynamic && isActive == m.isActive && displayLevel == m.displayLevel
                && blocked == m.blocked && Objects.equals(dualAddress, m.dualAddress) && separateApp == m.separateApp
                && Objects.equals(routeAddress, m.routeAddress)
                && levelMin == m.levelMin && levelMax == m.levelMax && muted == m.muted
                && muteSupported == m.muteSupported && name == m.name && Objects.equals(remoteLabel, m.remoteLabel)
                && routedToBluetooth == m.routedToBluetooth;
    }

    @Override
    public int hashCode() {
        return Objects.hash(stream, isDynamic, isActive, displayLevel, blocked, dualAddress, separateApp, routeAddress,
                levelMin, levelMax, muted, muteSupported, name, remoteLabel, routedToBluetooth);
    }

    @Override
    public String toString() {
        return "Stream(" + stream + " " + level + " [" + levelMin + ".." + levelMax + "]" + (muted ? " muted" : "")
                + (isActive ? " active" : "") + (isDynamic ? " dynamic" : "") + (routedToBluetooth ? " bt" : "") + ")";
    }
}
