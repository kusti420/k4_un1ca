package com.samsung.android.core.compat;

import android.os.SystemProperties;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/**
 * Where the Hide-my-applist list lives. It used to be the Settings.Secure key sec_ext_hma_list, which any installed
 * app can read and enumerate (it names every concealed root / hide-my-applist package). It now lives in persistent
 * system properties of the internal type hma_config_prop (target/a52sxq/patches/hma_prop): only system_server and the
 * Settings app (system_app) may read or set them, an ordinary app can neither read nor list them.
 *
 * A property value holds at most 91 characters (PROP_VALUE_MAX), the list is longer, so the raw comma separated string
 * is cut into pieces of CHUNK characters stored as persist.sys.hma_list.0, .1, ... The reader joins the pieces until it
 * meets an empty one. No piece 0 = never stored (the caller falls back to its built-in default); "," = hide nothing.
 * Package names are ASCII, so characters = bytes.
 *
 * The same layout is written once by SecFirstBootDefaults (services.jar, SecHmaMigration) when it moves the old
 * Settings value over; keep the two in step (test/run.sh checks that they read each other's output).
 */
public final class HideAppListStore {
    static final String PREFIX = "persist.sys.hma_list.";
    static final String EDITED = PREFIX + "edited";
    static final int CHUNK = 91;
    static final int MAX_CHUNKS = 64;

    /**
     * Says whether the list changed since it was last read. Every writer sets it to a new odd number before its first
     * change and to a new even one after its last (SecHmaMigration: after it marked the import "pending", a state that
     * is never remembered, and again after "ready"). The numbers come from the monotonic clock, so two writers never
     * repeat one. Only an even stamp lets a reader remember the list. Absent (a build without the stamp wrote last) or
     * odd (a writer died half way) = the text is read each time, until SecHmaMigration.settleStamp at the next boot.
     * A value set by hand needs a new stamp too.
     */
    static final String STAMP = PREFIX + "stamp";
    private static final long NO_STAMP = -1; // odd
    private static volatile SystemProperties.Handle stampHandle;

    /** Last parsed text and its set, replaced as one reference; no lock of its own. */
    private static volatile HideAppListStore parsed;

    private final long stamp;
    private final String defaults;
    private final String raw;
    private final Set<String> apps;

    private HideAppListStore(long stamp, String defaults, String raw, Set<String> apps) {
        this.stamp = stamp;
        this.defaults = defaults;
        this.raw = raw;
        this.apps = apps;
    }

    private static long stamp() {
        SystemProperties.Handle h = stampHandle;
        if (h == null) {
            h = SystemProperties.find(STAMP);
            if (h == null) return NO_STAMP;
            stampHandle = h;
        }
        return h.getLong(NO_STAMP);
    }

    private static void newStamp(boolean writing) {
        String now = Long.toString(writing ? System.nanoTime() | 1 : System.nanoTime() & ~1L);
        SystemProperties.set(STAMP, now);
        if (!now.equals(SystemProperties.get(STAMP, ""))) throw new IllegalStateException("Stamp did not change");
    }

    /** The list is complete. If this fails the stamp stays odd: readers look at the text each time, never at an old one. */
    private static void written() {
        try {
            newStamp(false);
        } catch (RuntimeException e) {
            // see above
        }
    }

    /**
     * The list in force (defaults when nothing is stored or the import is pending) as an immutable set.
     * This runs on every package visibility check, for every package of a query, on all binder threads: while the
     * stamp is unchanged the answer costs one property read, without a lock or an allocation. The text (7 properties
     * for the default list) is read again only after a write, during one, or while the import is pending.
     */
    public static Set<String> apps(String defaults) {
        long now = stamp();
        HideAppListStore last = parsed;
        if ((now & 1) == 0 && last != null && last.stamp == now && last.defaults.equals(defaults)) return last.apps;
        return reread(defaults, now);
    }

    private static synchronized Set<String> reread(String defaults, long before) {
        boolean pending = importPending();
        String raw = pending ? null : chunks();
        if (raw == null || raw.isEmpty()) raw = defaults;
        HideAppListStore last = parsed;
        Set<String> apps;
        if (last != null && last.raw.equals(raw)) {
            apps = last.apps;
        } else {
            apps = new HashSet<>();
            if (!raw.equals(",")) apps.addAll(Arrays.asList(raw.split(",")));
            apps = Collections.unmodifiableSet(apps);
        }
        // Remembered only under an even stamp that did not move: half written or pending = look again on the next call.
        boolean settled = !pending && (before & 1) == 0 && stamp() == before;
        parsed = new HideAppListStore(settled ? before : NO_STAMP, defaults, raw, apps);
        return apps;
    }

