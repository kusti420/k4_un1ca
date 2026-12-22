package com.samsung.android.settings.extended.ui;

import android.app.AlertDialog;
import android.content.Context;
import android.os.SemSystemProperties;
import android.provider.Settings;

/** Host test of RecentsStyleController (run.sh): on = "slim", off = the explicit "off", never "". */
public final class ControllerTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    // One launchable app, another saved but temporarily invisible to this profile.
    private static void appLists() throws Exception {
        Context context = new Context();
        java.lang.reflect.Method open = SlimRecentsSettingController.class.getDeclaredMethod("appsDialog", Context.class);
        open.setAccessible(true);
        for (String key : new String[]{SlimRecentsSettings.BLACKLIST, SlimRecentsSettings.SIDEBAR_CONTENT}) {
            SlimRecentsSettingController controller = new SlimRecentsSettingController(context, key);
            String hidden = SlimRecentsSettings.sidebar(key) ? "hidden/.Main" : "hidden";
            Settings.System.value = hidden;
            Settings.System.writes = 0;
            Settings.System.failRead = true;
            AlertDialog.save = null;
            open.invoke(controller, context);
            Settings.System.failRead = false;
            if (AlertDialog.save != null) AlertDialog.save.onClick(null, -1);
            check(Settings.System.writes == 0 && hidden.equals(Settings.System.value),
                    key + " failed read allowed OK to erase an invisible app");

            Settings.System.value = hidden;
            open.invoke(controller, context);
            Settings.System.value = hidden + "|" + hidden + "2";
            AlertDialog.save.onClick(null, -1);
            check(Settings.System.value.endsWith("2"), key + " stale dialog erased a newer selection");

            Settings.System.value = hidden;
            open.invoke(controller, context);
            Settings.System.writes = 0;
            Settings.System.failRead = true;
            AlertDialog.save.onClick(null, -1);
            Settings.System.failRead = false;
            check(Settings.System.writes == 0, key + " saved without a successful recheck");

            Settings.System.nullRead = true;
            android.content.ContentResolver.unavailable = true;
            AlertDialog.save = null;
            open.invoke(controller, context);
            check(AlertDialog.save == null, key + " provider null must not open");
            check(SlimRecentsSettings.tryAgain(java.util.Locale.ENGLISH).equals(controller.getSummary()),
                    key + " unavailable summary must not say None");
            android.content.ContentResolver.unavailable = false;
            check(hidden.equals(controller.getSummary()), key + " restored app missing from fallback summary");
            open.invoke(controller, context);
            AlertDialog.toggle.onClick(null, 0, true);
            int notices = android.widget.Toast.notices;
            AlertDialog.save.onClick(null, -1);
            String visible = SlimRecentsSettings.sidebar(key) ? "visible/.Main" : "visible";
            check((hidden + "|" + visible).equals(Settings.System.value), key + " fallback preserves hidden app");
            check(android.widget.Toast.notices == notices, key + " false failure after verified fallback save");
            open.invoke(controller, context);
            Settings.System.value = hidden;
            AlertDialog.save.onClick(null, -1);
            check(hidden.equals(Settings.System.value), key + " stale dialog erased newer fallback selection");
            Settings.System.nullRead = false;

            Settings.System.value = null;
            AlertDialog.save = null;
            open.invoke(controller, context);
            check(AlertDialog.save != null, key + " unset should open");
            check("None".equals(controller.getSummary()), key + " unset summary");
            AlertDialog.toggle.onClick(null, 0, true);
            AlertDialog.save.onClick(null, -1);
            check(visible.equals(Settings.System.value), key + " first edit");
            Settings.System.value = hidden + "|" + visible;
            open.invoke(controller, context);
            check(AlertDialog.selected[0], key + " restored checkmark");
            AlertDialog.toggle.onClick(null, 0, false);
            AlertDialog.save.onClick(null, -1);
            check(hidden.equals(Settings.System.value), key + " remove visible only");

            open.invoke(controller, context);
            AlertDialog.toggle.onClick(null, 0, true);
            Settings.System.reject = true;
            int before = android.widget.Toast.notices;
            AlertDialog.save.onClick(null, -1);
            Settings.System.reject = false;
            check(hidden.equals(Settings.System.value) && android.widget.Toast.notices > before,
                    key + " rejected edit keeps hidden entry and shows feedback");
        }
    }

    private static void switches() {
        SlimRecentsSettingController controller =
                new SlimRecentsSettingController(new Context(), SlimRecentsSettings.MEM);
        Settings.System.value = "0";
        Settings.System.reject = true;
        check(!controller.onPreferenceChange(null, true), "rejected write accepted by toggle");
        Settings.System.reject = false;
        Settings.System.drop = true;
        check(!controller.onPreferenceChange(null, true), "dropped write accepted by toggle");
        Settings.System.drop = false;
        Settings.System.failWrite = true;
        try {
            check(!controller.onPreferenceChange(null, true), "exception accepted by toggle");
        } catch (SecurityException e) {
            check(false, "write exception escaped into Settings");
        }
        Settings.System.failWrite = false;
        check(controller.onPreferenceChange(null, true) && "1".equals(Settings.System.value), "enable");
        check(controller.onPreferenceChange(null, false) && "0".equals(Settings.System.value), "disable");
    }

    public static void main(String[] args) throws Exception {
        appLists();
        switches();
        RecentsStyleController c = new RecentsStyleController(null, "sec_ext_slim_recents");
        String p = RecentsStyleController.PROP;
        check("persist.sys.recents_style".equals(p), "the property is persist.sys.recents_style, got " + p);
        check(!c.isChecked(), "unset = off");
        c.setChecked(true);
        check("slim".equals(SemSystemProperties.PROPS.get(p)) && c.isChecked(), "on writes slim");
        c.setChecked(false);
        check("off".equals(SemSystemProperties.PROPS.get(p)), "off writes \"off\", got \"" + SemSystemProperties.PROPS.get(p) + "\"");
        check(!"".equals(SemSystemProperties.PROPS.get(p)), "off never writes the empty string");
        check(!c.isChecked(), "off reads as off");
        for (String v : new String[] {"", "off", "Slim", "stock", "0", " "}) {
            SemSystemProperties.PROPS.put(p, v);
            check(!c.isChecked(), "\"" + v + "\" reads as off");
        }
        if (failures > 0) {
            System.out.println(failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("ControllerTest ok");
    }
}
