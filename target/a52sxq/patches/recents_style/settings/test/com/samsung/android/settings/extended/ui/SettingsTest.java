package com.samsung.android.settings.extended.ui;

import java.util.Arrays;
import java.util.Collections;
import java.util.Locale;

/**
 * Host test of the settings page's rules (SlimRecentsSettings): every key the panel reads has a row of the right kind,
 * the defaults are the panel's (SystemUI's SlimLogic; LogicTest checks the same numbers on that side), the choices
 * cover IchthysOS's ranges, the app list keeps what it could not show.
 */
public final class SettingsTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static void eq(Object got, Object want, String what) {
        check(String.valueOf(got).equals(String.valueOf(want)), what + ": got " + got + ", want " + want);
    }

    public static void main(String[] args) {
        String[] switches = {"slim_recents_mem_display", "slim_recents_mem_display_long_click_clear",
                "use_recent_app_sidebar", "recent_app_sidebar_open_simultaneously", "recent_app_sidebar_disable_labels"};
        for (String k : switches) eq(SlimRecentsSettings.kind(k), SlimRecentsSettings.SWITCH, "switch " + k);
        String[] choices = {"recent_panel_gravity", "recent_panel_scale_factor", "recent_panel_expanded_mode",
                "recents_max_apps", "slim_recents_corner_radius", "slim_recent_enter_exit_animation",
                "recent_app_sidebar_scale_factor"};
        for (String k : choices) {
            eq(SlimRecentsSettings.kind(k), SlimRecentsSettings.CHOICE, "choice " + k);
            check(SlimRecentsSettings.indexOf(SlimRecentsSettings.choiceValues(k), SlimRecentsSettings.defaultValue(k)) >= 0,
                    "the default of " + k + " is one of its choices");
        }
        for (String k : new String[] {"slim_mem_bar_color", "slim_mem_text_color", "recent_app_sidebar_bg_color",
                "recent_app_sidebar_text_color"}) {
            eq(SlimRecentsSettings.kind(k), SlimRecentsSettings.COLOR, "colour " + k);
            check(SlimRecentsSettings.isAuto(SlimRecentsSettings.defaultValue(k)), "colour " + k + " follows the theme");
        }
        eq(SlimRecentsSettings.kind("slim_recents_blacklist_values"), SlimRecentsSettings.APPS, "hidden apps");
        eq(SlimRecentsSettings.kind("recent_app_sidebar_content"), SlimRecentsSettings.APPS, "sidebar apps");
        eq(SlimRecentsSettings.kind("slim_recents_icon_pack"), SlimRecentsSettings.ICON_PACK, "icon pack");
        eq(SlimRecentsSettings.kind("recent_panel_favorites"), SlimRecentsSettings.NONE, "favourites: from the panel");
        eq(SlimRecentsSettings.kind(null), SlimRecentsSettings.NONE, "no key");

        // the panel's defaults (SlimLogic) and IchthysOS's ranges (slim_recents_settings.xml)
        eq(SlimRecentsSettings.defaultValue("recent_panel_gravity"), 0x800005, "gravity END");
        eq(SlimRecentsSettings.defaultValue("recent_panel_scale_factor"), 115, "scale 115");
        eq(SlimRecentsSettings.defaultValue("recent_panel_expanded_mode"), 0, "auto");
        eq(SlimRecentsSettings.defaultValue("recents_max_apps"), 15, "max 15");
        eq(SlimRecentsSettings.defaultValue("slim_recents_corner_radius"), 5, "radius 5");
        eq(SlimRecentsSettings.defaultValue("slim_recent_enter_exit_animation"), 0, "slide");
        eq(SlimRecentsSettings.defaultValue("slim_recents_mem_display") + "" + SlimRecentsSettings.defaultValue(
                "slim_recents_mem_display_long_click_clear"), "11", "RAM bar on (port)");
        eq(SlimRecentsSettings.defaultValue("use_recent_app_sidebar"), 1, "sidebar switch on (needs apps)");
        eq(SlimRecentsSettings.defaultValue("recent_app_sidebar_scale_factor"), 100, "sidebar 100 %");
        eq(SlimRecentsSettings.defaultValue("recent_app_sidebar_open_simultaneously"), 1, "together");
        eq(SlimRecentsSettings.defaultValue("recent_app_sidebar_disable_labels"), 0, "labels shown");
        int[] scale = SlimRecentsSettings.choiceValues("recent_panel_scale_factor");
        eq(scale[0] + ".." + scale[scale.length - 1], "60..150", "scale range");
        int[] max = SlimRecentsSettings.choiceValues("recents_max_apps");
        eq(max[0] + ".." + max[max.length - 1], "3..15", "max apps range");
        int[] radius = SlimRecentsSettings.choiceValues("slim_recents_corner_radius");
        eq(radius[0] + ".." + radius[radius.length - 1], "0..15", "radius range");
        eq(Arrays.toString(SlimRecentsSettings.choiceValues("recent_panel_gravity")), "[8388611, 8388613]", "Left, Right");
        eq(SlimRecentsSettings.choiceLabel(Locale.ENGLISH, "recent_panel_gravity", 8388611), "Left", "Left");
        for (String tag : new String[] {"ar", "de", "es", "fr", "ja", "ru", "tr"}) {
            Locale l = Locale.forLanguageTag(tag);
            check(!SlimRecentsSettings.chooseColor(l).equals(SlimRecentsSettings.chooseColor(Locale.ENGLISH))
                    && !SlimRecentsSettings.tryAgain(l).equals(SlimRecentsSettings.tryAgain(Locale.ENGLISH))
                    && !SlimRecentsSettings.listSummary(l, Arrays.asList("A", "B", "C", "D")).contains("more"), tag + " has its own texts");
        }
        eq(SlimRecentsSettings.choiceLabel(Locale.ENGLISH, "recent_panel_gravity", 8388613), "Right", "Right");
        eq(SlimRecentsSettings.choiceLabel(Locale.ENGLISH, "recent_panel_expanded_mode", 3), "Disabled (no previews)", "fast mode");
        eq(SlimRecentsSettings.choiceLabel(Locale.ENGLISH, "recent_panel_scale_factor", 117), "117 %", "a value off the list");
        eq(SlimRecentsSettings.indexOf(scale, 117), -1, "off the list: nothing ticked");

        eq(SlimRecentsSettings.colorLabel(Locale.ENGLISH, 0x00FFFFFF), "Automatic (theme)", "auto colour");
        eq(SlimRecentsSettings.colorLabel(Locale.ENGLISH, 0xFFFF8800), "#FF8800", "picked colour");

        // app lists
        eq(SlimRecentsSettings.split("a| b ||a").toString(), "[a, b]", "split");
        eq(SlimRecentsSettings.merge(Arrays.asList("gone", "a", "b"), Arrays.asList("b", "c"), Arrays.asList("a", "b", "c")),
                "gone|b|c", "unticked a dropped, gone kept, c added");
        eq(SlimRecentsSettings.merge(Collections.<String>emptyList(), Collections.<String>emptyList(),
                Collections.<String>emptyList()), "", "nothing");
        check(SlimRecentsSettings.sidebar("recent_app_sidebar_content") && !SlimRecentsSettings.sidebar("slim_recents_blacklist_values"),
                "sidebar stores activities, hidden apps packages");
        eq(SlimRecentsSettings.listSummary(Locale.ENGLISH, Arrays.asList("A", "B", "C", "D", "E")), "A, B, C and 2 more", "summary");
        eq(SlimRecentsSettings.listSummary(Locale.ENGLISH, Collections.<String>emptyList()), "None", "empty summary");

        // Change locale between reads, including RTL and regional variants.
        for (String[] row : new String[][] {
                {"ar-EG", "يسار", "يمين", "تلقائي", "بدون"},
                {"de-AT", "Links", "Rechts", "Automatisch", "Keine"},
                {"es-MX", "Izquierda", "Derecha", "Automático", "Ninguna"},
                {"ja-JP", "左", "右", "自動", "なし"},
                {"ru-RU", "Слева", "Справа", "Автоматически", "Нет"},
                {"tr-TR", "Sol", "Sağ", "Otomatik", "Yok"}}) {
            Locale locale = Locale.forLanguageTag(row[0]);
            eq(SlimRecentsSettings.choiceLabel(locale, SlimRecentsSettings.GRAVITY, 8388611), row[1], row[0]);
            eq(SlimRecentsSettings.choiceLabel(locale, SlimRecentsSettings.GRAVITY, 5), row[2], row[0]);
            eq(SlimRecentsSettings.choiceLabel(locale, SlimRecentsSettings.EXPANDED, -1), row[3], row[0]);
            eq(SlimRecentsSettings.listSummary(locale, Collections.emptyList()), row[4], row[0]);
            eq(SlimRecentsSettings.colorLabel(locale, 0xFFFF8800), "#FF8800", row[0]);
            check(!SlimRecentsSettings.colorLabel(locale, 0).equals("Automatic (theme)"), row[0] + " theme");
            check(!SlimRecentsSettings.chooseColor(locale).equals("Choose a colour"), row[0] + " picker");
            check(!SlimRecentsSettings.defaultIcons(locale).equals("App icons (no icon pack)"), row[0] + " icons");
            String summary = SlimRecentsSettings.listSummary(locale, Arrays.asList("A", "B", "C", "D", "E"));
            check(summary.contains("A") && summary.contains("C") && !summary.contains(" more"), row[0] + " names");
            for (String key : new String[]{SlimRecentsSettings.EXPANDED, SlimRecentsSettings.ANIMATION}) {
                for (int v : SlimRecentsSettings.choiceValues(key)) {
                    String value = SlimRecentsSettings.choiceLabel(locale, key, v);
                    check(!value.isEmpty() && !value.equals(SlimRecentsSettings.choiceLabel(Locale.ENGLISH, key, v)),
                            row[0] + " " + key + " " + v);
                }
            }
        }
        eq(SlimRecentsSettings.choiceLabel(Locale.ITALIAN, SlimRecentsSettings.GRAVITY, 3), "Left", "fallback");
        Locale tr = Locale.forLanguageTag("tr-TR");
        eq(SlimRecentsSettings.choiceLabel(tr, SlimRecentsSettings.SCALE, 117), "%117", "Turkish percent");
        eq(SlimRecentsSettings.listSummary(Locale.JAPAN, Arrays.asList("A", "B", "C", "D")), "A、B、C、他1件", "count");
        eq(SlimRecentsSettings.listSummary(tr, Arrays.asList("A", "B", "C")), "A, B, C", "three names");
        if (failures > 0) {
            System.out.println(failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("SettingsTest ok");
    }
}
