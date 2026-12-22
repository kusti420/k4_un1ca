package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The notes page's model and rules with no Android types (src/test NotesTest), IchthysOS IchthysNote.kt,
 * IchthysNotesRepository.kt (limits, order), IchthysNotesComposer.kt (checklist editing) and IchthysNotesPage.kt (ticked
 * items, locked bars). A note is plain text; lines starting with "[ ] " / "[x] " are checklist items; the first line
 * is the title when it is short and followed by more lines.
 */
final class ShoalNotes {
    private ShoalNotes() {}

    /** IchthysNotesRepository.kt MAX_NOTES / MAX_TEXT_CHARS / TINT_COUNT; IchthysNoteText.TITLE_MAX_CHARS. */
    static final int MAX_NOTES = 200, MAX_TEXT_CHARS = 4000, TINT_COUNT = 5, TITLE_MAX_CHARS = 48;
    static final String OPEN = "[ ] ", DONE = "[x] ";
    /** IchthysNotesViewModel.kt UNDO_MILLIS, CLIP_FRESH_MILLIS; the clipboard offer's length cap. */
    static final long UNDO_MILLIS = 5_000L, CLIP_FRESH_MILLIS = 2 * 60_000L;
    static final int CLIP_MAX_CHARS = 2000;
    /** IchthysQsNotes MAX_BODY_LINES / MAX_ITEMS (list) and the grid's. */
    static final int MAX_BODY_LINES = 6, MAX_ITEMS = 6, GRID_MAX_BODY_LINES = 4, GRID_MAX_ITEMS = 4;
    /** qs_notes_ticked: 0 sink to the bottom, 1 stay put, 2 hidden. */
    static final int TICKED_SINK = 0, TICKED_STAY = 1, TICKED_HIDE = 2;

    /** One note (IchthysNote). Immutable. */
    static final class Note {
        final long id;
        final String text;
        final boolean pinned;
        final int tint;
        final boolean onLock;
        final long createdAt, updatedAt;

        Note(long id, String text, boolean pinned, int tint, boolean onLock, long createdAt, long updatedAt) {
            this.id = id;
            this.text = text != null ? text : "";
            this.pinned = pinned;
            this.tint = Math.max(0, Math.min(tint, TINT_COUNT));
            this.onLock = onLock;
            this.createdAt = createdAt;
            this.updatedAt = updatedAt;
        }

        Note withText(String t, long now) {
            return new Note(id, t, pinned, tint, onLock, createdAt, now);
        }

        Note withPinned(boolean p, long now) {
            return new Note(id, text, p, tint, onLock, createdAt, now);
        }

        Note withOnLock(boolean l) {
            return new Note(id, text, pinned, tint, l, createdAt, updatedAt);
        }

        List<String> lines() {
            ArrayList<String> out = new ArrayList<>();
            int start = 0;
            for (int i = 0; i <= text.length(); i++) {
                if (i == text.length() || text.charAt(i) == '\n') {
                    out.add(text.substring(start, i));
                    start = i + 1;
                }
            }
            return out;
        }

        List<Item> items() {
            ArrayList<Item> out = new ArrayList<>();
            List<String> l = lines();
            for (int i = 0; i < l.size(); i++) {
                Item it = parseItem(i, l.get(i));
                if (it != null) out.add(it);
            }
            return out;
        }

        int doneCount() {
            int n = 0;
            for (Item i : items()) if (i.done) n++;
            return n;
        }

        /** The first line, when the note has more lines, it is short and it is not an item. */
        String title() {
            List<String> l = lines();
            if (l.size() < 2) return null;
            String first = l.get(0).trim();
            if (first.isEmpty() || first.length() > TITLE_MAX_CHARS) return null;
            if (parseItem(0, first) != null) return null;
            boolean rest = false;
            for (int i = 1; i < l.size(); i++) if (!l.get(i).trim().isEmpty()) rest = true;
            return rest ? first : null;
        }

