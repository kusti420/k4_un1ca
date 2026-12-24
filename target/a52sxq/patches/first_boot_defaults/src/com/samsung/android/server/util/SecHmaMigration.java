package com.samsung.android.server.util;

import android.content.ContentResolver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemProperties;
import android.provider.Settings;
import android.util.Slog;

import java.util.ArrayList;
import java.util.List;

/**
 * defaults v4 (SecFirstBootDefaults): two things that must not sit in the Settings provider, whose Secure / Global /
 * System tables any installed app can read and enumerate (SettingsProvider does not restrict undeclared OEM keys).
 *
 * 1. The Hide-my-applist list (Settings.Secure sec_ext_hma_list) moves to persistent system properties of the internal
 *    type hma_config_prop (persist.sys.hma_list.0, .1, ...; target/a52sxq/patches/hma_prop, read and written by
 *    unica/mods/hma HideAppListStore). The Settings value is deleted for every user and table once the properties
 *    read back equal; a failed store keeps the old value and the step is retried next boot.
 * 2. Every Settings key of the removed imported-keybox feature (it held the keybox XML, private key included) is
 *    deleted, found by name: any key containing "keybox" in any table of any user. Key material is never read here.
 *
 * Kept free of other ROM classes so test/run.sh can run it on the host against fake android classes.
 */
final class SecHmaMigration {
    private static final String TAG = "SecFirstBootDefaults";
    private static final String[] TABLES = {"system", "secure", "global"};
    static final String LIST_KEY = "sec_ext_hma_list";

    // same layout as HideAppListStore (unica/mods/hma), see there
    static final String PREFIX = "persist.sys.hma_list.";
    static final int CHUNK = 91;
    static final int MAX_CHUNKS = 64;

    private SecHmaMigration() {}

    /** The list with the manager added, unless there is nothing to add to (unset, empty = built-in default, "," = hide nothing). */
    static String withManager(String cur, String manager) {
        if (cur == null || cur.isEmpty() || cur.equals(",")) return cur;
        for (String p : cur.split(",")) {
            if (p.trim().equals(manager)) return cur;
        }
        return cur + "," + manager;
    }

    /** Writes the list into the property chunks and reads it back; false when it did not take. */
    static boolean store(String value) {
        int n = (value.length() + CHUNK - 1) / CHUNK;
        if (n > MAX_CHUNKS) return false;
        // A later restore may remove the provider row before the next retry.
        // Preserve the previous list in that case, including any shortened tail.
        String[] before = new String[MAX_CHUNKS];
        int attempted = -1;
        try {
            for (int i = 0; i < MAX_CHUNKS; i++) {
                String key = PREFIX + i;
                before[i] = SystemProperties.get(key, "");
                if (before[i] == null) throw new IllegalStateException();
                if (i >= n && before[i].isEmpty()) break;
                String next = i >= n ? "" : value.substring(i * CHUNK, Math.min(value.length(), (i + 1) * CHUNK));
                attempted = i;
                SystemProperties.set(key, next);
                if (!next.equals(SystemProperties.get(key, ""))) throw new IllegalStateException();
            }
            String actual = load();
            if (value.isEmpty() ? actual == null : value.equals(actual)) return true;
        } catch (RuntimeException e) {
            // A setter may throw after committing the change.
        }
        for (int i = attempted; i >= 0; i--) {
            try {
                SystemProperties.set(PREFIX + i, before[i]);
            } catch (RuntimeException ignored) {
                // A failed slot must not prevent restoring earlier chunks.
            }
        }
        return false;
    }

