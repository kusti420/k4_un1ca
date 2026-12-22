package com.samsung.android.settings.extended;

/** Host test of the master switch's rules (no Android: the property store is the stub SemSystemProperties). */
public class AbyssEnableControllerTest {
    static int fails;

    static void check(String what, boolean ok) {
        if (!ok) {
            fails++;
            System.out.println("FAIL " + what);
        }
    }

    public static void main(String[] a) {
        android.content.Context context = new android.content.Context();
        AbyssEnableController c = new AbyssEnableController(context, "sec_ext_abyss_enabled");
        java.util.Map<String, String> p = android.os.SemSystemProperties.STORE;
        check("missing user service", !c.setChecked(true) && p.isEmpty());
        context.fail = true;
        check("failed user lookup", !c.setChecked(true) && p.isEmpty());
        context.fail = false;
        context.users = new android.os.UserManager();
        check("secondary cannot arm", !c.setChecked(true) && p.isEmpty());
        p.put(AbyssEnableController.PROP, "1");
        check("secondary cannot disarm", !c.setChecked(false)
                && "1".equals(p.get(AbyssEnableController.PROP)));
        check("secondary switch disabled", c.getAvailabilityStatus() == 5 && !c.isChecked());
        p.clear();
        context.users.system = true;
        context.users.foreground = true;
        for (int i = 0; i < 20; i++) {
            check("ready before switch", c.getAvailabilityStatus() == 0);
            android.app.ActivityManager.current = 10;
            check("pending switch cannot arm", !c.setChecked(true) && p.isEmpty());
            p.put(AbyssEnableController.PROP, "1");
            check("pending switch cannot disarm", !c.setChecked(false)
                    && "1".equals(p.get(AbyssEnableController.PROP)));
            check("switch disabled while leaving", !c.isChecked() && c.getAvailabilityStatus() == 5);
            android.app.ActivityManager.current = 0;
            context.users.foreground = false;
            check("pending return cannot disarm", !c.setChecked(false)
                    && "1".equals(p.get(AbyssEnableController.PROP)));
            p.clear();
            check("pending return cannot arm", !c.setChecked(true) && p.isEmpty());
            context.users.foreground = true;
            android.app.ActivityManager.fail = true;
            check("failed current user query", !c.setChecked(true) && p.isEmpty());
            android.app.ActivityManager.fail = false;
            p.clear();
            android.os.SemSystemProperties.afterRead = () -> android.app.ActivityManager.current = 10;
            check("switch during read cannot arm", !c.setChecked(true) && p.isEmpty());
            android.app.ActivityManager.current = 0;
            p.put(AbyssEnableController.PROP, "1");
            check("switch during read cannot disarm", !c.setChecked(false)
                    && "1".equals(p.get(AbyssEnableController.PROP)));
            android.os.SemSystemProperties.afterRead = null;
            android.app.ActivityManager.current = 0;
            p.clear();
        }
        check("owner switch available", c.getAvailabilityStatus() == 0);
        check("never written: off", !c.isChecked());
        check("off on a never-written switch succeeds", c.setChecked(false));
        check("... and writes nothing (no property on a phone that never used Abyss)", p.isEmpty());
        check("on", c.setChecked(true) && "1".equals(p.get("persist.abyss.enabled")) && c.isChecked());
        check("off writes 0 (init's disarm trigger)",
                c.setChecked(false) && "0".equals(p.get("persist.abyss.enabled")) && !c.isChecked());
        check("on again", c.setChecked(true) && c.isChecked());
        for (String v : new String[] {"", "0", "true", "2", " 1"}) {
            check("'" + v + "' is off", !AbyssEnableController.checked(v));
        }
        check("null is off", !AbyssEnableController.checked(null));
        android.os.SemSystemProperties.FAIL = true;
        p.put("persist.abyss.enabled", "0");
        check("a refused write reports failure and the switch stays off", !c.setChecked(true) && !c.isChecked());
        android.os.SemSystemProperties.FAIL = false;
        System.out.println("AbyssEnableController: " + (fails == 0 ? "all checks passed" : fails + " FAILED"));
        System.exit(fails == 0 ? 0 : 1);
    }
}
