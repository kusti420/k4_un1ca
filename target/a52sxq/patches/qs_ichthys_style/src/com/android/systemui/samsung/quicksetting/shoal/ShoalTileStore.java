package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;

import com.android.systemui.qs.QSHost;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Objects;
import java.util.Set;

/**
 * The ONLY code that writes Shoal tile settings (the shared contract of the Shoal port). Readers may use the static
 * getters from any thread that may read Settings; writers run on the main thread.
 *
 * <ul>
 * <li>Tile set and order: Samsung's own list through QSHost only (getSpecs() / changeTilesByUser), never
 * sysui_qs_tiles directly. QSHostAdapter.changeTilesByUser(old, new, Z) (smali_classes3/com/android/systemui/qs/
 * QSHostAdapter.smali, "changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V"): Z = true is a RESET (it calls
 * CurrentTilesInteractor.resetTiles() and ignores both lists); Z = false records old -> new with
 * RemovedTilesInteractor.setChangedTiles and calls CurrentTilesInteractor.setTiles(new) (async: the Settings write runs
 * on the background dispatcher, getSpecs() returns the old list until QSHost.Callback.onTilesChanged). Samsung's own
 * panel editor saves with false (TileServiceInteractor.notifyExistGridTileChangedToService), its panel-settings Reset
 * with true (SecPanelSettingsViewModel$showResetPanelPopup$1$1) — this store does the same.</li>
 * <li>Big (wide pill) tiles, ordered: Settings.Secure {@link #BIG_KEY}, comma-separated specs. Unset (null) =
 * IchthysOS's default rule ({@link ShoalTileRules#DEFAULT_BIG}: Wi-Fi, Bluetooth, mobile data, in tile list order);
 * "" = no big tiles.</li>
 * <li>Junction slots: Settings.Secure {@link #JUNCTIONS_KEY}, IchthysOS ichthys_qs_junctions' format ("spec,-,spec",
 * "-" = a free slot, trailing free slots not stored, no slot = key deleted; QSPreferencesRepository.kt:537-572),
 * numbered per page as ShoalJunctions.kt numbers them. A slot naming a spec not in getSpecs() is free.</li>
 * <li>Collapsed panel tiles, ordered: Settings.Secure {@link #QUICK_KEY}. Unset = the first
 * columns x rows tiles of the expanded panel, in tile list order.</li>
 * <li>Collapsed panel shape (read by the collapsed panel, set by the editor's steppers): Settings.Secure
 * {@link #QUICK_COLUMNS_KEY} (unset = 7, clamp 3..8) and Settings.System {@link #QUICK_ROWS_KEY} (unset = 1, clamp
 * 1..5), IchthysOS QSPreferencesRepository.kt:590-598 / QuickQuickSettingsRowRepository.kt:68-86.</li>
 * <li>Specs in the k4 keys that are not in getSpecs() are ignored when read; a tile that leaves the set leaves both
 * k4 tile keys ({@link #write}).</li>
 * </ul>
 * Samsung's own panel keeps its grid order in a DataStore of its own (PreferenceDataSourceImpl, gridTiles_*) and
 * follows additions / removals of the QSHost list, not its order; Settings.Secure grid_quick_panel_specs is only a
 * diagnostic mirror Samsung writes itself (PreferenceDataSourceImpl$initializeGridTiles..., never read back). So a
 * Shoal edit never leaves Samsung's panel inconsistent, and only specs Samsung created or offers are ever written.
 */
final class ShoalTileStore {
    static final String BIG_KEY = ShoalTileRules.KEY_BIG;
    static final String QUICK_KEY = ShoalTileRules.KEY_QUICK;
    static final String JUNCTIONS_KEY = ShoalTileRules.KEY_JUNCTIONS;
    /** The default big tiles while BIG_KEY is unset (one copy, ShoalTileRules.DEFAULT_BIG), for the grid to share. */
    static final List<String> DEFAULT_BIG_TILES = ShoalTileRules.DEFAULT_BIG;
    static final String QUICK_COLUMNS_KEY = ShoalTileRules.KEY_QUICK_COLUMNS;
    static final String QUICK_ROWS_KEY = ShoalTileRules.KEY_QUICK_ROWS;
    static final String QUICK_ONLY_KEY = ShoalTileRules.KEY_QUICK_ONLY;
    static final int QUICK_COLUMNS_MIN = 3, QUICK_COLUMNS_MAX = 8;
    static final int QUICK_ROWS_MIN = 1, QUICK_ROWS_MAX = 5;

