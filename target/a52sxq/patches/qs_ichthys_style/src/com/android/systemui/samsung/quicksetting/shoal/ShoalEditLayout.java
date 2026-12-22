package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

/**
 * The layout the Shoal tile editor works on, ported from IchthysOS ShoalJunctions.kt ShoalEditLayout (lines 147-340):
 * the big tiles in order, the junction slots and the circles of the expanded panel, and the collapsed panel's own
 * selection. Every edit is a function from one layout to the next, so a drag can show what a drop would do before
 * anything is written. Tile specs are plain strings. No Android types: src/test runs it on the host.
 *
 * The junction slots are stored in Settings.Secure k4_shoal_junctions (the format of IchthysOS ichthys_qs_junctions,
 * see ShoalTileRules.decodeJunctions), numbered per page as ShoalJunctions.kt numbers them.
 */
final class ShoalEditLayout {
    /** ShoalJunctions.kt:38-45. */
    static final int ROWS_PER_PAGE = 5;
    static final int PER_PAGE = ROWS_PER_PAGE - 1;

    final List<String> big;
    /** Null entries are free slots; never trailing nulls (ShoalJunctions.kt:164). */
    final List<String> slots;
    final List<String> circles;
    /** The collapsed panel's own tiles; empty = it follows the expanded panel (ShoalJunctions.kt:167-170). */
    final List<String> collapsed;

    ShoalEditLayout(List<String> big, List<String> slots, List<String> circles, List<String> collapsed) {
        this.big = Collections.unmodifiableList(new ArrayList<>(big));
        this.slots = Collections.unmodifiableList(new ArrayList<>(slots));
        this.circles = Collections.unmodifiableList(new ArrayList<>(circles));
        this.collapsed = Collections.unmodifiableList(new ArrayList<>(collapsed));
    }

    // --- ShoalJunctions (ShoalJunctions.kt:36-70) ------------------------------------------------------------------

    /** ShoalJunctions.rowAbove (ShoalJunctions.kt:48). */
    static int rowAbove(int junction) {
        return (junction / PER_PAGE) * ROWS_PER_PAGE + junction % PER_PAGE;
    }

    static final int NONE = -1;

    /** ShoalJunctions.below (ShoalJunctions.kt:54-57): the junction below {@code row}, NONE for a page's last row. */
    static int below(int row) {
        if (row < 0 || row % ROWS_PER_PAGE == ROWS_PER_PAGE - 1) return NONE;
        return (row / ROWS_PER_PAGE) * PER_PAGE + row % ROWS_PER_PAGE;
    }

    /** ShoalJunctions.count (ShoalJunctions.kt:63-69). */
    static int junctionCount(int wideCount) {
        int fullRows = wideCount / 2;
        if (fullRows < 2) return 0;
        int boundaries = fullRows - 1;
        int seams = boundaries / ROWS_PER_PAGE;
        return boundaries - seams;
    }

    // --- places (ShoalJunctions.kt:149-157) ------------------------------------------------------------------------

    static final int BIG = 0, JUNCTION = 1, CIRCLE = 2;

    /** ShoalPlace: kind (BIG / JUNCTION / CIRCLE) and index (big index, slot, or index of {@link #shownCircles}). */
    static final class Place {
        final int kind, index;

        Place(int kind, int index) {
            this.kind = kind;
            this.index = index;
        }

        @Override
        public boolean equals(Object o) {
            return o instanceof Place && ((Place) o).kind == kind && ((Place) o).index == index;
        }

        @Override
        public int hashCode() {
            return kind * 31 + index;
        }

        @Override
        public String toString() {
            return (kind == BIG ? "Big(" : kind == JUNCTION ? "Junction(" : "Circle(") + index + ")";
        }
    }

    // --- derived (ShoalJunctions.kt:178-205) -----------------------------------------------------------------------

    int junctionCount() {
        return junctionCount(big.size());
    }

