package com.android.systemui.k4;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.io.File;
import java.util.ArrayDeque;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/** The opt-in flag, the lab radio baseline and the filtered timeline (K4Persist) survive process death.
 * Only lines that passed the allowlist below are written. Never persist raw callback payloads. */
final class K4Events implements K4Network.Sink, Runnable {
    private static Context context;
    private static SharedPreferences consent;
    private static volatile boolean interactive;
    private static volatile K4Events current;
    // Belongs to this session. A late open from a stopped session cannot publish
    // old files while a new session is still waiting for its own rotation.
    private volatile boolean historyReady; // this session's first open has run
    // Disk thread only: the timeline that still lacks this boot's earlier lines, and when it began.
    private static Lines unrestored;
    private static long resumedAt;
    private static final Object RECORDS = new Object();
    private static Lines events, findings;
    private static K4Persist persist;
    private static volatile ScheduledExecutorService io;
    private static boolean flushQueued; // guarded by RECORDS
    /** Told when recording starts and ends (K4Freeze's notification). */
    static java.util.function.Consumer<Boolean> indicator;

    private final Handler main = new Handler(Looper.getMainLooper());
    private final K4Rules rules = K4Catalog.LAB ? new K4Rules() : null;
    private K4Network network;
    private K4Watch watch;
    private K4Steps steps;
    private K4Baseline baseline;
    private boolean attempted;
    private String lastScreen;
    private String lastIcons; // guarded by RECORDS: the last status_icons value in the timeline
    private long scheduled = Long.MAX_VALUE;

    // Commands are serialized on the class monitor. Main callbacks never wait for
    // consent writes and no framework calls or trace locks run under RECORDS except local asynchronous preference edits.
    static synchronized void init(Context source) {
        if (android.os.Process.myUid()/100000 != 0 || context != null) return;
        try {
            context = source.createDeviceProtectedStorageContext();
            consent = context.getSharedPreferences("k4_diagnostics",Context.MODE_PRIVATE);
            try {
                // Created here, under the class monitor and outside RECORDS: code under RECORDS
                // must never take the class monitor (command() takes them in the other order).
                io = Executors.newSingleThreadScheduledExecutor(r -> {
                    Thread t = new Thread(r,"k4events-io");
                    t.setDaemon(true);
                    return t;
                });
                persist = new K4Persist(new File(context.getFilesDir(),"k4events"));
            } catch (RuntimeException | LinkageError unavailable) { persist = null; }
            if (consent.getBoolean("enabled",K4Catalog.LAB || K4Catalog.OWNER)) begin(true);
        } catch (RuntimeException | LinkageError unavailable) {
            consent = null; // A diagnostic failure must not take down SystemUI.
        }
    }

    // Only a process start resumes this boot's persisted timeline. An explicit start is a new session.
    private static Bundle begin(boolean resume) {
        Bundle result = K4Trace.command("start");
        if (current == null) {
            K4Events next = new K4Events();
            Lines fresh = new Lines();
            synchronized (RECORDS) {
                events = fresh;
                findings = next.rules == null ? null : new Lines();
                current = next;
            }
            next.restore(resume ? fresh : null, SystemClock.elapsedRealtime());
            next.main.post(next::open);
        }
        indicate(true);
        return result;
    }

    private static void indicate(boolean on) {
        if (indicator != null) indicator.accept(on);
    }

    static boolean recording() { return current != null; }

    /** The freeze snapshot's lines, listed words only, on disk before {@code stored} hears of it. */
    static void freeze(String lines, java.util.function.Consumer<Boolean> stored) {
        synchronized (RECORDS) {
            if (current != null) for (String line : lines.split("\n")) {
                int equals = line.indexOf('=');
                if (equals < 0 || !line.substring(0,equals).matches(K4Words.FREEZE_KEYS)
                        || !line.substring(equals+1).matches(K4Words.FREEZE_VALUE)) continue;
                keep(SystemClock.elapsedRealtime()+"\t"+line.substring(0,equals)+"\t"
                        +line.substring(equals+1)+"\tunknown\n");
            }
        }
        flushNow();
        if (stored == null) return;
        // Behind the flush on the disk thread; without a disk nothing was kept.
        if (persist == null || io == null) stored.accept(false);
        else background(() -> stored.accept(current != null && persist.ready() && !persist.dirty()));
    }

