package com.samsung.android.settings.extended.ui;

import android.app.AlertDialog;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;

import androidx.picker3.app.SeslColorPickerDialog;
import androidx.preference.Preference;
import androidx.preference.PreferenceScreen;
import androidx.preference.TwoStatePreference;

import com.android.settings.core.BasePreferenceController;
import com.samsung.android.settings.cube.ControlResult;
import com.samsung.android.settings.cube.ControlValue;
import com.samsung.android.settings.cube.Controllable;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;

/**
 * Every row of K4_UN1CA Settings > UI settings > Slim recents (sec_ext_slim_recents_settings.xml) but the main switch:
 * the row key is the Settings.System key SystemUI's Slim recents panel reads (the original's keys and defaults, see
 * SlimRecentsSettings). Switches write 1/0; the other rows open a dialog (a single choice, an app list, a colour)
 * like the hfr / home clock rows, because SecDropDownPreference cannot resolve its item text under this theme.
 */
public class SlimRecentsSettingController extends BasePreferenceController
        implements Preference.OnPreferenceChangeListener {
    private static final String TAG = "SlimRecentsSettings";

    private Preference mPreference;

    public SlimRecentsSettingController(Context context, String key) {
        super(context, key);
    }

    private Locale locale() {
        Locale current = mContext.getResources().getConfiguration().getLocales().get(0);
        return current != null ? current : Locale.ENGLISH;
    }

    private String key() {
        return getPreferenceKey();
    }

    private int get(int def) {
        try {
            return Settings.System.getInt(mContext.getContentResolver(), key(), def);
        } catch (RuntimeException e) {
            return def;
        }
    }

    private String getString() {
        return Settings.System.getString(mContext.getContentResolver(), key());
    }

    // getString also returns null on transport failure. Confirm absence before treating a list as empty.
    private String readApps() {
        String value = getString();
        if (value != null) return value;
        ContentResolver resolver = mContext.getContentResolver();
        try (Cursor cursor = resolver.query(Settings.System.getUriFor(key()), new String[]{"value"}, null, null, null)) {
            if (cursor == null) throw new IllegalStateException("Settings provider unavailable");
            return cursor.moveToFirst() ? cursor.getString(0) : null;
        }
    }

    private boolean failed() {
        Log.w(TAG, "Cannot confirm setting " + key());
        Toast.makeText(mContext, SlimRecentsSettings.tryAgain(locale()), Toast.LENGTH_SHORT).show();
        return false;
    }

    private boolean put(int v) {
        return putString(Integer.toString(v));
    }

    private boolean putString(String v) {
        try {
            if (Settings.System.putString(mContext.getContentResolver(), key(), v)) {
                String saved = SlimRecentsSettings.kind(key()) == SlimRecentsSettings.APPS ? readApps() : getString();
                if (v.equals(saved)) return true;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Settings write or readback failed", e);
        }
        return failed();
    }

    @Override
    public int getAvailabilityStatus() {
        return SlimRecentsSettings.kind(key()) == SlimRecentsSettings.NONE ? 3 : 0;    // UNSUPPORTED_ON_DEVICE : AVAILABLE
    }

    @Override
    public void displayPreference(PreferenceScreen screen) {
        super.displayPreference(screen);
        mPreference = screen.findPreference(key());
        if (mPreference != null) mPreference.setOnPreferenceChangeListener(this);
    }

    @Override
    public void updateState(Preference preference) {
        super.updateState(preference);
        if (preference instanceof TwoStatePreference) {
            ((TwoStatePreference) preference).setChecked(get(SlimRecentsSettings.defaultValue(key())) == 1);
        }
    }

    @Override
    public CharSequence getSummary() {
        String k = key();
        int kind = SlimRecentsSettings.kind(k);
        switch (kind) {
            case SlimRecentsSettings.CHOICE:
                return SlimRecentsSettings.choiceLabel(locale(), k, get(SlimRecentsSettings.defaultValue(k)));
            case SlimRecentsSettings.COLOR:
                return SlimRecentsSettings.colorLabel(locale(), get(SlimRecentsSettings.AUTO_COLOR));
            case SlimRecentsSettings.APPS:
            case SlimRecentsSettings.ICON_PACK:
                try {
                    return kind == SlimRecentsSettings.APPS ? appsSummary() : iconPackSummary();
                } catch (RuntimeException e) {
                    return SlimRecentsSettings.tryAgain(locale());
                }
            default:
                return null;
        }
    }

    @Override
    public boolean onPreferenceChange(Preference preference, Object value) {
        return value instanceof Boolean && put((Boolean) value ? 1 : 0);
    }

    @Override
    public boolean handlePreferenceTreeClick(Preference preference) {
        if (preference == null || !key().equals(preference.getKey())) return false;
        Context c = preference.getContext();
        switch (SlimRecentsSettings.kind(key())) {
            case SlimRecentsSettings.CHOICE:
                choiceDialog(c);
                return true;
            case SlimRecentsSettings.COLOR:
                colorDialog(c);
                return true;
            case SlimRecentsSettings.APPS:
                appsDialog(c);
                return true;
            case SlimRecentsSettings.ICON_PACK:
                iconPackDialog(c);
                return true;
            default:
                return false;
        }
    }

    private void refresh() {
        if (mPreference != null) {
            updateState(mPreference);
            mPreference.setSummary(getSummary());
        }
    }

    // --- single choice ---------------------------------------------------------------------------------------------------

    private void choiceDialog(Context c) {
        final String k = key();
        final int[] values = SlimRecentsSettings.choiceValues(k);
        String[] labels = new String[values.length];
        Locale currentLocale = locale();
        for (int i = 0; i < values.length; i++) labels[i] = SlimRecentsSettings.choiceLabel(currentLocale, k, values[i]);
        int current = SlimRecentsSettings.indexOf(values, get(SlimRecentsSettings.defaultValue(k)));
        new AlertDialog.Builder(c)
                .setTitle(mPreference != null ? mPreference.getTitle() : null)
                .setSingleChoiceItems(labels, current, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which >= 0 && which < values.length) put(values[which]);
                        d.dismiss();
                        refresh();
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    // --- colours (SystemSettingColorPickerPreference on IchthysOS) --------------------------------------------------------

    private void colorDialog(final Context c) {
        String[] items = {SlimRecentsSettings.colorLabel(locale(), SlimRecentsSettings.AUTO_COLOR),
                SlimRecentsSettings.chooseColor(locale())};
        new AlertDialog.Builder(c)
                .setTitle(mPreference != null ? mPreference.getTitle() : null)
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        d.dismiss();
                        if (which == 0) {
                            put(SlimRecentsSettings.AUTO_COLOR);
                            refresh();
                        } else {
                            colorPicker(c);
                        }
                    }
                })
                .show();
    }

    private void colorPicker(Context c) {
        int current = get(SlimRecentsSettings.AUTO_COLOR);
        try {
            new SeslColorPickerDialog(c, new SeslColorPickerDialog.OnColorSetListener() {
                @Override
                public void onColorSet(int color) {
                    put(color | 0xFF000000);
                    refresh();
                }
            }, SlimRecentsSettings.isAuto(current) ? 0xFFFFFFFF : current, new int[0], false).show();
        } catch (Throwable t) {
            Log.w(TAG, "colour picker", t);
        }
    }

    // --- app lists (slim_recents_blacklist_values: packages; recent_app_sidebar_content: activities) ---------------------

    private static final class App {
        String pkg;
        String component;
        CharSequence label;
    }

    private List<App> launchableApps() {
        PackageManager pm = mContext.getPackageManager();
        Intent main = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER);
        List<App> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (ResolveInfo ri : pm.queryIntentActivities(main, 0)) {
            App a = new App();
            a.pkg = ri.activityInfo.packageName;
            a.component = new ComponentName(a.pkg, ri.activityInfo.name).flattenToShortString();
            a.label = ri.loadLabel(pm);
            if (seen.add(SlimRecentsSettings.sidebar(key()) ? a.component : a.pkg)) out.add(a);
        }
        Collections.sort(out, (x, y) -> String.valueOf(x.label).compareToIgnoreCase(String.valueOf(y.label)));
        return out;
    }

    private String id(App a) {
        return SlimRecentsSettings.sidebar(key()) ? a.component : a.pkg;
    }

    private CharSequence appsSummary() {
        List<String> chosen = SlimRecentsSettings.split(readApps());
        PackageManager pm = mContext.getPackageManager();
        List<String> names = new ArrayList<>();
        for (String s : chosen) {
            try {
                ComponentName cn = s.indexOf('/') > 0 ? ComponentName.unflattenFromString(s) : null;
                names.add(String.valueOf(cn != null ? pm.getActivityInfo(cn, 0).loadLabel(pm)
                        : pm.getApplicationInfo(s, 0).loadLabel(pm)));
            } catch (Exception e) {
                names.add(s);
            }
        }
        return SlimRecentsSettings.listSummary(locale(), names);
    }

    private void appsDialog(Context c) {
        final String original;
        final List<App> apps;
        try {
            original = readApps();
            apps = launchableApps();
        } catch (RuntimeException e) {
            failed();
            return;
        }
        final List<String> chosen = SlimRecentsSettings.split(original);
        String[] labels = new String[apps.size()];
        final boolean[] checked = new boolean[apps.size()];
        for (int i = 0; i < labels.length; i++) {
            labels[i] = String.valueOf(apps.get(i).label);
            checked[i] = chosen.contains(id(apps.get(i)));
        }
        new AlertDialog.Builder(c)
                .setTitle(mPreference != null ? mPreference.getTitle() : null)
                .setMultiChoiceItems(labels, checked, new DialogInterface.OnMultiChoiceClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which, boolean isChecked) {
                        checked[which] = isChecked;
                    }
                })
                .setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        List<String> ids = new ArrayList<>();
                        for (int i = 0; i < checked.length; i++) {
                            if (checked[i]) ids.add(id(apps.get(i)));
                        }
                        // A newer selection or an unreadable provider must not be overwritten by this dialog.
                        try {
                            if (!Objects.equals(original, readApps())) {
                                failed();
                                refresh();
                                return;
                            }
                        } catch (RuntimeException e) {
                            failed();
                            return;
                        }
                        putString(SlimRecentsSettings.merge(chosen, ids, idsOf(apps)));
                        refresh();
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private List<String> idsOf(List<App> apps) {
        List<String> out = new ArrayList<>();
        for (App a : apps) out.add(id(a));
        return out;
    }

    // --- icon pack (slim_recents_icon_pack) ------------------------------------------------------------------------------

    private List<String[]> iconPacks() {
        PackageManager pm = mContext.getPackageManager();
        List<String[]> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (String action : SlimRecentsSettings.ICON_PACK_ACTIONS) {
            for (ResolveInfo ri : pm.queryIntentActivities(new Intent(action), PackageManager.GET_META_DATA)) {
                String pkg = ri.activityInfo.packageName;
                if (seen.add(pkg)) out.add(new String[] {pkg, String.valueOf(ri.activityInfo.applicationInfo.loadLabel(pm))});
            }
        }
        Collections.sort(out, (x, y) -> x[1].compareToIgnoreCase(y[1]));
        return out;
    }

    private CharSequence iconPackSummary() {
        String pack = getString();
        if (pack == null || pack.isEmpty()) return SlimRecentsSettings.defaultIcons(locale());
        try {
            PackageManager pm = mContext.getPackageManager();
            return pm.getApplicationInfo(pack, 0).loadLabel(pm);
        } catch (Exception e) {
            return pack;
        }
    }

    private void iconPackDialog(Context c) {
        final List<String[]> packs;
        final String current;
        try {
            current = getString();
            packs = iconPacks();
        } catch (RuntimeException e) {
            failed();
            return;
        }
        String[] labels = new String[packs.size() + 1];
        labels[0] = SlimRecentsSettings.defaultIcons(locale());
        int checked = 0;
        for (int i = 0; i < packs.size(); i++) {
            labels[i + 1] = packs.get(i)[1];
            if (packs.get(i)[0].equals(current)) checked = i + 1;
        }
        new AlertDialog.Builder(c)
                .setTitle(mPreference != null ? mPreference.getTitle() : null)
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        putString(which <= 0 ? "" : packs.get(which - 1)[0]);
                        d.dismiss();
                        refresh();
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    // BasePreferenceController / Sliceable leave these abstract in this (R8-processed) SecSettings.

    @Override
    public Intent getLaunchIntent() {
        return null;
    }

    @Override
    public int getSliceHighlightMenuRes() {
        return 0;
    }

    @Override
    public String getStatusText() {
        return null;
    }

    @Override
    public ControlValue getValue() {
        return null;
    }

    @Override
    public boolean isControllable() {
        return false;
    }

    @Override
    public Controllable.ControllableType needUserInteraction(Object value) {
        return Controllable.ControllableType.NO_INTERACTION;
    }

    @Override
    public boolean runDefaultAction() {
        return false;
    }

    @Override
    public ControlResult setValue(ControlValue value) {
        return null;
    }
}