        /** The text lines that are neither the title nor items. */
        List<String> bodyLines() {
            List<String> l = lines();
            int start = title() != null ? 1 : 0;
            ArrayList<String> out = new ArrayList<>();
            for (int i = start; i < l.size(); i++) {
                String s = l.get(i);
                if (parseItem(0, s) == null && !s.trim().isEmpty()) out.add(s);
            }
            return out;
        }

        /** A one-line summary for the undo strip. */
        String summary() {
            String t = title();
            if (t != null) return t;
            for (String s : lines()) {
                if (s.trim().isEmpty()) continue;
                Item it = parseItem(0, s);
                return it != null ? it.text : s.trim();
            }
            return "";
        }

        Note withItemDone(int line, boolean done, long now) {
            List<String> l = lines();
            if (line < 0 || line >= l.size()) return this;
            Item item = parseItem(line, l.get(line));
            if (item == null) return this;
            l.set(line, itemLine(item.text, done));
            return withText(String.join("\n", l), now);
        }

        @Override
        public boolean equals(Object o) {
            if (!(o instanceof Note)) return false;
            Note n = (Note) o;
            return id == n.id && text.equals(n.text) && pinned == n.pinned && tint == n.tint && onLock == n.onLock
                    && createdAt == n.createdAt && updatedAt == n.updatedAt;
        }

        @Override
        public int hashCode() {
            return Long.hashCode(id) * 31 + text.hashCode();
        }
    }

    static final class Item {
        final int line;
        final String text;
        final boolean done;

        Item(int line, String text, boolean done) {
            this.line = line;
            this.text = text;
            this.done = done;
        }
    }

    /** IchthysNoteText.parseItem. */
    static Item parseItem(int line, String raw) {
        String t = stripStart(raw);
        if (t.regionMatches(true, 0, "[x]", 0, 3)) return new Item(line, t.substring(3).trim(), true);
        if (t.startsWith("[ ]")) return new Item(line, t.substring(3).trim(), false);
        if (t.startsWith("[]")) return new Item(line, t.substring(2).trim(), false);
        return null;
    }

    private static String stripStart(String s) {
        int i = 0;
        while (i < s.length() && Character.isWhitespace(s.charAt(i))) i++;
        return s.substring(i);
    }

    static String itemLine(String text, boolean done) {
        return (done ? DONE : OPEN) + text;
    }

    // --- the store's rules (IchthysNotesRepository) ------------------------------------------------------------------

    /** Pinned first, then most recently changed. */
    static List<Note> sorted(List<Note> notes) {
        ArrayList<Note> out = new ArrayList<>(notes);
        Collections.sort(out, (a, b) -> {
            if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
            return Long.compare(b.updatedAt, a.updatedAt);
        });
        return out;
    }

    /** Allocate against the serialized store snapshot. Wall time alone is not a unique key. */
    static List<Note> insert(List<Note> current, Note note) {
        if (current.size() >= MAX_NOTES) return null;
        long id = Math.max(0L, note.id);
        while (find(current, id) != null) id = id == Long.MAX_VALUE ? 0 : id + 1;
        return save(current, new Note(id, note.text, note.pinned, note.tint, note.onLock,
                note.createdAt, note.updatedAt));
    }

    private static Map<String, List<Boolean>> ticks(Note note) {
        Map<String, List<Boolean>> states = new HashMap<>();
        for (Item item : note.items()) {
            List<Boolean> values = states.get(item.text);
            if (values == null) states.put(item.text, values = new ArrayList<>());
            values.add(item.done);
        }
        return states;
    }