    static synchronized Bundle command(String method) {
        if ("start".equals(method)) {
            if (consent == null || !consent.edit().putBoolean("enabled",true).commit())
                throw new IllegalStateException("Recorder preference unavailable");
            return begin(false);
        }
        if ("stop".equals(method) || "clear".equals(method)) {
            K4Events previous = current;
            synchronized (RECORDS) {
                current = null;
                interactive = false;
                if ("clear".equals(method)) events = findings = null;
            }
            if (previous != null) previous.main.post(previous::close);
            if ("clear".equals(method)) { background(() -> persist.clear()); if (context != null) K4Steps.clear(context); }
            else flushNow();
            indicate(false);
            Bundle result = K4Trace.command(method);
            if (consent == null || !K4Baseline.erase(consent.edit()).putBoolean("enabled",false).commit())
                throw new IllegalStateException("Recorder preference unavailable");
            return result;
        }
        if ("paths".equals(method)) return context == null ? new Bundle() : K4Steps.journal(context).get();
        if ("previous".equals(method)) {
            // Its own Binder call, so the previous boot (up to K4Persist.EXPORT characters) can
            // never push the main snapshot over the transaction limit. Disk read outside RECORDS.
            Bundle result = new Bundle();
            if (current == null || !current.historyReady || !persist.ready()) return result;
            String previous = persist.previous();
            if (!previous.isEmpty()) {
                result.putString("events_previous",previous);
                result.putString("events_previous_start",Long.toString(persist.previousStart()));
            }
            return result;
        }
        Bundle result = K4Trace.command(method);
        if ("snapshot".equals(method)) K4Network.atExport(result);
        // The timeline in memory is whole; after a restart only what reached the disk is left.
        if ("snapshot".equals(method) && current != null) result.putInt("events_unsaved",persist == null ? -1 : persist.lost());
        if ("snapshot".equals(method)) synchronized (RECORDS) {
            if (events != null) {
                result.putString("events",events.text());
                result.putInt("events_lost",events.lost);
            }
            if (findings != null) {
                result.putString("rules",findings.text());
                result.putInt("rules_lost",findings.lost);
            }
        }
        return result;
    }

    private void open() {
        if (current != this) return;
        try {
            network = new K4Network(context,this);
            network.start();
        } catch (RuntimeException | LinkageError failure) { event("screen","unknown"); }
        if (current != this) return;
        try {
            watch = new K4Watch(context,this);
            watch.start();
        } catch (RuntimeException | LinkageError failure) { event("watch","unknown"); }
        if (current != this) return;
        try {
            steps = new K4Steps(context);
            steps.start();
        } catch (RuntimeException | LinkageError failure) { steps = null; /* the timeline does not need the paths */ }
    }

    private void close() {
        if (moments != null) moments.close();
        main.removeCallbacks(this);
        try { if (network != null) network.stop(); }
        catch (RuntimeException | LinkageError ignored) { /* detached sink */ }
        try { if (watch != null) watch.stop(); }
        catch (RuntimeException | LinkageError ignored) { /* detached sink */ }
        try { if (steps != null) steps.stop(); }
        catch (RuntimeException | LinkageError ignored) { /* detached source */ }
    }

    static boolean awake() { return interactive; }
    static void geometry(boolean suspicious) {
        K4Events session = current;
        if (session != null) session.event("status_icons",suspicious ? "bad" : "ok");
    }

    private static final class Allowed {
        static final Pattern KEY = Pattern.compile(K4Words.KEY);
        static final Pattern VALUE = Pattern.compile(K4Words.VALUE);
        static final Pattern COUNT = Pattern.compile("[0-9]{1,10}");
    }

    // Radio moments are recorded also while the screen is off: a SIM can be lost then.
    private K4Moments moments;

