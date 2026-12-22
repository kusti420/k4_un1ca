package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/**
 * Host test (run.sh) of the tile editor's rules: ShoalTileRules (the k4_shoal_* keys: storage format, defaults while
 * unset, filtering of specs Samsung does not have, what a removal does to them, categories), ShoalEditLayout (the
 * ShoalJunctions.kt editor model: every drop of a drag between big tiles, junctions, circles, the tray and the collapsed
 * row, and its form in the stores) and ShoalEditHistory (pending edits, undo, reset) against a store whose tile list
 * answers late, as Samsung's does.
 */
public final class EditTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static void eq(Object got, Object want, String what) {
        check(java.util.Objects.equals(got, want), what + ": got " + got + ", want " + want);
    }

    private static List<String> l(String... s) {
        return new ArrayList<>(Arrays.asList(s));
    }

    private static final List<String> NONE = Collections.emptyList();

    public static void main(String[] args) {
        rules();
        junctionKey();
        layout();
        junctions();
        collapsed();
        categories();
        drops();
        collapsedRow();
        storesRoundTrip();
        collapsedOnly();
        motion();
        randomEdits();
        history();
        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }

    private static void rules() {
        List<String> specs = l("Bluetooth", "Flashlight", "Wifi", "Dnd", "MobileData", "custom(a/.B)");
        // encode / decode
        eq(ShoalTileRules.decode(null), NONE, "decode null");
        eq(ShoalTileRules.decode(""), NONE, "decode empty");
        eq(ShoalTileRules.decode(" Wifi, ,Dnd,Wifi ,"), l("Wifi", "Dnd"), "decode trims, drops blanks and repeats");
        eq(ShoalTileRules.encode(l("Wifi", "Dnd", "Wifi")), "Wifi,Dnd", "encode drops repeats");
        eq(ShoalTileRules.encode(NONE), null, "encode none = delete");
        eq(ShoalTileRules.encodeBig(NONE), "", "big none = empty string, not unset");
        // big: unset = IchthysOS default set (Wi-Fi, Bluetooth, mobile data) in tile list order
        eq(ShoalTileRules.bigSpecs(null, specs), l("Bluetooth", "Wifi", "MobileData"), "big default, list order");
        eq(ShoalTileRules.bigSpecs(null, l("Flashlight")), NONE, "big default without those tiles");
        eq(ShoalTileRules.bigSpecs("", specs), NONE, "big stored empty = none");
        eq(ShoalTileRules.bigSpecs("Dnd,Gone,Wifi", specs), l("Dnd", "Wifi"), "big in key order, unknown ignored");
        // quick: unset = the first capacity tiles of the list
        eq(ShoalTileRules.quickSpecs(null, specs, 3), l("Bluetooth", "Flashlight", "Wifi"), "quick default");
        eq(ShoalTileRules.quickSpecs("", specs, 3), l("Bluetooth", "Flashlight", "Wifi"), "quick empty = default");
        eq(ShoalTileRules.quickSpecs("Gone,Dnd,custom(a/.B)", specs, 7), l("Dnd", "custom(a/.B)"),
                "quick key order, unknown ignored");
        eq(ShoalTileRules.quickSpecs("Gone", specs, 2), l("Bluetooth", "Flashlight"), "quick all unknown = default");
        eq(ShoalTileRules.pickedQuick("Gone", specs), NONE, "picked quick all unknown = following");
        eq(ShoalTileRules.QUICK_CAPACITY, 7, "default capacity 7 x 1");
        // removal propagation
        eq(ShoalTileRules.dropFrom("Wifi,Dnd", l("Dnd"), true), "Wifi", "drop from big");
        eq(ShoalTileRules.dropFrom("Dnd", l("Dnd"), true), "", "big emptied stays empty (no default back)");
        eq(ShoalTileRules.dropFrom("Dnd", l("Dnd"), false), null, "quick emptied = follow (deleted)");
        eq(ShoalTileRules.dropFrom(null, l("Dnd"), true), null, "unset big stays unset");
        eq(ShoalTileRules.removed(l("a", "b", "c"), l("c", "a")).toString(), "[b]", "removed specs");
    }

    private static void junctionKey() {
        eq(ShoalTileRules.decodeJunctions("Location,-,Dnd,-,"), Arrays.asList("Location", null, "Dnd"),
                "decode junctions: '-' free, trailing free dropped");
        eq(ShoalTileRules.decodeJunctions(null), NONE, "decode junctions null");
        eq(ShoalTileRules.encodeJunctions(Arrays.asList("A", null, "B", null)), "A,-,B", "encode junctions");
        eq(ShoalTileRules.encodeJunctions(Arrays.asList(null, null)), null, "no slot holds a tile = delete");
        eq(ShoalTileRules.junctionSlots("A,Gone,B", l("A", "B")), Arrays.asList("A", null, "B"),
                "slot naming an unknown spec is free");
        eq(ShoalTileRules.freeJunctions("A,B", l("B")), "A", "removed tile frees its slot");
        eq(ShoalTileRules.freeJunctions("A,B", l("A")), "-,B", "removed tile frees its slot (leading)");
    }

    private static ShoalEditLayout lay(List<String> big, List<String> slots, List<String> circles) {
        return new ShoalEditLayout(big, slots, circles, NONE);
    }

    private static void layout() {
        ShoalEditLayout a = ShoalEditLayout.of(l("W", "B", "F", "D"), l("W", "B"), NONE, l("D", "Gone"));
        eq(a.big, l("W", "B"), "of: big in list order");
        eq(a.circles, l("F", "D"), "of: circles");
        eq(a.collapsed, l("D"), "of: collapsed keeps current specs only");
        ShoalEditLayout o = ShoalEditLayout.ofOrdered(l("W", "B", "F", "D"), l("B", "W"), NONE, NONE);
        eq(o.big, l("B", "W"), "ofOrdered: big in key order");
        eq(a.tileSpecs(), l("W", "B", "F", "D"), "tile list = big + slots + circles");
        eq(a.toBig("F", 0).big, l("F", "W", "B"), "toBig at 0");
        eq(a.toBig("F").circles, l("D"), "toBig leaves the circles");
        eq(a.toCircle("W", 0).circles, l("W", "F", "D"), "toCircle front");
        eq(a.toCircle("W").big, l("B"), "toCircle leaves the big tiles");
        eq(a.toCircle("X").tileSpecs(), l("W", "B", "F", "D", "X"), "tray tile appended as circle");
        ShoalEditLayout r = a.withCollapsed(l("D", "F")).remove("D");
        eq(r.tileSpecs(), l("W", "B", "F"), "remove from panel");
        eq(r.collapsed, l("D", "F"), "remove keeps it in the collapsed panel (ShoalJunctions.kt:265-266)");
        eq(r.collapsedOnly(), l("D"), "where it is collapsed-only now");
        eq(a.placeOf("F"), new ShoalEditLayout.Place(ShoalEditLayout.CIRCLE, 0), "placeOf circle");
        eq(a.placeOf("B"), new ShoalEditLayout.Place(ShoalEditLayout.BIG, 1), "placeOf big");
        eq(a.placeOf("X"), null, "placeOf absent");
        eq(ShoalEditLayout.inserted(l("a", "b"), 99, "c"), l("a", "b", "c"), "inserted clamps");
        eq(ShoalEditLayout.inserted(l("a", "b"), -3, "c"), l("c", "a", "b"), "inserted clamps low");
        eq(ShoalEditLayout.honeycombRowOf(0, 10), 0, "honeycomb row of first circle");
        eq(ShoalEditLayout.honeycombRowOf(9, 10), 1, "honeycomb row of 10th of 10 (5 / 5)");
    }

    private static void junctions() {
        // ShoalJunctions.count: a junction needs a full row on both sides; none on a page seam (5 rows a page)
        eq(ShoalEditLayout.junctionCount(3), 0, "3 big: no junction");
        eq(ShoalEditLayout.junctionCount(4), 1, "4 big: 1 junction");
        eq(ShoalEditLayout.junctionCount(10), 4, "10 big: 4 junctions");
        eq(ShoalEditLayout.junctionCount(12), 4, "12 big: seam after row 5");
        eq(ShoalEditLayout.junctionCount(14), 5, "14 big: 5 junctions");
        eq(ShoalEditLayout.rowAbove(4), 5, "junction 4 is under row 5 (page 2)");
        eq(ShoalEditLayout.below(4), ShoalEditLayout.NONE, "no junction below a page's last row");
        eq(ShoalEditLayout.below(5), 4, "first junction of page 2");
        ShoalEditLayout a = lay(l("A", "B", "C", "D"), NONE, l("E", "F"));
        eq(a.junctionCount(), 1, "layout junction count");
        ShoalEditLayout j = a.toJunction("E", 0);
        eq(j.slots, Arrays.asList("E"), "circle to junction");
        eq(j.circles, l("F"), "circle left the circles");
        eq(j.placeOf("E"), new ShoalEditLayout.Place(ShoalEditLayout.JUNCTION, 0), "placeOf junction");
        eq(j.tileSpecs(), l("A", "B", "C", "D", "E", "F"), "junction tile written between big and circles");
        ShoalEditLayout swap = j.toJunction("F", 0);
        eq(swap.slots, Arrays.asList("F"), "swap: F in the junction");
        eq(swap.circles, l("E"), "swap: E takes F's place");
        eq(a.toJunction("A", 0), null, "a big tile leaving the last full row takes the junction with it");
        eq(j.toJunction("E", 0), null, "own junction: null");
        eq(a.freeJunctionFor("E"), 0, "free junction for a circle");
        eq(a.junctionsFor("E").toString(), "[0]", "junctions a circle can take");
        ShoalEditLayout small = j.toCircle("A");
        eq(small.junctionCount(), 0, "fewer big tiles: the junction is gone");
        eq(small.displaced(), l("E"), "its tile waits at the front of the circles");
        eq(small.shownCircles(), l("E", "F", "A"), "displaced tile shown first, then the circles");
        eq(j.remove("E").slots, NONE, "remove frees and trims the slot");
        ShoalEditLayout back = j.toBig("E");
        eq(back.big, l("A", "B", "C", "D", "E"), "junction tile made big");
        eq(back.slots, NONE, "and its slot freed");
    }

    private static void collapsed() {
        ShoalEditLayout a = new ShoalEditLayout(l("A", "B"), NONE, l("C", "D", "E"), NONE);
        eq(a.collapsedOr(a.tileSpecs(), 3), l("A", "B", "C"), "following: the first tiles");
        eq(a.withCollapsed(l("E")).collapsedOr(a.tileSpecs(), 3), l("E"), "own tiles");
        eq(ShoalEditLayout.collapsedPlace(l("A", "B"), "C", 0, 3), l("C", "A", "B"), "tray tile placed");
        eq(ShoalEditLayout.collapsedPlace(l("A", "B", "C"), "D", 1, 3), null, "no room for a tray tile");
        eq(ShoalEditLayout.collapsedPlace(l("A", "B", "C"), "A", 9, 3), l("B", "C", "A"), "move to the end");
        eq(ShoalEditLayout.collapsedToTray(l("A", "B"), "A", true), l("B"), "moved to the tray: out");
        eq(ShoalEditLayout.collapsedToTray(l("A"), "A", true), null, "the last tile stays");
        eq(ShoalEditLayout.collapsedToTray(l("A"), "B", false), null, "a tray tile goes back");
    }

    private static final int BIG = ShoalEditLayout.BIG, JUNCTION = ShoalEditLayout.JUNCTION,
            CIRCLE = ShoalEditLayout.CIRCLE, TRAY = ShoalEditLayout.TRAY;

    private static ShoalEditLayout.Place place(int kind, int index) {
        return new ShoalEditLayout.Place(kind, index);
    }

    /** No tile twice, no slot list ending in a free slot, the collapsed tiles all in the panel. */
    private static void sound(ShoalEditLayout x, String what) {
        List<String> all = x.tileSpecs();
        check(new java.util.HashSet<>(all).size() == all.size(), what + ": a tile twice in " + x);
        check(x.slots.isEmpty() || x.slots.get(x.slots.size() - 1) != null, what + ": trailing free slot in " + x);
        check(new java.util.HashSet<>(x.collapsed).size() == x.collapsed.size(), what + ": collapsed tile twice in " + x);
    }

    /** A drag of {@code spec} dropped on (kind, index), as ShoalEditView.ExpandedPage does it. */
    private static ShoalEditLayout drop(ShoalEditLayout from, String spec, int kind, int index, String what) {
        boolean wasIn = from.contains(spec);
        ShoalEditLayout to = from.dropOn(spec, kind, index, true);
        if (to == null) return from;                    // the drop changes nothing
        sound(to, what);
        java.util.HashSet<String> want = new java.util.HashSet<>(from.tileSpecs());
        if (kind == TRAY) want.remove(spec); else want.add(spec);
        eq(new java.util.HashSet<>(to.tileSpecs()), want, what + ": tiles after the drop");
        if (kind != TRAY) {
            ShoalEditLayout.Place at = to.placeOf(spec);
            check(at != null && (at.kind == kind || (kind == JUNCTION && false)), what + ": lands as " + at);
        } else {
            check(wasIn && !to.contains(spec), what + ": gone after the tray");
        }
        return to;
    }

    /** Six big tiles (three rows, two junctions), E in junction 0, four circles. */
    private static ShoalEditLayout six() {
        return new ShoalEditLayout(l("A", "B", "C", "D", "G", "H"), Arrays.asList("E"), l("F", "I", "J", "K"), NONE);
    }

    private static void drops() {
        ShoalEditLayout a = six();
        eq(a.junctionCount(), 2, "six big tiles: two junctions");

        // --- big tile onto big tiles: reorder within the pills
        ShoalEditLayout x = drop(a, "A", BIG, 3, "big to big");
        eq(x.big, l("B", "C", "D", "A", "G", "H"), "big A dropped on place 3");
        eq(x.slots, Arrays.asList("E"), "the junction tile stays in its junction");
        eq(drop(a, "H", BIG, 0, "big to front").big, l("H", "A", "B", "C", "D", "G"), "last big tile to the front");
        eq(drop(a, "A", BIG, 99, "big past the end").big, l("B", "C", "D", "G", "H", "A"), "past the last place = the end");
        eq(a.dropOn("A", BIG, 0, true), null, "dropped on its own place: nothing changes");
        eq(a.dropOn("H", BIG, 5, true), null, "last tile on the last place: nothing changes");
        eq(a.dropOn("H", BIG, 6, true), null, "last tile past the end: nothing changes");

        // --- big tile onto circles: the pills shrink, the junction that loses its row displaces its tile
        x = drop(a, "A", CIRCLE, 0, "big to circle");
        eq(x.big, l("B", "C", "D", "G", "H"), "five big tiles left");
        eq(x.junctionCount(), 1, "five big tiles: one junction left");
        eq(x.junctionTile(0), "E", "E keeps junction 0");
        eq(x.circles, l("A", "F", "I", "J", "K"), "A is the first circle");
        ShoalEditLayout two = drop(drop(drop(a, "A", CIRCLE, 9, "1"), "B", CIRCLE, 9, "2"), "C", CIRCLE, 9, "3");
        eq(two.big, l("D", "G", "H"), "three big tiles");
        eq(two.junctionCount(), 0, "no junction with one full row");
        eq(two.displaced(), l("E"), "E waits for its junction");
        eq(two.shownCircles(), l("E", "F", "I", "J", "K", "A", "B", "C"), "the waiting tile is shown first");
        eq(two.placeOf("E"), place(CIRCLE, 0), "and counts as a circle");
        // a circle dropped in front of the waiting tile still lands behind it (it is not a circle of its own yet)
        eq(drop(two, "K", CIRCLE, 0, "circle before displaced").circles, l("K", "F", "I", "J", "A", "B", "C"),
                "circle dropped on the waiting tile's cell");
        // the big tiles come back: E is in its junction again
        ShoalEditLayout again = drop(two, "A", BIG, 0, "circle back to big");
        eq(again.junctionCount(), 1, "four big tiles: the junction is back");
        eq(again.junctionTile(0), "E", "with its tile");
        eq(again.displaced(), NONE, "nothing waiting");

        // --- big tile onto a junction
        eq(a.dropOn("A", JUNCTION, 1, true), null, "a big tile cannot take a junction its own leaving removes");
        ShoalEditLayout eight = new ShoalEditLayout(l("A", "B", "C", "D", "G", "H", "L", "M"), Arrays.asList("E"),
                l("F", "I"), NONE);
        eq(eight.junctionCount(), 3, "eight big tiles: three junctions");
        x = drop(eight, "A", JUNCTION, 1, "big to free junction");
        eq(x.big, l("B", "C", "D", "G", "H", "L", "M"), "seven big tiles");
        eq(x.slots, Arrays.asList("E", "A"), "A in junction 1");
        x = drop(eight, "A", JUNCTION, 0, "big to taken junction");
        eq(x.slots, Arrays.asList("A"), "A took junction 0");
        eq(x.big, l("E", "B", "C", "D", "G", "H", "L", "M"), "E took A's place among the big tiles");

        // --- junction tile onto big tiles, circles, another junction
        x = drop(a, "E", BIG, 2, "junction to big");
        eq(x.big, l("A", "B", "E", "C", "D", "G", "H"), "E is a big tile");
        eq(x.slots, NONE, "its junction is free (and trimmed)");
        x = drop(a, "E", CIRCLE, 2, "junction to circle");
        eq(x.circles, l("F", "I", "E", "J", "K"), "E among the circles");
        eq(x.slots, NONE, "junction freed");
        x = drop(a, "E", JUNCTION, 1, "junction to free junction");
        eq(x.slots, Arrays.asList(null, "E"), "E moved down, junction 0 free");
        eq(ShoalTileRules.encodeJunctions(x.slots), "-,E", "stored with the free slot");
        eq(a.dropOn("E", JUNCTION, 0, true), null, "its own junction: nothing changes");
        ShoalEditLayout both = drop(a, "F", JUNCTION, 1, "circle to free junction");
        eq(both.slots, Arrays.asList("E", "F"), "both junctions taken");
        x = drop(both, "E", JUNCTION, 1, "junction swap");
        eq(x.slots, Arrays.asList("F", "E"), "the two junction tiles swapped");
        eq(a.dropOn("E", JUNCTION, 2, true), null, "a junction that does not exist");
        eq(a.dropOn("E", JUNCTION, -1, true), null, "a negative junction");

        // --- circle onto circles, big tiles, junctions
        x = drop(a, "K", CIRCLE, 0, "circle to circle");
        eq(x.circles, l("K", "F", "I", "J"), "last circle to the front");
        eq(drop(a, "F", CIRCLE, 2, "circle forward").circles, l("I", "J", "F", "K"), "a circle takes the cell it is over");
        eq(a.dropOn("I", CIRCLE, 1, true), null, "its own cell: nothing changes");
        x = drop(a, "J", BIG, 6, "circle to big");
        eq(x.big, l("A", "B", "C", "D", "G", "H", "J"), "circle made big at the end");
        eq(x.circles, l("F", "I", "K"), "and gone from the circles");
        x = drop(a, "I", JUNCTION, 0, "circle to taken junction");
        eq(x.slots, Arrays.asList("I"), "I took the junction");
        eq(x.circles, l("F", "E", "J", "K"), "E took I's cell");

        // --- the tray: remove, add, and a tile that may not be removed
        x = drop(a, "A", TRAY, 0, "big to tray");
        eq(x.big, l("B", "C", "D", "G", "H"), "removed big tile");
        x = drop(a, "E", TRAY, 0, "junction to tray");
        eq(x.slots, NONE, "removed junction tile");
        x = drop(a.withCollapsed(l("K", "A")), "K", TRAY, 0, "circle to tray");
        eq(x.circles, l("F", "I", "J"), "removed circle");
        eq(x.collapsed, l("K", "A"), "and the collapsed row keeps it (collapsed-only)");
        eq(a.dropOn("A", TRAY, 0, false), null, "not removable: the tray does nothing");
        eq(a.dropOn("X", TRAY, 0, true), null, "a tray tile dropped back on the tray");
        x = drop(a, "X", BIG, 1, "tray to big");
        eq(x.big, l("A", "X", "B", "C", "D", "G", "H"), "tray tile as a big tile");
        x = drop(a, "X", CIRCLE, 4, "tray to circle");
        eq(x.circles, l("F", "I", "J", "K", "X"), "tray tile as the last circle");
        x = drop(a, "X", JUNCTION, 1, "tray to free junction");
        eq(x.slots, Arrays.asList("E", "X"), "tray tile in the free junction");
        x = drop(a, "X", JUNCTION, 0, "tray to taken junction");
        eq(x.slots, Arrays.asList("X"), "tray tile in the taken junction");
        eq(x.circles, l("E", "F", "I", "J", "K"), "the tile that was there becomes the first circle");

        // --- across a page seam: 12 big tiles = 6 rows, junctions 0..3 on page 1, none between rows 5 and 6
        ShoalEditLayout twelve = new ShoalEditLayout(l("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "m"),
                NONE, l("p", "q"), NONE);
        eq(twelve.junctionCount(), 4, "twelve big tiles: four junctions");
        eq(twelve.dropOn("p", JUNCTION, 4, true), null, "no junction on the seam");
        x = drop(twelve, "p", JUNCTION, 3, "last junction of the first page");
        eq(x.slots, Arrays.asList(null, null, null, "p"), "three free slots before it");
        ShoalEditLayout fourteen = drop(drop(x, "q", BIG, 99, "13"), "z", BIG, 99, "14");
        eq(fourteen.junctionCount(), 5, "fourteen big tiles: the second page has its first junction");
        eq(ShoalEditLayout.rowAbove(4), 5, "under the second page's first row");
    }

    /** The collapsed page's drags (ShoalEditView.CollapsedPage.hover / drop). */
    private static void collapsedRow() {
        ShoalEditLayout a = new ShoalEditLayout(l("A", "B"), NONE, l("C", "D", "E", "F"), NONE);
        int capacity = 4;
        // following: the row shows the first tiles; the first drag in it makes them its own
        List<String> shown = a.collapsedOr(a.tileSpecs(), capacity);
        eq(shown, l("A", "B", "C", "D"), "following shows the first four");
        List<String> moved = ShoalEditLayout.collapsedPlace(shown, "D", 0, capacity);
        eq(moved, l("D", "A", "B", "C"), "reorder: last to first");
        ShoalEditLayout own = a.withCollapsed(moved);
        eq(own.collapsedOr(own.tileSpecs(), capacity), moved, "the row now has its own tiles");
        eq(own.tileSpecs(), a.tileSpecs(), "the expanded panel is untouched by the collapsed row");
        eq(ShoalEditLayout.collapsedPlace(moved, "A", 1, capacity), moved, "dropped on its own place: the same row");
        eq(ShoalEditLayout.collapsedPlace(moved, "D", 2, capacity), l("A", "B", "D", "C"), "reorder forward");
        eq(ShoalEditLayout.collapsedPlace(moved, "B", -5, capacity), l("B", "D", "A", "C"), "before the row");
        // full row: a tile from the tray has no room; one of its own can still move
        eq(ShoalEditLayout.collapsedPlace(moved, "E", 1, capacity), null, "full: no room for a tray tile");
        eq(ShoalEditLayout.collapsedPlace(moved, "C", 0, capacity), l("C", "D", "A", "B"), "full: its own tiles still move");
        // dragged to the tray: out of the row, down to the last one, which stays
        List<String> three = ShoalEditLayout.collapsedToTray(moved, "A", true);
        eq(three, l("D", "B", "C"), "moved to the tray");
        eq(ShoalEditLayout.collapsedPlace(three, "E", 1, capacity), l("D", "E", "B", "C"), "room again for a tray tile");
        List<String> one = ShoalEditLayout.collapsedToTray(ShoalEditLayout.collapsedToTray(three, "D", true), "B", true);
        eq(one, l("C"), "down to one");
        eq(ShoalEditLayout.collapsedToTray(one, "C", true), null, "the last tile cannot be dragged out");
        eq(ShoalEditLayout.collapsedToTray(moved, "E", false), null, "a tray tile over the tray goes back");
        // more rows: capacity grows, a tile can be dropped past the end
        eq(ShoalEditLayout.collapsedPlace(moved, "E", 99, 8), l("D", "A", "B", "C", "E"), "appended in a bigger row");
        // a tile leaving the expanded panel stays in the row, as a collapsed-only tile
        ShoalEditLayout only = a.withCollapsed(l("F"));
        ShoalEditLayout gone = only.dropOn("F", TRAY, 0, true);
        eq(gone.collapsed, l("F"), "the row keeps a tile removed from the panel");
        eq(gone.collapsedOr(gone.tileSpecs(), capacity), l("F"), "and still shows it");
        // moving a tile inside the expanded panel does not touch the row's own order
        ShoalEditLayout mixed = a.withCollapsed(l("F", "A", "C"));
        eq(mixed.dropOn("A", CIRCLE, 9, true).collapsed, l("F", "A", "C"), "big to circle keeps the row");
        eq(mixed.dropOn("C", BIG, 0, true).collapsed, l("F", "A", "C"), "circle to big keeps the row");
    }

    /** The editor's cross-fade and when edit mode ends (ShoalEditMotion). */
    private static void motion() {
        eq(ShoalEditMotion.FADE_MS, 500L, "500 ms cross-fade");
        eq(ShoalEditMotion.panelAlpha(0f), 1f, "panel at the start");
        eq(ShoalEditMotion.panelAlpha(0.25f), 0.5f, "panel half gone at a quarter");
        eq(ShoalEditMotion.panelAlpha(0.5f), 0f, "panel gone at half");
        eq(ShoalEditMotion.editorAlpha(0.5f), 0f, "editor not yet in at half");
        eq(ShoalEditMotion.editorAlpha(0.75f), 0.5f, "editor half in at three quarters");
        eq(ShoalEditMotion.editorAlpha(1f), 1f, "editor in at the end");
        for (int i = 0; i <= 20; i++) {
            float t = i / 20f;
            check(ShoalEditMotion.panelAlpha(t) == 0f || ShoalEditMotion.editorAlpha(t) == 0f,
                    "never both at once (" + t + ")");
        }
        check(!ShoalEditMotion.leavesEditing(1f) && !ShoalEditMotion.leavesEditing(0.995f), "fully expanded stays");
        check(ShoalEditMotion.leavesEditing(0.9f) && ShoalEditMotion.leavesEditing(0f), "a collapse that starts ends it");
        check(ShoalEditMotion.leavesEditing(Float.NaN), "an unknown expansion ends it");
    }

    /** Collapsed-only tiles (ichthys_qqs_only_tiles) and the minimum tile count. */
    private static void collapsedOnly() {
        ShoalEditLayout a = six().withCollapsed(l("K", "A"));
        // K leaves the expanded panel: it stays in the tile list, after the panel's tiles, and in the new key
        ShoalEditLayout x = a.remove("K");
        ShoalEditLayout.Stored s = x.encode(CATALOG);
        eq(s.tiles, l("A", "B", "C", "D", "G", "H", "E", "F", "I", "J", "K"), "the collapsed-only tile stays in the list");
        eq(s.quickOnly, "K", "and is stored as collapsed-only");
        eq(s.quick, "K,A", "the row's order is unchanged");
        eq(through(x), x, "round trip with a collapsed-only tile");
        eq(ShoalEditLayout.decode(s.tiles, s.big, s.junctions, s.quick, s.quickOnly).contains("K"), false,
                "the expanded panel does not show it");
        // the row drops it: it leaves the tile list altogether (neither panel shows it)
        ShoalEditLayout y = x.withCollapsed(l("A"));
        ShoalEditLayout.Stored t = y.encode(CATALOG);
        check(!t.tiles.contains("K"), "a tile in neither panel leaves the list");
        eq(t.quickOnly, null, "no collapsed-only tiles: key deleted");
        // a catalog tile added to the row only joins the list as collapsed-only
        ShoalEditLayout z = a.withCollapsed(l("K", "A", "N"));
        ShoalEditLayout.Stored u = z.encode(CATALOG);
        check(u.tiles.contains("N") && "N".equals(u.quickOnly), "a row-only catalog tile is collapsed-only");
        eq(through(z).collapsed, l("K", "A", "N"), "and reads back in the row");
        // back to the expanded panel: no longer collapsed-only
        ShoalEditLayout w = through(x).toCircle("K");
        eq(w.encode(CATALOG).quickOnly, null, "back in the panel: not collapsed-only");
        // the key only counts while the row's picks name it (IconTilesInteractor.kt:87-93)
        eq(ShoalTileRules.expandedSpecs(l("A", "B", "K"), "K", "A"), l("A", "B", "K"),
                "a stale collapsed-only entry is ignored: K shows in the panel");
        eq(ShoalTileRules.expandedSpecs(l("A", "B", "K"), "K", "K,A"), l("A", "B"), "named by the picks: hidden");
        eq(ShoalTileRules.expandedSpecs(l("A", "B"), null, null), l("A", "B"), "unset: everything");
        check(ShoalTileRules.EDITOR_SECURE_KEYS.contains(ShoalTileRules.KEY_QUICK_ONLY), "the editor watches it");
        // the minimum (config.xml:104)
        eq(ShoalTileRules.MIN_TILES, 6, "at least six expanded tiles");
    }

    private static final List<String> CATALOG = l("A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N");

    private static ShoalEditLayout through(ShoalEditLayout x) {
        ShoalEditLayout.Stored s = x.encode(CATALOG);
        return ShoalEditLayout.decode(s.tiles, s.big, s.junctions, s.quick, s.quickOnly);
    }

    /** What ShoalTileStore writes for a layout reads back as that layout. */
    private static void storesRoundTrip() {
        ShoalEditLayout a = six().withCollapsed(l("K", "A"));
        ShoalEditLayout.Stored s = a.encode(CATALOG);
        eq(s.tiles, l("A", "B", "C", "D", "G", "H", "E", "F", "I", "J", "K"), "tile list: big, junction tiles, circles");
        eq(s.big, "A,B,C,D,G,H", "big key");
        eq(s.junctions, "E", "junction key");
        eq(s.quick, "K,A", "collapsed key");
        eq(through(a), a, "round trip");
        // free slots, reordered big tiles, a tile waiting for its junction
        ShoalEditLayout b = a.dropOn("E", JUNCTION, 1, true).dropOn("H", BIG, 0, true);
        eq(b.encode(CATALOG).junctions, "-,E", "free slot stored as -");
        eq(b.encode(CATALOG).big, "H,A,B,C,D,G", "big tiles in the editor's order");
        eq(through(b), b, "round trip with a free slot and reordered big tiles");
        ShoalEditLayout waiting = b.dropOn("A", CIRCLE, 0, true).dropOn("B", CIRCLE, 0, true).dropOn("C", CIRCLE, 0, true);
        eq(waiting.displaced(), l("E"), "E waits");
        eq(through(waiting), waiting, "round trip with a waiting junction tile");
        eq(through(waiting).shownCircles(), waiting.shownCircles(), "and it is shown the same");
        // nothing big, nothing picked: "" (not unset, which would mean the default big tiles), deleted keys
        ShoalEditLayout plain = new ShoalEditLayout(NONE, NONE, l("Wifi", "Bluetooth", "F"), NONE);
        ShoalEditLayout.Stored ps = plain.encode(l("Wifi", "Bluetooth", "F"));
        eq(ps.big, "", "no big tiles is stored as empty");
        eq(ps.junctions, null, "no junction tiles: key deleted");
        eq(ps.quick, null, "following: key deleted");
        eq(ShoalEditLayout.decode(ps.tiles, ps.big, ps.junctions, ps.quick), plain, "round trip without big tiles");
        eq(ShoalEditLayout.decode(ps.tiles, null, null, null).big, l("Wifi", "Bluetooth"),
                "after a reset (keys deleted) the default big tiles apply");
        // a spec Samsung does not offer is written nowhere
        ShoalEditLayout odd = six().dropOn("Zz", BIG, 0, true).dropOn("Yy", JUNCTION, 1, true).withCollapsed(l("Zz", "A"));
        ShoalEditLayout.Stored os = odd.encode(CATALOG);
        check(!os.tiles.contains("Zz") && !os.tiles.contains("Yy"), "refused specs are not in the tile list");
        eq(os.big, "A,B,C,D,G,H", "nor in the big key");
        eq(os.junctions, "E", "nor in the junction key");
        eq(os.quick, "A", "nor in the collapsed key");
    }

    /** Thousands of random drags: the layout stays sound and always reads back from the stores as it was written. */
    private static void randomEdits() {
        java.util.Random rnd = new java.util.Random(20261122L);
        int changed = 0;
        for (int run = 0; run < 300; run++) {
            int n = 2 + rnd.nextInt(CATALOG.size() - 2);
            List<String> start = new ArrayList<>(CATALOG.subList(0, n));
            ShoalEditLayout x = ShoalEditLayout.decode(start, rnd.nextBoolean() ? "A,B,C,D,E,F,G,H" : "A,B,C,D", null, null);
            for (int step = 0; step < 60; step++) {
                String spec = CATALOG.get(rnd.nextInt(CATALOG.size()));
                int kind = rnd.nextInt(4);
                int index = rnd.nextInt(16) - 1;
                String what = "random run " + run + " step " + step + ": " + spec + " -> " + kind + "/" + index + " on " + x;
                ShoalEditLayout next;
                if (rnd.nextInt(8) == 0) {
                    // a collapsed row edit
                    List<String> row = x.collapsedOr(x.tileSpecs(), 7);
                    List<String> to = x.contains(spec) ? ShoalEditLayout.collapsedPlace(row, spec, index, 7) : null;
                    next = to != null ? x.withCollapsed(to) : x;
                    sound(next, what);
                } else {
                    next = drop(x, spec, kind, index, what);
                }
                if (next.tileSpecs().isEmpty()) continue;       // (the store never writes an empty tile list)
                if (!next.equals(x)) changed++;
                x = next;
                ShoalEditLayout back = through(x);
                if (!back.equals(x)) {
                    check(false, what + ": stored and read back as " + back + ", was " + x);
                    return;
                }
                for (int j = 0; j < x.junctionCount(); j++) {
                    String t = x.junctionTile(j);
                    if (t != null) eq(x.placeOf(t), place(JUNCTION, j), what + ": junction tile " + t);
                }
            }
        }
        check(changed > 5000, "the random drags did change things (" + changed + ")");
    }

    /** Samsung's tile list and the three keys; the keys are written at once, the tile list when {@link #deliver} runs. */
    private static final class Stores {
        List<String> tiles;
        String big, junctions, quick, quickOnly;
        private List<String> arriving;
        private final List<String> defaults;
        /** What Samsung offers: the catalog and the tiles there from the start. */
        private final java.util.HashSet<String> allowed = new java.util.HashSet<>(CATALOG);

        Stores(List<String> tiles) {
            this.tiles = new ArrayList<>(tiles);
            defaults = new ArrayList<>(tiles);
            allowed.addAll(tiles);
        }

        /** The Settings.Secure keys whose value the last write changed (Settings notifies only those). */
        final java.util.HashSet<String> changed = new java.util.HashSet<>();

        void write(ShoalEditLayout x) {
            ShoalEditLayout.Stored s = x.encode(allowed);
            changed.clear();
            if (!java.util.Objects.equals(big, s.big)) changed.add(ShoalTileRules.KEY_BIG);
            if (!java.util.Objects.equals(junctions, s.junctions)) changed.add(ShoalTileRules.KEY_JUNCTIONS);
            if (!java.util.Objects.equals(quick, s.quick)) changed.add(ShoalTileRules.KEY_QUICK);
            if (!java.util.Objects.equals(quickOnly, s.quickOnly)) changed.add(ShoalTileRules.KEY_QUICK_ONLY);
            big = s.big;
            junctions = s.junctions;
            quick = s.quick;
            quickOnly = s.quickOnly;
            // ShoalTileStore.write: changeTilesByUser only when the list differs (else no onTilesChanged either)
            arriving = s.tiles.equals(tiles) ? null : s.tiles;
        }

        /** Whether a key observer of the editor fires for the last write. */
        boolean notifies(java.util.Collection<String> watched) {
            for (String k : changed) if (watched.contains(k)) return true;
            return false;
        }

        /** ShoalTileStore.reset: keys deleted, Samsung's default list (also late). */
        void reset() {
            changed.clear();
            if (big != null) changed.add(ShoalTileRules.KEY_BIG);
            if (junctions != null) changed.add(ShoalTileRules.KEY_JUNCTIONS);
            if (quick != null) changed.add(ShoalTileRules.KEY_QUICK);
            if (quickOnly != null) changed.add(ShoalTileRules.KEY_QUICK_ONLY);
            big = junctions = quick = quickOnly = null;
            arriving = new ArrayList<>(defaults);
        }

        /** QSHost.Callback.onTilesChanged: the tile list written last is there. True: it was a change (callback). */
        boolean deliver() {
            boolean any = arriving != null && !arriving.equals(tiles);
            if (arriving != null) tiles = arriving;
            arriving = null;
            return any;
        }

        ShoalEditLayout read() {
            return ShoalEditLayout.decode(tiles, big, junctions, quick, quickOnly);
        }
    }

    /** ShoalEditView.commit / undo / reset / refresh on a ShoalEditHistory. */
    private static final class Editor {
        final ShoalEditHistory h = new ShoalEditHistory();
        final Stores stores;
        /** The keys this editor observes (ShoalEditView.start). */
        final java.util.Collection<String> watched;

        Editor(Stores stores) {
            this(stores, ShoalTileRules.EDITOR_SECURE_KEYS);
        }

        Editor(Stores stores, java.util.Collection<String> watched) {
            this.stores = stores;
            this.watched = watched;
            refresh();
        }

        /** After a write: the key observers fire only for keys that changed and are watched. */
        private void observed() {
            if (stores.notifies(watched)) refresh();
        }

        /** The stores changed (a key observer or onTilesChanged): re-read. */
        void refresh() {
            h.stored(stores.read());
        }

        void commit(ShoalEditLayout next) {
            if (!h.commit(next)) return;
            stores.write(next);
            observed();                 // the keys' observers fire before the tile list is there
        }

        boolean undo() {
            ShoalEditLayout snap = h.undo();
            if (snap == null) return false;
            stores.write(snap);
            observed();
            return true;
        }

        void reset() {
            h.reset();
            stores.reset();
            observed();
        }

        /** The tile list arrives; QSHost.Callback.onTilesChanged fires only when it changed. */
        void settle() {
            if (stores.deliver()) refresh();
        }

        ShoalEditLayout shown() {
            return h.committed();
        }
    }

    private static void history() {
        List<String> tiles = l("A", "B", "C", "D", "E", "F", "G");
        Stores st = new Stores(tiles);
        st.big = "A,B,C,D";
        Editor ed = new Editor(st);
        ShoalEditLayout s0 = ed.shown();
        eq(s0.big, l("A", "B", "C", "D"), "start: big tiles");
        eq(s0.circles, l("E", "F", "G"), "start: circles");
        check(!ed.h.canUndo(), "nothing to undo at the start");

        // one edit: shown at once, also while the tile list has not arrived; then undone
        ShoalEditLayout l1 = s0.dropOn("G", CIRCLE, 0, true);
        ed.commit(l1);
        eq(ed.shown(), l1, "the edit is shown at once");
        check(ed.h.pending != null, "pending until the tile list arrives");
        eq(ed.h.stored, s0, "the stores still read as before (only the circle order changed)");
        ed.settle();
        check(ed.h.pending == null, "no stand-in once the stores agree");
        eq(ed.shown(), l1, "the stores hold the edit");
        check(ed.undo(), "undo");
        eq(ed.shown(), s0, "undo shows the layout from before the edit at once");
        ed.settle();
        eq(ed.h.stored, s0, "and the stores hold it");
        check(ed.h.pending == null && !ed.h.canUndo(), "nothing left to undo");
        check(!ed.undo(), "undo with nothing to undo");
        eq(ed.shown(), s0, "does nothing");

        // an edit that changes nothing is not an edit
        ed.commit(s0);
        ed.commit(null);
        ed.commit(s0.dropOn("A", BIG, 0, true));
        check(!ed.h.canUndo() && ed.h.pending == null, "no-op edits leave no undo step");

        // each kind of drag, one after the other, then undone step by step in reverse
        List<ShoalEditLayout> seen = new ArrayList<>();
        seen.add(ed.shown());
        Object[][] drags = {
            {"E", JUNCTION, 0}, {"A", BIG, 3}, {"F", BIG, 0}, {"E", CIRCLE, 1}, {"G", JUNCTION, 0}, {"B", CIRCLE, 0},
            {"C", TRAY, 0}, {"N", CIRCLE, 2}, {"G", BIG, 9},
        };
        for (Object[] d : drags) {
            ShoalEditLayout next = ed.shown().dropOn((String) d[0], (Integer) d[1], (Integer) d[2], true);
            check(next != null, "drag " + d[0] + " changes the layout " + ed.shown());
            ed.commit(next);
            ed.settle();
            eq(ed.shown(), next, "after drag " + d[0]);
            eq(ed.h.stored, next, "stored after drag " + d[0]);
            seen.add(next);
        }
        eq(ed.h.depth(), drags.length, "one undo step per drag");
        for (int i = seen.size() - 2; i >= 0; i--) {
            check(ed.undo(), "undo " + i);
            eq(ed.shown(), seen.get(i), "undo back to step " + i);
            ed.settle();
            eq(ed.h.stored, seen.get(i), "stores at step " + i);
        }
        check(!ed.h.canUndo(), "all undone");
        eq(st.tiles, tiles, "the tile list is the original one again");
        eq(st.junctions, null, "no junction key left");

        // two edits in a row before the tile list answers: undo goes back one edit at a time, and never to the
        // half-written mix the stores read as in between (new keys, old tile list)
        st = new Stores(tiles);
        st.big = "A,B,C,D";
        ed = new Editor(st);
        s0 = ed.shown();
        l1 = s0.dropOn("B", CIRCLE, 2, true);
        eq(l1.circles, l("E", "F", "B", "G"), "B dropped among the circles");
        ed.commit(l1);
        ShoalEditLayout mix = ed.h.stored;
        check(!mix.equals(l1) && !mix.equals(s0), "between the two writes the stores read as neither layout: " + mix);
        eq(mix.circles, l("B", "E", "F", "G"), "(the big key is new, the tile list old)");
        eq(ed.shown(), l1, "the editor shows the edit, not the mix");
        ShoalEditLayout l2 = l1.dropOn("G", BIG, 0, true);
        ed.commit(l2);
        eq(ed.shown(), l2, "second edit shown");
        ed.settle();
        eq(ed.h.stored, l2, "stores hold the second edit");
        eq(ed.h.depth(), 2, "two undo steps");
        check(ed.undo(), "undo the second edit");
        eq(ed.shown(), l1, "back at the first edit, as the user saw it");
        ed.settle();
        eq(ed.h.stored, l1, "the stores hold the first edit");
        check(ed.undo(), "undo the first edit");
        ed.settle();
        eq(ed.h.stored, s0, "back at the start");

        // undo, then at once a new edit (the undo's tile list still on its way): the new edit's undo step is the
        // undone layout, not what the stores happened to read as
        ed.commit(l1);
        ed.settle();
        ed.undo();
        ShoalEditLayout l3 = ed.shown().dropOn("E", JUNCTION, 0, true);
        eq(ed.shown(), s0, "undo shown at once");
        ed.commit(l3);
        ed.settle();
        eq(ed.h.stored, l3, "the new edit is stored");
        ed.undo();
        ed.settle();
        eq(ed.h.stored, s0, "its undo goes back to the undone layout");
        check(!ed.h.canUndo(), "and that was the only step");

        // the same layout is not kept twice in a row, and only the newest ten are kept
        st = new Stores(tiles);
        st.big = "A,B,C,D";
        ed = new Editor(st);
        for (int i = 0; i < 25; i++) {
            ed.commit(ed.shown().dropOn(i % 2 == 0 ? "G" : "E", CIRCLE, 0, true));
            ed.settle();
        }
        eq(ed.h.depth(), ShoalEditHistory.MAX, "at most ten undo steps");
        int undone = 0;
        while (ed.undo()) {
            ed.settle();
            undone++;
        }
        eq(undone, ShoalEditHistory.MAX, "ten undos");

        // an edit the stores never take (a refused spec): after the timeout the editor shows the stores again
        ed.commit(ed.shown().dropOn("Zz", CIRCLE, 0, true));
        ed.settle();
        check(ed.h.pending != null, "still pending: the stores do not hold Zz");
        ed.h.timedOut();
        check(!ed.shown().contains("Zz"), "after the timeout the stores are shown");

        // a junction-only edit (a junction tile to another free junction; the tile list order stays): only
        // k4_shoal_junctions changes, so only its observer can report the edit back (ShoalEditView.start)
        check(ShoalTileRules.EDITOR_SECURE_KEYS.contains(ShoalTileRules.KEY_JUNCTIONS), "the editor watches the junctions");
        for (int watchJunctions = 0; watchJunctions < 2; watchJunctions++) {
            st = new Stores(l("A", "B", "C", "D", "F", "G", "E", "H"));
            st.big = "A,B,C,D,F,G";        // three rows of big tiles: two junctions
            st.junctions = "E";
            java.util.List<String> keys = new ArrayList<>(ShoalTileRules.EDITOR_SECURE_KEYS);
            if (watchJunctions == 0) keys.remove(ShoalTileRules.KEY_JUNCTIONS);
            ed = new Editor(st, keys);
            eq(ed.shown().junctionTile(0), "E", "junction seed");
            ShoalEditLayout moved = ed.shown().dropOn("E", JUNCTION, 1, true);
            eq(moved.tileSpecs(), ed.shown().tileSpecs(), "a junction move keeps the tile list");
            ed.commit(moved);
            ed.settle();
            if (watchJunctions == 0) {
                check(ed.h.pending != null, "(the old bug) without the junction observer the edit is never reported");
                ed.h.timedOut();
                check(!ed.shown().equals(moved), "(the old bug) and snaps back after the 1.5 s timeout");
            } else {
                check(ed.h.pending == null, "with the junction observer the stores report the edit at once");
                ed.h.timedOut();
                eq(ed.shown(), moved, "and it stays after the timeout");
                eq(st.junctions, "-,E", "stored in the second junction");
            }
        }

        // reset: default tile list, keys deleted (so the default big tiles), nothing to undo, nothing pending
        st = new Stores(l("Wifi", "Bluetooth", "MobileData", "Flashlight", "E", "F"));
        st.big = "Wifi,Bluetooth,MobileData,Flashlight";
        st.junctions = "E";
        ed = new Editor(st);
        eq(ed.shown().junctionTile(0), "E", "seeded layout: a junction tile");
        ed.commit(ed.shown().dropOn("F", BIG, 0, true));
        ed.commit(ed.shown().withCollapsed(l("F", "E")));
        ed.commit(ed.shown().dropOn("Wifi", TRAY, 0, true));     // still pending when Reset is tapped
        check(ed.h.canUndo() && ed.h.pending != null, "edits made, the last one pending");
        ed.reset();
        check(!ed.h.canUndo(), "reset clears the undo steps");
        check(ed.h.pending == null, "and the editor's own stand-in");
        ed.settle();
        ShoalEditLayout def = ed.shown();
        eq(def.tileSpecs(), l("Wifi", "Bluetooth", "MobileData", "Flashlight", "E", "F"), "the default tile list, in order");
        eq(def.big, l("Wifi", "Bluetooth", "MobileData"), "IchthysOS's default big tiles");
        eq(def.slots, NONE, "no junction tiles");
        eq(def.collapsed, NONE, "the collapsed row follows the panel");
        eq(def.collapsedOr(def.tileSpecs(), 7), l("Wifi", "Bluetooth", "MobileData", "Flashlight", "E", "F"),
                "and shows its first tiles");
        check(!ed.undo(), "nothing to undo after a reset");
        // the first edit after a reset can be undone back to the defaults
        ed.commit(def.dropOn("E", BIG, 9, true));
        ed.settle();
        check(ed.undo(), "undo after reset");
        ed.settle();
        eq(ed.h.stored.big, l("Wifi", "Bluetooth", "MobileData"), "back at the default big tiles");
        eq(st.big, "Wifi,Bluetooth,MobileData", "(now written out in the key)");
    }

    private static final class T implements ShoalTileRules.Categorized {
        final int c;
        final String n;

        T(int c, String n) {
            this.c = c;
            this.n = n;
        }

        public int category() {
            return c;
        }

        public String name() {
            return n;
        }

        public String toString() {
            return n;
        }
    }

    private static void categories() {
        eq(ShoalTileRules.stockCategory("Wifi"), ShoalTileRules.CONNECTIVITY, "Wifi connectivity");
        eq(ShoalTileRules.stockCategory("Flashlight"), ShoalTileRules.UTILITIES, "Flashlight utilities");
        eq(ShoalTileRules.stockCategory("UiModeNight"), ShoalTileRules.DISPLAY, "dark mode display");
        eq(ShoalTileRules.stockCategory("Location"), ShoalTileRules.PRIVACY, "Location privacy");
        eq(ShoalTileRules.stockCategory("ColorInversion"), ShoalTileRules.ACCESSIBILITY, "inversion accessibility");
        eq(ShoalTileRules.stockCategory("SoundMode"), ShoalTileRules.UNKNOWN, "Samsung SOUND -> unknown");
        eq(ShoalTileRules.categoryFor("android.service.quicksettings.CATEGORY_PRIVACY"), ShoalTileRules.PRIVACY,
                "service meta-data category");
        eq(ShoalTileRules.categoryFor("nonsense"), -1, "unknown meta-data");
        List<List<T>> g = ShoalTileRules.groupAndSort(Arrays.asList(new T(ShoalTileRules.UNKNOWN, "z"),
                new T(ShoalTileRules.CONNECTIVITY, "b"), new T(ShoalTileRules.CONNECTIVITY, "a"),
                new T(99, "y")));
        eq(g.get(ShoalTileRules.CONNECTIVITY).toString(), "[a, b]", "group sorted by name");
        eq(g.get(ShoalTileRules.UNKNOWN).toString(), "[y, z]", "out-of-range category = unknown");
        eq(g.size(), ShoalTileRules.CATEGORY_COUNT, "a group per category");
    }
}