    /** The stored list, or null when nothing is stored. */
    public static synchronized String read() {
        if (importPending()) return null;
        return chunks();
    }

    private static boolean importPending() {
        String state = SystemProperties.get(EDITED, "");
        if ("1".equals(state) || "ready".equals(state)) return false;
        // Devices upgraded after v4 have no per-list marker. Before v4 an
        // absent marker can also mean the very first write was refused.
        return !"".equals(state) || SystemProperties.getInt("persist.sys.setup_defaults_v1", 0) < 4;
    }

    private static String chunks() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < MAX_CHUNKS; i++) {
            String piece = SystemProperties.get(PREFIX + i, "");
            if (piece == null || piece.isEmpty()) break;
            sb.append(piece);
        }
        return sb.length() == 0 ? null : sb.toString();
    }

    /** Picker reads must distinguish an unavailable store from an empty list. */
    public static synchronized Set<String> load(String defaults) {
        if (importPending()) throw new IllegalStateException("Selection import incomplete");
        String raw = chunks();
        if (raw == null) raw = defaults;
        if (raw == null) throw new IllegalStateException();
        Set<String> selected = new HashSet<>();
        if (!raw.isEmpty() && !raw.equals(",")) selected.addAll(Arrays.asList(raw.split(",")));
        return selected;
    }

    /** Apply one selection to the stored set. A read exception must never become an empty selection. */
    public static synchronized boolean update(String defaults, String item, boolean enabled) {
        if (item == null || item.isEmpty() || item.indexOf(',') >= 0) return false;
        Set<String> selected;
        try {
            selected = load(defaults);
        } catch (RuntimeException e) {
            return false;
        }
        if (enabled) selected.add(item);
        else selected.remove(item);
        return write(selected.isEmpty() ? "," : String.join(",", selected));
    }

    /**
     * Snapshot before the first change. Undo attempted writes on failure, including a failed
     * acknowledgement after a property changed. This lock only coordinates this process.
     * A service-wide outage can prevent undo too, so failure always propagates to the caller.
     */
    public static synchronized boolean write(String value) {
        if (value == null) value = "";
        if (value.length() > MAX_CHUNKS * CHUNK) return false;
        int n = (value.length() + CHUNK - 1) / CHUNK;
        String[] keys = new String[MAX_CHUNKS + 1];
        String[] old = new String[keys.length];
        String[] next = new String[keys.length];
        int count = 0;
        int attempted = -1;
        boolean writing = false;
        try {
            for (int i = 0; i < MAX_CHUNKS; i++) {
                String prior = SystemProperties.get(PREFIX + i, "");
                if (prior == null) return false;
                if (i >= n && prior.isEmpty()) break;
                keys[i] = PREFIX + i;
                old[i] = prior;
                next[i] = i >= n ? "" : value.substring(i * CHUNK, Math.min(value.length(), (i + 1) * CHUNK));
                count++;
            }
            // Boot migration uses "pending" while copying chunks. Publish it
            // last so retrying the import cannot overwrite a later picker edit,
            // even an explicit empty selection, identical value or reset.
            keys[count] = EDITED;
            old[count] = SystemProperties.get(EDITED, "");
            if (old[count] == null) return false;
            next[count++] = "1";
            boolean differs = false;
            for (int i = 0; i < count; i++) differs |= !next[i].equals(old[i]);
            if (!differs) return true;
            writing = true;
            newStamp(true);
            for (int i = 0; i < count; i++) {
                if (next[i].equals(old[i])) continue;
                attempted = i;
                SystemProperties.set(keys[i], next[i]);
                if (!next[i].equals(SystemProperties.get(keys[i], ""))) {
                    throw new IllegalStateException("Property write did not persist");
                }
            }
            written();
            return true;
        } catch (RuntimeException e) {
            for (int i = attempted; i >= 0; i--) {
                if (next[i].equals(old[i])) continue;
                try {
                    SystemProperties.set(keys[i], old[i]);
                } catch (RuntimeException ignored) {
                    // A permanently unavailable slot must not prevent restoring the others.
                }
            }
            if (writing) written();
            return false;
        }
    }
}
