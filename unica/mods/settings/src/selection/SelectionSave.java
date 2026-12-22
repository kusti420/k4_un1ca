package com.samsung.android.settings.extended;

import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.UserInfo;
import android.os.Bundle;
import android.os.UserManager;
import android.provider.Settings;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/** Synchronous, checked update of a mirrored comma-separated Secure selection. */
public final class SelectionSave {
    private SelectionSave() {}

    // SettingsProvider's untracked GET_secure supplies a value entry even for
    // missing settings. A transport failure or malformed reply is not absence.
    private static String read(ContentResolver r, String key, int user) {
        Bundle args = new Bundle();
        args.putInt("_user", user);
        Bundle reply = r.call(Settings.Secure.CONTENT_URI, "GET_secure", key, args);
        if (reply == null || !reply.containsKey("value")) throw new IllegalStateException();
        return (String) reply.get("value");
    }

    private static Set<String> parse(String raw) {
        Set<String> selected = new LinkedHashSet<>();
        if (raw != null) {
            for (String part : raw.split(",")) if (!part.isEmpty()) selected.add(part);
        }
        return selected;
    }

    /** Return the current user's selection. An unavailable or malformed reply throws. */
    public static synchronized Set<String> load(Context c, String key) {
        if (key == null || key.isEmpty()) throw new IllegalArgumentException();
        ContentResolver r = c.getContentResolver();
        int user = r.getUserId();
        if (user < 0) throw new IllegalStateException();
        return parse(read(r, key, user));
    }

    private static boolean write(ContentResolver r, String key, String value, int user) {
        return Settings.Secure.putStringForUser(r, key, value, user)
                && Objects.equals(value, read(r, key, user));
    }

    /** Null item requests attach-time sync. A missing source has nothing to sync. */
    public static synchronized boolean update(Context c, String key, String item, boolean enabled) {
        if (c == null || key == null || key.isEmpty()
                || (item != null && (item.isEmpty() || item.indexOf(',') >= 0))) return false;
        if (!OwnerOnly.isOwner(c)) return false;
        Map<Integer, String> before = new LinkedHashMap<>();
        ArrayList<Integer> attempted = new ArrayList<>();
        ContentResolver r;
        String next;
        try {
            r = c.getContentResolver();
            int source = r.getUserId();
            // Commit the source last so failed mirrors don't change the UI's authority.
            boolean found = false;
            for (UserInfo user : UserManager.get(c).getUsers()) {
                int id = user.id;
                if (id < 0 || before.containsKey(id)) return false;
                if (id == source) {
                    if (found) return false;
                    found = true;
                } else {
                    before.put(id, read(r, key, id));
                }
            }
            if (!found) return false;
            String raw = read(r, key, source);
            before.put(source, raw);
            if (raw == null && (item == null || !enabled)) return true;

            Set<String> selected = parse(raw);
            if (item != null) {
                if (enabled) selected.add(item);
                else selected.remove(item);
            }
            next = String.join(",", selected);
        } catch (RuntimeException unavailable) {
            return false;
        }

        try {
            if (commit(r, key, next, before, attempted)) return true;
        } catch (RuntimeException unavailable) {
            // Recover only our own values, below.
        }
        // Best effort: Secure has no multi-user transaction or compare-and-set.
        for (int i = attempted.size() - 1; i >= 0; --i) {
            int id = attempted.get(i);
            try {
                if (next.equals(read(r, key, id)) && !write(r, key, before.get(id), id)) {
                    continue;
                }
            } catch (RuntimeException unavailable) {
                // A failed rollback must not prevent recovery of other users.
            }
        }
        return false;
    }

    private static boolean commit(ContentResolver r, String key, String next,
            Map<Integer, String> before, ArrayList<Integer> attempted) {
        for (Map.Entry<Integer, String> e : before.entrySet()) {
            int id = e.getKey();
            if (Objects.equals(e.getValue(), next)) continue;
            if (!Objects.equals(e.getValue(), read(r, key, id))) return false;
            // Even a throwing or false-returning call may have reached disk.
            attempted.add(id);
            if (!write(r, key, next, id)) return false;
        }
        // Detect changed peers, including ones whose values needed no write.
        for (int id : before.keySet()) {
            if (!next.equals(read(r, key, id))) return false;
        }
        return true;
    }
}
