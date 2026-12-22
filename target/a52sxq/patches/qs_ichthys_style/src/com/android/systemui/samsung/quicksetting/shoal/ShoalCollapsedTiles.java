package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;

/**
 * Which tiles the Shoal collapsed row shows and how many per row, as IchthysOS works it out (no Android types:
 * src/test runs it on the host). Read-only: the tile editor writes the keys.
 * <ul>
 * <li>Tiles: Settings.Secure {@link #KEY_TILES}, specs joined with "," in the order shown; IchthysOS
 * QSPreferencesRepository.decodeCollapsedTiles (QSPreferencesRepository.kt:604-611): empty / unset = nothing picked,
 * blank entries dropped, a spec named twice kept once.</li>
 * <li>Picked tiles that are not current tiles are skipped; with none picked (or none of them left) the row shows the
 * first tiles of the tile list (QuickQuickSettingsViewModel.kt:86-93).</li>
 * <li>At most columns x rows of them (QuickQuickSettingsViewModel.kt:94-96).</li>
 * <li>Columns: {@link #KEY_COLUMNS}, unset = {@link #COLUMNS_DEFAULT} (7), else clamped to 3..8
 * (QSPreferencesRepository.kt:364-378, 590-598).</li>
 * <li>Rows: Settings.System {@link #KEY_ROWS} (crDroid's qqs_tiles_rows, the very key IchthysOS reads), unset = 1,
 * else clamped to 1..5 (QuickQuickSettingsRowRepository.kt:68-86).</li>
 * </ul>
 */
final class ShoalCollapsedTiles {
    /** Settings.Secure: the collapsed row's tiles (IchthysOS ichthys_qqs_tiles). */
    static final String KEY_TILES = "k4_shoal_quick_tiles";
    /** Settings.Secure: the collapsed row's tiles per row (IchthysOS ichthys_qqs_columns). */
    static final String KEY_COLUMNS = "k4_shoal_quick_columns";
    /** Settings.System: rows of the collapsed panel (crDroid / IchthysOS qqs_tiles_rows). */
    static final String KEY_ROWS = "qqs_tiles_rows";

    /** IchthysOS QSPreferencesRepository.COLLAPSED_COLUMNS_MIN / MAX / DEFAULT. */
    static final int COLUMNS_MIN = 3;
    static final int COLUMNS_MAX = 8;
    static final int COLUMNS_DEFAULT = 7;
    /** IchthysOS QuickQuickSettingsRowRepository.MIN_ROWS / MAX_ROWS / DEFAULT_ROWS. */
    static final int ROWS_MIN = 1;
    static final int ROWS_MAX = 5;
    static final int ROWS_DEFAULT = 1;
    /** What Settings.*.getInt returns for us when a key is unset (IchthysOS COLLAPSED_COLUMNS_UNSET / UNSET). */
    static final int UNSET = -1;

    private ShoalCollapsedTiles() {}

    /** decodeCollapsedTiles: null / empty = none; split on ","; trimmed; blanks dropped; duplicates dropped. */
    static List<String> decode(String stored) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null || stored.isEmpty()) return out;
        LinkedHashSet<String> seen = new LinkedHashSet<>();
        for (String part : stored.split(",", -1)) {
            String spec = part.trim();
            if (!spec.isEmpty()) seen.add(spec);
        }
        out.addAll(seen);
        return out;
    }

    /** readCollapsedColumns: UNSET = the default, anything else clamped. */
    static int columns(int stored) {
        return stored == UNSET ? COLUMNS_DEFAULT : clamp(stored, COLUMNS_MIN, COLUMNS_MAX);
    }

    /** QuickQuickSettingsRowRepository.currentRows: UNSET = one row, anything else clamped. */
    static int rows(int stored) {
        return stored == UNSET ? ROWS_DEFAULT : clamp(stored, ROWS_MIN, ROWS_MAX);
    }

    /**
     * The indices into {@code current} (the current tiles' specs, in tile-list order) of the tiles the row shows, in
     * row order: the picked ones that are current, else the first tiles of the list; at most columns x rows.
     */
    static int[] select(List<String> picked, List<String> current, int columns, int rows) {
        ArrayList<Integer> chosen = new ArrayList<>();
        if (picked != null && current != null) {
            for (int i = 0; i < picked.size(); i++) {
                int at = current.indexOf(picked.get(i));
                if (at >= 0 && !chosen.contains(at)) chosen.add(at);
            }
        }
        if (chosen.isEmpty() && current != null) {
            for (int i = 0; i < current.size(); i++) chosen.add(i);
        }
        int max = Math.max(0, columns) * Math.max(0, rows);
        int n = Math.min(max, chosen.size());
        int[] out = new int[n];
        for (int i = 0; i < n; i++) out[i] = chosen.get(i);
        return out;
    }

    /**
     * VerticalSpannedGrid with span 1 for every tile: {@code columns} equal cells across {@code width} with
     * {@code spacing} between them. Returns each column's left edge, then the cell width last (all in px).
     */
    static int[] cells(int width, int columns, int spacing) {
        columns = Math.max(1, columns);
        int cell = Math.max(0, (width - spacing * (columns - 1)) / columns);
        // the rounding remainder is spread over the gaps as Compose's spacedBy would leave it: centred
        int used = cell * columns + spacing * (columns - 1);
        int start = Math.max(0, (width - used) / 2);
        int[] out = new int[columns + 1];
        for (int c = 0; c < columns; c++) out[c] = start + c * (cell + spacing);
        out[columns] = cell;
        return out;
    }

    /** Unmatched circles give way at the same rate as the expanded content appears. */
    static float alphaFor(float expansion) {
        return 1f - ShoalMotion.contentAlpha(expansion, 1f);
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : Math.min(v, hi);
    }
}
