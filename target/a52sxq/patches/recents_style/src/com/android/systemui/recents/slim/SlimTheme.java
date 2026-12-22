package com.android.systemui.recents.slim;

import android.content.Context;
import android.content.res.Configuration;
import android.util.Log;

/**
 * The panel's colours: One UI's own (SystemUI resources, looked up by name like ShoalTheme does), the Material system
 * roles when a name is gone.
 */
final class SlimTheme {
    private static final String TAG = "SlimRecents";

    static final int CARD = 0, TITLE = 1, SUB = 2, ACCENT = 3;
    /** {day, night} per role; customize.sh checks each one against res/values/public.xml. */
    static final String[] NAMES = {
            "sesl_dialog_window_background_color_material_light", "sesl_dialog_window_background_color_material_dark",
            "sesl_dialog_title_text_color_light", "sesl_dialog_title_text_color_dark",
            "sesl_dialog_sub_text_color_material_light", "sesl_dialog_sub_text_color_material_dark",
            "sesl_control_activated_color", "sesl_control_activated_color",
    };
    boolean night;
    int card, title, sub, accent;
    /**
     * The panel's ground behind the cards: colors.xml recent_background, dark by day too (as the original: the panel
     * reaches under the status bar, whose icons are white over the home screen).
     */
    int scrim;

    void load(Context c) {
        night = (c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        card = color(c, CARD, android.R.color.system_surface_container_high_light,
                android.R.color.system_surface_container_high_dark, night ? 0xFF252525 : 0xFFFCFCFC);
        title = color(c, TITLE, android.R.color.system_on_surface_light, android.R.color.system_on_surface_dark,
                night ? 0xFFFAFAFA : 0xFF252525);
        sub = color(c, SUB, android.R.color.system_on_surface_variant_light,
                android.R.color.system_on_surface_variant_dark, night ? 0xFF999999 : 0xFF8C8C8C);
        accent = color(c, ACCENT, android.R.color.system_primary_light, android.R.color.system_primary_dark, 0xFF387AFF);
        card |= 0xFF000000;
        scrim = SlimLogic.SCRIM;
    }

    private int color(Context c, int role, int dayFallback, int nightFallback, int last) {
        String name = NAMES[role * 2 + (night ? 1 : 0)];
        try {
            int id = c.getResources().getIdentifier(name, "color", c.getPackageName());
            if (id != 0) return c.getColor(id);
            Log.w(TAG, "SystemUI colour missing: " + name);
        } catch (Throwable t) {
            Log.w(TAG, "colour " + name, t);
        }
        try {
            return c.getColor(night ? nightFallback : dayFallback);
        } catch (Throwable t) {
            return last;
        }
    }
}