    // The card can toggle a checkbox while the composer edits a different line.
    // Identify items by their unique label so moving a line cannot tick its neighbour.
    private static String mergeTicks(Note original, Note live, Note draft) {
        if (draft.text.equals(original.text.trim())) return live.text;
        if (live.text.equals(original.text) || live.text.equals(draft.text)) return draft.text;
        List<String> edited = draft.lines();
        Map<String, Integer> targets = new HashMap<>();
        for (Item item : draft.items()) {
            if (targets.put(item.text, item.line) != null) targets.put(item.text, -1);
        }
        // A prior save from this same composer can also have moved the live lines.
        Map<String, List<Boolean>> before = ticks(original), proposed = ticks(draft);
        for (Map.Entry<String, List<Boolean>> entry : ticks(live).entrySet()) {
            List<Boolean> old = before.get(entry.getKey()), now = entry.getValue();
            // A retained draft may already have published a new item. Without an
            // opening state, refuse conflicting changes instead of guessing who ticked it.
            if (old == null) {
                if (!now.equals(proposed.get(entry.getKey()))) return null;
                continue;
            }
            if (old.equals(now)) continue;
            Integer line = targets.get(entry.getKey());
            if (line == null || line < 0 || old.size() != 1 || now.size() != 1) return null;
            String raw = edited.get(line);
            int start = raw.indexOf('[');
            int end = raw.indexOf(']', start);
            edited.set(line, raw.substring(0, start) + (now.get(0) ? "[x]" : "[ ]") + raw.substring(end + 1));
        }
        return String.join("\n", edited);
    }

    /** Only apply composer changes. The card controls lock visibility and can also change pin state. */
    static List<Note> saveEdit(List<Note> current, Note original, Note draft) {
        Note live = find(current, draft.id);
        if (live == null || original == null || live.id != original.id || live.createdAt != original.createdAt)
            return null;
        String text = mergeTicks(original, live, draft);
        if (text == null) return null;
        return save(current, new Note(live.id, text,
                draft.pinned == original.pinned ? live.pinned : draft.pinned,
                draft.tint == original.tint ? live.tint : draft.tint,
                live.onLock, live.createdAt, draft.updatedAt));
    }

    /** Blank text removes a note. Refuse oversize text or excess notes without changing the original. */
    static List<Note> save(List<Note> current, Note note) {
        if (note.text.length() > MAX_TEXT_CHARS) return null;
        String t = stripEnd(note.text);
        ArrayList<Note> others = new ArrayList<>();
        for (Note n : current) if (n.id != note.id) others.add(n);
        if (t.trim().isEmpty()) return sorted(others);
        if (others.size() >= MAX_NOTES) return null;
        others.add(note.withText(t, note.updatedAt));
        return sorted(others);
    }

    static List<Note> remove(List<Note> current, long id) {
        ArrayList<Note> out = new ArrayList<>();
        for (Note n : current) if (n.id != id) out.add(n);
        return out;
    }

    static Note find(List<Note> notes, long id) {
        for (Note n : notes) if (n.id == id) return n;
        return null;
    }

    private static String stripEnd(String s) {
        int e = s.length();
        while (e > 0 && Character.isWhitespace(s.charAt(e - 1))) e--;
        return s.substring(0, e);
    }

    // --- the page (IchthysNotesPage.kt) ------------------------------------------------------------------------------

    /** The items a card shows, in the qs_notes_ticked order. */
    static List<Item> shownItems(List<Item> items, int ticked) {
        ArrayList<Item> out = new ArrayList<>();
        if (ticked == TICKED_HIDE) {
            for (Item i : items) if (!i.done) out.add(i);
        } else if (ticked == TICKED_STAY) {
            out.addAll(items);
        } else {
            for (Item i : items) if (!i.done) out.add(i);
            for (Item i : items) if (i.done) out.add(i);
        }
        return out;
    }

    /** How many of {@code ordered} fit in a card of {@code max} items (one place goes to "+N" when cut). */
    static int fitItems(int ordered, int max) {
        return ordered > max ? max - 1 : ordered;
    }

