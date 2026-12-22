package com.samsung.android.settings.extended.ui;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.os.SemSystemProperties;
import android.os.UserManager;
import android.provider.Settings;
import android.util.Log;

import java.util.Objects;

import com.android.settings.core.TogglePreferenceController;

/**
 * K4_UN1CA Settings > UI settings > "IchthysOS quick panel (experimental)" (patch qs_ichthys_style, fragment
 * settings.sh). On = persist.sys.qs_panel_style "shoal", off = "off" (an explicit value rather than "", so there is no
 * doubt about an empty persist value surviving a restart; every reader compares to "shoal", so "off", "" and unset
 * all mean off). SystemUI chooses the panel when SecQSPanelCompose is
 * attached at SystemUI start, so the property alone does nothing until SystemUI restarts. This then bumps
 * Settings.Global k4_qs_style_restart, which ShoalQs observes; SystemUI restarts itself (it is persistent, init brings
 * it straight back). forceStopPackage is not used: ActivityManager refuses it for a persistent process.
 * <p>
 * SystemUI's crash-loop breaker (ShoalGuard) turns the panel off with Settings.Global k4_shoal_forced_off = 1 when
 * SystemUI keeps dying with it on (it may not be allowed to clear the property itself). The switch then shows off;
 * turning it on (or off) deletes the key.
 */
public class ShoalQsStyleController extends TogglePreferenceController {
    private static final String TAG = "ShoalQsStyle";
    static final String PROP = "persist.sys.qs_panel_style";
    static final String ON = "shoal", OFF = "off";

    /** The property value the switch writes. */
    static String valueFor(boolean checked) {
        return checked ? ON : OFF;
    }

    /** Whether a property value means on ("off", "" and unset are off). */
    static boolean isOn(String value) {
        return ON.equals(value);
    }

    public ShoalQsStyleController(Context context, String key) {
        super(context, key);
    }

    // The style, restart signal and crash guard are shared by the device. Only the
    // owner can pair a change with the same user's Secure shade backup and restore.
    private boolean canChangeStyle() {
        UserManager users = mContext.getSystemService(UserManager.class);
        return users != null && users.isSystemUser();
    }

    @Override
    public int getAvailabilityStatus() {
        return canChangeStyle() ? 0 : 4;  // AVAILABLE or DISABLED_FOR_USER
    }

    @Override
    public boolean isChecked() {
        return isOn(SemSystemProperties.get(PROP)) && !forcedOff();
    }

    /** Settings.Global: "1" = SystemUI turned the panel off after repeated crashes (ShoalGuard.FORCED_OFF). */
    private static final String FORCED_OFF = "k4_shoal_forced_off";

