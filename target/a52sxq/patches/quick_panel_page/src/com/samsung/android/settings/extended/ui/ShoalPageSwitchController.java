package com.samsung.android.settings.extended.ui;

import android.content.Context;

import androidx.preference.PreferenceScreen;
import androidx.preference.TwoStatePreference;

/**
 * The panel switch on its page; the options depend on it (android:dependency). A second user does not get to see the
 * switch, and Settings never updates a hidden row: it would stay unchecked and grey out that user's own options. So the
 * row takes the real state when the page is built, shown or not.
 */
public class ShoalPageSwitchController extends ShoalQsStyleController {
    public ShoalPageSwitchController(Context context, String key) {
        super(context, key);
    }

    @Override
    public void displayPreference(PreferenceScreen screen) {
        super.displayPreference(screen);
        TwoStatePreference row = screen.findPreference(getPreferenceKey());
        if (row != null) row.setChecked(isChecked());
    }
}
