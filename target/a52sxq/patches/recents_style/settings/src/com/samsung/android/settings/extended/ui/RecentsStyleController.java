package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SemSystemProperties;

import com.samsung.android.settings.extended.OwnerOnly;
import com.android.settings.core.TogglePreferenceController;

/**
 * K4_UN1CA Settings > UI settings > "Slim recents (experimental)" (patch recents_style, fragment settings.sh).
 * On = persist.sys.recents_style "slim", off = "off" (an explicit value, never ""). SystemUI reads the property on
 * every press of the Recents button
 * (SlimRecents.toggle), so the switch applies at once and nothing restarts.
 */
public class RecentsStyleController extends TogglePreferenceController {
    static final String PROP = "persist.sys.recents_style";
    static final String ON = "slim", OFF = "off";

    public RecentsStyleController(Context context, String key) {
        super(context, key);
    }

    @Override
    public int getAvailabilityStatus() {
        if (!OwnerOnly.isOwner(mContext)) return 4; // DISABLED_FOR_USER
        return 0;   // AVAILABLE
    }

    @Override
    public boolean isChecked() {
        return ON.equals(SemSystemProperties.get(PROP));
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (!OwnerOnly.isOwner(mContext)) return false;
        // off is an explicit value, never "": SystemUI treats anything but "slim" as off (SlimLogic.enabled)
        SemSystemProperties.set(PROP, checked ? ON : OFF);
        return true;
    }
}
