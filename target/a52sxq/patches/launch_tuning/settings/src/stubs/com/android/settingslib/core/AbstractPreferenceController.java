package com.android.settingslib.core;
import android.content.Context;
public abstract class AbstractPreferenceController {
    protected Context mContext;
    public AbstractPreferenceController(Context c) { mContext = c; }
    public CharSequence getSummary() { return null; }
}
