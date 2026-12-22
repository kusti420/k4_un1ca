package com.android.systemui.samsung.quicksetting.shoal;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.AtomicFile;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * The notes store (IchthysNotesRepository.kt): one JSON file per user in SystemUI's CREDENTIAL-ENCRYPTED files
 * directory (readable by nobody else, unreadable until the user has unlocked once after boot), written atomically.
 * Never in Settings (any app can read those). Format as the reference: [{"id","t","p","c","l","ts","u"}].
 * Reads and writes run in order on one background thread; listeners hear back on the main thread. Process-wide (the
 * panel may be rebuilt; the notes stay loaded).
 */
final class ShoalNotesStore {
    interface Listener {
        void onNotes(Owner user, List<ShoalNotes.Note> notes, boolean ready);
    }

    private static ShoalNotesStore sInstance;

    static synchronized ShoalNotesStore get(Context c) {
        if (sInstance == null) sInstance = new ShoalNotesStore(c.getApplicationContext() != null ? c.getApplicationContext() : c);
        return sInstance;
    }

    /** The numeric Android user ID is reusable after deletion. The serial follows the account.
     * On this Samsung build FLAG_PROFILE users receive serial == id, so use creation time too
     * when those values coincide. An incomplete identity cannot select a draft or file.
     */
    static final class Owner {
        static final Owner NONE = new Owner(-1, -1, 0);
        final int id;
        final long serial, created;

