package com.android.systemui.k4;

import java.util.ArrayDeque;

/** No view references, raw messages, notification keys or user-provided strings. */
final class History {
    private boolean running;
    private static final int CAP = 108 * 1024;
    private final ArrayDeque<String> records = new ArrayDeque<>();
    private long start, total, lost, gaps, sampledOut;
    private int size, rowEvents, flagged;
    synchronized int flagged() { return flagged; }
    private String incident;
    synchronized void preserve(long now) {
        if (incident==null && active(now) && rowEvents>0) incident=snapshot(now);
    }
    synchronized String incident() { return incident; }
    synchronized int retained() { return records.size(); }
    synchronized long dropped() { return lost; }
    synchronized long incomplete() { return gaps; }
    synchronized long throttled() { return sampledOut; }
    synchronized int rows() { return rowEvents; }

    synchronized void clear() {
        records.clear();
        incident=null;
        rowEvents=flagged=0;
        running = false;
        start = total = lost = gaps = sampledOut = size = 0;
    }
    synchronized void start(long now) {
        clear();
        start = now;
        running = true;
    }
    synchronized boolean active(long now) { return running && now >= start; }
    synchronized long remaining(long now) { return active(now) ? 1L : 0; }
    synchronized void stop() { running = false; }
    synchronized void gap() { gaps++; }
    synchronized void sampled() { sampledOut++; }
    synchronized void record(long now, String event) { record(now,event,false); }
    synchronized boolean record(long now, String event, boolean suspicious) {
        if (!active(now)) return false;
        if (event.length() > (event.startsWith("kind=row ") ? 8192 : 2048)) { gaps++; return false; }
        if (suspicious) flagged++;
        String row = "seq=" + (++total) + " ms=" + (now - start) + " " + event + "\n";
        while (size + row.length() > CAP || records.size() >= 512) {
            String old=records.removeFirst();
            if (old.contains(" kind=row ")) rowEvents--;
            size -= old.length();
            lost++;
        }
        if (event.startsWith("kind=row ")) rowEvents++;
        records.addLast(row);
        size += row.length();
        return true;
    }
    synchronized String snapshot(long now) {
        StringBuilder text = new StringBuilder(size + 256);
        text.append("K4TRACE v1\nactive=").append(active(now) ? 1 : 0)
            .append(" lost=").append(lost).append(" events=").append(total)
            .append(" gaps=").append(gaps).append(" sampledOut=").append(sampledOut)
            .append(" rows=").append(rowEvents).append(" startElapsed=").append(start).append(" nowElapsed=").append(now).append('\n');
        for (String line : records) text.append(line);
        return text.append("END count=").append(records.size() + 1).append('\n').toString();
    }

    // Observations are leads. A dot, animation, folded shade or hidden parent may be intentional.
    static String check(int row, int width, int wanted, int shown, boolean ancestors, int drawn) {
        if (wanted < 0 || shown < 0 || shown > wanted || drawn > shown || drawn < 0) return "bad_counts";
        if (wanted == 0) return "no_eligible";
        if (!ancestors) return "ancestor_hidden";
        if (row <= 0 || width <= 0) return "zero_budget";
        if (shown == 0) return "none_visible";
        if (drawn < shown) return "hidden_or_clipped";
        return shown < wanted ? "overflow_or_dot" : "ok";
    }
}