    @Override public void moment(String key, String value) {
        if (current != this) return;
        if (moments == null) moments = K4RadioCall.create(context,this::record);
        moments.change(key,value);
    }

    private void record(String key, String value) {
        synchronized (RECORDS) {
            if (current == this) keep(SystemClock.elapsedRealtime()+"\t"+key+"\t"+value+"\tunknown\n");
        }
    }

    @Override public void event(String key, String value) {
        if (current != this || key == null || value == null) return;
        // Preserve callback order during proximity blanking. These observations
        // never wake the rules engine or touch the persistent restoration baseline.
        boolean audio = true;
        switch (key) {
            case "call_phase": if (!value.matches(K4Words.CALL_PHASE)) return; break;
            case "audio_mode": if (!value.matches(K4Words.AUDIO_MODE)) return; break;
            case "mic_mute": if (!value.matches(K4Words.MIC_MUTE)) return; break;
            case "comm_route": if (!value.matches(K4Words.COMM_ROUTE)) return; break;
            case "audio_gap": if (!value.matches(K4Words.AUDIO_GAP)) return; break;
            default: audio = false;
        }
        if (audio) {
            synchronized (RECORDS) {
                if (current == this)
                    keep(SystemClock.elapsedRealtime()+"\t"+key+"\t"+value+"\tunknown\n");
            }
            return;
        }
        boolean offCount = key.startsWith("off_");
        if ("owner_foreground".equals(key) || "call_window".equals(key)) {
            if (!value.matches(K4Words.FLAG)) return;
        } else if ("camera_other".equals(key) || "camera".equals(key)) {
            if (!value.matches(K4Words.CAMERA)) return;
        } else if ("user_switch".equals(key)) {
            if (!value.matches(K4Words.USER_SWITCH)) return;
        } else if (key.matches(K4Words.COUNT_KEYS)) {
            if (!Allowed.COUNT.matcher(value).matches()) return;
        } else if (!Allowed.KEY.matcher(offCount ? key.substring(4) : key).matches()
                || !(offCount ? Allowed.COUNT : Allowed.VALUE).matcher(value).matches()) return;
        // This may synchronously deliver events. Stay outside RECORDS, and
        // report a gap instead of attributing standby without a receiver.
        if ("standby".equals(key) && (network == null || !network.drainWake())) value = "unknown";
        boolean screen = "screen".equals(key);
        if (screen && moments != null) {
            if ("on".equals(value)) moments.woke(); else moments.dark();
        }
        K4Baseline first = null;
        if (rules != null && screen && "on".equals(value) && !attempted) {
            attempted = true;
            first = new K4Baseline(context,consent);
        }
        synchronized (RECORDS) {
            if (current != this) return;
            if (screen) {
                if (value.equals(lastScreen)) return;
                lastScreen = value;
                interactive = "on".equals(value);
            }
            else if (!interactive) return;
            long now = SystemClock.elapsedRealtime();
            // Sent on every measure: unchanged, it says nothing and pushes real history out.
            // The rules below still get every observation.
            boolean repeat = "status_icons".equals(key);
            if (repeat) { repeat = value.equals(lastIcons); lastIcons = value; }
            if (!repeat) keep(now+"\t"+key+"\t"+value+"\tunknown\n");
            if (rules != null) {
                evaluate(now,key,value);
                if (first != null) {
                    first.restore((k,v) -> {
                        keep(now+"\t"+k+"\t"+v+"\tunknown\n");
                        evaluate(now,k,v);
                    });
                    baseline = first;
                } else if (baseline != null && interactive) baseline.observe(key,value);
            }
        }
        if (screen) K4Trace.screen(interactive);
        if (screen) K4RadioCall.wake(context,"on".equals(value),SystemClock.elapsedRealtime());
        if (screen && !interactive) flushNow();
    }

    // Persistence. All disk work runs on one background thread, never on main or under RECORDS.
    // A flush is a one-shot task queued only when lines are pending: no recurring timer, and the
    // executor's monotonic delay does not advance or wake the phone while it sleeps.
    private static void keep(String line) {
        events.add(line);
        K4Persist disk = persist;
        if (disk == null) return;
        disk.append(line);
        if (!flushQueued) {
            flushQueued = true;
            schedule(K4Events::flushLater, K4Persist.SYNC_MS);
        }
    }

