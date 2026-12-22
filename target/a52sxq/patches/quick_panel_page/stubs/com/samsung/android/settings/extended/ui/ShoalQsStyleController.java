package com.samsung.android.settings.extended.ui;
/** Stand-in for patches/qs_ichthys_style/settings: only what the page uses. */
public class ShoalQsStyleController {
    public static boolean on;
    protected final android.content.Context mContext;
    private final String key;
    public ShoalQsStyleController(android.content.Context c, String k) { mContext = c; key = k; }
    public String getPreferenceKey() { return key; }
    public boolean isChecked() { return on; }
    public void displayPreference(androidx.preference.PreferenceScreen s) { }
}
