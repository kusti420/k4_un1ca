package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Host test of ShoalJunctions (run.sh): IchthysOS shoalLayout / shoalPages, the slot key, the big-tile default. */
public final class JunctionsTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static List<String> l(String... s) {
        return Arrays.asList(s);
    }

    private static String names(List<String> tiles, int[] idx) {
        StringBuilder b = new StringBuilder();
        for (int i : idx) b.append(b.length() > 0 ? "," : "").append(i < 0 ? "-" : tiles.get(i));
        return b.toString();
    }

    public static void main(String[] args) {
        // the slot key (QSPreferencesRepository.kt:550-560)
        check(ShoalJunctions.decodeSlots(null).isEmpty() && ShoalJunctions.decodeSlots("").isEmpty(), "unset = no slots");
        check(ShoalJunctions.decodeSlots("rotation,-,location").equals(Arrays.asList("rotation", null, "location")),
                "free slot -> " + ShoalJunctions.decodeSlots("rotation,-,location"));
        check(ShoalJunctions.decodeSlots("a,,b,").equals(Arrays.asList("a", null, "b", null)), "empty entries are free");

        // big tiles: unset = IchthysOS default set in tile order; stored = key order; "" = none
        List<String> stock = l("Bluetooth", "Wifi", "SoundMode", "RotationLock", "AirplaneMode", "MobileData", "Dnd");
        check(ShoalJunctions.bigSpecs(null, stock).equals(l("Bluetooth", "Wifi", "MobileData")),
                "default big -> " + ShoalJunctions.bigSpecs(null, stock));
        check(ShoalJunctions.bigSpecs("Dnd,Gone,Wifi,Dnd", stock).equals(l("Dnd", "Wifi")), "stored big order");
        check(ShoalJunctions.bigSpecs("", stock).isEmpty(), "\"\" = no big tiles");

        // shoalLayout: 4 big = 2 full rows = 1 junction; a free slot leaves it empty (nothing drawn, no scoop)
        List<String> t = l("A", "B", "C", "D", "x", "y", "z");
        List<String> big = l("A", "B", "C", "D");
        ShoalJunctions.Layout lay = ShoalJunctions.layout(t, big, new ArrayList<>(), 0);
        check(names(t, lay.wide).equals("A,B,C,D") && names(t, lay.junctions).equals("-")
                && names(t, lay.circles).equals("x,y,z") && lay.occupied().length == 0, "no slots");
        lay = ShoalJunctions.layout(t, big, l("y"), 0);
        check(names(t, lay.junctions).equals("y") && names(t, lay.circles).equals("x,z")
                && Arrays.equals(lay.occupied(), new int[] {0}), "slot y -> junction 0");
        // a slotted tile is a junction tile even if it is also big (ShoalJunctions.kt:93-95)
        lay = ShoalJunctions.layout(l("A", "B", "C", "D", "E", "F", "x"), l("A", "B", "C", "D", "E", "F"),
                Arrays.asList(null, "F"), 0);
        check(names(l("A", "B", "C", "D", "E", "F", "x"), lay.wide).equals("A,B,C,D,E")
                && lay.junctions.length == 1 && lay.junctions[0] == -1, "big F slotted: 5 big, junction 0 free, " +
                names(l("A", "B", "C", "D", "E", "F", "x"), lay.junctions));
        // ...and slot 1 has no junction then: F is displaced, first among the circles (ShoalJunctions.kt:117-120)
        check(names(l("A", "B", "C", "D", "E", "F", "x"), lay.circles).equals("F,x"), "displaced first: "
                + names(l("A", "B", "C", "D", "E", "F", "x"), lay.circles));
        // slots naming tiles that are not there are free; a tile in two slots takes the first
        lay = ShoalJunctions.layout(t, big, l("gone"), 0);
        check(lay.occupied().length == 0 && names(t, lay.circles).equals("x,y,z"), "missing slot tile = free");
        lay = ShoalJunctions.layout(l("A", "B", "C", "D", "E", "F", "x"), l("A", "B", "C", "D", "E", "F"),
                l("x", "x"), 0);
        check(lay.junctions.length == 2 && lay.junctions[0] == 6 && lay.junctions[1] == -1, "slot named twice");

        // shoalPages: 10 big + 17 circles a page; 22 big -> 3 pages; junction tiles ride with their junction
        ArrayList<String> many = new ArrayList<>();
        ArrayList<String> manyBig = new ArrayList<>();
        for (int i = 0; i < 22; i++) {
            many.add("b" + i);
            manyBig.add("b" + i);
        }
        for (int i = 0; i < 20; i++) many.add("c" + i);
        // slots: junction 0 (page 0), junction 4 (page 1, its first), junction 8 (page 2: 2 big there -> 1 full row,
        // no junction -> displaced to page 0's circles front... as IchthysOS: it goes where its circle chunk lands)
        ArrayList<String> slots = new ArrayList<>(Arrays.asList("c0", null, null, null, "c1", null, null, null, "c2"));
        List<ShoalJunctions.Page> pages = ShoalJunctions.arrange(many, manyBig, slots);
        check(pages.size() == 3, "22 big -> " + pages.size() + " pages");
        ShoalJunctions.Page p0 = pages.get(0), p1 = pages.get(1), p2 = pages.get(2);
        check(p0.wide.length == 10 && p1.wide.length == 10 && p2.wide.length == 2, "big per page");
        check(names(many, p0.junctionTiles).equals("c0") && Arrays.equals(p0.junctionAt, new int[] {0}), "page 0 junction");
        check(names(many, p1.junctionTiles).equals("c1") && Arrays.equals(p1.junctionAt, new int[] {0}),
                "page 1 junction (slot 4 = its local 0): " + names(many, p1.junctionTiles));
        check(p2.junctionTiles.length == 0, "page 2: one row, no junction");
        // c2 has no junction (22 big: 11 rows, 8 junctions with the two seams) -> a displaced circle, first
        check(ShoalJunctions.count(22) == 8, "22 big -> 8 junctions");
        check(names(many, p0.circles).startsWith("c2,c3,c4"), "displaced c2 first: " + names(many, p0.circles));
        int shown = 0;
        for (ShoalJunctions.Page p : pages) shown += p.wide.length + p.junctionTiles.length + p.circles.length;
        check(shown == many.size(), "every tile once: " + shown);

        // the default panel: Wi-Fi, Bluetooth, Mobile data big (one full row + a lone tile -> no junction)
        List<ShoalJunctions.Page> def = ShoalJunctions.arrange(stock, ShoalJunctions.bigSpecs(null, stock),
                ShoalJunctions.decodeSlots(null));
        check(def.size() == 1 && names(stock, def.get(0).wide).equals("Bluetooth,Wifi,MobileData")
                && def.get(0).junctionTiles.length == 0
                && names(stock, def.get(0).circles).equals("SoundMode,RotationLock,AirplaneMode,Dnd"), "default panel");
        // an empty panel still has a page (for the edit button)
        check(ShoalJunctions.arrange(new ArrayList<>(), new ArrayList<>(), new ArrayList<>()).size() == 1, "empty");

        System.out.println(failures == 0 ? "OK" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }
}
