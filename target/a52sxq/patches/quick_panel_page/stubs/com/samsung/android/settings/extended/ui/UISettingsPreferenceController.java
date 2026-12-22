package com.samsung.android.settings.extended.ui;
public class UISettingsPreferenceController {
    protected final android.content.Context mContext;
    private final String key;
    public UISettingsPreferenceController(android.content.Context c, String k) { mContext = c; key = k; }
    public String getPreferenceKey() { return key; }
    public CharSequence getSummary() { return null; }
}
