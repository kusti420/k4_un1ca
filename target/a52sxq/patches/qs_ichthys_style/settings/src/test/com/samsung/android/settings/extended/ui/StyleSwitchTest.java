package com.samsung.android.settings.extended.ui;

import android.os.SemSystemProperties;

/**
 * Host test (settings/src/test/run.sh) of the IchthysOS quick panel switch: off writes an explicit "off" (not ""), on
 * writes "shoal", and only "shoal" reads as on. Use an owner context with independent Secure data
 * and a device-wide Global store.
 */
public final class StyleSwitchTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    public static void main(String[] args) {
        android.content.Context owner = new android.content.Context(0);
        ShoalQsStyleController c = new ShoalQsStyleController(owner, "sec_ext_shoal_qs");
        String p = ShoalQsStyleController.PROP;
        check("persist.sys.qs_panel_style".equals(p), "property name");

        SemSystemProperties.VALUES.clear();
        check(!c.isChecked(), "unset reads as off");
        SemSystemProperties.set(p, "");
        check(!c.isChecked(), "\"\" reads as off");
        SemSystemProperties.set(p, "off");
        check(!c.isChecked(), "\"off\" reads as off");
        SemSystemProperties.set(p, "grid");
        check(!c.isChecked(), "another value reads as off");

        check(c.setChecked(true), "setChecked(true) returns true");
        check("shoal".equals(SemSystemProperties.get(p)), "on writes shoal: " + SemSystemProperties.get(p));
        check(c.isChecked(), "and reads as on");

        check(c.setChecked(false), "setChecked(false) returns true");
        check("off".equals(SemSystemProperties.get(p)), "off writes an explicit off: '" + SemSystemProperties.get(p) + "'");
        check(!c.isChecked(), "and reads as off");

        check(ShoalQsStyleController.isOn("shoal") && !ShoalQsStyleController.isOn("off")
                && !ShoalQsStyleController.isOn("") && !ShoalQsStyleController.isOn(null), "isOn");
        check(android.util.Log.warnings == 0, "successful signal was flagged");
        owner.getContentResolver().reject = "k4_qs_style_restart";
        for (boolean enable : new boolean[]{true, false}) {
            int calls = android.provider.Settings.Global.writes;
            int warnings = android.util.Log.warnings;
            check(c.setChecked(enable) && c.isChecked() == enable, "saved style lost after false");
            check(android.provider.Settings.Global.writes == calls + 1, "restart signal retried");
            check(android.util.Log.warnings == warnings + 1
                    && "SystemUI restart signal unconfirmed".equals(android.util.Log.last), "missing signal warning");
        }
        System.out.println(failures == 0 ? "StyleSwitchTest: ok" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
