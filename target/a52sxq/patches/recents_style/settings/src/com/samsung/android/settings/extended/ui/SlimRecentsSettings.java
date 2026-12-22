package com.samsung.android.settings.extended.ui;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * The Slim recents settings page's rows: the Settings.System keys SystemUI's panel reads (SlimLogic there), with
 * IchthysOS's defaults and ranges (crDroidSettings slim_recents_settings.xml, RecentController) plus the keys the
 * original reads but IchthysOS has no row for. No Android type in here: settings/test runs it on the host.
 */
final class SlimRecentsSettings {
    private SlimRecentsSettings() {}

    static final int NONE = 0, SWITCH = 1, CHOICE = 2, COLOR = 3, APPS = 4, ICON_PACK = 5;

    /** Stored colour meaning "follow the theme" (alpha 0, the original's 0x00ffffff sentinel). */
    static final int AUTO_COLOR = 0x00FFFFFF;

    // Dynamic values follow the same languages as the Slim page in settings_locales.
    private static String text(Locale locale, String en, String ar, String de, String es, String ja, String ru, String tr,
            String fr) {
        switch (locale.getLanguage()) {
            case "ar": return ar;
            case "de": return de;
            case "es": return es;
            case "ja": return ja;
            case "ru": return ru;
            case "tr": return tr;
            case "fr": return fr;
            default: return en;
        }
    }

    static String tryAgain(Locale locale) {
        return text(locale, "Check the setting and try again.", "تحقق من الإعداد وحاول مرة أخرى.",
                "Einstellung prüfen und erneut versuchen.", "Comprueba el ajuste e inténtalo de nuevo.",
                "設定を確認して、もう一度お試しください。", "Проверьте настройку и повторите попытку.",
                "Ayarı kontrol edip tekrar deneyin.",
                                "Vérifiez le paramètre et réessayez.");
    }

    static String defaultIcons(Locale locale) {
        return text(locale, "App icons (no icon pack)", "أيقونات التطبيقات (بدون حزمة أيقونات)",
                "App-Symbole (ohne Symbolpaket)", "Iconos de las aplicaciones (sin paquete de iconos)",
                "アプリアイコン（アイコンパックなし）", "Значки приложений (без набора значков)",
                "Uygulama simgeleri (simge paketi yok)",
                                "Icônes des applications (sans pack d'icônes)");
    }

    static String chooseColor(Locale locale) {
        return text(locale, "Choose a color", "اختيار لون", "Farbe auswählen", "Elegir un color",
                "色を選択", "Выбрать цвет", "Renk seç",
                                "Choisir une couleur");
    }

    /** The intents icon packs answer (ADW / GO / Nova launcher themes). */
    static final String[] ICON_PACK_ACTIONS = {"org.adw.launcher.THEMES", "com.gau.go.launcherex.theme",
            "com.novalauncher.THEME", "com.teslacoilsw.launcher.THEME"};

    static final String GRAVITY = "recent_panel_gravity", SCALE = "recent_panel_scale_factor",
            EXPANDED = "recent_panel_expanded_mode", MAX_APPS = "recents_max_apps", RADIUS = "slim_recents_corner_radius",
            ANIMATION = "slim_recent_enter_exit_animation", MEM = "slim_recents_mem_display",
            MEM_CLEAR = "slim_recents_mem_display_long_click_clear", MEM_BAR = "slim_mem_bar_color",
            MEM_TEXT = "slim_mem_text_color", BLACKLIST = "slim_recents_blacklist_values",
            ICONS = "slim_recents_icon_pack", SIDEBAR = "use_recent_app_sidebar",
            SIDEBAR_CONTENT = "recent_app_sidebar_content", SIDEBAR_SCALE = "recent_app_sidebar_scale_factor",
            SIDEBAR_SIMULTANEOUS = "recent_app_sidebar_open_simultaneously",
            SIDEBAR_NO_LABELS = "recent_app_sidebar_disable_labels", SIDEBAR_BG = "recent_app_sidebar_bg_color",
            SIDEBAR_TEXT = "recent_app_sidebar_text_color";

    static int kind(String key) {
        if (key == null) return NONE;
        switch (key) {
            case MEM:
            case MEM_CLEAR:
            case SIDEBAR:
            case SIDEBAR_SIMULTANEOUS:
            case SIDEBAR_NO_LABELS:
                return SWITCH;
            case GRAVITY:
            case SCALE:
            case EXPANDED:
            case MAX_APPS:
            case RADIUS:
            case ANIMATION:
            case SIDEBAR_SCALE:
                return CHOICE;
            case MEM_BAR:
            case MEM_TEXT:
            case SIDEBAR_BG:
            case SIDEBAR_TEXT:
                return COLOR;
            case BLACKLIST:
            case SIDEBAR_CONTENT:
                return APPS;
            case ICONS:
                return ICON_PACK;
            default:
                return NONE;
        }
    }

    /**
     * The value SystemUI assumes while the key is unset (must match SlimLogic there). The RAM bar and its long press
     * are on here (IchthysOS: off), see SlimLogic.DEFAULT_MEM_*.
     */
    static int defaultValue(String key) {
        switch (key) {
            case GRAVITY:
                return 0x800005;    // Gravity.END
            case SCALE:
                return 115;
            case MAX_APPS:
                return 15;
            case RADIUS:
                return 5;
            case MEM:
            case MEM_CLEAR:
            case SIDEBAR:
            case SIDEBAR_SIMULTANEOUS:
                return 1;
            case SIDEBAR_SCALE:
                return 100;
            case MEM_BAR:
            case MEM_TEXT:
            case SIDEBAR_BG:
            case SIDEBAR_TEXT:
                return AUTO_COLOR;
            default:
                return 0;
        }
    }

