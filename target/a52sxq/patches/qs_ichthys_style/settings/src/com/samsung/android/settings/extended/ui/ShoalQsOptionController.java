package com.samsung.android.settings.extended.ui;

import android.content.ContentResolver;
import android.content.Context;
import android.os.SemSystemProperties;
import android.util.Log;

import com.samsung.android.settings.extended.OwnerOnly;
import com.android.settings.core.TogglePreferenceController;

/**
 * K4_UN1CA Settings > UI settings: the IchthysOS quick panel's own options (patch qs_ichthys_style, settings.sh), one
 * switch per row, the row's key naming the setting. They are IchthysOS's / crDroid's keys (the panel reads them live)
 * except where noted:
 * <ul>
 * <li>sec_ext_shoal_accent: Settings.Secure k4_shoal_accent (unset = on), IchthysOS's accent colour.</li>
 * <li>sec_ext_shoal_tile_haptic: Settings.System qs_tile_haptic (unset = on).</li>
 * <li>sec_ext_shoal_slider_haptic: Settings.System qs_brightness_slider_haptic (unset = on).</li>
 * <li>sec_ext_shoal_slider: Settings.Secure qs_show_brightness_slider, on = 1 (when expanded), off = 0 (never).</li>
 * <li>sec_ext_shoal_slider_bottom: Settings.Secure qs_brightness_slider_position, on = 1 (below the tiles).</li>
 * <li>sec_ext_shoal_auto_pills: Settings.Secure qs_show_auto_brightness (unset = on).</li>
 * <li>sec_ext_shoal_floor: Settings.System auto_brightness_min_floor_enabled (unset = off). Offered only while the
 * panel is on and its slider has stored a minimum: without both the switch changes nothing (K4AutoBrightnessFloor).</li>
 * <li>sec_ext_shoal_weather: Settings.Secure ichthys_qs_header_weather (unset = on).</li>
 * <li>sec_ext_shoal_dock_reserve / sec_ext_shoal_dock_custom: Settings.Secure ichthys_qs_media_dock_reserve /
 * ichthys_qs_media_dock_custom_action (unset = off).</li>
 * <li>sec_ext_shoal_show_edit: Settings.System qs_footer_show_edit (unset = on).</li>
 * <li>sec_ext_shoal_notes: Settings.System qs_notes_page (unset = on).</li>
 * <li>sec_ext_shoal_clock: persist.sys.qs_panel_clock (unset = off = Samsung's clock in the collapsed shade, "1" = the
 * IchthysOS clock there: opt-in, as ShoalCollapsedClock reads it on the 9.3.168 motion, which has no header handover);
 * read when SystemUI attaches the collapsed row, so the change bumps k4_qs_style_restart as the panel switch does.</li>
 * </ul>
 */
public class ShoalQsOptionController extends TogglePreferenceController {
    private static final String TAG = "ShoalQsOption";
    static final int SYSTEM = 0, SECURE = 1, PROP = 2;

    /** {row key, store, setting, default when unset (1/0), value written for on, value written for off}. */
    static final String[][] ROWS = {
        {"sec_ext_shoal_accent", "1", "k4_shoal_accent", "1", "1", "0"},
        {"sec_ext_shoal_tile_haptic", "0", "qs_tile_haptic", "1", "1", "0"},
        {"sec_ext_shoal_slider_haptic", "0", "qs_brightness_slider_haptic", "1", "1", "0"},
        {"sec_ext_shoal_slider", "1", "qs_show_brightness_slider", "1", "1", "0"},
        {"sec_ext_shoal_slider_bottom", "1", "qs_brightness_slider_position", "0", "1", "0"},
        {"sec_ext_shoal_auto_pills", "1", "qs_show_auto_brightness", "1", "1", "0"},
        {"sec_ext_shoal_floor", "0", "auto_brightness_min_floor_enabled", "0", "1", "0"},
        {"sec_ext_shoal_weather", "1", "ichthys_qs_header_weather", "1", "1", "0"},
        {"sec_ext_shoal_dock_reserve", "1", "ichthys_qs_media_dock_reserve", "0", "1", "0"},
        {"sec_ext_shoal_dock_custom", "1", "ichthys_qs_media_dock_custom_action", "0", "1", "0"},
        {"sec_ext_shoal_show_edit", "0", "qs_footer_show_edit", "1", "1", "0"},
        {"sec_ext_shoal_notes", "0", "qs_notes_page", "1", "1", "0"},
        {"sec_ext_shoal_clock", "2", "persist.sys.qs_panel_clock", "0", "1", "0"},
    };

