package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayList;

/**
 * The crash-loop breaker's book-keeping (ShoalGuard does the storage; host-tested by StrikesTest). No Android types.
 * <p>
 * Two things count against the Shoal panel, both only within one boot:
 * <ul>
 * <li>an <b>early death</b>: SystemUI started with the panel wanted and the process was gone before it had been up for
 * {@link #HEALTHY_MS} ({@link #pending} still set at the next start). Consecutive ones count; a healthy run forgives
 * them.</li>
 * <li>a <b>Shoal crash</b>: an uncaught exception with a Shoal frame in its trace ({@link #blames}), whenever it
 * happens (a tile view that throws when the shade is first opened dies long after the healthy mark). Those within
 * {@link #CRASH_WINDOW_MS} count.</li>
 * </ul>
 * At {@link #LIMIT} of either the next start turns the panel off. A boot, the Settings switch's own restart
 * ({@link #deliberate}) and a healthy run are not strikes. Times are SystemClock.elapsedRealtime() (it only restarts
 * with a boot).
 */
final class ShoalStrikes {
    /** Deaths before the panel is turned off (Android's rescue starts at 5 crashes of a persistent app in a minute). */
    static final int LIMIT = 3;
    /** Uptime after which a start counts as healthy. */
    static final long HEALTHY_MS = 20_000L;
    /** Shoal crashes older than this are forgotten. */
    static final long CRASH_WINDOW_MS = 10 * 60_000L;
    private static final String PACKAGE = "com.android.systemui.samsung.quicksetting.shoal.";

    /** Settings.Global boot_count the record belongs to. */
    long boot = -1;
    /** Time of the last change (a smaller "now" means a boot that boot_count did not show). */
    long at;
    /** A start is under way that has neither turned healthy nor ended on purpose. */
    boolean pending;
    /** Consecutive early deaths. */
    int early;
    /** Times of the Shoal crashes still inside the window, oldest first. */
    final ArrayList<Long> crashes = new ArrayList<>();

    /** Lenient: anything unreadable is an empty record. */
    static ShoalStrikes parse(String text) {
        ShoalStrikes s = new ShoalStrikes();
        if (text == null) return s;
        try {
            for (String part : text.trim().split(";")) {
                int eq = part.indexOf('=');
                if (eq <= 0) continue;
                String key = part.substring(0, eq).trim(), value = part.substring(eq + 1).trim();
                switch (key) {
                    case "boot": s.boot = Long.parseLong(value); break;
                    case "at": s.at = Long.parseLong(value); break;
                    case "pending": s.pending = "1".equals(value); break;
                    case "early": s.early = Math.max(0, Math.min(LIMIT, Integer.parseInt(value))); break;
                    case "crashes":
                        for (String c : value.split(",")) {
                            if (!c.trim().isEmpty() && s.crashes.size() < LIMIT) s.crashes.add(Long.parseLong(c.trim()));
                        }
                        break;
                    default: break;
                }
            }
            return s;
        } catch (RuntimeException e) {
            return new ShoalStrikes();
        }
    }

    String encode() {
        StringBuilder b = new StringBuilder();
        b.append("boot=").append(boot).append(";at=").append(at).append(";pending=").append(pending ? 1 : 0)
                .append(";early=").append(early).append(";crashes=");
        for (int i = 0; i < crashes.size(); i++) {
            if (i > 0) b.append(',');
            b.append(crashes.get(i));
        }
        return b.toString();
    }

    void clear() {
        pending = false;
        early = 0;
        crashes.clear();
    }

    private void prune(long now) {
        for (int i = crashes.size() - 1; i >= 0; i--) {
            long t = crashes.get(i);
            if (t > now || now - t > CRASH_WINDOW_MS) crashes.remove(i);
        }
        while (crashes.size() > LIMIT) crashes.remove(0);
    }

    /**
     * A SystemUI start with the panel wanted. True: the limit is reached and the panel must be turned off (the caller
     * then calls {@link #clear}); false: go on, the start is now pending.
     */
    boolean begin(long bootCount, long now) {
        if (bootCount != boot || now < at) {        // another boot: nothing of the last one counts
            clear();
            boot = bootCount;
        }
        at = now;
        if (pending) {
            pending = false;
            if (early < LIMIT) early++;
        }
        prune(now);
        if (early >= LIMIT || crashes.size() >= LIMIT) return true;
        pending = true;
        return false;
    }

    /** The start has been up for {@link #HEALTHY_MS}. */
    void healthy(long now) {
        at = now;
        pending = false;
        early = 0;
    }

    /** SystemUI is about to end on purpose (the style switch's restart). */
    void deliberate(long now) {
        at = now;
        pending = false;
    }

    /** An uncaught exception that {@link #blames} Shoal is taking SystemUI down. */
    void crash(long now) {
        at = now;
        pending = false;                            // counted here, not again as an early death
        prune(now);
        crashes.add(now);
        while (crashes.size() > LIMIT) crashes.remove(0);
    }

    /** Whether {@code t} or one of its causes has a Shoal frame in its stack trace. */
    static boolean blames(Throwable t) {
        for (int depth = 0; t != null && depth < 8; depth++, t = t.getCause()) {
            StackTraceElement[] trace = t.getStackTrace();
            if (trace == null) continue;
            for (StackTraceElement e : trace) {
                String c = e != null ? e.getClassName() : null;
                if (c != null && c.startsWith(PACKAGE)) return true;
            }
        }
        return false;
    }
}
