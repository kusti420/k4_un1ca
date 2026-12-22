package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The rules behind ShoalTileStore with no Android types, so src/test runs them on the host: how the k4_shoal_* keys
 * are stored and read, their defaults while unset, and what a removal does to them. Tile specs are plain strings
 * (Samsung's own, e.g. "Wifi", "custom(pkg/cls)").
 */
final class ShoalTileRules {
    private ShoalTileRules() {}

    /**
     * IchthysOS's default big tiles, DefaultLargeTilesRepository.kt (non-split branch): internet, bt, cell (Wi-Fi /
     * internet, Bluetooth, mobile data). Samsung's specs for the same tiles, from the decoded SystemUI.apk:
     * res/values/strings.xml:5522 sec_quick_settings_tiles_default ("Wifi,Bluetooth,...,MobileData,...") and the tile
     * configs SPolicyModule_Companion_Provide{Wifi,Bluetooth,MobileData}TileConfigFactory (each CONNECTIVITY).
     * A SET, as in IchthysOS: while k4_shoal_big_tiles is unset the big tiles are these, in tile list order.
     */
    static final List<String> DEFAULT_BIG = Collections.unmodifiableList(java.util.Arrays.asList(
            "Wifi", "Bluetooth", "MobileData"));

    /** IchthysOS QSPreferencesRepository.kt:597 COLLAPSED_COLUMNS_DEFAULT (tiles per row of the collapsed panel). */
    static final int QUICK_COLUMNS_DEFAULT = 7;
    /** IchthysOS QuickQuickSettingsRowRepository.kt:82 DEFAULT_ROWS (rows of the collapsed panel). */
    static final int QUICK_ROWS_DEFAULT = 1;
    /** Places of the collapsed panel at the defaults: 7 x 1. */
    static final int QUICK_CAPACITY = QUICK_COLUMNS_DEFAULT * QUICK_ROWS_DEFAULT;

    /** The k4 keys (ShoalTileStore's contract): Settings.Secure, except {@link #KEY_QUICK_ROWS} (Settings.System). */
    static final String KEY_BIG = "k4_shoal_big_tiles", KEY_QUICK = "k4_shoal_quick_tiles",
            KEY_JUNCTIONS = "k4_shoal_junctions", KEY_QUICK_COLUMNS = "k4_shoal_quick_columns",
            KEY_QUICK_ROWS = "qqs_tiles_rows";
    /**
     * Tiles in Samsung's tile list for the collapsed panel only (IchthysOS ichthys_qqs_only_tiles,
     * IconTilesInteractor.kt:78-101): the expanded panel is the tile list without them. A spec only counts while the
     * collapsed panel's own selection ({@link #KEY_QUICK}) names it, so nothing can be left in the list that neither
     * panel shows.
     */
    static final String KEY_QUICK_ONLY = "k4_shoal_quick_only_tiles";
    /** res/values/config.xml:104 quick_settings_min_num_tiles: Remove is off at this many expanded tiles. */
    static final int MIN_TILES = 6;

    /**
     * The Settings.Secure keys the editor re-reads on (ShoalEditView.start): every key ShoalTileStore.write puts, so an
     * edit that changes only one of them (a junction-only move keeps the tile list as it was, and Settings notifies only
     * the key that changed) is reported back before the pending stand-in times out. IchthysOS: every store is a flow
     * (InfiniteGridLayout.kt:216-229), the junctions included.
     */
    static final List<String> EDITOR_SECURE_KEYS = Collections.unmodifiableList(java.util.Arrays.asList(
            KEY_BIG, KEY_JUNCTIONS, KEY_QUICK, KEY_QUICK_COLUMNS, KEY_QUICK_ONLY));

    /** collapsedOnlyTilesSpecs (IconTilesInteractor.kt:87-93): the stored set that the collapsed picks still name. */
    static List<String> quickOnly(String quickOnly, String quick, List<String> specs) {
        List<String> picked = pickedQuick(quick, specs);
        ArrayList<String> out = new ArrayList<>();
        for (String s : decode(quickOnly)) if (picked.contains(s) && !out.contains(s)) out.add(s);
        return out;
    }

    /** expandedTilesSpecs (IconTilesInteractor.kt:96-101): the tile list without the collapsed-only tiles. */
    static List<String> expandedSpecs(List<String> specs, String quickOnly, String quick) {
        List<String> only = quickOnly(quickOnly, quick, specs);
        ArrayList<String> out = new ArrayList<>();
        for (String s : specs) if (!only.contains(s)) out.add(s);
        return out;
    }

    /**
     * QSPreferencesRepository.kt:604-611 decodeCollapsedTiles: split on ",", trimmed, empty entries dropped, each spec
     * once. Null / empty = unset.
     */
    static List<String> decode(String stored) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null || stored.isEmpty()) return out;
        LinkedHashSet<String> seen = new LinkedHashSet<>();
        for (String part : stored.split(",")) {
            String s = part.trim();
            if (!s.isEmpty()) seen.add(s);
        }
        out.addAll(seen);
        return out;
    }

    /** QSPreferencesRepository.kt:614-618 encodeCollapsedTiles: null (delete the key) when there are none. */
    static String encode(List<String> specs) {
        LinkedHashSet<String> valid = new LinkedHashSet<>();
        for (String s : specs) if (s != null && !s.trim().isEmpty()) valid.add(s.trim());
        if (valid.isEmpty()) return null;
        return String.join(",", valid);
    }

    /**
     * The big tiles, in order. Stored (non-null): its entries that are in {@code specs}, in stored order (a stored
     * empty string is "no big tiles"). Unset (null): the {@link #DEFAULT_BIG} tiles that are in {@code specs}, in
     * {@code specs} order.
     */
    static List<String> bigSpecs(String stored, List<String> specs) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null) {
            for (String s : specs) if (DEFAULT_BIG.contains(s) && !out.contains(s)) out.add(s);
            return out;
        }
        Set<String> current = new HashSet<>(specs);
        for (String s : decode(stored)) if (current.contains(s)) out.add(s);
        return out;
    }

    /**
     * The collapsed panel's tiles, in order. Stored: its entries that are in {@code specs}, stored order. Unset (or
     * nothing left after the filter): the first {@code capacity} tiles of the expanded panel in tile list order
     * (ShoalJunctions.kt:274-276 collapsedOr; IconTilesInteractor.kt:67-70 "empty while none are picked; the collapsed
     * panel then shows the first tiles of the expanded one").
     */
    static List<String> quickSpecs(String stored, List<String> specs, int capacity) {
        List<String> picked = pickedQuick(stored, specs);
        if (!picked.isEmpty()) return picked;
        ArrayList<String> out = new ArrayList<>();
        for (String s : specs) {
            if (out.size() >= capacity) break;
            if (!out.contains(s)) out.add(s);
        }
        return out;
    }

    /** The collapsed panel's own tiles as stored and filtered; empty = it follows the expanded panel. */
    static List<String> pickedQuick(String stored, List<String> specs) {
        ArrayList<String> out = new ArrayList<>();
        Set<String> current = new HashSet<>(specs);
        for (String s : decode(stored)) if (current.contains(s)) out.add(s);
        return out;
    }

    /**
     * A stored key once {@code removed} have left the tile set: those entries dropped. Unset stays unset (null); a key
     * that loses its last entry is stored as "" for the big tiles (so the default does not come back) and deleted
     * (null) for the collapsed panel (an empty pick = follow, IchthysOS encodeCollapsedTiles).
     */
    static String dropFrom(String stored, Collection<String> removed, boolean big) {
        if (stored == null) return null;
        List<String> kept = decode(stored);
        kept.removeAll(removed);
        String enc = encode(kept);
        if (enc == null) return big ? "" : null;
        return enc;
    }

    /** Specs in {@code before} that are not in {@code after}. */
    static Set<String> removed(List<String> before, List<String> after) {
        LinkedHashSet<String> out = new LinkedHashSet<>(before);
        out.removeAll(after);
        return out;
    }

    /** The big key as written for an editor layout: "" for none (an empty set is a choice, not "unset"). */
    static String encodeBig(List<String> big) {
        String enc = encode(big);
        return enc == null ? "" : enc;
    }

    // --- junction slots (QSPreferencesRepository.kt:537-572) -------------------------------------------------------

    /** Marks a free slot (QSPreferencesRepository.kt:547 JUNCTION_FREE). */
    static final String JUNCTION_FREE = "-";

    /**
     * decodeJunctionTiles (QSPreferencesRepository.kt:550-563): split on ",", trimmed; "" or "-" is a free slot (null);
     * trailing free slots dropped. Null / empty = no slots.
     */
    static List<String> decodeJunctions(String stored) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null || stored.isEmpty()) return out;
        for (String part : stored.split(",", -1)) {
            String s = part.trim();
            out.add(s.isEmpty() || s.equals(JUNCTION_FREE) ? null : s);
        }
        while (!out.isEmpty() && out.get(out.size() - 1) == null) out.remove(out.size() - 1);
        return out;
    }

    /**
     * encodeJunctionTiles (QSPreferencesRepository.kt:566-572): trailing free slots dropped, null (delete the key) when
     * no slot holds a tile, "-" for a free slot.
     */
    static String encodeJunctions(List<String> slots) {
        ArrayList<String> trimmed = new ArrayList<>(slots);
        while (!trimmed.isEmpty() && trimmed.get(trimmed.size() - 1) == null) trimmed.remove(trimmed.size() - 1);
        if (trimmed.isEmpty()) return null;
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < trimmed.size(); i++) {
            if (i > 0) b.append(',');
            b.append(trimmed.get(i) == null ? JUNCTION_FREE : trimmed.get(i));
        }
        return b.toString();
    }

    /**
     * The slots as stored, those naming a spec not in {@code specs} freed (shoalLayout: "Slots naming tiles that are
     * not in [tiles] count as free", ShoalJunctions.kt:95-96).
     */
    static List<String> junctionSlots(String stored, List<String> specs) {
        Set<String> current = new HashSet<>(specs);
        ArrayList<String> out = new ArrayList<>();
        for (String s : decodeJunctions(stored)) out.add(s != null && current.contains(s) ? s : null);
        while (!out.isEmpty() && out.get(out.size() - 1) == null) out.remove(out.size() - 1);
        return out;
    }

    /** The junction key once {@code removed} left the tile set: their slots freed (IconTilesInteractor.kt:202-213). */
    static String freeJunctions(String stored, Collection<String> removed) {
        if (stored == null) return null;
        ArrayList<String> slots = new ArrayList<>();
        for (String s : decodeJunctions(stored)) slots.add(s != null && removed.contains(s) ? null : s);
        return encodeJunctions(slots);
    }

    // --- tile categories (the Available tray's chips) ---------------------------------------------------------------

    /**
     * IchthysOS TileCategory.kt:29-62 in its natural order (groupAndSort sorts the keys by it). Samsung's own enum
     * (smali_classes3/com/android/systemui/qs/shared/model/TileCategory.smali) has the same eight first, in the same
     * order, then BATTERY_PERFORMANCE, SOUND, MODE, NOW_PLAYING, CONNECTED_DEVICES, CAPTURE, which Samsung labels with
     * qs_edit_mode_category_unknown (0x7e131164) itself; they are folded into UNKNOWN here.
     */
    static final int CONNECTIVITY = 0, UTILITIES = 1, DISPLAY = 2, PRIVACY = 3, ACCESSIBILITY = 4,
            PROVIDED_BY_SYSTEM_APP = 5, PROVIDED_BY_APP = 6, UNKNOWN = 7;
    static final int CATEGORY_COUNT = 8;
    /** Samsung's string ids (res/values/strings.xml:4557-4565), the same names as IchthysOS. */
    static final String[] CATEGORY_LABEL_RES = {"qs_edit_mode_category_connectivity",
            "qs_edit_mode_category_utilities", "qs_edit_mode_category_display", "qs_edit_mode_category_privacy",
            "qs_edit_mode_category_accessibility", "qs_edit_mode_category_providedBySystemApps",
            "qs_edit_mode_category_providedByApps", "qs_edit_mode_category_unknown"};
    /** English fallbacks, IchthysOS res/values/strings.xml:4843-4873. */
    static final String[] CATEGORY_LABEL_EN = {"Connectivity", "Utilities", "Display", "Privacy", "Accessibility",
            "From system apps", "From apps you installed", "Unknown"};

    /**
     * The category of each stock spec, as Samsung's own QSTileConfig for it says (the *TileConfigFactory classes of the
     * decoded SystemUI.apk, e.g. smali_classes3/com/android/systemui/qs/tiles/module/
     * SPolicyModule_Companion_ProvideBluetoothTileConfigFactory.smali). Samsung's categories outside the eight
     * (SoundMode = SOUND, Dnd = MODE, DeviceControl = CONNECTED_DEVICES, ScreenCapture = CAPTURE) are UNKNOWN, as
     * Samsung labels them. A spec with no config is UNKNOWN (EditTilesListInteractor.kt:70); custom tiles are decided
     * from their service (ShoalTileStore.categoryOf).
     */
    private static final Map<String, Integer> STOCK = new HashMap<>();

    static {
        String[] conn = {"AirplaneMode", "airplane", "Bluetooth", "bt", "cast", "saver", "Hotspot", "hotspot",
                "internet", "MobileData", "cell", "Wifi", "wifi"};
        String[] util = {"alarm", "battery", "demo", "controls", "modes_dnd", "Flashlight", "flashlight", "dnd",
                "notes", "qr_code_scanner", "wallet", "record_issue"};
        String[] disp = {"BlueLightFilter", "font_scaling", "night", "reduce_brightness", "rotation", "RotationLock",
                "ScreenPrivacy", "screenrecord", "dark", "UiModeNight"};
        String[] priv = {"CameraToggle", "cameratoggle", "Location", "location", "MicrophoneToggle", "mictoggle",
                "Sync", "work", "WorkMode"};
        String[] acc = {"ColorAdjustment", "color_correction", "ColorCorrection", "ColorInversion", "inversion",
                "ColorLens", "HearingAidSupport", "hearing_devices", "HighContrastFont", "onehanded",
                "ReduceBrightColors"};
        for (String s : conn) STOCK.put(s, CONNECTIVITY);
        for (String s : util) STOCK.put(s, UTILITIES);
        for (String s : disp) STOCK.put(s, DISPLAY);
        for (String s : priv) STOCK.put(s, PRIVACY);
        for (String s : acc) STOCK.put(s, ACCESSIBILITY);
    }

    /** The category of a stock (non-custom) spec. */
    static int stockCategory(String spec) {
        Integer c = STOCK.get(spec);
        return c != null ? c : UNKNOWN;
    }

    /** TileCategory.kt:70-79 tileCategoryFor: a TileService's TILE_CATEGORY meta-data value, or -1. */
    static int categoryFor(String value) {
        if (value == null) return -1;
        switch (value) {
            case "android.service.quicksettings.CATEGORY_CONNECTIVITY": return CONNECTIVITY;
            case "android.service.quicksettings.CATEGORY_UTILITIES": return UTILITIES;
            case "android.service.quicksettings.CATEGORY_DISPLAY": return DISPLAY;
            case "android.service.quicksettings.CATEGORY_PRIVACY": return PRIVACY;
            case "android.service.quicksettings.CATEGORY_ACCESSIBILITY": return ACCESSIBILITY;
            default: return -1;
        }
    }

    /** Something with a category and a name, for {@link #groupAndSort}. */
    interface Categorized {
        int category();

        String name();
    }

    /**
     * TileCategory.kt:86-89 groupAndSort: by category (keys in the categories' natural order), each group sorted by
     * name. Index = category; empty groups are empty lists.
     */
    static <T extends Categorized> List<List<T>> groupAndSort(List<T> list) {
        ArrayList<List<T>> out = new ArrayList<>(CATEGORY_COUNT);
        for (int i = 0; i < CATEGORY_COUNT; i++) out.add(new ArrayList<>());
        for (T t : list) {
            int c = t.category();
            out.get(c >= 0 && c < CATEGORY_COUNT ? c : UNKNOWN).add(t);
        }
        for (List<T> g : out) g.sort((a, b) -> a.name().compareTo(b.name()));
        return out;
    }
}
