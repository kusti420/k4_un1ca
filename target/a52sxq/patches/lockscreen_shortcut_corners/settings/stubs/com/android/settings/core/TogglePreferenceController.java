package com.android.settings.core;
public abstract class TogglePreferenceController extends com.android.settingslib.core.AbstractPreferenceController {
    public TogglePreferenceController(android.content.Context context, String key) {}
    public abstract int getAvailabilityStatus();
    public abstract boolean isChecked();
    public abstract boolean setChecked(boolean checked);
}