    /** Junction tiles whose junction does not exist at the moment, in slot order. */
    List<String> displaced() {
        ArrayList<String> out = new ArrayList<>();
        for (int i = junctionCount(); i < slots.size(); i++) if (slots.get(i) != null) out.add(slots.get(i));
        return out;
    }

    /** The circles as the panel shows them. */
    List<String> shownCircles() {
        ArrayList<String> out = new ArrayList<>(displaced());
        out.addAll(circles);
        return out;
    }

    /** The tile in junction {@code slot}, or null if it is free or does not exist. */
    String junctionTile(int slot) {
        return slot >= 0 && slot < junctionCount() && slot < slots.size() ? slots.get(slot) : null;
    }

    /** Every tile of the layout, in the order written to the tile list (ShoalJunctions.kt:194). */
    List<String> tileSpecs() {
        ArrayList<String> out = new ArrayList<>(big);
        for (String s : slots) if (s != null) out.add(s);
        out.addAll(circles);
        return out;
    }

    boolean contains(String spec) {
        return placeOf(spec) != null;
    }

    Place placeOf(String spec) {
        int b = big.indexOf(spec);
        if (b >= 0) return new Place(BIG, b);
        int slot = slots.indexOf(spec);
        if (slot >= 0 && slot < junctionCount()) return new Place(JUNCTION, slot);
        int c = shownCircles().indexOf(spec);
        return c >= 0 ? new Place(CIRCLE, c) : null;
    }

    // --- edits (ShoalJunctions.kt:207-298) -------------------------------------------------------------------------

    /** {@code spec} as a big tile at {@code index} (Integer.MAX_VALUE = the end), wherever it was before. */
    ShoalEditLayout toBig(String spec, int index) {
        ShoalEditLayout rest = without(spec);
        return new ShoalEditLayout(inserted(rest.big, index, spec), rest.slots, rest.circles, rest.collapsed).trimmed();
    }

    ShoalEditLayout toBig(String spec) {
        return toBig(spec, Integer.MAX_VALUE);
    }

    /**
     * {@code spec} as a circle at {@code shownIndex} of {@link #shownCircles}, wherever it was before. It always lands
     * among the ordinary circles, after the junction tiles that are waiting for a junction.
     */
    ShoalEditLayout toCircle(String spec, int shownIndex) {
        ShoalEditLayout rest = without(spec);
        int index = shownIndex == Integer.MAX_VALUE ? shownIndex : shownIndex - rest.displaced().size();
        return new ShoalEditLayout(rest.big, rest.slots, inserted(rest.circles, index, spec), rest.collapsed).trimmed();
    }

    ShoalEditLayout toCircle(String spec) {
        return toCircle(spec, Integer.MAX_VALUE);
    }

    /**
     * {@code spec} in junction {@code slot}; a tile already there takes the place spec came from. Null when the junction
     * would not exist afterwards (ShoalJunctions.kt:224-251).
     */
    ShoalEditLayout toJunction(String spec, int slot) {
        if (slot < 0) return null;
        Place from = placeOf(spec);
        if (new Place(JUNCTION, slot).equals(from)) return null;
        ShoalEditLayout rest = without(spec);
        String other = slot < rest.slots.size() ? rest.slots.get(slot) : null;
        ShoalEditLayout next = rest.withSlot(slot, spec);
        if (other != null) {
            if (from == null) {
                ArrayList<String> c = new ArrayList<>();
                c.add(other);
                c.addAll(next.circles);
                next = new ShoalEditLayout(next.big, next.slots, c, next.collapsed);
            } else if (from.kind == BIG) {
                next = new ShoalEditLayout(inserted(next.big, from.index, other), next.slots, next.circles, next.collapsed);
            } else if (from.kind == JUNCTION) {
                next = next.withSlot(from.index, other);
            } else {
                next = new ShoalEditLayout(next.big, next.slots,
                        inserted(next.circles, from.index - next.displaced().size(), other), next.collapsed);
            }
        }
        if (slot >= next.junctionCount()) return null;
        return next.trimmed();
    }