    private static void flushLater() {
        synchronized (RECORDS) { flushQueued = false; }
        K4Persist disk = persist;
        if (disk == null) return;
        flush(false);
        if (disk.dirty()) synchronized (RECORDS) {
            if (!flushQueued) {
                flushQueued = true;
                schedule(K4Events::flushLater, K4Persist.SYNC_MS);
            }
        }
    }

    private static void flushNow() {
        background(() -> flush(true));
    }

    // Storage that failed at the start of the session is opened again before the next write.
    private static void flush(boolean force) {
        if (!persist.ready() && persist.dirty()) openDisk();
        persist.flush(SystemClock.elapsedRealtime(),force);
    }

    // A SystemUI restart within the same boot keeps the earlier timeline. The marker shows where it resumed.
    private void restore(Lines target, long resumed) {
        background(() -> {
            unrestored = target;
            resumedAt = resumed;
            openDisk();
            historyReady = true;
        });
    }

    private static void openDisk() {
        String earlier = persist.open(K4Persist.bootId(),
                (System.currentTimeMillis()-SystemClock.elapsedRealtime())/1000);
        if (!persist.ready()) return;
        Lines target = unrestored;
        unrestored = null;
        if (target == null || earlier.isEmpty()) return;
        synchronized (RECORDS) {
            if (events == target)
                target.prepend(earlier+resumedAt+"\trecorder\tbegin\tunknown\n");
        }
    }

    private static void background(Runnable task) {
        if (persist == null || io == null) return;
        try { io.execute(task); }
        catch (RuntimeException | LinkageError unavailable) { /* timeline stays in memory */ }
    }

    private static void schedule(Runnable task, long delay) {
        if (io == null) return;
        try { io.schedule(task,delay,TimeUnit.MILLISECONDS); }
        catch (RuntimeException | LinkageError unavailable) { /* timeline stays in memory */ }
    }

    /** Host tests only: wait until queued disk work has run. */
    static void drainIo() throws Exception {
        if (persist != null && io != null) io.submit(() -> {}).get();
    }

    // One deadline for all active grace windows. Handler time does not wake a sleeping phone.
    private void evaluate(long now, String key, String value) {
        String lines = rules.accept(now,key,value,"unknown");
        if (!lines.isEmpty()) findings.add(lines);
        long deadline = interactive ? rules.deadline() : Long.MAX_VALUE;
        if (scheduled == deadline) return;
        main.removeCallbacks(this);
        scheduled = deadline;
        if (deadline != Long.MAX_VALUE) main.postDelayed(this,Math.max(1,deadline-now));
    }

    @Override public void run() {
        synchronized (RECORDS) {
            if (current != this || !interactive || rules == null) return;
            scheduled = Long.MAX_VALUE;
            evaluate(SystemClock.elapsedRealtime(),"tick","ok");
        }
    }

    private static final class Lines {
        final ArrayDeque<String> queue = new ArrayDeque<>();
        int length, lost;
        void add(String line) {
            queue.addLast(line);
            length += line.length();
            while (length > 32768) {
                String removed = queue.removeFirst();
                length -= removed.length();
                for (int i=0; i<removed.length(); i++)
                    if (removed.charAt(i)=='\n' && lost<Integer.MAX_VALUE) lost++;
            }
        }
        // Older lines restored from disk. Newer lines win when the bound is reached.
        void prepend(String text) {
            String[] lines = text.split("(?<=\n)");
            int room = 32768 - length;
            int first = lines.length;
            while (first > 0 && lines[first-1].length() <= room) room -= lines[--first].length();
            for (int i = lines.length-1; i >= first; i--) {
                queue.addFirst(lines[i]);
                length += lines[i].length();
            }
            if (first > 0 && lost < Integer.MAX_VALUE) lost += first;
        }
        String text() { return String.join("",queue); }
    }
}
