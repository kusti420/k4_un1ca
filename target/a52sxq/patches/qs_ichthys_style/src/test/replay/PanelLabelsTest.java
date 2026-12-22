package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Locale;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class PanelLabelsTest {
    public static void main(String[] args) throws Exception {
        Path src = Path.of(args[0]);
        Set<String> keys = new HashSet<>();
        Pattern calls = Pattern.compile("ShoalPanelLabels\\.(?:text|format)\\(\"([^\"]+)\"");
        for (String file : new String[] {"NotesPage", "NotesHost", "PageDots", "EditParts",
                "EditJunctionView", "EditTooltip", "EditView", "MediaDock", "MediaPlayer"}) {
            Matcher m = calls.matcher(Files.readString(src.resolve("Shoal" + file + ".java")));
            if (!m.find()) throw new AssertionError("Untranslated surface: " + file);
            do { keys.add(m.group(1)); } while (m.find());
        }
        String editor = Files.readString(src.resolve("ShoalEditView.java"));
        if (!editor.contains("ShoalPanelLabels.text(ShoalTileRules.CATEGORY_LABEL_EN[i])"))
            throw new AssertionError("Missing editor category translations");
        String categories = Files.readString(src.resolve("ShoalTileRules.java")).split("CATEGORY_LABEL_EN = ")[1].split(";")[0];
        Matcher names = Pattern.compile("\"([^\"]+)\"").matcher(categories);
        while (names.find()) keys.add(names.group(1));
        if (keys.size() < 93) throw new AssertionError(keys);
        for (String tag : new String[] {"en-US", "tr-TR", "ja-JP", "ar-EG", "de-AT", "es-MX", "ru-RU", "fr-FR", "fi", "it-IT", "en"}) {
            Locale.setDefault(Locale.forLanguageTag(tag));
            boolean fallback = tag.startsWith("en") || tag.equals("fi") || tag.equals("it-IT");
            // Spanish says "Color" and "Color %1$s" as English does.
            if (ShoalPanelLabels.text("Open player").equals(ShoalPanelLabels.text("Close player")))
                throw new AssertionError("Indistinguishable media actions in " + tag);
            for (String key : keys) {
                String value = ShoalPanelLabels.text(key);
                if (value.isBlank() || (fallback && !key.equals(value)) ||
                        (!fallback && key.equals(value) && !key.equals("Tab")
                        && !(tag.startsWith("es") && (key.equals("Color") || key.equals("Color %1$s")))
                        && !(tag.startsWith("fr") && key.equals("Notes")))) throw new AssertionError(tag+" "+key);
                Object first = key.contains("%1$d") ? 31 : "5% $12";
                Object second = key.contains("%2$d") ? 47 : "27";
                String formatted = ShoalPanelLabels.format(key, first, second);
                if ((key.contains("%1$d") && !formatted.contains(String.format("%d", 31))) ||
                        (key.contains("%2$d") && !formatted.contains(String.format("%d", 47))))
                    throw new AssertionError(tag + " " + key + " -> " + formatted);
                if ((key.contains("%1$s") && !formatted.contains("5% $12")) ||
                        (key.contains("%2$s") && !formatted.contains("27"))) throw new AssertionError(formatted);
            }
            if (!ShoalPanelLabels.text("Unmapped").equals("Unmapped")) throw new AssertionError(tag);
        }
    }
}
