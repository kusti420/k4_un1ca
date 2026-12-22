package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * IchthysOS ShoalJunctions.kt (lines 23-145) and the big-tile rule of IconTilesInteractor.kt /
 * DefaultLargeTilesRepository.kt, on tile specs (Samsung's, e.g. "Wifi", "custom(pkg/cls)"). No Android types: src/test
 * runs it on the host.
 *
 * <p>The point where four big tiles meet (the centre of the column gutter, on the boundary between two full rows of
 * big tiles) is a junction: a slot that can hold one ordinary tile, drawn as a small circle with the four tile corners
 * around it scooped out. Junctions are positions numbered from the top and are stored as a list of slots (a spec, or
 * null for a free slot); they do not belong to the big tiles next to them. A slot whose junction does not exist (too
 * few rows) keeps its tile, which is shown at the front of the circles until the junction is back.
 */
final class ShoalJunctions {
    /** ShoalJunctions.kt:38 rows of big tiles on one page. */
    static final int ROWS_PER_PAGE = 5;
    /** ShoalJunctions.kt:39. */
    static final int WIDE_PER_PAGE = ROWS_PER_PAGE * 2;
    /** ShoalJunctions.kt:41: a page of ROWS_PER_PAGE rows has one junction less (none on the seam to the next page). */
    static final int PER_PAGE = ROWS_PER_PAGE - 1;
    /** ShoalJunctions.kt:43: circles on one page, a 6 / 5 / 6 honeycomb. */
    static final int SMALL_PER_PAGE = 17;
    /** ShoalJunctions.kt:45. */
    static final int NONE = -1;

    /**
     * IchthysOS's default big tiles: DefaultLargeTilesRepository.kt:44-46 (non-split branch) {internet, bt, cell}, as
     * Samsung's specs for the same tiles (decoded SystemUI.apk res/values/strings.xml:5522 sec_quick_settings_tiles_default
     * "Wifi,Bluetooth,...,MobileData,..."). A SET: while the key is unset the big tiles are these in tile list order.
     */
    static final List<String> DEFAULT_BIG = Collections.unmodifiableList(Arrays.asList("Wifi", "Bluetooth", "MobileData"));

    /** QSPreferencesRepository.kt:547 JUNCTION_FREE: a free slot in the stored list. */
    static final String JUNCTION_FREE = "-";

    private ShoalJunctions() {}

    /** ShoalJunctions.kt:48: the row of big tiles right above junction {@code junction}. */
    static int rowAbove(int junction) {
        return (junction / PER_PAGE) * ROWS_PER_PAGE + junction % PER_PAGE;
    }

    /** ShoalJunctions.kt:54-57: the junction on the boundary below {@code row}, or NONE (last row of a page). */
    static int below(int row) {
        if (row < 0 || row % ROWS_PER_PAGE == ROWS_PER_PAGE - 1) return NONE;
        return (row / ROWS_PER_PAGE) * PER_PAGE + row % ROWS_PER_PAGE;
    }

    /** ShoalJunctions.kt:63-69: a junction needs a full row on both sides; none on page seams. */
    static int count(int wideCount) {
        int fullRows = wideCount / 2;
        if (fullRows < 2) return 0;
        int boundaries = fullRows - 1;
        int seams = boundaries / ROWS_PER_PAGE;
        return boundaries - seams;
    }

    // --- stored keys ---------------------------------------------------------------------------------------------

    /**
     * QSPreferencesRepository.kt:550-560 decodeJunctionTiles: unset / empty = no slots; split on ","; an entry that is
     * empty or {@link #JUNCTION_FREE} is a free slot (null).
     */
    static List<String> decodeSlots(String stored) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null || stored.isEmpty()) return out;
        for (String part : stored.split(",", -1)) {
            String spec = part.trim();
            out.add(spec.isEmpty() || JUNCTION_FREE.equals(spec) ? null : spec);
        }
        return out;
    }

    /**
     * The big tiles, in order (the shared contract's k4_shoal_big_tiles; same reading as the editor's ShoalTileRules).
     * Unset (null): the {@link #DEFAULT_BIG} tiles that are in {@code specs}, in tile list order (IconTilesInteractor.kt:51
     * largeTilesSpecs defaults to repo.defaultLargeTiles; ShoalJunctions.kt:110 keeps tile list order). Stored: its
     * entries that are in {@code specs}, in stored order, each once; a stored empty string is "no big tiles".
     */
    static List<String> bigSpecs(String stored, List<String> specs) {
        ArrayList<String> out = new ArrayList<>();
        if (stored == null) {
            for (String s : specs) if (DEFAULT_BIG.contains(s) && !out.contains(s)) out.add(s);
            return out;
        }
        Set<String> current = new HashSet<>(specs);
        for (String part : stored.split(",")) {
            String s = part.trim();
            if (!s.isEmpty() && current.contains(s) && !out.contains(s)) out.add(s);
        }
        return out;
    }

    // --- layout ----------------------------------------------------------------------------------------------------

    /** ShoalJunctions.kt:88 ShoalLayout, as indices into the tile list it was made from (junction entries -1 = free). */
    static final class Layout {
        final int[] wide;
        final int[] junctions;
        final int[] circles;

        Layout(int[] wide, int[] junctions, int[] circles) {
            this.wide = wide;
            this.junctions = junctions;
            this.circles = circles;
        }

        /** ShoalTileGrid.kt:186-189: the junctions with a tile in them (only those are drawn and scoop corners). */
        int[] occupied() {
            int n = 0;
            for (int t : junctions) if (t >= 0) n++;
            int[] out = new int[n];
            int k = 0;
            for (int j = 0; j < junctions.length; j++) if (junctions[j] >= 0) out[k++] = j;
            return out;
        }
    }

    /**
     * ShoalJunctions.kt:99-122 shoalLayout over {@code tiles} (one page, or all of them). A tile named in {@code slots} is
     * a junction tile even if it is also big; slots naming tiles that are not in {@code tiles} count as free. Big tiles
     * keep {@code big}'s order (the contract's key order; IchthysOS keeps tile list order, the same when the editor
     * writes big + slots + circles as the tile list, ShoalJunctions.kt:194).
     *
     * @param slotOffset the slot of this page's first junction (PaginatedGridLayout.kt:204: page * PER_PAGE)
     */
    static Layout layout(List<String> tiles, List<String> big, List<String> slots, int slotOffset) {
        Map<String, Integer> bySpec = new HashMap<>();
        for (int i = 0; i < tiles.size(); i++) {
            String s = tiles.get(i);
            if (s != null && !bySpec.containsKey(s)) bySpec.put(s, i);
        }
        HashSet<String> slotted = new HashSet<>();
        for (String s : slots) if (s != null && bySpec.containsKey(s)) slotted.add(s);
        HashSet<String> large = new HashSet<>(big);

        ArrayList<Integer> wide = new ArrayList<>();
        HashSet<String> wideSeen = new HashSet<>();
        for (String s : big) {
            Integer i = bySpec.get(s);
            if (i != null && !slotted.contains(s) && wideSeen.add(s)) wide.add(i);
        }
        HashSet<String> placed = new HashSet<>();
        int[] junctions = new int[count(wide.size())];
        for (int index = 0; index < junctions.length; index++) {
            int at = slotOffset + index;
            String slot = at >= 0 && at < slots.size() ? slots.get(at) : null;
            Integer i = slot != null && placed.add(slot) ? bySpec.get(slot) : null;
            junctions[index] = i != null ? i : -1;
        }
        // junction tiles without a junction go first, in slot order, so they are easy to find
        ArrayList<Integer> circles = new ArrayList<>();
        for (String s : new LinkedHashSet<>(slots)) {
            if (s == null || placed.contains(s)) continue;
            Integer i = bySpec.get(s);
            if (i != null) circles.add(i);
        }
        for (int i = 0; i < tiles.size(); i++) {
            String s = tiles.get(i);
            if (s == null || bySpec.get(s) != i) continue;      // a repeated spec is one tile
            if (!large.contains(s) && !slotted.contains(s)) circles.add(i);
        }
        return new Layout(ints(wide), junctions, ints(circles));
    }

    /**
     * ShoalJunctions.kt:129-145 shoalPages: WIDE_PER_PAGE big tiles and SMALL_PER_PAGE circles a page, every junction
     * tile on the page that has its junction. Each page is a list of indices into {@code tiles} (its big tiles, its
     * junction tiles, its circles); page p starts at junction slot p * PER_PAGE. Always at least one page.
     */
    static List<int[]> pages(List<String> tiles, List<String> big, List<String> slots) {
        ArrayList<int[]> out = new ArrayList<>();
        Layout all = layout(tiles, big, slots, 0);
        int widePages = ceil(all.wide.length, WIDE_PER_PAGE);
        int circlePages = ceil(all.circles.length, SMALL_PER_PAGE);
        int n = Math.max(Math.max(widePages, circlePages), 1);
        for (int p = 0; p < n; p++) {
            ArrayList<Integer> page = new ArrayList<>();
            for (int i = p * WIDE_PER_PAGE; i < Math.min(all.wide.length, (p + 1) * WIDE_PER_PAGE); i++) page.add(all.wide[i]);
            for (int j = p * PER_PAGE; j < Math.min(all.junctions.length, (p + 1) * PER_PAGE); j++) {
                if (all.junctions[j] >= 0) page.add(all.junctions[j]);
            }
            for (int i = p * SMALL_PER_PAGE; i < Math.min(all.circles.length, (p + 1) * SMALL_PER_PAGE); i++) {
                page.add(all.circles[i]);
            }
            out.add(ints(page));
        }
        return out;
    }

    /** One page resolved for its grid: the page's own layout, as indices into the full tile list. */
    static final class Page {
        final int[] wide;
        /** Tiles of the occupied junctions, in junction order. */
        final int[] junctionTiles;
        /** The page-local junction numbers of {@link #junctionTiles} (ShoalTileGrid.kt:186-189 occupied). */
        final int[] junctionAt;
        final int[] circles;

        Page(int[] wide, int[] junctionTiles, int[] junctionAt, int[] circles) {
            this.wide = wide;
            this.junctionTiles = junctionTiles;
            this.junctionAt = junctionAt;
            this.circles = circles;
        }
    }

    /**
     * The whole panel: {@link #pages} split, then each page laid out on its own tiles with its slot offset (what
     * ShoalTileGrid.kt:172-176 does per page with LocalShoalJunctionOffset).
     */
    static List<Page> arrange(List<String> tiles, List<String> big, List<String> slots) {
        ArrayList<Page> out = new ArrayList<>();
        List<int[]> pages = pages(tiles, big, slots);
        for (int p = 0; p < pages.size(); p++) {
            int[] idx = pages.get(p);
            ArrayList<String> pageTiles = new ArrayList<>(idx.length);
            for (int i : idx) pageTiles.add(tiles.get(i));
            Layout l = layout(pageTiles, big, slots, p * PER_PAGE);
            int[] at = l.occupied();
            int[] jt = new int[at.length];
            for (int k = 0; k < at.length; k++) jt[k] = idx[l.junctions[at[k]]];
            out.add(new Page(map(l.wide, idx), jt, at, map(l.circles, idx)));
        }
        return out;
    }

    private static int[] map(int[] local, int[] idx) {
        int[] out = new int[local.length];
        for (int i = 0; i < local.length; i++) out[i] = idx[local[i]];
        return out;
    }

    private static int[] ints(List<Integer> list) {
        int[] out = new int[list.size()];
        for (int i = 0; i < out.length; i++) out[i] = list.get(i);
        return out;
    }

    private static int ceil(int a, int b) {
        return a <= 0 ? 0 : (a + b - 1) / b;
    }
}