    /** The top-most free junction spec can move to, or -1 (ShoalJunctions.kt:254-258). */
    int freeJunctionFor(String spec) {
        for (int i = 0; i < junctionCount(); i++) {
            if (junctionTile(i) == null && toJunction(spec, i) != null) return i;
        }
        return -1;
    }

    /** The junctions spec can move to, free or not (ShoalJunctions.kt:261-263). */
    Set<Integer> junctionsFor(String spec) {
        HashSet<Integer> out = new HashSet<>();
        for (int i = 0; i < junctionCount(); i++) if (toJunction(spec, i) != null) out.add(i);
        return out;
    }

    /**
     * Takes spec out of the expanded panel (ShoalJunctions.kt:265-266). The collapsed panel keeps it if it has it: it
     * becomes a collapsed-only tile (kept in the tile list, k4_shoal_quick_only_tiles).
     */
    ShoalEditLayout remove(String spec) {
        return without(spec).trimmed();
    }

    /** The collapsed panel's tiles that are not in the expanded panel (IchthysOS collapsedOnly). */
    List<String> collapsedOnly() {
        List<String> expanded = tileSpecs();
        ArrayList<String> out = new ArrayList<>();
        for (String s : collapsed) if (!expanded.contains(s)) out.add(s);
        return out;
    }

    /** A drop target that is not a place: the tray under the panel (ShoalEditState.targetAt's Tray). */
    static final int TRAY = 3;

    /**
     * What dropping {@code spec} on the target ({@link #BIG} / {@link #JUNCTION} / {@link #CIRCLE} with its index, or
     * {@link #TRAY}) would give (ShoalEditState.preview, ShoalEditTileGrid.kt:223-318); null when the drop changes
     * nothing: the tile's own place, a junction that would not exist afterwards, the tray for a tile that is not
     * {@code removable} (one dragged out of the tray goes back to it).
     */
    ShoalEditLayout dropOn(String spec, int kind, int index, boolean removable) {
        ShoalEditLayout p = null;
        if (kind == BIG) p = toBig(spec, index);
        else if (kind == JUNCTION) p = toJunction(spec, index);
        else if (kind == CIRCLE) p = toCircle(spec, index);
        else if (kind == TRAY && removable) p = remove(spec);
        return p != null && !p.equals(this) ? p : null;
    }

    // --- the stores' form (ShoalTileStore) ---------------------------------------------------------------------------

    /** A layout as ShoalTileStore writes it: Samsung's tile list and the four k4_shoal_* keys (null = key deleted). */
    static final class Stored {
        final List<String> tiles;
        final String big, junctions, quick, quickOnly;

        Stored(List<String> tiles, String big, String junctions, String quick, String quickOnly) {
            this.tiles = tiles;
            this.big = big;
            this.junctions = junctions;
            this.quick = quick;
            this.quickOnly = quickOnly;
        }
    }

    /**
     * This layout for the stores. {@code allowed}: every spec that may be written (the current tiles and the catalog
     * Samsung offers); others are dropped everywhere, so Samsung's panel is never given a spec it cannot create and no
     * key names a tile that is not in the list.
     */
    Stored encode(Collection<String> allowed) {
        ArrayList<String> tiles = new ArrayList<>();
        for (String s : tileSpecs()) if (allowed.contains(s) && !tiles.contains(s)) tiles.add(s);
        // the collapsed-only tiles stay in (or join) the tile list, after the expanded panel's (IconTilesInteractor)
        ArrayList<String> only = new ArrayList<>();
        for (String s : collapsedOnly()) {
            if (allowed.contains(s) && !tiles.contains(s)) {
                tiles.add(s);
                only.add(s);
            }
        }
        ArrayList<String> b = new ArrayList<>();
        for (String s : big) if (tiles.contains(s)) b.add(s);
        ArrayList<String> quick = new ArrayList<>();
        for (String s : collapsed) if (tiles.contains(s)) quick.add(s);
        ArrayList<String> sl = new ArrayList<>();
        for (String s : slots) sl.add(s != null && tiles.contains(s) ? s : null);
        return new Stored(tiles, ShoalTileRules.encodeBig(b), ShoalTileRules.encodeJunctions(sl),
                ShoalTileRules.encode(quick), ShoalTileRules.encode(only));
    }

