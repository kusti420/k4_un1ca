package com.android.providers.settings;

import java.util.Arrays;
import java.util.List;

/** Host test of K4ReadGate's decisions (prefix and exact-name match, caller classes, list filtering). */
public final class GateTest {
    private static int failures;

    private static void check(String what, boolean ok) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    public static void main(String[] args) {
        // names
        for (String k : new String[] {"k4_shoal_accent", "k4_", "ichthys_theme_font_text", "qs_notes_page",
                "qs_notes_", "qqs_tiles_rows", "qs_tile_haptic", "qs_brightness_slider_haptic",
                "qs_brightness_slider_shape", "qs_footer_show_edit", "auto_brightness_min_floor",
                "auto_brightness_min_floor_enabled", "qs_show_auto_brightness", "qs_show_brightness_slider",
                "qs_brightness_slider_position"}) {
            check("gated " + k, K4ReadGate.isGated(k));
        }
        check("exact list is 10 names", K4ReadGate.EXACT.length == 10);
        for (String k : new String[] {null, "", "screen_brightness", "screen_brightness_mode", "qs_tiles",
                "qqs_tiles", "qqs_tiles_rows2", "auto_brightness", "auto_brightness_min", "xk4_a", "K4_a",
                "ichthys", "qs_notes", "qs_brightness_slider", "my_k4_key", "qs_show_brightness_slider_x"}) {
            check("not gated " + k, !K4ReadGate.isGated(k));
        }
        // callers: uid, systemApp, platformSigned -> untrusted?
        check("root", !K4ReadGate.isUntrusted(0, false, false));
        check("system", !K4ReadGate.isUntrusted(1000, false, false));
        check("shell (settings command, adb)", !K4ReadGate.isUntrusted(2000, false, false));
        check("system uid, user 10", !K4ReadGate.isUntrusted(1001000, false, false));
        check("last privileged uid", !K4ReadGate.isUntrusted(9999, false, false));
        check("plain app", K4ReadGate.isUntrusted(10123, false, false));
        check("plain app, user 10", K4ReadGate.isUntrusted(1010123, false, false));
        check("first app uid", K4ReadGate.isUntrusted(10000, false, false));
        check("system app (SystemUI/Settings, uid >= 10000)", !K4ReadGate.isUntrusted(10086, true, false));
        check("platform-signed app", !K4ReadGate.isUntrusted(10086, false, true));
        check("both flags", !K4ReadGate.isUntrusted(10086, true, true));
        check("unknown caller (negative uid) is not privileged", K4ReadGate.isUntrusted(-1, false, false));
        // decision
        check("app reads gated key: hidden", K4ReadGate.hides("k4_shoal_accent", true));
        check("app reads ordinary key: visible", !K4ReadGate.hides("screen_brightness", true));
        check("system reads gated key: visible", !K4ReadGate.hides("k4_shoal_accent", false));
        check("app reads null name: visible", !K4ReadGate.hides(null, true));
        // list filtering
        List<String> all = Arrays.asList("a", "k4_x", "b", "ichthys_y", "qs_notes_z", "qqs_tiles_rows", "c");
        check("no begin: same list", K4ReadGate.filterNames(all) == all);
        K4ReadGate.begin(false);
        check("begin(false): same list", K4ReadGate.filterNames(all) == all);
        K4ReadGate.begin(true);
        check("begin(true): filtered", K4ReadGate.filterNames(all).equals(Arrays.asList("a", "b", "c")));
        check("original list untouched", all.size() == 7);
        K4ReadGate.end();
        check("after end: same list", K4ReadGate.filterNames(all) == all);
        K4ReadGate.begin(true);
        K4ReadGate.begin(false);
        check("begin(false) clears", K4ReadGate.filterNames(all) == all);
        check("null list", K4ReadGate.filterNames(null) == null);
        // settings_change_history
        for (String k : new String[] {"sec_ext_shoal_qs", "sec_ext_native_blur", "sec_ext_gphotos", "sec_ext_zram_zstd",
                "sec_ext_shade_anim", "sec_ext_slim_recents", "sec_ext_oneui6_volume", "k4_x", "ichthys_y",
                "abyss_a", "top_level_extended", "qqs_tiles_rows"}) {
            check("rom pref " + k, K4ReadGate.isRomPreferenceKey(k));
        }
        for (String k : new String[] {null, "", "sec_high_refresh_rate", "screen_brightness", "dark_mode",
                "sec_extra", "my_sec_ext_x", "top_level"}) {
            check("stock pref " + k, !K4ReadGate.isRomPreferenceKey(k));
        }
        check("history key", K4ReadGate.isHistoryKey("settings_change_history") && !K4ReadGate.isHistoryKey(null)
                && !K4ReadGate.isHistoryKey("settings_change_history2"));
        String a = "1|dark_mode|com.android.settings", r = "2|sec_ext_shoal_qs|com.android.settings",
                b = "3|sec_high_refresh_rate|com.android.settings", r2 = "4|k4_x|com.android.settings";
        check("scrub null", K4ReadGate.scrubHistory(null) == null);
        check("scrub empty", "".equals(K4ReadGate.scrubHistory("")));
        check("scrub single stock: same instance", K4ReadGate.scrubHistory(a) == a);
        check("scrub single rom: empty", "".equals(K4ReadGate.scrubHistory(r)));
        check("scrub stock list: same instance", K4ReadGate.scrubHistory(a + ";" + b) == a + ";" + b
                || K4ReadGate.scrubHistory(a + ";" + b).equals(a + ";" + b));
        String stock = a + ";" + b;
        check("scrub stock list identity", K4ReadGate.scrubHistory(stock) == stock);
        check("rom first", (b).equals(K4ReadGate.scrubHistory(r + ";" + b)));
        check("rom last", (a).equals(K4ReadGate.scrubHistory(a + ";" + r)));
        check("rom middle", (a + ";" + b).equals(K4ReadGate.scrubHistory(a + ";" + r + ";" + b)));
        check("two rom in a row", (a + ";" + b).equals(K4ReadGate.scrubHistory(a + ";" + r + ";" + r2 + ";" + b)));
        check("only rom entries", "".equals(K4ReadGate.scrubHistory(r + ";" + r2)));
        check("alternating", (a + ";" + b).equals(K4ReadGate.scrubHistory(r + ";" + a + ";" + r2 + ";" + b + ";" + r)));
        check("trailing ; kept (stock)", (a + ";").equals(K4ReadGate.scrubHistory(a + ";")));
        check("trailing ; after rom", (a + ";").equals(K4ReadGate.scrubHistory(a + ";" + r + ";")));
        check("leading ; kept", (";" + a).equals(K4ReadGate.scrubHistory(";" + a)));
        check("empty entry between kept", (a + ";;" + b).equals(K4ReadGate.scrubHistory(a + ";;" + r + ";" + b)));
        check("malformed no pipe kept", ("junk;" + a).equals(K4ReadGate.scrubHistory("junk;" + r + ";" + a)));
        check("malformed one field kept", ("5;" + a).equals(K4ReadGate.scrubHistory("5;" + a)));
        check("no package: still scrubbed", (a).equals(K4ReadGate.scrubHistory("9|sec_ext_x;" + a)));
        check("no package stock kept", "9|dark_mode".equals(K4ReadGate.scrubHistory("9|dark_mode")));
        check("key must be field 1 only", ("9|dark_mode|sec_ext_pkg").equals(K4ReadGate.scrubHistory("9|dark_mode|sec_ext_pkg")));
        check("extra fields", (a).equals(K4ReadGate.scrubHistory("7|sec_ext_x|pkg|more;" + a)));
        check("lone ;", ";".equals(K4ReadGate.scrubHistory(";")));
        // cursor rows: only for an untrusted list caller and only for the history key
        String hist = a + ";" + r;
        K4ReadGate.end();
        check("cursor: no list caller: unchanged", K4ReadGate.cursorValue("settings_change_history", hist) == hist);
        K4ReadGate.begin(false);
        check("cursor: trusted: unchanged", K4ReadGate.cursorValue("settings_change_history", hist) == hist);
        K4ReadGate.begin(true);
        check("cursor: untrusted history scrubbed", a.equals(K4ReadGate.cursorValue("settings_change_history", hist)));
        check("cursor: other key unchanged", K4ReadGate.cursorValue("screen_brightness", hist) == hist);
        check("cursor: null value", K4ReadGate.cursorValue("settings_change_history", null) == null);
        K4ReadGate.end();
        K4ReadGate.note("k4_x", 10123); // android.jar's Log stub throws: swallowed
        if (failures == 0) {
            System.out.println("GateTest: all passed");
        } else {
            System.exit(1);
        }
    }
}