    /** LockedCard: the bars' widths come from the note's id, never its text. */
    static float[] lockedBars(long id) {
        int seed = (int) (id % 3);
        if (seed < 0) seed += 3;
        float[] base = {0.82f, 0.58f, 0.4f};
        int n = seed == 0 ? 2 : 1;
        float[] out = new float[n];
        for (int i = 0; i < n; i++) out[i] = base[(i + seed) % base.length];
        return out;
    }

    /** Whether the page's content is left out on the lock screen (qs_notes_locked = 1). */
    static boolean hidePage(boolean locked, int lockedPref) {
        return locked && lockedPref == 1;
    }

    /** Whether a note's text may be drawn: unlocked, or the note is marked readable on the lock screen. */
    static boolean readable(Note n, boolean locked) {
        return !locked || n.onLock;
    }

    // --- the composer's checklist editing (IchthysNotesComposer.kt:574-652) -------------------------------------------

    /** The result of an edit: the text and where the cursor goes. */
    static final class Edit {
        final String text;
        final int cursor;

        Edit(String text, int cursor) {
            this.text = text;
            this.cursor = cursor;
        }
    }

    /** Length of the "[ ] " / "[x] " / "[]" prefix of {@code line} (with its trailing space), or 0. */
    static int itemPrefixLength(String line) {
        if (line.regionMatches(true, 0, "[x] ", 0, 4) || line.startsWith("[ ] ")) return 4;
        if (line.regionMatches(true, 0, "[x]", 0, 3) || line.startsWith("[ ]")) return 3;
        if (line.startsWith("[] ")) return 3;
        if (line.startsWith("[]")) return 2;
        return 0;
    }

    /** toggleItemOnCurrentLine: the line under the cursor becomes an item, or a plain line again. */
    static Edit toggleItem(String text, int cursor) {
        cursor = Math.max(0, Math.min(cursor, text.length()));
        int lineStart = cursor == 0 ? 0 : text.lastIndexOf('\n', cursor - 1) + 1;
        int lineEnd = text.indexOf('\n', cursor);
        if (lineEnd < 0) lineEnd = text.length();
        String line = text.substring(lineStart, lineEnd);
        int p = itemPrefixLength(line);
        if (p > 0) {
            return new Edit(text.substring(0, lineStart) + text.substring(lineStart + p), Math.max(lineStart, cursor - p));
        }
        return new Edit(text.substring(0, lineStart) + OPEN + text.substring(lineStart), cursor + OPEN.length());
    }

    /**
     * ChecklistInput, after one character {@code c} was inserted at {@code at} (text already holds it): Enter after an
     * item continues the list, Enter on an empty item ends it (removes its box, no new line), "- " / "* " at a line's
     * start becomes an item. Null = nothing to change.
     */
    static Edit afterInsert(String text, int at, char c) {
        if (at < 0 || at >= text.length() || text.charAt(at) != c) return null;
        int lineStart = at == 0 ? 0 : text.lastIndexOf('\n', at - 1) + 1;
        if (c == '\n') {
            String previous = text.substring(lineStart, at);
            int p = itemPrefixLength(previous);
            if (p == 0) return null;
            if (previous.substring(p).trim().isEmpty()) {
                return new Edit(text.substring(0, lineStart) + text.substring(at + 1), lineStart);
            }
            return new Edit(text.substring(0, at + 1) + OPEN + text.substring(at + 1), at + 1 + OPEN.length());
        }
        if (c == ' ') {
            String line = text.substring(lineStart, at + 1);
            if (line.equals("- ") || line.equals("* ")) {
                return new Edit(text.substring(0, lineStart) + OPEN + text.substring(at + 1), lineStart + OPEN.length());
            }
        }
        return null;
    }

    // --- tappable spans (IchthysNoteEntities) --------------------------------------------------------------------------

    static final int E_LINK = 0, E_EMAIL = 1, E_PHONE = 2, E_CODE = 3;

    static final class Entity {
        final int kind, start, end;
        final String value;

