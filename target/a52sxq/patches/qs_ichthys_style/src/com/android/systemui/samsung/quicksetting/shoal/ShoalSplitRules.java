package com.android.systemui.samsung.quicksetting.shoal;

/** The decisions of {@link ShoalSplit}, without Android types (host-tested by SplitTest). */
final class ShoalSplitRules {
    /** Corrections allowed within {@link #WINDOW_MS}; one more and the keeper stands down for {@link #REST_MS}. */
    static final int BUDGET = 4;
    static final long WINDOW_MS = 10_000L;
    static final long REST_MS = 60_000L;

    /**
     * Whether a stored split_quick_panel value means Samsung's separate mode, as SettingsHelper.isPanelSplit reads it:
     * Settings.Secure.getIntForUser(key, 1, current user) != 0, so unset and unreadable values are "split" too.
     */
    static boolean isSplit(String stored) {
        if (stored == null) return true;
        try {
            return Integer.parseInt(stored.trim()) != 0;
        } catch (NumberFormatException e) {
            return true;
        }
    }

    /**
     * What turning the panel off should put back, given the copy kept from before it was turned on (see
     * ShoalQsStyleController): "default" (the key was unset) is Samsung's default, 1.
     */
    static String restored(String previous) {
        return previous == null || "default".equals(previous) ? "1" : previous;
    }

    /** Times of the latest corrections, oldest first; the last {@link #count} entries are in use. */
    private final long[] recent = new long[BUDGET];
    private int count;
    private long restUntil = Long.MIN_VALUE;

    /**
     * Whether the key may be put back now. Someone who writes it over and over (a restore that retries, another
     * keeper) would otherwise make two writers chase each other for ever.
     */
    boolean mayCorrect(long now) {
        if (now < restUntil) return false;
        int used = 0;
        for (int i = BUDGET - count; i < BUDGET; i++) {
            if (now >= recent[i] && now - recent[i] < WINDOW_MS) used++;
        }
        if (used >= BUDGET) {
            restUntil = now + REST_MS;
            count = 0;
            return false;
        }
        System.arraycopy(recent, 1, recent, 0, BUDGET - 1);
        recent[BUDGET - 1] = now;
        if (count < BUDGET) count++;
        return true;
    }

    /** True from the refusal that started a rest until the rest is over. */
    boolean resting(long now) {
        return now < restUntil;
    }
}