    private static int[] range(int from, int to, int step) {
        int[] out = new int[(to - from) / step + 1];
        for (int i = 0; i < out.length; i++) out[i] = from + i * step;
        return out;
    }

    static int[] choiceValues(String key) {
        switch (key) {
            case GRAVITY:
                return new int[] {0x800003, 0x800005};    // START, END: the IchthysOS picker's values
            case SCALE:
                return range(60, 150, 5);
            case EXPANDED:
                return new int[] {0, 1, 2, 3};
            case MAX_APPS:
                return range(3, 15, 1);
            case RADIUS:
                return range(0, 15, 1);
            case ANIMATION:
                return new int[] {0, 1};
            case SIDEBAR_SCALE:
                return range(50, 150, 10);
            default:
                return new int[0];
        }
    }

    static String choiceLabel(Locale locale, String key, int v) {
        switch (key) {
            case GRAVITY:
                // SlimLogic.gravityLeft uses physical edges even in RTL.
                return v == 0x800003 || v == 3
                        ? text(locale, "Left", "يسار", "Links", "Izquierda", "左", "Слева", "Sol",
                                "Gauche")
                        : text(locale, "Right", "يمين", "Rechts", "Derecha", "右", "Справа", "Sağ",
                                "Droite");
            case SCALE:
            case SIDEBAR_SCALE:
                return "en".equals(locale.getLanguage()) ? v + " %"
                        : java.text.NumberFormat.getPercentInstance(locale).format(v / 100.0);
            case EXPANDED:
                switch (v) {
                    case 1:
                        return text(locale, "Always expanded", "توسيع دائمًا", "Immer erweitert",
                                "Siempre expandidas", "常に展開", "Всегда разворачивать", "Her zaman genişlet",
                                "Toujours développés");
                    case 2:
                        return text(locale, "Never expanded", "عدم التوسيع مطلقًا", "Nie erweitert",
                                "Nunca expandidas", "常に折りたたむ", "Никогда не разворачивать", "Asla genişletme",
                                "Jamais développés");
                    case 3:
                        return text(locale, "Disabled (no previews)", "معطّل (بدون معاينات)",
                                "Deaktiviert (keine Vorschau)", "Desactivadas (sin vistas previas)",
                                "無効（プレビューなし）", "Отключено (без миниатюр)", "Kapalı (önizleme yok)",
                                "Désactivés (sans aperçu)");
                    default:
                        return text(locale, "Automatic", "تلقائي", "Automatisch", "Automático",
                                "自動", "Автоматически", "Otomatik",
                                "Automatique");
                }
            case MAX_APPS:
                return String.format(locale, "%d", v);
            case RADIUS:
                return String.format(locale, "%d dp", v);
            case ANIMATION:
                return v == 1
                        ? text(locale, "Scale and fade", "تغيير الحجم والتلاشي", "Skalieren und überblenden",
                                "Cambiar tamaño y fundir", "拡大縮小とフェード", "Масштабирование и затухание",
                                "Ölçeklendir ve soldur",
                                "Zoom et fondu")
                        : text(locale, "Slide from the screen edge", "انزلاق من حافة الشاشة",
                                "Vom Bildschirmrand einschieben", "Deslizar desde el borde de la pantalla",
                                "画面の端からスライド", "Сдвиг от края экрана", "Ekran kenarından kaydır",
                                "Glissement depuis le bord de l'écran");
            default:
                return String.valueOf(v);
        }
    }

    static int indexOf(int[] values, int v) {
        for (int i = 0; i < values.length; i++) {
            if (values[i] == v) return i;
        }
        return -1;
    }

    static boolean isAuto(int color) {
        return (color >>> 24) == 0;
    }

    static String colorLabel(Locale locale, int color) {
        return isAuto(color)
                ? text(locale, "Automatic (theme)", "تلقائي (السمة)", "Automatisch (Design)", "Automático (tema)",
                        "自動（テーマ）", "Автоматически (тема)", "Otomatik (tema)",
                                "Automatique (thème)")
                : String.format(Locale.ROOT, "#%06X", color & 0xFFFFFF);
    }

    /** The app sidebar stores activities, the hidden-apps list packages. */
    static boolean sidebar(String key) {
        return SIDEBAR_CONTENT.equals(key);
    }

    static List<String> split(String stored) {
        List<String> out = new ArrayList<>();
        if (stored == null) return out;
        for (String s : stored.split("\\|")) {
            s = s.trim();
            if (!s.isEmpty() && !out.contains(s)) out.add(s);
        }
        return out;
    }

    /**
     * The stored list after the app dialog: entries the dialog could not show (apps no longer launchable) stay, in
     * their old order; the ones it showed are what was ticked, kept entries first in their old order.
     */
    static String merge(List<String> old, List<String> ticked, List<String> shown) {
        List<String> out = new ArrayList<>();
        for (String s : old) {
            if (!shown.contains(s) || ticked.contains(s)) out.add(s);
        }
        for (String s : ticked) {
            if (!out.contains(s)) out.add(s);
        }
        return String.join("|", out);
    }

    static String listSummary(Locale locale, List<String> names) {
        if (names.isEmpty()) return text(locale, "None", "بدون", "Keine", "Ninguna", "なし", "Нет", "Yok",
                                "Aucune");
        String separator = text(locale, ", ", "، ", ", ", ", ", "、", ", ", ", ",
                                ", ");
        String first = String.join(separator, names.subList(0, Math.min(names.size(), 3)));
        if (names.size() <= 3) return first;
        String suffix = text(locale, " and %d more", " و%d إضافية", " und %d weitere", " y %d más",
                "、他%d件", " и ещё %d", " ve %d tane daha",
                                " et %d de plus");
        return first + String.format(locale, suffix, names.size() - 3);
    }
}