        Entity(int kind, int start, int end, String value) {
            this.kind = kind;
            this.start = start;
            this.end = end;
            this.value = value;
        }
    }

    private static final Pattern PHONE = Pattern.compile("(?<![\\w.])(\\+?\\d[\\d ()./-]{5,}\\d)(?![\\w])");
    private static final Pattern DIGIT_CODE = Pattern.compile("(?<![\\w.-])(\\d{4,16}(?:[ -]\\d{2,})*)(?![\\w.-])");
    private static final Pattern GROUPED_CODE = Pattern.compile("\\b([A-Z]{1,3} ?\\d{3,}(?:[ -]\\d{2,})*(?: ?[A-Z]{1,3})?)\\b");
    private static final Pattern KEYWORD_CODE =
            Pattern.compile("(?i)\\b(?:pw|pwd|pass|password|passcode|pin|code|key|otp)\\s*[:=]?\\s+(\\S{3,})");

    private static boolean free(List<Entity> found, int s, int e) {
        for (Entity x : found) if (s < x.end && e > x.start) return false;
        return true;
    }

    private static int digits(String s) {
        int n = 0;
        for (int i = 0; i < s.length(); i++) if (Character.isDigit(s.charAt(i))) n++;
        return n;
    }

    /**
     * IchthysNoteEntities.detect: links and emails first (the platform's Patterns.WEB_URL / EMAIL_ADDRESS, passed in),
     * then phone numbers (7..15 digits), digit codes (4+), grouped codes and the token after a password / pin / code
     * marker. Spans never overlap; earlier kinds win (an email beats the link that swallowed it).
     */
    static List<Entity> detect(String line, Pattern url, Pattern email) {
        ArrayList<Entity> found = new ArrayList<>();
        if (line == null || line.trim().isEmpty()) return found;
        if (url != null) {
            Matcher m = url.matcher(line);
            while (m.find()) {
                String u = m.group();
                if (!u.contains(".") || u.endsWith(".")) continue;
                if (free(found, m.start(), m.end())) found.add(new Entity(E_LINK, m.start(), m.end(), u));
            }
        }
        if (email != null) {
            Matcher m = email.matcher(line);
            while (m.find()) {
                if (!free(found, m.start(), m.end())) {
                    for (int i = found.size() - 1; i >= 0; i--) {
                        Entity x = found.get(i);
                        if (x.kind == E_LINK && x.start <= m.start() && x.end >= m.end()) found.remove(i);
                    }
                }
                found.add(new Entity(E_EMAIL, m.start(), m.end(), m.group()));     // added either way, as the reference
            }
        }
        Matcher m = PHONE.matcher(line);
        while (m.find()) {
            int d = digits(m.group(1));
            if (d >= 7 && d <= 15 && free(found, m.start(1), m.end(1))) {
                found.add(new Entity(E_PHONE, m.start(1), m.end(1), m.group(1)));
            }
        }
        m = DIGIT_CODE.matcher(line);
        while (m.find()) {
            if (free(found, m.start(1), m.end(1))) found.add(new Entity(E_CODE, m.start(1), m.end(1), m.group(1)));
        }
        m = GROUPED_CODE.matcher(line);
        while (m.find()) {
            if (digits(m.group(1)) >= 4 && free(found, m.start(1), m.end(1))) {
                found.add(new Entity(E_CODE, m.start(1), m.end(1), m.group(1)));
            }
        }
        m = KEYWORD_CODE.matcher(line);
        while (m.find()) {
            String v = m.group(1);
            int e = v.length();
            while (e > 0 && ",.;)".indexOf(v.charAt(e - 1)) >= 0) e--;
            v = v.substring(0, e);
            int end = m.start(1) + v.length();
            if (!v.isEmpty() && free(found, m.start(1), end)) found.add(new Entity(E_CODE, m.start(1), end, v));
        }
        Collections.sort(found, (a, b) -> Integer.compare(a.start, b.start));
        return found;
    }