    private boolean forcedOff() {
        try {
            return "1".equals(android.provider.Settings.Global.getString(mContext.getContentResolver(), FORCED_OFF));
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    public boolean setChecked(boolean checked) {
        if (!canChangeStyle()) return false;
        try {
            if (checked) {
                if (!enableShade()) return false;
            } else {
                // ShoalSplit enforces together mode until the property switches off.
                SemSystemProperties.set(PROP, OFF);
                if (!OFF.equals(SemSystemProperties.get(PROP))) return false;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "could not change the panel", e);
            return false;
        }
        if (!checked) {
            try {
                restoreShade();
                if (forcedOff()) android.provider.Settings.Global.putString(mContext.getContentResolver(), FORCED_OFF, null);
            } catch (RuntimeException e) {
                // The panel is already off. SystemUI retries a pending restore on startup.
                Log.w(TAG, "could not finish restoring the shade", e);
            }
        }
        try {
            // SystemUI (ShoalQs.watchStyle) observes this key and restarts itself so the chosen panel is attached.
            if (!android.provider.Settings.Global.putString(mContext.getContentResolver(), "k4_qs_style_restart",
                    String.valueOf(System.currentTimeMillis()))) {
                // A failed reply can follow delivery. Keep the saved choice and avoid a duplicate restart.
                Log.w(TAG, "SystemUI restart signal unconfirmed");
            }
        } catch (Throwable t) {
            Log.w(TAG, "could not signal SystemUI; the panel switches on the next restart", t);
        }
        return true;
    }

    /** Samsung's split shade (notifications and QS on separate pulls); IchthysOS has one shade with a collapsed row. */
    private static final String SPLIT = "split_quick_panel";
    /**
     * Our copy of the user's SPLIT value from before the panel was turned on ("default" = it was unset). While the panel
     * is on SystemUI keeps SPLIT at 0 and stores what something else tried to set here instead (ShoalSplit).
     */
    private static final String PREV_SPLIT = "k4_shoal_prev_split";
    private static final String SEEDED = "k4_shoal_seeded";

    private boolean enableShade() {
        android.content.ContentResolver cr = mContext.getContentResolver();
        String oldStyle = SemSystemProperties.get(PROP);
        String split = readSecure(cr, SPLIT);
        String prev = readSecure(cr, PREV_SPLIT);
        // Only 0 is forced by Shoal. A separate Samsung shade supersedes an old together-mode backup.
        String backup = split == null ? "default" : split;
        boolean save = prev == null || ("1".equals(split) && "0".equals(prev));
        boolean attempted = false;
        boolean enabled = false;
        try {
            if (save && (!Settings.Secure.putString(cr, PREV_SPLIT, backup)
                    || !backup.equals(readSecure(cr, PREV_SPLIT)))) return false;
            // Keep the crash guard in place until the layout and property are ready.
            attempted = true;
            if (!Settings.Secure.putInt(cr, SPLIT, 0) || !"0".equals(readSecure(cr, SPLIT))) return false;
            enabled = commitStyle(cr);
        } finally {
            if (!enabled) rollbackShade(cr, oldStyle, split, save ? backup : null, attempted);
        }
        if (!enabled) return false;
        try {
            seedTiles(cr);
        } catch (Throwable t) {
            Log.w(TAG, "could not seed tiles", t);
        }
        return true;
    }

    private boolean commitStyle(android.content.ContentResolver cr) {
        SemSystemProperties.set(PROP, ON);
        if (!ON.equals(SemSystemProperties.get(PROP))) return false;
        if (!"1".equals(android.provider.Settings.Global.getString(cr, FORCED_OFF))) return true;
        return android.provider.Settings.Global.putString(cr, FORCED_OFF, null)
                && !"1".equals(android.provider.Settings.Global.getString(cr, FORCED_OFF));
    }

    private void rollbackShade(ContentResolver cr, String oldStyle, String split, String backup, boolean attempted) {
        try {
            if (!oldStyle.equals(SemSystemProperties.get(PROP))) SemSystemProperties.set(PROP, oldStyle);
        } finally {
            // Preserve a pending backup from before this attempt. A failed write may still have stored 0.
            if (attempted && !"0".equals(split) && "0".equals(readSecure(cr, SPLIT))) {
                if (!Settings.Secure.putString(cr, SPLIT, split)) {
                    Log.w(TAG, "Could not roll back shade mode");
                }
            }
            if (backup != null) clearBackup(cr, backup, split);
        }
    }

    private static void clearBackup(ContentResolver cr, String backup, String restored) {
        // Retry one dropped deletion only while both values still belong to this restore.
        for (int attempt = 0; attempt < 2; attempt++) {
            if (!Objects.equals(restored, readSecure(cr, SPLIT)) || !backup.equals(readSecure(cr, PREV_SPLIT))) return;
            try {
                if (Settings.Secure.putString(cr, PREV_SPLIT, null) && readSecure(cr, PREV_SPLIT) == null) return;
            } catch (RuntimeException e) {
                if (attempt != 0) throw e;
            }
        }
        Log.w(TAG, "Shade backup cleanup pending");
    }

    // A cached null can mean either an unset setting or a failed provider call.
    // Confirm an empty result or a cleared (null) value. Blank strings are deliberate user choices.
    private static String readSecure(ContentResolver cr, String key) {
        try (Cursor cursor = cr.query(Settings.Secure.getUriFor(key), new String[]{"value"}, null, null, null)) {
            if (cursor != null) {
                int count = cursor.getCount();
                if (count == 0) return null;
                if (count == 1 && cursor.moveToFirst()) return cursor.getString(0);
            }
            throw new IllegalStateException("Could not read " + key);
        }
    }

    private void seedTiles(ContentResolver cr) {
        if (Settings.Secure.getString(cr, SEEDED) != null || readSecure(cr, SEEDED) != null) return;
        String[] keys = {"k4_shoal_big_tiles", "k4_shoal_junctions"};
        String[] values = {"Wifi,Bluetooth,MobileData,Flashlight", "RotationLock"};
        String pending = "k4_shoal_seed_pending";
        String[] before = {readSecure(cr, keys[0]), readSecure(cr, keys[1])};
        // Either key alone can be a restored layout, even if it matches our default.
        // Record ownership before writing so a failed rollback can resume on the next enable.
        boolean resume = "1".equals(readSecure(cr, pending));
        if (before[0] == null && before[1] == null && !resume) {
            if (!Settings.Secure.putString(cr, pending, "1") || !"1".equals(readSecure(cr, pending)))
                throw new IllegalStateException("Could not start tile setup");
            resume = true;
        }
        if (resume) {
            if ((before[0] == null || values[0].equals(before[0]))
                    && (before[1] == null || values[1].equals(before[1])))
                writeDefaults(cr, keys, values, before, pending);
            if (!Settings.Secure.putString(cr, pending, null) || readSecure(cr, pending) != null)
                throw new IllegalStateException("Could not finish tile setup");
        }
        // Keep a complete layout even if the marker fails. The next enable retries just the marker.
        if (!Settings.Secure.putString(cr, SEEDED, "1") || !"1".equals(readSecure(cr, SEEDED)))
            Log.w(TAG, "Could not mark tiles initialized");
    }

    private static void writeDefaults(ContentResolver cr, String[] keys, String[] values,
            String[] before, String pending) {
        int attempted = -1;
        try {
            for (int i = 0; i < keys.length; i++) {
                if (before[i] != null) continue;
                if (readSecure(cr, keys[i]) != null) throw new IllegalStateException("Layout changed during setup");
                attempted = i;
                if (!Settings.Secure.putString(cr, keys[i], values[i]) || !values[i].equals(readSecure(cr, keys[i])))
                    throw new IllegalStateException("Could not seed " + keys[i]);
            }
        } catch (RuntimeException failure) {
            // A write can throw after storing. Undo only our own values.
            for (int i = attempted; i >= 0; i--) {
                if (before[i] != null) continue;
                try {
                    if (!values[i].equals(readSecure(cr, keys[i]))) continue;
                    if (!Settings.Secure.putString(cr, keys[i], null) || readSecure(cr, keys[i]) != null)
                        Log.w(TAG, "Could not undo seed for " + keys[i]);
                } catch (RuntimeException e) {
                    Log.w(TAG, "Could not undo seed for " + keys[i], e);
                }
            }
            // A clean rollback relinquishes ownership before an import or manual edit.
            try {
                if (readSecure(cr, keys[0]) == null && readSecure(cr, keys[1]) == null
                        && (!Settings.Secure.putString(cr, pending, null) || readSecure(cr, pending) != null))
                    Log.w(TAG, "Could not clear pending tile setup");
            } catch (RuntimeException e) {
                Log.w(TAG, "Could not clear pending tile setup", e);
            }
            throw failure;
        }
    }

    private void restoreShade() {
        ContentResolver cr = mContext.getContentResolver();
        String prev = readSecure(cr, PREV_SPLIT);
        if (prev == null) return;
        String current = readSecure(cr, SPLIT);
        // A reset or separate shade belongs to Samsung. SystemUI retries a failed restore on startup.
        String restored = "0".equals(current) ? ("default".equals(prev) ? "1" : prev) : current;
        if (!Objects.equals(current, restored) && !Settings.Secure.putString(cr, SPLIT, restored)) return;
        clearBackup(cr, prev, restored);
    }
}
