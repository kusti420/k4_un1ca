package com.android.systemui.volume.oneui;

import java.util.Objects;

/**
 * Port of IchthysOS sliders/ui/viewmodel/VolumeDialogSliderStateModel.kt (data class). icon is the icon provider's
 * choice ({@link VolumeDialogSliderIconProvider} constants) instead of a loaded Drawable.
 */
public final class VolumeDialogSliderStateModel {
    public final float value;
    public final boolean isDisabled;
    public final float rangeStart;
    public final float rangeEnd;
    public final int icon;
    public final String label;
    final int routeGeneration;

    public VolumeDialogSliderStateModel(float value, boolean isDisabled, float rangeStart, float rangeEnd, int icon,
            String label) {
        this(value, isDisabled, rangeStart, rangeEnd, icon, label, 0);
    }

    VolumeDialogSliderStateModel(float value, boolean isDisabled, float rangeStart, float rangeEnd, int icon,
            String label, int routeGeneration) {
        this.routeGeneration = routeGeneration;
        this.value = value;
        this.isDisabled = isDisabled;
        this.rangeStart = rangeStart;
        this.rangeEnd = rangeEnd;
        this.icon = icon;
        this.label = label;
    }

    @Override
    public boolean equals(Object o) {
        if (!(o instanceof VolumeDialogSliderStateModel)) return false;
        VolumeDialogSliderStateModel m = (VolumeDialogSliderStateModel) o;
        return Float.compare(value, m.value) == 0 && isDisabled == m.isDisabled
                && Float.compare(rangeStart, m.rangeStart) == 0 && Float.compare(rangeEnd, m.rangeEnd) == 0
                && routeGeneration == m.routeGeneration && icon == m.icon && Objects.equals(label, m.label);
    }

    @Override
    public int hashCode() {
        return Objects.hash(value, isDisabled, rangeStart, rangeEnd, icon, label, routeGeneration);
    }

    @Override
    public String toString() {
        return "SliderState(" + value + " [" + rangeStart + ".." + rangeEnd + "]" + (isDisabled ? " disabled" : "")
                + " icon=" + icon + " " + label + ")";
    }
}