    /** The layout the stores hold: Samsung's tile list {@code specs} and the keys as stored (null = unset). */
    static ShoalEditLayout decode(List<String> specs, String big, String junctions, String quick) {
        return decode(specs, big, junctions, quick, null);
    }

    /**
     * As {@link #decode(List, String, String, String)} with the collapsed-only key: the expanded panel is the tile list
     * without the collapsed-only tiles, the collapsed panel's picks come from the whole list.
     */
    static ShoalEditLayout decode(List<String> specs, String big, String junctions, String quick, String quickOnly) {
        List<String> expanded = ShoalTileRules.expandedSpecs(specs, quickOnly, quick);
        ShoalEditLayout l = ofOrdered(expanded, ShoalTileRules.bigSpecs(big, expanded),
                ShoalTileRules.junctionSlots(junctions, expanded), new ArrayList<>());
        return l.withCollapsed(ShoalTileRules.pickedQuick(quick, specs));
    }

    /** A copy with the collapsed panel's own tiles set (empty = follow the expanded panel). */
    ShoalEditLayout withCollapsed(List<String> picked) {
        return new ShoalEditLayout(big, slots, circles, picked);
    }

    /**
     * The collapsed panel's tiles: the ones picked or, while none are, the first {@code limit} of {@code order}
     * (ShoalJunctions.kt:274-276).
     */
    List<String> collapsedOr(List<String> order, int limit) {
        if (!collapsed.isEmpty()) return collapsed;
        return new ArrayList<>(order.subList(0, Math.min(Math.max(limit, 0), order.size())));
    }

    private ShoalEditLayout without(String spec) {
        ArrayList<String> b = new ArrayList<>(big);
        b.remove(spec);
        ArrayList<String> s = new ArrayList<>(slots.size());
        for (String x : slots) s.add(Objects.equals(x, spec) ? null : x);
        ArrayList<String> c = new ArrayList<>(circles);
        c.remove(spec);
        return new ShoalEditLayout(b, s, c, collapsed);
    }

    private ShoalEditLayout withSlot(int slot, String spec) {
        ArrayList<String> padded = new ArrayList<>(slots);
        while (padded.size() < slot + 1) padded.add(null);
        padded.set(slot, spec);
        return new ShoalEditLayout(big, padded, circles, collapsed);
    }

    private ShoalEditLayout trimmed() {
        if (slots.isEmpty() || slots.get(slots.size() - 1) != null) return this;
        ArrayList<String> s = new ArrayList<>(slots);
        while (!s.isEmpty() && s.get(s.size() - 1) == null) s.remove(s.size() - 1);
        return new ShoalEditLayout(big, s, circles, collapsed);
    }

    /** ShoalJunctions.kt:335-338: index clamped to [0, size]. */
    static List<String> inserted(List<String> list, int index, String element) {
        int at = Math.max(0, Math.min(index, list.size()));
        ArrayList<String> out = new ArrayList<>(list.size() + 1);
        out.addAll(list.subList(0, at));
        out.add(element);
        out.addAll(list.subList(at, list.size()));
        return out;
    }

