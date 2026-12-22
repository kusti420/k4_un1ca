package com.samsung.android.lock.snapshot;

import android.app.ActivityThread;
import android.app.Application;
import android.content.ContentResolver;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Process;
import android.os.SystemProperties;
import android.os.UserManager;
import android.util.AtomicFile;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * patches/lockstar_bfu_clock (see module.prop): lock screen / AOD clock before the first unlock.
 *
 * AODService's lock screen code runs inside SystemUI. With Good Lock LockStar installed (>= 9.0), every item it loads
 * (clock style, font, colour, stretch heights, position, wallpaper bundle ...) goes through
 * ContentResolver.call(content://com.samsung.systemui.lockstar.provider.LockScreenDataContent, "get", ...), and
 * LockStar answers with the final, merged data. LockStar is not direct-boot aware and its data is CE, so before the
 * first unlock that call throws "Unknown authority" and AODService falls back to its own CE database, which is not
 * readable either: the default bold clock is shown until the user unlocks.
 *
 * framework.jar ContentResolver.call(String, String, String, Bundle) asks {@link #handles} first. Only in the
 * com.android.systemui process and only for LockStar's authority (one String.equals for everyone else):
 *  - user unlocked: the real call runs; the answers to the read-only "get" requests are kept in a JSON file in
 *    SystemUI's device-protected storage (/data/user_de/0/com.android.systemui/files/lockstar_snapshot.json);
 *  - user locked: a stored answer for the identical request is returned instead of the failing call; anything
 *    never stored (or any other method, e.g. "post") takes the stock path.
 * persist.sys.lock_bfu_snapshot: 0 = off (stock), 1 = default, 2 = also replay lock-star-get/lock_star_enabled.
 */
public final class LockSnapshot {
    static final String TAG = "LockSnapshot";
    private static final String AUTHORITY = "com.samsung.systemui.lockstar.provider.LockScreenDataContent";
    private static final String PROP = "persist.sys.lock_bfu_snapshot";
    private static final String FILE_NAME = "lockstar_snapshot.json";
    private static final int FORMAT = 1;
    private static final int MAX_ENTRIES = 256;
    private static final long WRITE_DELAY_MS = 1000;

    private static final ThreadLocal<Boolean> sInCall = new ThreadLocal<>();
    /** 0 = not known yet, 1 = SystemUI, -1 = any other process. */
    private static volatile int sProcess;

    private static final Object sLock = new Object();
    /** request key -> serialized answer bundle; null until loaded. Guarded by sLock. */
    private static LinkedHashMap<String, String> sEntries;
    /** Live answers awaiting a readable base, including null for deletions. Guarded by sLock. */
    private static LinkedHashMap<String, String> sDeferred;
    /** Only overlapping reads of the same key share this state. Guarded by sLock. */
    static final class Reads {
        // Initialized only for SystemUI's live LockStar reads.
        static final Map<String, Reads> BY_KEY = new LinkedHashMap<>();
        int active;
        long issued;
        long accepted;
    }

    private static long sGeneration;
    private static long sSaved;
    private static boolean sRetried;
    private static boolean sWritePending;
    private static Handler sHandler;

    private LockSnapshot() {
    }

    /** Hook entry, called for every ContentResolver.call(String, ...) in every process. */
    public static boolean handles(String authority) {
        if (!AUTHORITY.equals(authority)) {
            return false;
        }
        if (sInCall.get() != null) {
            return false;
        }
        int p = sProcess;
        if (p == 0) {
            Application app = ActivityThread.currentApplication();
            if (app == null) {
                return false;
            }
            p = "com.android.systemui".equals(app.getPackageName()) ? 1 : -1;
            sProcess = p;
        }
        return p == 1 && mode() != 0;
    }

    /** Hook body, only reached when {@link #handles} returned true. Throws exactly what the stock call throws. */
    public static Bundle call(ContentResolver cr, String authority, String method, String arg, Bundle extras) {
        String key = key(mode(), method, arg, extras);
        if (key == null) {
            return real(cr, authority, method, arg, extras);
        }
        Application app = ActivityThread.currentApplication();
        if (app == null) {
            return real(cr, authority, method, arg, extras);
        }
        if (!unlocked(app)) {
            Bundle stored = lookup(app, key);
            if (stored != null) {
                Log.i(TAG, "locked: stored answer for " + key.replace('\n', ' '));
                return stored;
            }
            Log.i(TAG, "locked: nothing stored for " + key.replace('\n', ' '));
            return real(cr, authority, method, arg, extras);
        }
        Reads reads;
        long order;
        synchronized (sLock) {
            reads = Reads.BY_KEY.get(key);
            if (reads == null) {
                reads = new Reads();
                Reads.BY_KEY.put(key, reads);
            }
            reads.active++;
            order = ++reads.issued;
        }
        try {
            // Never hold the cache lock across a provider call. A failed call does
            // not invalidate an older answer that is still in flight.
            Bundle result = real(cr, authority, method, arg, extras);
            try {
                record(app, key, result, reads, order);
            } catch (Throwable t) {
                Log.w(TAG, "record failed", t);
            }
            return result;
        } finally {
            synchronized (sLock) {
                if (--reads.active == 0) Reads.BY_KEY.remove(key);
            }
        }
    }

    private static int mode() {
        try {
            return SystemProperties.getInt(PROP, 1);
        } catch (Throwable t) {
            return 1;
        }
    }

    private static Bundle real(ContentResolver cr, String authority, String method, String arg, Bundle extras) {
        sInCall.set(Boolean.TRUE);
        try {
            return cr.call(authority, method, arg, extras);
        } finally {
            sInCall.remove();
        }
    }

    private static boolean unlocked(Context ctx) {
        try {
            UserManager um = ctx.getSystemService(UserManager.class);
            return um == null || um.isUserUnlocked();
        } catch (Throwable t) {
            return true;
        }
    }

    /** Request key, or null when this request must never be answered from storage. */
    static String key(int mode, String method, String arg, Bundle extras) {
        if (arg == null) {
            return null;
        }
        if ("get".equals(method)) {
            if (!"item".equals(arg) && !"items".equals(arg) && !"lock_data_bundle".equals(arg)
                    && !"all_item_keys".equals(arg)) {
                return null;
            }
        } else if ("lock-star-get".equals(method)) {
            if (mode < 2 || !"lock_star_enabled".equals(arg)) {
                return null;
            }
        } else {
            return null;
        }
        StringBuilder sb = new StringBuilder(method).append('\n').append(arg);
        if (extras != null) {
            ArrayList<String> names = new ArrayList<>(extras.keySet());
            Collections.sort(names);
            for (String name : names) {
                // added by AODService's AodDataProvider to every request: its own (here: default) answer and the
                // caller's package. Neither selects what LockStar returns.
                if ("primary_result".equals(name) || "request_from".equals(name)) {
                    continue;
                }
                Object v = extras.get(name);
                String s;
                if (v == null || v instanceof String || v instanceof Boolean || v instanceof Integer
                        || v instanceof Long) {
                    s = String.valueOf(v);
                } else if (v instanceof String[]) {
                    s = Arrays.toString((String[]) v);
                } else {
                    return null;
                }
                sb.append('\n').append(name).append('=').append(s);
            }
        }
        return sb.toString();
    }

    private static Bundle lookup(Context app, String key) {
        String json;
        synchronized (sLock) {
            if (!load(app)) return null;
            json = sEntries.get(key);
        }
        if (json == null) {
            return null;
        }
        try {
            return toBundle(new JSONObject(json));
        } catch (Throwable t) {
            Log.w(TAG, "stored answer unreadable: " + t);
            return null;
        }
    }

    private static void record(Context app, String key, Bundle result, Reads reads, long order) {
        String json = null;
        if (result != null) {
            JSONObject o = toJson(result);
            json = o == null ? null : o.toString();
        }
        synchronized (sLock) {
            if (order < reads.accepted) return;
            // Even an unchanged answer or a deletion supersedes an older read.
            reads.accepted = order;
            if (sDeferred != null || !load(app)) {
                // Retry the read on the writer thread. Never publish a partial snapshot.
                if (sDeferred == null) sDeferred = new LinkedHashMap<>();
                update(sDeferred, key, json, true);
            } else {
                String old = sEntries.get(key);
                if (json == null ? old == null : json.equals(old)) {
                    if (sSaved != sGeneration) scheduleWrite(app);
                    return;
                }
                update(sEntries, key, json, false);
            }
            Log.i(TAG, (json == null ? "dropped " : "stored ") + key.replace('\n', ' '));
            sGeneration++;
            sRetried = false;
            scheduleWrite(app);
        }
    }

    // ---- storage -------------------------------------------------------------------------------------------------

    private static File file(Context app) {
        return new File(app.createDeviceProtectedStorageContext().getFilesDir(), FILE_NAME);
    }

    /**
     * Until 9.3.119 the snapshot was stored under an earlier file name (assembled here, so no image file carries it):
     * take it over once when there is no snapshot under the current name, then drop the old file.
     */
    private static void migrateLegacy(File f) throws java.io.IOException {
        String legacy = new String(new char[] {'k', '4', '_'}) + FILE_NAME;
        // AtomicFile restores .bak over its base. Never mix a legacy backup with
        // a current generation. Prefer the authoritative backup, then the base.
        // Uncommitted staging must never block either committed file.
        boolean current = present(f) || present(new File(f + ".bak"));
        for (String suffix : new String[] {".bak", "", ".new"}) {
            File old = new File(f.getParentFile(), legacy + suffix);
            if (current) {
                if (old.isFile() && !old.delete()) Log.w(TAG, "obsolete snapshot not removed: " + suffix);
                continue;
            }
            if (!present(old)) continue;
            File cur = new File(f.getPath() + suffix);
            if (present(cur)) {
                if (!old.delete()) Log.w(TAG, "obsolete snapshot not removed: " + suffix);
            } else if (!old.renameTo(cur)) {
                // load() must defer writes until it can merge with the existing snapshot.
                throw new java.io.IOException("earlier snapshot not moved: " + suffix);
            } else if (!suffix.equals(".new")) {
                current = true;
            }
        }
    }

    private static boolean present(File file) throws java.io.IOException {
        if (file.isFile()) return true;
        if (java.nio.file.Files.notExists(file.toPath())) return false;
        throw new java.io.IOException("snapshot path unavailable");
    }

    private static void update(LinkedHashMap<String, String> entries, String key, String json,
            boolean keepDeletion) {
        entries.remove(key);
        if (json != null || keepDeletion) entries.put(key, json);
        while (entries.size() > MAX_ENTRIES) {
            Iterator<String> it = entries.keySet().iterator();
            it.next();
            it.remove();
        }
    }

    /** Caller holds sLock. A failed read leaves the base unknown and must block replacement. */
    private static boolean load(Context app) {
        if (sEntries != null) return true;
        byte[] bytes = null;
        try {
            File f = file(app);
            migrateLegacy(f);
            // exists() also returns false on access errors. Allow AtomicFile to recover a backup.
            if (!java.nio.file.Files.notExists(f.toPath())
                    || !java.nio.file.Files.notExists(new File(f + ".bak").toPath())) {
                bytes = new AtomicFile(f).readFully();
            }
        } catch (Throwable t) {
            Log.w(TAG, "snapshot read failed, deferring updates", t);
            return false;
        }
        LinkedHashMap<String, String> loaded = new LinkedHashMap<>();
        if (bytes != null) {
            try {
                JSONObject root = new JSONObject(new String(bytes, StandardCharsets.UTF_8));
                if (root.optInt("format") != FORMAT) {
                    Log.w(TAG, "ignoring snapshot with format " + root.optInt("format"));
                } else {
                    JSONObject entries = root.getJSONObject("entries");
                    Iterator<String> it = entries.keys();
                    while (it.hasNext()) {
                        String k = it.next();
                        loaded.put(k, entries.getJSONObject(k).toString());
                    }
                    Log.i(TAG, "loaded " + loaded.size() + " stored answers");
                }
            } catch (Exception e) {
                Log.w(TAG, "invalid snapshot, starting empty", e);
                loaded.clear();
            }
        }
        if (sDeferred != null) {
            for (Map.Entry<String, String> e : sDeferred.entrySet()) {
                update(loaded, e.getKey(), e.getValue(), false);
            }
            sDeferred = null;
        }
        sEntries = loaded;
        return true;
    }

    /** Caller holds sLock. */
    private static void scheduleWrite(Context app) {
        if (sWritePending) {
            return;
        }
        try {
            if (sHandler == null) {
                HandlerThread t = new HandlerThread(TAG, Process.THREAD_PRIORITY_BACKGROUND);
                t.start();
                sHandler = new Handler(t.getLooper());
            }
            sWritePending = sHandler.postDelayed(new Writer(app), WRITE_DELAY_MS);
            if (!sWritePending) sHandler = null; // rejected by a quitting looper
        } catch (Throwable t) {
            Log.w(TAG, "snapshot scheduling failed", t);
        }
    }

    static void write(Context app) {
        long generation;
        String data;
        synchronized (sLock) {
            generation = sGeneration;
            try {
                if (!load(app)) {
                    complete(app, generation, false);
                    return;
                }
                JSONObject entries = new JSONObject();
                for (Map.Entry<String, String> e : sEntries.entrySet()) {
                    entries.put(e.getKey(), new JSONObject(e.getValue()));
                }
                JSONObject root = new JSONObject();
                root.put("format", FORMAT);
                root.put("entries", entries);
                data = root.toString();
            } catch (Throwable t) {
                Log.w(TAG, "snapshot serialize failed", t);
                complete(app, generation, false);
                return;
            }
        }
        boolean saved = false;
        try {
            AtomicFile af = new AtomicFile(file(app));
            byte[] bytes = data.getBytes(StandardCharsets.UTF_8);
            FileOutputStream out = af.startWrite();
            try {
                out.write(bytes);
                af.finishWrite(out);
            } catch (Throwable t) {
                af.failWrite(out);
                throw t;
            }
            // AtomicFile can log a failed rename and return normally. Check on
            // the writer thread before retiring a change, especially a deletion.
            saved = Arrays.equals(bytes, af.readFully());
            if (!saved) Log.w(TAG, "snapshot write did not replace previous data");
        } catch (Throwable t) {
            Log.w(TAG, "snapshot write failed", t);
        }
        synchronized (sLock) {
            complete(app, generation, saved);
        }
    }

    /** Caller holds sLock. One automatic retry, then wait for another live read. */
    private static void complete(Context app, long generation, boolean saved) {
        sWritePending = false;
        if (saved) sSaved = generation;
        if (sGeneration != generation) {
            scheduleWrite(app);
        } else if (!saved && !sRetried) {
            sRetried = true;
            scheduleWrite(app);
        }
    }

    static final class Writer implements Runnable {
        private final Context mApp;

        Writer(Context app) {
            mApp = app;
        }

        @Override
        public void run() {
            write(mApp);
        }
    }

    // ---- Bundle <-> JSON (only the plain types LockStar answers with) -------------------------------------------

    /** null when the bundle holds anything that cannot be stored faithfully. */
    static JSONObject toJson(Bundle b) {
        try {
            JSONObject o = new JSONObject();
            for (String k : b.keySet()) {
                Object v = b.get(k);
                JSONObject e = new JSONObject();
                if (v == null) {
                    e.put("t", "n");
                } else if (v instanceof String) {
                    e.put("t", "s").put("v", v);
                } else if (v instanceof Boolean) {
                    e.put("t", "z").put("v", v);
                } else if (v instanceof Integer) {
                    e.put("t", "i").put("v", v);
                } else if (v instanceof Long) {
                    e.put("t", "l").put("v", String.valueOf(v));
                } else if (v instanceof Float) {
                    e.put("t", "f").put("v", String.valueOf(v));
                } else if (v instanceof Double) {
                    e.put("t", "d").put("v", String.valueOf(v));
                } else if (v instanceof String[]) {
                    JSONArray a = new JSONArray();
                    for (String s : (String[]) v) {
                        a.put(s == null ? JSONObject.NULL : s);
                    }
                    e.put("t", "S").put("v", a);
                } else if (v instanceof Bundle) {
                    JSONObject inner = toJson((Bundle) v);
                    if (inner == null) {
                        return null;
                    }
                    e.put("t", "B").put("v", inner);
                } else {
                    Log.i(TAG, "not storable: " + k + " is " + v.getClass().getName());
                    return null;
                }
                o.put(k, e);
            }
            return o;
        } catch (Throwable t) {
            Log.w(TAG, "toJson failed: " + t);
            return null;
        }
    }

    static Bundle toBundle(JSONObject o) throws Exception {
        Bundle b = new Bundle();
        Iterator<String> it = o.keys();
        while (it.hasNext()) {
            String k = it.next();
            JSONObject e = o.getJSONObject(k);
            String t = e.getString("t");
            switch (t) {
                case "n":
                    b.putString(k, null);
                    break;
                case "s":
                    b.putString(k, e.getString("v"));
                    break;
                case "z":
                    b.putBoolean(k, e.getBoolean("v"));
                    break;
                case "i":
                    b.putInt(k, e.getInt("v"));
                    break;
                case "l":
                    b.putLong(k, Long.parseLong(e.getString("v")));
                    break;
                case "f":
                    b.putFloat(k, Float.parseFloat(e.getString("v")));
                    break;
                case "d":
                    b.putDouble(k, Double.parseDouble(e.getString("v")));
                    break;
                case "S": {
                    JSONArray a = e.getJSONArray("v");
                    String[] s = new String[a.length()];
                    for (int i = 0; i < s.length; i++) {
                        s[i] = a.isNull(i) ? null : a.getString(i);
                    }
                    b.putStringArray(k, s);
                    break;
                }
                case "B":
                    b.putBundle(k, toBundle(e.getJSONObject("v")));
                    break;
                default:
                    throw new IllegalArgumentException("type " + t);
            }
        }
        return b;
    }
}