        Owner(int id, long serial, long created) {
            this.id = id;
            this.serial = serial;
            this.created = created;
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Owner)) return false;
            Owner u = (Owner) other;
            return id == u.id && serial == u.serial && created == u.created;
        }

        @Override public int hashCode() {
            return java.util.Objects.hash(id, serial, created);
        }

        String fileName(boolean local) {
            if (id < 0) throw new IllegalStateException("unknown Notes user");
            // The local user's own CE directory is already removed with that account.
            return local || id == 0 ? "shoal_notes_" + id + ".json"
                    : "shoal_notes_" + id + "_s" + serial + "_" + created + ".json";
        }
    }

    private final Context context;
    private final Handler bg, main = new Handler(Looper.getMainLooper());
    private final CopyOnWriteArrayList<Listener> listeners = new CopyOnWriteArrayList<>();
    // The main-thread cache carries its owner and readiness as one snapshot.
    private List<ShoalNotes.Note> notes = Collections.emptyList();
    private Owner cachedUser = Owner.NONE;
    private boolean cachedReady;
    private boolean ready; // background thread only
    private boolean started;

    private ShoalNotesStore(Context c) {
        context = c;
        HandlerThread t = new HandlerThread("ShoalNotes");
        t.start();
        bg = new Handler(t.getLooper());
    }

    void addListener(Listener l) {
        listeners.addIfAbsent(l);
        Owner user = currentUser(context);
        boolean same = user.id >= 0 && user.equals(cachedUser);
        l.onNotes(user, same ? notes : Collections.emptyList(), same && cachedReady);
    }

    void removeListener(Listener l) {
        listeners.remove(l);
    }

    /** Idempotent: loads and follows the first unlock and user switches. Main thread. */
    void start() {
        if (started) {
            reload();
            return;
        }
        started = true;
        try {
            IntentFilter f = new IntentFilter(Intent.ACTION_USER_UNLOCKED);
            f.addAction("android.intent.action.USER_SWITCHED");     // Intent.ACTION_USER_SWITCHED (hidden)
            context.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context c, Intent i) {
                    reload();
                }
            }, f, null, bg, Context.RECEIVER_NOT_EXPORTED);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: user receiver", t);
        }
        reload();
    }

    void reload() {
        bg.post(() -> {
            Owner user = currentUser(context);
            publish(user, read(user));
        });
    }

    interface Done {
        void done(boolean ok);
    }

    interface Transform {
        /** Null = refused. */
        List<ShoalNotes.Note> apply(List<ShoalNotes.Note> current);
    }

    /** Reads, transforms and writes, in order with every other edit; {@code done} on the main thread. */
    void edit(Owner user, Transform t, Done done) {
        submit(user, t, done == null ? null : ok -> {
            if (user.equals(currentUser(context))) done.done(ok);
        });
    }

    /** Settle pending submissions even across user switches. Callers must guard UI work. */
    void submit(Owner user, Transform t, Done done) {
        submit(user, t, done, null);
    }

    // Advance the edit baseline before any queued transform, even if the UI is still busy.
    void submit(Owner user, Transform t, Done done, Runnable committed) {
        bg.post(() -> {
            boolean ok = false;
            try {
                if (user.id >= 0 && user.equals(currentUser(context))) {
                    List<ShoalNotes.Note> current = read(user);
                    List<ShoalNotes.Note> next = ready ? t.apply(current) : null;
                    if (next != null) {
                        next = ShoalNotes.sorted(next);
                        ok = write(user, next);
                        if (ok && committed != null) committed.run();
                        publish(user, ok ? next : current);
                    }
                }
            } catch (Throwable e) {
                Log.e(ShoalQs.TAG, "notes: edit", e);
            }
            final boolean r = ok;
            if (done != null) main.post(() -> ShoalMediaDock.guarded(() -> done.done(r)));
        });
    }

    void insert(Owner user, ShoalNotes.Note note, Done done) {
        edit(user, cur -> ShoalNotes.insert(cur, note), done);
    }

    void remove(Owner user, long id, Done done) {
        edit(user, cur -> ShoalNotes.remove(cur, id), done);
    }

    interface Update {
        ShoalNotes.Note apply(ShoalNotes.Note n);
    }

    void update(Owner user, long id, Update u) {
        edit(user, cur -> {
            ArrayList<ShoalNotes.Note> out = new ArrayList<>();
            for (ShoalNotes.Note n : cur) out.add(n.id == id ? u.apply(n) : n);
            return out;
        }, null);
    }

    private void publish(Owner user, List<ShoalNotes.Note> n) {
        final List<ShoalNotes.Note> snapshot = Collections.unmodifiableList(new ArrayList<>(n));
        final boolean r = ready;
        main.post(() -> {
            if (!user.equals(currentUser(context))) return;
            cachedUser = user;
            notes = snapshot;
            cachedReady = r;
            for (Listener l : listeners) ShoalMediaDock.guarded(() -> l.onNotes(user, snapshot, r));
        });
    }

    // --- the file (background thread) ---------------------------------------------------------------------------------

    private static UserHandle handle(int id) throws Exception {
        return (UserHandle) UserHandle.class.getMethod("of", int.class).invoke(null, id);
    }

    static Owner currentUser(Context c) {
        try {
            int id = (Integer) android.app.ActivityManager.class.getMethod("getCurrentUser").invoke(null);
            if (id < 0) return Owner.NONE;
            UserManager um = c.getSystemService(UserManager.class);
            long serial = um.getSerialNumberForUser(handle(id));
            if (serial < 0) return Owner.NONE;
            long created = 0;
            if (id != 0 && id == serial) {
                // getUserCreationTime is limited to the caller and its children. SystemUI has MANAGE_USERS.
                Object info = UserManager.class.getMethod("getUserInfo", int.class).invoke(um, id);
                if (info == null || info.getClass().getField("id").getInt(info) != id
                        || info.getClass().getField("serialNumber").getInt(info) != serial) return Owner.NONE;
                created = info.getClass().getField("creationTime").getLong(info);
                if (created <= 0) return Owner.NONE;
            }
            return new Owner(id, serial, created);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: user identity unavailable", t);
            return Owner.NONE;
        }
    }

    static boolean isCurrent(Owner owner) {
        return owner.id >= 0 && sInstance != null && owner.equals(currentUser(sInstance.context));
    }

    static boolean sharesStorage(Owner user) {
        try {
            return user.id > 0 && !handle(user.id).equals(android.os.Process.myUserHandle());
        } catch (Throwable ignored) {
            return false;
        }
    }

    static Context userContext(Context c, Owner user) {
        if (user.id < 0) return null;
        try {
            UserHandle target = handle(user.id);
            if (target.equals(android.os.Process.myUserHandle())) return c;
            return (Context) Context.class.getMethod("createContextAsUser", UserHandle.class, int.class)
                    .invoke(c, target, 0);
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * SystemUI's credential-encrypted files dir: it defaults to device-protected storage (it runs before the first
     * unlock), which would keep the notes readable before the user ever unlocked. Context
     * .createCredentialProtectedStorageContext is a system API (by reflection). When it cannot be reached nothing is
     * stored (never a fallback to device-protected storage).
     */
    private File file(Owner user) throws Exception {
        Context ce = (Context) Context.class.getMethod("createCredentialProtectedStorageContext").invoke(context);
        File dir = ce.getFilesDir();
        boolean local = handle(user.id).equals(android.os.Process.myUserHandle());
        File target = new File(dir, user.fileName(local));
        if (!local && user.id != 0 && !target.exists()) {
            // Previous builds used the numeric ID alone inside the process user's CE directory.
            // Neither file mtime nor note timestamps prove ownership. Preserve those bytes in place.
            File legacy = new File(dir, "shoal_notes_" + user.id + ".json");
            if (legacy.exists() || new File(legacy.getPath() + ".bak").exists())
                Log.w(ShoalQs.TAG, "notes: preserved unbound legacy file, cannot verify previous owner");
        }
        return target;
    }

    private List<ShoalNotes.Note> read(Owner user) {
        boolean unlocked;
        try {
            UserManager um = context.getSystemService(UserManager.class);
            unlocked = user.id >= 0 && um != null && um.isUserUnlocked(handle(user.id));
        } catch (Throwable t) {
            unlocked = false;
        }
        if (!unlocked) {
            ready = false;
            return Collections.emptyList();
        }
        ready = true;
        try {
            File f = file(user);
            if (!f.exists() && !new File(f.getPath() + ".bak").exists()) return Collections.emptyList();
            return decode(StandardCharsets.UTF_8.newDecoder().decode(
                    java.nio.ByteBuffer.wrap(new AtomicFile(f).readFully())).toString());
        } catch (Throwable t) {
            // edit() must never treat an unreadable file as a new, empty store.
            ready = false;
            Log.w(ShoalQs.TAG, "notes: unreadable store, showing none", t);
            return Collections.emptyList();
        }
    }

    private boolean write(Owner user, List<ShoalNotes.Note> list) {
        AtomicFile a;
        try {
            File target = file(user);
            File dir = target.getParentFile();
            if (dir != null) dir.mkdirs();
            a = new AtomicFile(target);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: no credential-encrypted storage", t);
            return false;
        }
        FileOutputStream out = null;
        try {
            byte[] expected = encode(list).getBytes(StandardCharsets.UTF_8);
            out = a.startWrite();
            out.write(expected);
            out.getFD().sync();
            a.finishWrite(out);
            out = null;
            // AtomicFile logs a failed rename without throwing. Never confirm or clear a draft on that path.
            if (!java.util.Arrays.equals(expected, a.readFully())) throw new java.io.IOException("notes readback");
            return true;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: could not write the store", t);
            if (out != null) a.failWrite(out);
            return false;
        }
    }

    static List<ShoalNotes.Note> decode(String raw) throws Exception {
        ArrayList<ShoalNotes.Note> out = new ArrayList<>();
        if (raw == null || raw.trim().isEmpty()) throw new IllegalArgumentException("empty file");
        java.util.HashSet<Long> ids = new java.util.HashSet<>();
        JSONArray array = new JSONArray(raw);
        for (int i = 0; i < array.length(); i++) {
            JSONObject o = array.optJSONObject(i);
            // A partial decode would silently discard the other rows on the very next edit.
            if (o == null || !(o.opt("t") instanceof String)) throw new IllegalArgumentException("invalid note " + i);
            String text = (String) o.opt("t");
            if (text.trim().isEmpty()) throw new IllegalArgumentException("empty note " + i);
            long created = o.optLong("ts", 0L);
            Object key = o.opt("id");
            if (key != null && !(key instanceof Long || key instanceof Integer))
                throw new IllegalArgumentException("invalid id " + i);
            long id = o.optLong("id", created != 0 ? created : i);
            if (id < 0 || !ids.add(id)) throw new IllegalArgumentException("invalid or duplicate id " + i);
            out.add(new ShoalNotes.Note(id, text, o.optBoolean("p", false),
                    o.optInt("c", 0), o.optBoolean("l", false), created, o.optLong("u", created)));
        }
        return ShoalNotes.sorted(out);
    }

    static String encode(List<ShoalNotes.Note> list) throws Exception {
        JSONArray array = new JSONArray();
        for (ShoalNotes.Note n : list) {
            array.put(new JSONObject().put("id", n.id).put("t", n.text).put("p", n.pinned).put("c", n.tint)
                    .put("l", n.onLock).put("ts", n.createdAt).put("u", n.updatedAt));
        }
        return array.toString();
    }
}