    // --- tints (IchthysNotesTokens.deriveTints) ------------------------------------------------------------------------

    /** Five tints spun from the accent's hue, 72 degrees apart (the accent's own hue is tint 1), raised to read. */
    static int[] tints(int accent) {
        float[] hsv = rgbToHsv(accent);
        float s = Math.max(hsv[1], 0.55f), v = Math.max(hsv[2], 0.75f);
        int[] out = new int[TINT_COUNT + 1];
        for (int i = 0; i < TINT_COUNT; i++) out[i + 1] = hsvToRgb((hsv[0] + 72f * i) % 360f, s, v);
        return out;
    }

    static float[] rgbToHsv(int c) {
        float r = ((c >> 16) & 0xff) / 255f, g = ((c >> 8) & 0xff) / 255f, b = (c & 0xff) / 255f;
        float max = Math.max(r, Math.max(g, b)), min = Math.min(r, Math.min(g, b)), d = max - min;
        float h;
        if (d == 0f) h = 0f;
        else if (max == r) h = 60f * (((g - b) / d) % 6f);
        else if (max == g) h = 60f * ((b - r) / d + 2f);
        else h = 60f * ((r - g) / d + 4f);
        if (h < 0f) h += 360f;
        return new float[] {h, max == 0f ? 0f : d / max, max};
    }

    static int hsvToRgb(float h, float s, float v) {
        float c = v * s, x = c * (1f - Math.abs((h / 60f) % 2f - 1f)), m = v - c;
        float r, g, b;
        if (h < 60) { r = c; g = x; b = 0; }
        else if (h < 120) { r = x; g = c; b = 0; }
        else if (h < 180) { r = 0; g = c; b = x; }
        else if (h < 240) { r = 0; g = x; b = c; }
        else if (h < 300) { r = x; g = 0; b = c; }
        else { r = c; g = 0; b = x; }
        return 0xFF000000 | (Math.round((r + m) * 255f) << 16) | (Math.round((g + m) * 255f) << 8)
                | Math.round((b + m) * 255f);
    }

    // --- the composer (IchthysNotesComposer.kt) ---------------------------------------------------------------------

    /** IchthysNotesComposer `expanded`: the pill grows into the opaque card while focused, holding text or editing. */
    static boolean composerExpanded(boolean focused, int textLength, boolean editing) {
        return focused || textLength > 0 || editing;
    }

    // --- the indicator and the page pager (IchthysNotesHost.kt) ---------------------------------------------------------

    /** IchthysNotesPagerProgress.notesFraction: 0 on the tiles, 1 on the notes page. */
    static float notesFraction(float position) {
        return Math.max(0f, Math.min(1f, position));
    }

    /** The ringer pill's alpha and whether it still takes taps (ShoalRingerPill.kt:99-124). */
    static float ringerAlpha(float notesFraction) {
        return 1f - notesFraction(notesFraction);
    }

    static boolean ringerHidden(float notesFraction) {
        return notesFraction > 0.5f;
    }

    /** Where a released swipe settles: a fling decides, else the nearer page (true = notes). */
    static boolean settleOnNotes(float fraction, float velocity, float minFling) {
        if (Math.abs(velocity) > minFling) return velocity > 0f;      // a swipe right (towards the notes) is positive
        return fraction >= 0.5f;
    }

    /** Whether a horizontal drag should start paging: from the tiles only rightwards on tile page 0, back leftwards. */
    static boolean startsPaging(boolean onNotes, int tilePage, float dx, float dy, float slop, boolean rtl) {
        if (Math.abs(dx) <= slop || Math.abs(dx) <= Math.abs(dy)) return false;
        float towardsNotes = rtl ? -dx : dx;
        return onNotes ? towardsNotes < 0f : tilePage == 0 && towardsNotes > 0f;
    }
}
