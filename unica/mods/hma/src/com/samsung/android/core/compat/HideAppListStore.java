package com.samsung.android.core.compat;

import android.os.SystemProperties;

import java.util.AbstractMap;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Map;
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

    /** Last parsed text and its set, replaced as one reference; no lock of its own. */
    private static volatile Map.Entry<String, Set<String>> parsed;

    private HideAppListStore() {}

    /**
     * The list in force (defaults when nothing is stored or the import is pending) as an immutable set.
     * This runs on every package visibility check: the text is read each time, so a change is seen on the
     * next call, but it is parsed only when it differs from the last one.
     */
    public static Set<String> apps(String defaults) {
        String raw = read();
        if (raw == null || raw.isEmpty()) raw = defaults;
        Map.Entry<String, Set<String>> last = parsed;
        if (last == null || !last.getKey().equals(raw)) {
            Set<String> apps = new HashSet<>();
            if (!raw.equals(",")) apps.addAll(Arrays.asList(raw.split(",")));
            last = new AbstractMap.SimpleImmutableEntry<>(raw, Collections.unmodifiableSet(apps));
            parsed = last;
        }
        return last.getValue();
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
            for (int i = 0; i < count; i++) {
                if (next[i].equals(old[i])) continue;
                attempted = i;
                SystemProperties.set(keys[i], next[i]);
                if (!next[i].equals(SystemProperties.get(keys[i], ""))) {
                    throw new IllegalStateException("Property write did not persist");
                }
            }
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
            return false;
        }
    }
}
