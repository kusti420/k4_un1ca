package com.samsung.android.settings.extended.ui;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * What is kept of all runs: per action the counts, the first and newest failure, the last good run and
 * the newest runs that were not good. A run is counted once, when it has ended. The text of this class
 * is both the stored state and paths.txt in the report. No Android classes.
 */
final class K4PathBook {
    static final String HEADER = "K4PATHS v1";
    static final int BAD = 4, KEYS = 32;

    static final class Entry {
        int good, failed, cancelled, unknown;
        long firstFailed = -1, floor = -1;
        String goodRom = "unknown";
        K4PathRun lastGood;
        final ArrayDeque<K4PathRun> bad = new ArrayDeque<>();     // oldest first
        final ArrayDeque<String> counted = new ArrayDeque<>();    // order/id of the newest counted runs
    }
    final Map<String,Entry> entries = new LinkedHashMap<>();
    /** Begun and not ended when last looked at. Shown, never stored: their source is read again. */
    final List<K4PathRun> open = new ArrayList<>();
    /** What could not be read this time. Said on the page and in the report, never stored. */
    final java.util.Set<String> unread = new java.util.LinkedHashSet<>();

    K4PathBook() { for (String name : K4PathRun.ACTIONS.keySet()) entries.put(name,new Entry()); }

    void add(List<K4PathRun> runs, String rom) {
        for (K4PathRun r : runs) {
            Entry e = entries.get(r.action.name);
            String key = r.order+"/"+r.id;
            if (r.order <= e.floor || e.counted.contains(key)) continue;
            open.removeIf(o -> o.id.equals(r.id) && o.action == r.action);
            if (r.open()) { open.add(r); continue; }
            e.counted.addLast(key);
            if (e.counted.size() > KEYS) {
                String old = e.counted.removeFirst();
                e.floor = Math.max(e.floor,Long.parseLong(old.substring(0,old.indexOf('/'))));
            }
            switch (r.state) {
                case K4PathRun.FINISHED:
                    e.good++;
                    if (r.gaps() == 0 && (e.lastGood == null || r.order >= e.lastGood.order)) { e.lastGood = r; e.goodRom = rom; }
                    continue;
                case K4PathRun.CANCELLED: e.cancelled++; continue;
                case K4PathRun.FAILED:
                    e.failed++;
                    if (e.firstFailed < 0) e.firstFailed = r.begin();
                    break;
                default: e.unknown++;
            }
            e.bad.addLast(r);
            if (e.bad.size() > BAD) e.bad.removeFirst();
        }
    }

    /** The newest failure or overdue wait: the only thing that may lead. */
    K4PathRun headline() { return newest(true); }
    /** The newest run whose end is not known. Everyday life is full of them. */
    K4PathRun unclear() { return newest(false); }
    private K4PathRun newest(boolean failed) {
        K4PathRun best = null;
        List<K4PathRun> all = new ArrayList<>(open);
        for (Entry e : entries.values()) all.addAll(e.bad);
        for (K4PathRun r : all) {
            if (r.action.detail) continue;
            boolean fits = failed ? K4PathRun.FAILED.equals(r.state) || r.overdue() : K4PathRun.UNKNOWN.equals(r.state);
            if (fits && (best == null || r.order > best.order)) best = r;
        }
        return best;
    }

    static String time(long ms) {
        return ms < 946684800000L || ms >= 4102444800000L ? "unknown" : Instant.ofEpochMilli(ms).truncatedTo(ChronoUnit.SECONDS).toString();
    }
    static String got(K4PathRun r) { return r.overdue() ? "timeout" : r.got; }
    static long waited(K4PathRun r) {
        return K4PathRun.UNKNOWN.equals(r.state) ? -1 : r.open() ? r.wait : Math.max(0,r.end-r.last());
    }
    /** The one cause line, in the format of CAUSELINE.md. Only for a run that has a missing step. */
    String cause(K4PathRun r) {
        K4PathRun.Step next = r.missing();
        long since = waited(r);
        Entry e = entries.get(r.action.name);
        return "K4CAUSE action="+r.action.name+" step="+(next == null ? "unknown" : next.who+"/"+next.name)
            +" expected="+(next == null ? "unknown" : next.name)+" got="+("none".equals(got(r)) ? "unknown" : got(r))
            +" waiting_on="+(next == null ? "unknown" : "person".equals(next.who) ? "none" : next.who)
            +" since="+(since < 0 ? "unknown" : since)+" last_good="+(e.lastGood == null ? "unknown" : time(e.lastGood.end))
            +" src=advanced_diagnostics";
    }

    String text() {
        StringBuilder s = new StringBuilder(HEADER+"\n");
        for (Map.Entry<String,Entry> row : entries.entrySet()) {
            Entry e = row.getValue();
            s.append("action=").append(row.getKey()).append(" good=").append(e.good).append(" failed=").append(e.failed)
                .append(" cancelled=").append(e.cancelled).append(" unknown=").append(e.unknown).append(" first_failed=").append(e.firstFailed)
                .append(" floor=").append(e.floor).append(" good_rom=").append(e.goodRom)
                .append(" counted=").append(e.counted.isEmpty() ? "none" : String.join(",",e.counted)).append('\n');
            if (e.lastGood != null) s.append("last_good ").append(e.lastGood.line()).append('\n');
            for (K4PathRun r : e.bad) s.append("not_good ").append(r.line()).append('\n');
        }
        return s.append("END\n").toString();
    }

    private static final Pattern ROW = Pattern.compile("action=([a-z_]{1,20}) good=([0-9]{1,9}) failed=([0-9]{1,9}) cancelled=([0-9]{1,9})"
        +" unknown=([0-9]{1,9}) first_failed=(-1|[0-9]{1,14}) floor=(-1|[0-9]{1,18}) good_rom=([0-9.]{1,20}(?:-degoogled)?|unknown)"
        +" counted=(none|[a-z0-9/,]{1,3000})");
    /** Damaged or foreign text gives an empty book, never a half one. */
    static K4PathBook parse(String text) {
        K4PathBook book = new K4PathBook();
        if (text == null || !text.startsWith(HEADER+"\n") || !text.endsWith("END\n")) return book;
        Entry e = null;
        String[] lines = text.split("\n");
        for (int i = 1; i < lines.length-1; i++) {
            Matcher m = ROW.matcher(lines[i]);
            if (m.matches()) {
                e = book.entries.get(m.group(1));
                if (e == null) continue;          // an action a newer version had
                e.good = Integer.parseInt(m.group(2)); e.failed = Integer.parseInt(m.group(3));
                e.cancelled = Integer.parseInt(m.group(4)); e.unknown = Integer.parseInt(m.group(5));
                e.firstFailed = Long.parseLong(m.group(6)); e.floor = Long.parseLong(m.group(7)); e.goodRom = m.group(8);
                if (!"none".equals(m.group(9))) for (String key : m.group(9).split(",")) {
                    if (!key.matches("[0-9]{1,18}/[a-z0-9]{1,40}")) return new K4PathBook();
                    e.counted.addLast(key);
                }
                continue;
            }
            int cut = lines[i].indexOf(' ');
            K4PathRun r = cut < 0 ? null : K4PathRun.parse(lines[i].substring(cut+1));
            if (r == null || book.entries.get(r.action.name) != e) { if (e == null) continue; return new K4PathBook(); }
            if (lines[i].startsWith("last_good ")) e.lastGood = r; else e.bad.addLast(r);
        }
        return book;
    }
}