    private ShoalTileStore() {}

    // --- reading -----------------------------------------------------------------------------------------------------

    /** Samsung's current tile specs, in order (QSHost.getSpecs()); empty if the host fails. */
    static List<String> specs(QSHost host) {
        ArrayList<String> out = new ArrayList<>();
        try {
            List<?> l = host.getSpecs();
            if (l != null) for (Object o : l) if (o instanceof String && !out.contains(o)) out.add((String) o);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "store: getSpecs failed", t);
        }
        return out;
    }

    /** An unavailable or partial list is not an empty layout the user can edit. */
    static List<String> editorSpecs(QSHost host) {
        List<?> specs = host.getSpecs();
        if (specs == null || specs.isEmpty()) throw new IllegalStateException("Tile list unavailable");
        ArrayList<String> out = new ArrayList<>();
        for (Object spec : specs) {
            if (!(spec instanceof String) || ((String) spec).trim().isEmpty()) {
                throw new IllegalStateException("Invalid tile spec");
            }
            if (!out.contains(spec)) out.add((String) spec);
        }
        return out;
    }

    /** The expanded panel's specs: the tile list without the collapsed-only tiles (see ShoalTileRules.expandedSpecs). */
    static List<String> expandedSpecs(ContentResolver cr, int user, List<String> specs) {
        return ShoalTileRules.expandedSpecs(specs, readChecked(cr, user, QUICK_ONLY_KEY),
                readChecked(cr, user, QUICK_KEY));
    }

    static String read(Context context, String key) {
        try {
            return Settings.Secure.getString(context.getContentResolver(), key);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "store: read " + key, t);
            return null;
        }
    }

    /** NameValueCache returns null on provider failure as well as for an unset setting.
     * Confirm absence before using a default for an edit, rollback or deletion check. */
    static String readChecked(ContentResolver cr, int user, String key) {
        if (user < 0) throw new IllegalStateException("Unknown tile user");
        if (user != 0) {
            // Samsung SettingsProvider is singleUser. Its query() uses the calling UID (SystemUI),
            // even for a secondary resolver. GET_secure honors _user and returns value=null for unset.
            Bundle args = new Bundle();
            args.putInt("_user", user);
            Bundle result = cr.call(Settings.Secure.CONTENT_URI, "GET_secure", key, args);
            if (result == null || !result.containsKey("value")) {
                throw new IllegalStateException("Tile settings unavailable: " + key);
            }
            Object value = result.get("value");
            if (value != null && !(value instanceof String)) {
                throw new IllegalStateException("Invalid tile setting: " + key);
            }
            return (String) value;
        }
        String value = Settings.Secure.getString(cr, key);
        if (value != null) return value;
        try (Cursor cursor = cr.query(Settings.Secure.getUriFor(key), new String[]{"value"}, null, null, null)) {
            if (cursor == null) throw new IllegalStateException("Tile settings unavailable: " + key);
            return cursor.moveToFirst() ? cursor.getString(0) : null;
        }
    }

    /** The big tiles, in order (see the class comment). */
    static List<String> bigSpecs(Context context, QSHost host) {
        return ShoalTileRules.bigSpecs(read(context, BIG_KEY), specs(host));
    }

    /** The junction slots (null = free), see the class comment. */
    static List<String> junctionSlots(Context context, QSHost host) {
        return ShoalTileRules.junctionSlots(read(context, JUNCTIONS_KEY), specs(host));
    }

    /** The collapsed panel's tiles, in order, at most columns x rows (see the class comment). */
    static List<String> quickSpecs(Context context, QSHost host) {
        List<String> all = ShoalTileRules.quickSpecs(read(context, QUICK_KEY), specs(host), quickCapacity(context));
        return all.size() > quickCapacity(context) ? new ArrayList<>(all.subList(0, quickCapacity(context))) : all;
    }

    /** The collapsed panel's own picks (filtered), empty while it follows the expanded panel. */
    static List<String> pickedQuickSpecs(Context context, List<String> specs) {
        return ShoalTileRules.pickedQuick(read(context, QUICK_KEY), specs);
    }

    static int quickColumns(Context context) {
        int v = ShoalTileRules.QUICK_COLUMNS_DEFAULT;
        try {
            int stored = Settings.Secure.getInt(context.getContentResolver(), QUICK_COLUMNS_KEY, -1);
            if (stored != -1) v = Math.max(QUICK_COLUMNS_MIN, Math.min(stored, QUICK_COLUMNS_MAX));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "store: columns", t);
        }
        return v;
    }

    static int quickRows(Context context) {
        int v = ShoalTileRules.QUICK_ROWS_DEFAULT;
        try {
            int stored = Settings.System.getInt(context.getContentResolver(), QUICK_ROWS_KEY, -1);
            if (stored != -1) v = Math.max(QUICK_ROWS_MIN, Math.min(stored, QUICK_ROWS_MAX));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "store: rows", t);
        }
        return v;
    }

    static int quickCapacity(Context context) {
        return quickColumns(context) * quickRows(context);
    }

    // --- writing (main thread) ---------------------------------------------------------------------------------------

    private static void put(ContentResolver cr, String key, String value) {
        try {
            Settings.Secure.putString(cr, key, value);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "store: write " + key, t);
        }
    }

    /** Secure has no transaction across keys. Capture exact strings (including blank versus unset),
     * verify every change before handing the tile list to Samsung, and unwind synchronous failures.
     * A later host rejection is asynchronous and still handled by the editor's pending timeout. */
    private static boolean apply(Context context, QSHost host, List<String> before, List<?> tiles,
            boolean reset, String[] keys, String[] next) {
        ContentResolver cr = context.getContentResolver();
        String[] old = new String[keys.length];
        int attempted = -1;
        int user = -1;
        try {
            user = ShoalEditor.userOf(context); // pinned for rollback even if QSHost switches during a write
            for (int i = 0; i < keys.length; i++) old[i] = readChecked(cr, user, keys[i]);
            for (int i = 0; i < keys.length; i++) {
                if (Objects.equals(old[i], next[i])) continue;
                if (!ShoalEditor.mayWrite(host, context)) throw new IllegalStateException("Tile user changed");
                attempted = i;
                if (!Settings.Secure.putString(cr, keys[i], next[i])
                        || !Objects.equals(readChecked(cr, user, keys[i]), next[i])) {
                    throw new IllegalStateException("Tile setting rejected: " + keys[i]);
                }
            }
            // A user switch can arrive while a provider call is in progress. Roll back only our scoped keys.
            if (!ShoalEditor.mayWrite(host, context)) throw new IllegalStateException("Tile user changed");
            if (reset || (!tiles.equals(before) && !tiles.isEmpty())) {
                host.changeTilesByUser(new ArrayList<>(before), tiles, reset);
            }
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "store: layout write failed", t);
            for (int i = attempted; i >= 0; i--) {
                if (Objects.equals(old[i], next[i])) continue;
                try {
                    // A provider can throw after storing. Leave another writer's newer value alone.
                    if (!Objects.equals(readChecked(cr, user, keys[i]), next[i])) continue;
                    if (!Settings.Secure.putString(cr, keys[i], old[i])
                            || !Objects.equals(readChecked(cr, user, keys[i]), old[i])) {
                        Log.e(ShoalQs.TAG, "store: could not restore " + keys[i]);
                    }
                } catch (Throwable failure) {
                    Log.e(ShoalQs.TAG, "store: restore " + keys[i], failure);
                }
            }
            return false;
        }
    }

    /**
     * Writes an editor layout. Returns the requested order, or null on synchronous failure.
     * As IchthysOS does (InfiniteGridLayout.kt:250-256, IconTilesInteractor.kt:138-148): the
     * keys first, so they are in place by the time the new tile list (written asynchronously) arrives, then the tile
     * list. {@code allowed}: every spec that may be written (the current tiles and the catalog Samsung offers); others
     * are dropped, so Samsung's panel is never given a spec it cannot create.
     */
    static List<String> write(Context context, QSHost host, ShoalEditLayout layout, Collection<String> allowed,
            List<String> before) {
        // (what is written is ShoalEditLayout.encode, host-tested with the reading side, ShoalEditLayout.decode)
        // allowedSpecs queries the host separately and can return only the catalog if that query fails.
        ArrayList<String> writable = new ArrayList<>(allowed);
        writable.addAll(before);
        ShoalEditLayout.Stored out = layout.encode(writable);
        List<String> tiles = out.tiles;
        // IchthysOS setShoalLayout(big, slots) then setPanelTiles(tiles, collapsed) (InfiniteGridLayout.kt:250-256)
        if (!apply(context, host, before, tiles, false,
                new String[]{BIG_KEY, JUNCTIONS_KEY, QUICK_KEY, QUICK_ONLY_KEY},
                new String[]{out.big, out.junctions, out.quick, out.quickOnly})) return null;
        Set<String> gone = ShoalTileRules.removed(before, tiles);
        Log.i(ShoalQs.TAG, "store: tiles=" + tiles + " big=" + out.big + " slots=" + out.junctions + " quick="
                + out.quick + " quickOnly=" + out.quickOnly + " removed=" + gone);
        return tiles;
    }

    /**
     * Takes {@code removed} out of the k4 tile keys (a tile that left the set gives up its size, its junction and its
     * collapsed place, IconTilesInteractor.kt:202-213). Unset keys stay unset.
     */
    static void dropFromKeys(Context context, Collection<String> removed) {
        if (removed.isEmpty()) return;
        ContentResolver cr = context.getContentResolver();
        String big = read(context, BIG_KEY), quick = read(context, QUICK_KEY);
        String nb = ShoalTileRules.dropFrom(big, removed, true), nq = ShoalTileRules.dropFrom(quick, removed, false);
        String junctions = read(context, JUNCTIONS_KEY);
        String nj = ShoalTileRules.freeJunctions(junctions, removed);
        if (!java.util.Objects.equals(junctions, nj)) put(cr, JUNCTIONS_KEY, nj);
        if (!java.util.Objects.equals(big, nb)) put(cr, BIG_KEY, nb);
        if (!java.util.Objects.equals(quick, nq)) put(cr, QUICK_KEY, nq);
        String only = read(context, QUICK_ONLY_KEY), no = ShoalTileRules.dropFrom(only, removed, false);
        if (!java.util.Objects.equals(only, no)) put(cr, QUICK_ONLY_KEY, no);
    }

    static void setQuickColumns(Context context, int columns) {
        try {
            Settings.Secure.putInt(context.getContentResolver(), QUICK_COLUMNS_KEY,
                    Math.max(QUICK_COLUMNS_MIN, Math.min(columns, QUICK_COLUMNS_MAX)));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "store: columns", t);
        }
    }

    static void setQuickRows(Context context, int rows) {
        try {
            Settings.System.putInt(context.getContentResolver(), QUICK_ROWS_KEY,
                    Math.max(QUICK_ROWS_MIN, Math.min(rows, QUICK_ROWS_MAX)));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "store: rows", t);
        }
    }

    /**
     * IchthysOS SizedTilesResetInteractor.reset(): the default tile list (Samsung's own reset: changeTilesByUser(...,
     * getDefaultTileList(), true)), the default big tiles (key deleted), no junction tiles (key deleted), no collapsed
     * tiles of its own (key deleted), the
     * default tiles per row (key deleted). Rows are left as they are, as IchthysOS leaves them.
     */
    static boolean reset(Context context, QSHost host, List<String> before) {
        try {
            List<?> defaults = host.getDefaultTileList();
            String[] keys = {BIG_KEY, JUNCTIONS_KEY, QUICK_KEY, QUICK_ONLY_KEY, QUICK_COLUMNS_KEY};
            if (!apply(context, host, before, defaults != null ? defaults : new ArrayList<>(),
                    true, keys, new String[keys.length])) return false;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "store: reset failed", t);
            return false;
        }
        Log.i(ShoalQs.TAG, "store: reset to defaults");
        return true;
    }
}
