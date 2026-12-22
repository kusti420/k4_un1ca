package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.regex.Pattern;

/** Host test (run.sh) of the notes page's model and rules (ShoalNotes). */
public final class NotesTest {
    private static int failures;

    private static void eq(Object got, Object want, String what) {
        if (!java.util.Objects.equals(got, want)) {
            failures++;
            System.out.println("FAIL " + what + ": got " + got + ", want " + want);
        }
    }

    private static ShoalNotes.Note n(long id, String text, boolean pinned, long updated) {
        return new ShoalNotes.Note(id, text, pinned, 0, false, id, updated);
    }

    public static void main(String[] args) {
        // A clock correction can give compose, clipboard and undo the same ID.
        for (long stamp : new long[]{1800000000000L, Long.MAX_VALUE}) {
            List<ShoalNotes.Note> cards = new ArrayList<>();
            for (int j = 0; j < ShoalNotes.MAX_NOTES; j++) {
                cards = ShoalNotes.insert(cards, n(stamp, "card " + j, false, stamp));
                eq(cards.size(), j + 1, "same timestamp must not replace another card");
                if (cards.size() != j + 1) break;
            }
            eq(ShoalNotes.find(cards, stamp).text, "card 0", "original preserved");
            eq(ShoalNotes.insert(cards, n(stamp, "excess", false, stamp)), null, "full insertion fails");
            java.util.Set<Long> ids = new java.util.HashSet<>();
            for (ShoalNotes.Note card : cards) {
                eq(card.id >= 0 && ids.add(card.id), true, "unique edit target");
                eq(card.createdAt, stamp, "retains creation time");
                eq(card.updatedAt, stamp, "retains update time");
            }
            List<ShoalNotes.Note> edited = ShoalNotes.save(cards, n(stamp, "edited", true, stamp));
            eq(edited.size(), cards.size(), "edit remains in place");
            eq(ShoalNotes.find(edited, stamp).text, "edited", "intentional edit");
        }
        // the model
        ShoalNotes.Note a = n(1, "Shopping\n[ ] milk\n[x] bread\nfrom the corner shop", false, 1);
        eq(a.title(), "Shopping", "title");
        eq(a.items().size(), 2, "items");
        eq(a.doneCount(), 1, "done");
        eq(a.bodyLines(), Arrays.asList("from the corner shop"), "body");
        eq(n(2, "just one line", false, 1).title(), null, "one line: no title");
        eq(n(3, "[ ] item\nmore", false, 1).title(), null, "an item is no title");
        eq(n(4, "title\n\n  ", false, 1).title(), null, "nothing after it: no title");
        eq(n(5, "x".repeat(49) + "\nbody", false, 1).title(), null, "too long for a title");
        eq(n(6, "\n[ ] first", false, 1).summary(), "first", "summary of an item");
        ShoalNotes.Note ticked = a.withItemDone(1, true, 9);
        eq(ticked.text, "Shopping\n[x] milk\n[x] bread\nfrom the corner shop", "tick");
        eq(ticked.updatedAt, 9L, "tick updates the time");
        eq(a.withItemDone(3, true, 9), a, "a non-item line does not tick");
        eq(ShoalNotes.parseItem(0, "  [X] Done").done, true, "[X] in any case");
        eq(ShoalNotes.parseItem(0, "[]bare").text, "bare", "[] form");
        // the store
        List<ShoalNotes.Note> list = new ArrayList<>();
        list = ShoalNotes.save(list, n(10, "old", false, 10));
        list = ShoalNotes.save(list, n(11, "new", false, 20));
        list = ShoalNotes.save(list, n(12, "pinned", true, 5));
        eq(list.get(0).id, 12L, "pinned first");
        eq(list.get(1).id, 11L, "then newest");
        eq(ShoalNotes.save(list, n(11, "   ", false, 30)).size(), 2, "a blank text removes the note");
        String exact = "x".repeat(3998) + "😀";
        eq(ShoalNotes.find(ShoalNotes.save(list, n(13, exact, false, 1)), 13).text, exact, "4000 intact");
        eq(ShoalNotes.save(list, n(13, "x" + exact, false, 1)), null, "never split a surrogate pair");
        eq(ShoalNotes.save(list, n(11, "x".repeat(4001), false, 1)), null, "reject oversized edit");
        eq(ShoalNotes.find(list, 11).text, "new", "prior note intact");
        List<ShoalNotes.Note> full = new ArrayList<>();
        for (int i = 0; i < ShoalNotes.MAX_NOTES; i++) full.add(n(100 + i, "n" + i, false, i));
        eq(ShoalNotes.save(full, n(999, "one more", false, 1)), null, "refused past 200");
        eq(ShoalNotes.save(full, n(100, "edited", false, 1)) != null, true, "an edit still fits");
        // the page
        List<ShoalNotes.Item> items = n(7, "[x] a\n[ ] b\n[x] c\n[ ] d", false, 1).items();
        eq(names(ShoalNotes.shownItems(items, ShoalNotes.TICKED_SINK)), "b,d,a,c", "ticked sink");
        eq(names(ShoalNotes.shownItems(items, ShoalNotes.TICKED_STAY)), "a,b,c,d", "ticked stay");
        eq(names(ShoalNotes.shownItems(items, ShoalNotes.TICKED_HIDE)), "b,d", "ticked hidden");
        eq(ShoalNotes.fitItems(8, 6), 5, "8 items in 6 places: 5 + \"+3\"");
        eq(ShoalNotes.fitItems(6, 6), 6, "exactly fits");
        eq(ShoalNotes.lockedBars(3).length, 2, "id % 3 == 0: two bars");
        eq(ShoalNotes.lockedBars(4)[0], 0.58f, "bar width from the id");
        eq(ShoalNotes.lockedBars(-2).length, 1, "negative ids");
        eq(ShoalNotes.hidePage(true, 1), true, "locked + leave out");
        eq(ShoalNotes.hidePage(true, 0), false, "locked + bars");
        eq(ShoalNotes.hidePage(false, 1), false, "unlocked");
        ShoalNotes.Note lockable = new ShoalNotes.Note(1, "x", false, 0, true, 1, 1);
        eq(ShoalNotes.readable(lockable, true), true, "readable on lock");
        eq(ShoalNotes.readable(n(1, "x", false, 1), true), false, "bars on lock");
        // checklist editing
        ShoalNotes.Edit e = ShoalNotes.toggleItem("one\ntwo", 5);
        eq(e.text, "one\n[ ] two", "make an item");
        eq(e.cursor, 9, "cursor follows");
        e = ShoalNotes.toggleItem(e.text, 9);
        eq(e.text, "one\ntwo", "and back");
        eq(ShoalNotes.afterInsert("[ ] milk\n", 8, '\n').text, "[ ] milk\n[ ] ", "Enter continues the list");
        eq(ShoalNotes.afterInsert("[ ] milk\n[ ] \n", 13, '\n').text, "[ ] milk\n", "Enter on an empty item ends it");
        eq(ShoalNotes.afterInsert("plain\n", 5, '\n'), null, "Enter after text: nothing");
        eq(ShoalNotes.afterInsert("x\n- ", 3, ' ').text, "x\n[ ] ", "\"- \" becomes an item");
        eq(ShoalNotes.afterInsert("a - ", 3, ' '), null, "only at a line's start");
        // tappable spans
        Pattern url = Pattern.compile("(https?://)?[\\w.-]+\\.[a-z]{2,}(/\\S*)?");
        Pattern mail = Pattern.compile("[\\w.+-]+@[\\w-]+\\.[\\w.]+");
        List<ShoalNotes.Entity> es = ShoalNotes.detect("door 4821, call +372 5555 1234, pw: hunter2.", url, mail);
        eq(kinds(es), "CODE:4821,PHONE:+372 5555 1234,CODE:hunter2", "codes, phone, keyword code");
        es = ShoalNotes.detect("mail me at a.b@example.com", url, mail);
        eq(kinds(es).startsWith("EMAIL:a.b@example.com"), true, "the email is found where a link overlaps it");
        es = ShoalNotes.detect("see https://x.org/a@b.cd now", url, mail);
        eq(kinds(es).contains("EMAIL:a@b.cd") && !kinds(es).contains("LINK:https://x.org/a@b.cd"), true,
                "a link that swallowed an email gives way to it");
        eq(ShoalNotes.detect("   ", url, mail).size(), 0, "blank");
        // tints
        int[] t = ShoalNotes.tints(0xFFE07A5F);
        eq(t.length, 6, "five tints + none");
        float[] h1 = ShoalNotes.rgbToHsv(t[1]), h2 = ShoalNotes.rgbToHsv(t[2]);
        eq(Math.round(((h2[0] - h1[0]) + 360f) % 360f), 72, "72 degrees apart");
        eq(Math.abs(ShoalNotes.rgbToHsv(ShoalNotes.hsvToRgb(200f, 0.6f, 0.8f))[0] - 200f) < 1f, true, "hsv round trip");
        // the pager
        eq(ShoalNotes.startsPaging(false, 0, 30f, 5f, 10f, false), true, "page 0, right: to the notes");
        eq(ShoalNotes.startsPaging(false, 1, 30f, 5f, 10f, false), false, "page 1: the tile pager's swipe");
        eq(ShoalNotes.startsPaging(false, 0, -30f, 5f, 10f, false), false, "left on the tiles: the tile pager's");
        eq(ShoalNotes.startsPaging(true, 0, -30f, 5f, 10f, false), true, "back from the notes");
        eq(ShoalNotes.startsPaging(false, 0, -30f, 5f, 10f, true), true, "RTL mirrors");
        eq(ShoalNotes.startsPaging(false, 0, 30f, 40f, 10f, false), false, "a vertical drag is not paging");
        eq(ShoalNotes.settleOnNotes(0.4f, 0f, 100f), false, "nearer the tiles");
        eq(ShoalNotes.settleOnNotes(0.4f, 500f, 100f), true, "a fling to the notes");
        eq(ShoalNotes.ringerHidden(0.6f) && !ShoalNotes.ringerHidden(0.4f), true, "ringer hides past half");
        eq(ShoalNotes.ringerAlpha(0.25f), 0.75f, "ringer fades with the swipe");
        // the composer
        eq(ShoalNotes.composerExpanded(false, 0, false), false, "idle composer is the pill");
        eq(ShoalNotes.composerExpanded(true, 0, false), true, "focused (keyboard up) opens the card");
        eq(ShoalNotes.composerExpanded(false, 3, false), true, "a kept draft keeps the card open");
        eq(ShoalNotes.composerExpanded(false, 0, true), true, "editing a note keeps the card open");
        System.out.println(failures == 0 ? "NotesTest: ok" : failures + " FAILURES");
        if (failures != 0) System.exit(1);
    }

    private static String names(List<ShoalNotes.Item> items) {
        StringBuilder b = new StringBuilder();
        for (ShoalNotes.Item i : items) b.append(b.length() > 0 ? "," : "").append(i.text);
        return b.toString();
    }

    private static String kinds(List<ShoalNotes.Entity> es) {
        String[] k = {"LINK", "EMAIL", "PHONE", "CODE"};
        StringBuilder b = new StringBuilder();
        for (ShoalNotes.Entity e : es) b.append(b.length() > 0 ? "," : "").append(k[e.kind]).append(':').append(e.value);
        return b.toString();
    }
}