    static String load() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < MAX_CHUNKS; i++) {
            String piece = SystemProperties.get(PREFIX + i, "");
            if (piece == null || piece.isEmpty()) break;
            sb.append(piece);
        }
        return sb.length() == 0 ? null : sb.toString();
    }

    // While the import is pending the original provider row may disappear
    // during a restore. Publish the backup length last, before touching live
    // chunks. Zero explicitly records an originally unset selection.
    private static final String UNDO = PREFIX + "undo";

    private static void checkedSet(String key, String value) {
        SystemProperties.set(key, value);
        if (!value.equals(SystemProperties.get(key, ""))) throw new IllegalStateException();
    }

    private static final String STAMP = PREFIX + "stamp";

    /** Tells readers that remember the list (HideAppListStore.STAMP) to look again. */
    private static void newStamp() {
        checkedSet(STAMP, Long.toString(System.nanoTime() & ~1L));
    }

    /**
     * Every boot: without a stamp (updated from a build that had none) or with an odd one (a writer died half way)
     * readers read the whole list on every check. Nobody remembers anything from before the boot, so what is stored
     * now can be given a stamp. A failure only leaves the slow reads.
     */
    static void settleStamp() {
        try {
            String now = SystemProperties.get(STAMP, "");
            if (now.isEmpty() || (now.charAt(now.length() - 1) & 1) != 0) newStamp();
        } catch (RuntimeException e) {
            Slog.w(TAG, "hma_list stamp not set", e);
        }
    }

    private static void snapshot() {
        String old = load();
        int length = old == null ? 0 : old.length();
        for (int i = 0; i * CHUNK < length; i++) {
            checkedSet(UNDO + i, old.substring(i * CHUNK, Math.min(length, (i + 1) * CHUNK)));
        }
        checkedSet(UNDO, Integer.toString(length));
    }

    private static boolean recover(String marker) {
        int length = Integer.parseInt(marker);
        if (length < 0 || length > MAX_CHUNKS * CHUNK) return false;
        StringBuilder saved = new StringBuilder();
        for (int i = 0; i * CHUNK < length; i++) {
            String piece = SystemProperties.get(UNDO + i, "");
            if (piece.length() != Math.min(CHUNK, length - i * CHUNK)) return false;
            saved.append(piece);
        }
        return store(saved.toString());
    }

    private static void discardSnapshot() {
        if (!SystemProperties.get(UNDO, "").isEmpty()) checkedSet(UNDO, "");
        for (int i = 0; i < MAX_CHUNKS; i++) {
            if (!SystemProperties.get(UNDO + i, "").isEmpty()) checkedSet(UNDO + i, "");
        }
    }

    private static Bundle user(int userId) {
        Bundle b = new Bundle();
        b.putInt("_user", userId);
        return b;
    }

    private static String get(ContentResolver cr, String table, String name, int userId) {
        Bundle r = cr.call(Settings.AUTHORITY, "GET_" + table, name, user(userId));
        // SettingsProvider returns a "value" entry even for missing rows. A null
        // reply can mean RemoteException and must never authorize cleanup.
        if (r == null || !r.containsKey("value")) {
            throw new IllegalStateException("Selection read unavailable");
        }
        return (String) r.get("value");
    }

    private static void delete(ContentResolver cr, String table, String name, int userId) {
        cr.call(Settings.AUTHORITY, "DELETE_" + table, name, user(userId));
    }

    private static boolean deleteSelection(ContentResolver cr, String table, int userId) {
        Bundle reply = cr.call(Settings.AUTHORITY, "DELETE_" + table, LIST_KEY, user(userId));
        if (reply == null) return false;
        Object rows = reply.get("result_rows_deleted");
        if (Integer.valueOf(1).equals(rows)) return true;
        // Zero can mean absent or refused. Only a confirmed absence completes cleanup.
        return Integer.valueOf(0).equals(rows) && get(cr, table, LIST_KEY, userId) == null;
    }

    /** Hide-my-applist list: Settings.Secure (user 0, the only one the framework ever read) -> properties, then the key goes. */
    static boolean moveHmaList(ContentResolver cr, int[] users, String manager) {
        try {
            // A missing provider reply is as unsafe for incremental edits as a
            // truncated copy. Mark the import before either can become visible.
            String key = PREFIX + "edited";
            String state = SystemProperties.get(key, "");
            boolean edited = "1".equals(state);
            if ("".equals(state) || "ready".equals(state)) {
                discardSnapshot();
                SystemProperties.set(key, "pending");
                if (!"pending".equals(SystemProperties.get(key, ""))) return false;
                // Readers that remember the list (HideAppListStore) look again, and remember nothing while pending.
                newStamp();
            } else if (!edited && !"pending".equals(state)) {
                return false;
            }
            String value = get(cr, "secure", LIST_KEY, 0);
            if (!edited) {
                String undo = SystemProperties.get(UNDO, "");
                if (value != null && !value.isEmpty()) {
                    if (undo.isEmpty()) snapshot();
                    if (!store(withManager(value, manager))) {
                        Slog.w(TAG, "Selection copy incomplete, Settings value kept");
                        return false;
                    }
                } else if (!undo.isEmpty() && !recover(undo)) {
                    return false;
                }
                // A failed cleanup can now be retried independently of edits.
                SystemProperties.set(key, "ready");
                if (!"ready".equals(SystemProperties.get(key, ""))) return false;
                newStamp();
            }
            discardSnapshot();
        } catch (RuntimeException e) {
            Slog.w(TAG, "hma_list not moved", e);
            return false;
        }
        boolean ok = true;
        for (int userId : users) {
            for (String table : TABLES) {
                if (table.equals("global") && userId != 0) continue;
                try {
                    if (!deleteSelection(cr, table, userId)) {
                        ok = false;
                        Slog.w(TAG, "hma_list cleanup unconfirmed (user " + userId + ", " + table + ")");
                    }
                } catch (RuntimeException e) {
                    ok = false;
                    Slog.w(TAG, "hma_list (user " + userId + ", " + table + ") not deleted", e);
                }
            }
        }
        return ok;
    }

    /** Deletes every Settings key whose name contains "keybox", all tables, all users. Only names are read. */
    static boolean removeKeyboxKeys(ContentResolver cr, int[] users) {
        boolean ok = true;
        for (int userId : users) {
            for (String table : TABLES) {
                if (table.equals("global") && userId != 0) continue;
                List<String> names = new ArrayList<>();
                try {
                    Cursor c = cr.query(Uri.parse("content://" + userId + "@settings/" + table),
                            new String[] {"name"}, null, null, null);
                    if (c != null) {
                        try {
                            while (c.moveToNext()) {
                                String n = c.getString(0);
                                if (n != null && n.contains("keybox")) names.add(n);
                            }
                        } finally {
                            c.close();
                        }
                    }
                    for (String n : names) delete(cr, table, n, userId);
                } catch (RuntimeException e) {
                    ok = false;
                    Slog.w(TAG, "keybox keys (user " + userId + ", " + table + ") not cleared", e);
                }
            }
        }
        return ok;
    }
}