    private final String[] row;

    public ShoalQsOptionController(Context context, String key) {
        super(context, key);
        row = rowOf(key);
    }

    static String[] rowOf(String key) {
        for (String[] r : ROWS) if (r[0].equals(key)) return r;
        return null;
    }

    @Override
    public int getAvailabilityStatus() {
        if (row == null) return 3;      // UNSUPPORTED_ON_DEVICE
        if (FLOOR_ROW.equals(row[0]) && !floorUsable()) return 2; // CONDITIONALLY_UNAVAILABLE
        // the clock choice is a device property: only the owner's (the Secure/System options are each user's own)
        return Integer.parseInt(row[1]) == PROP && !OwnerOnly.isOwner(mContext) ? 4 : 0; // DISABLED_FOR_USER : AVAILABLE
    }

    private static final String FLOOR_ROW = "sec_ext_shoal_floor";

    /** The panel is wanted (ShoalQs: the property, unless ShoalGuard turned it off) and a minimum is stored. */
    private boolean floorUsable() {
        try {
            ContentResolver cr = mContext.getContentResolver();
            if (!"shoal".equals(SemSystemProperties.get("persist.sys.qs_panel_style"))
                    || "1".equals(android.provider.Settings.Global.getString(cr, "k4_shoal_forced_off"))) return false;
            String v = android.provider.Settings.System.getString(cr, "auto_brightness_min_floor");
            return v != null && Float.parseFloat(v) > 0f;
        } catch (Throwable t) {
            return false;
        }
    }

    /** "1" / "0" / null (unset) as stored. */
    private String read() {
        try {
            int store = Integer.parseInt(row[1]);
            if (store == PROP) {
                String v = SemSystemProperties.get(row[2]);
                return v == null || v.isEmpty() ? null : v;
            }
            ContentResolver cr = mContext.getContentResolver();
            return store == SECURE ? android.provider.Settings.Secure.getString(cr, row[2])
                    : android.provider.Settings.System.getString(cr, row[2]);
        } catch (Throwable t) {
            return null;
        }
    }

    static boolean checked(String[] row, String stored) {
        String v = stored != null ? stored : row[3];
        // The collapsed clock requires an explicit "1", including after a restore.
        if (Integer.parseInt(row[1]) == PROP) return row[4].equals(v);
        return !"0".equals(v.trim());
    }

    @Override
    public boolean isChecked() {
        return row != null && checked(row, read());
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (row == null) return false;
        // The panel can be switched off on the screen this row is still shown on.
        if (checked && FLOOR_ROW.equals(row[0]) && !floorUsable()) return false;
        String v = checked ? row[4] : row[5];
        try {
            int store = Integer.parseInt(row[1]);
            if (store == SECURE || store == SYSTEM) {
                ContentResolver cr = mContext.getContentResolver();
                boolean accepted = store == SECURE
                        ? android.provider.Settings.Secure.putString(cr, row[2], v)
                        : android.provider.Settings.System.putString(cr, row[2], v);
                // A completed provider call can still leave the old value in place.
                return accepted && v.equals(read());
            }
            if (store != PROP) return false;
            if (!OwnerOnly.isOwner(mContext)) return false;
            SemSystemProperties.set(row[2], v);
            // The property setter is void. Only signal SystemUI after confirming the change.
            if (!v.equals(SemSystemProperties.get(row[2]))) return false;
        } catch (Throwable t) {
            Log.w(TAG, "could not write " + row[2], t);
            return false;
        }

        // The clock choice is saved even if the collapsed row only picks it up on its next attach.
        try {
            if (!android.provider.Settings.Global.putString(mContext.getContentResolver(), "k4_qs_style_restart",
                    String.valueOf(System.currentTimeMillis()))) {
                Log.w(TAG, "SystemUI restart signal rejected");
            }
        } catch (Throwable t) {
            Log.w(TAG, "could not signal SystemUI", t);
        }
        return true;
    }
}