    /**
     * ShoalEditLayout.of (ShoalJunctions.kt:312-331): the layout of the {@code current} tiles. A spec in
     * {@code collapsed} that is not current is dropped (PORT: IchthysOS also keeps its collapsedOnly tiles; see
     * {@link #remove}).
     */
    static ShoalEditLayout of(List<String> current, Collection<String> large, List<String> slots,
            List<String> collapsed) {
        Set<String> currentSet = new HashSet<>(current);
        HashSet<String> seen = new HashSet<>();
        ArrayList<String> cleanSlots = new ArrayList<>();
        for (String s : slots) cleanSlots.add(s != null && currentSet.contains(s) && seen.add(s) ? s : null);
        while (!cleanSlots.isEmpty() && cleanSlots.get(cleanSlots.size() - 1) == null) {
            cleanSlots.remove(cleanSlots.size() - 1);
        }
        Set<String> largeSet = new HashSet<>(large);
        ArrayList<String> b = new ArrayList<>(), c = new ArrayList<>();
        for (String s : current) {
            if (seen.contains(s)) continue;
            if (largeSet.contains(s)) b.add(s); else c.add(s);
        }
        LinkedHashSet<String> col = new LinkedHashSet<>();
        for (String s : collapsed) if (currentSet.contains(s)) col.add(s);
        return new ShoalEditLayout(b, cleanSlots, c, new ArrayList<>(col));
    }

    /**
     * {@link #of} with the big tiles in {@code bigOrdered}'s order (k4_shoal_big_tiles is ordered; IchthysOS keeps the
     * big tiles in tile list order, which the editor's writes make the same).
     */
    static ShoalEditLayout ofOrdered(List<String> current, List<String> bigOrdered, List<String> slots,
            List<String> collapsed) {
        ShoalEditLayout l = of(current, bigOrdered, slots, collapsed);
        ArrayList<String> b = new ArrayList<>();
        for (String s : bigOrdered) if (l.big.contains(s) && !b.contains(s)) b.add(s);
        return new ShoalEditLayout(b, l.slots, l.circles, l.collapsed);
    }

    // --- the collapsed page's drop maths (ShoalEditCollapsedPage.kt:176-200) ----------------------------------------

    /**
     * What dropping {@code spec} at place {@code index} of the collapsed panel's {@code tiles} gives, or null (no room
     * for a tile from the tray). Same as ShoalCollapsedEditState.hover's Place branch.
     */
    static List<String> collapsedPlace(List<String> tiles, String spec, int index, int capacity) {
        ArrayList<String> others = new ArrayList<>(tiles);
        others.remove(spec);
        if (others.size() >= capacity) return null;
        return inserted(others, index, spec);
    }

    /** The Tray branch: a moved tile leaves unless it is the last one; a tile from the tray goes back (null). */
    static List<String> collapsedToTray(List<String> tiles, String spec, boolean move) {
        ArrayList<String> others = new ArrayList<>(tiles);
        others.remove(spec);
        return move && !others.isEmpty() ? others : null;
    }

    // --- honeycombRowOf (ShoalEditTileGrid.kt:1850-1857) -----------------------------------------------------------

    /** The honeycomb row (from 0) of the circle at {@code index} when there are {@code count} circles. */
    static int honeycombRowOf(int index, int count) {
        int before = 0;
        int[][] rows = ShoalLayout.honeycombRows(count, ShoalLayout.MAX_PER_ROW);
        for (int r = 0; r < rows.length; r++) {
            before += rows[r][0];
            if (index < before) return r;
        }
        return 0;
    }

    @Override
    public boolean equals(Object o) {
        if (!(o instanceof ShoalEditLayout)) return false;
        ShoalEditLayout l = (ShoalEditLayout) o;
        return big.equals(l.big) && slots.equals(l.slots) && circles.equals(l.circles) && collapsed.equals(l.collapsed);
    }

    @Override
    public int hashCode() {
        return Objects.hash(big, slots, circles, collapsed);
    }

    @Override
    public String toString() {
        return "ShoalEditLayout(big=" + big + ", slots=" + slots + ", circles=" + circles + ", collapsed=" + collapsed
                + ")";
    }
}
