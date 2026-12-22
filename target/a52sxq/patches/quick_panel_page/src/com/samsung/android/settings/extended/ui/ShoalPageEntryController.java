package com.samsung.android.settings.extended.ui;

import android.content.Context;

import com.samsung.android.settings.extended.utils.Utils;

/**
 * The row on UI settings that opens the page. It is a plain row, not a switch: the switch is for the phone's owner only,
 * while the options behind this row belong to every user, so the row has to stay for a second user too.
 */
public class ShoalPageEntryController extends UISettingsPreferenceController {
    public ShoalPageEntryController(Context context, String key) {
        super(context, key);
    }

    @Override
    public CharSequence getSummary() {
        boolean on = new ShoalQsStyleController(mContext, getPreferenceKey()).isChecked();
        return mContext.getText(Utils.getResourceId("string", on ? "switch_on_text" : "switch_off_text"));
    }
}
