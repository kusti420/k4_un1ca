package com.android.settings.core;
import android.content.Context;
public abstract class TogglePreferenceController extends com.android.settingslib.core.AbstractPreferenceController {
    public TogglePreferenceController(Context c, String k) { super(c); }
    public abstract boolean isChecked();
    public abstract boolean setChecked(boolean v);
    public int getAvailabilityStatus() { return 0; }
}
