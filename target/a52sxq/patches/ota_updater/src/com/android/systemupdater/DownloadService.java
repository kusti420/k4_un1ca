package com.android.systemupdater;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;

import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Downloads the build in the bucket to /data/ota_package/update.zip.part (resumable with HTTP Range), verifies its
 * SHA-256 against ota.json and renames it to update.zip. One download at a time; state for the UI in {@link #state}.
 */
public class DownloadService extends Service {
    static final String CHANNEL = "updates";
    static final int NOTIF = 1;

    /** Live state for the activity (same process). */
    static final class State {
        Ota.Meta offer; // main thread only, replaced on a new offer or verified completion
        volatile boolean running;
        volatile String phase = "";   // "download" | "verify"
        volatile long done, total;
        volatile Ota.Reason error; // null while idle, after a plain pause and after success
    }
    static final State state = new State();
    static Runnable listener;
    private static final Handler main = new Handler(Looper.getMainLooper());

    // A resumed service may be created while its canceled predecessor is unwinding.
    // Serialize all access to the partial file across those service instances.
    private static final ExecutorService downloads = Executors.newSingleThreadExecutor(
            r -> new Thread(r, "ota-download"));
    private Ota.Transfer active; // main thread only
    private int latestStartId;
    private static final int FAILURE = 4;
    private static final int RESULT = 5;
    private static final String RESULT_CHANNEL = "results";
    private Runnable pendingRetry;
    private boolean retried;
    private long lastProgressAt;
    private String lastProgressPhase;

    static void start(Context c, Ota.Meta accepted, boolean allowMetered) {
        if (!Ota.systemUser()) return;
        c.startForegroundService(new Intent(c, DownloadService.class)
                .putExtra("accepted", accepted.identity()).putExtra("allowMetered", allowMetered));
    }

    static void stop(Context c) {
        c.startService(new Intent(c, DownloadService.class).setAction("cancel"));
    }

    static void detachUi() {
        Runnable pending = listener;
        listener = null;
        if (pending != null) main.removeCallbacks(pending);
    }

    static void notifyUi() {
        Runnable l = listener;
        if (l != null && !main.hasCallbacks(l)) main.post(l);
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        latestStartId = startId;
        if (!Ota.systemUser()) {
            // Only a transfer an older version left in this account can arrive here.
            // Answer its foreground start, then drop it.
            ensureChannel(this);
            startForeground(NOTIF, progressNotification(0, 0, alert(this, "ota_alert_preparing")),
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC);
            stopForeground(STOP_FOREGROUND_REMOVE);
            stopSelf(startId);
            return START_NOT_STICKY;
        }
        if (intent != null && "cancel".equals(intent.getAction())) {
            pause(null);
            return START_NOT_STICKY;
        }
        if (active == null) {
            ensureChannel(this);
            startForeground(NOTIF, progressNotification(0, 0, alert(this, "ota_alert_preparing")),
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC);
            try {
                getSystemService(NotificationManager.class).cancel(FAILURE);
            } catch (SecurityException denied) {
                // A notification denial must not prevent a manual retry.
            }
            retried = false;
            Ota.Transfer transfer = new Ota.Transfer(intent == null ? null : intent.getStringExtra("accepted"));
            notifiedVersionAtStart = Ota.prefs(this).getString("notified", "");
            transfer.notifiedBaseline = Ota.prefs(this).getString("notified_sha", "");
            active = transfer;
            lastProgressPhase = null;
            inFlight = transfer;
            state.phase = "download";
            state.done = state.total = 0;
            state.error = null;
            state.running = true;
            notifyUi();
            if ((flags & START_FLAG_REDELIVERY) != 0) resumeUnmetered(transfer);
            else {
                // Consent belongs only to the initial attempt for this accepted build.
                boolean allowMetered = intent != null && intent.getBooleanExtra("allowMetered", false);
                downloads.execute(() -> run(transfer, allowMetered));
            }
        }
        return START_REDELIVER_INTENT;
    }

    @Override
    public void onTimeout(int startId, int fgsType) {
        pause(Ota.Reason.TIME_LIMIT);
    }

    @Override
    public void onDestroy() {
        if (active != null) pause(null);
        super.onDestroy();
    }

    private void pause(Ota.Reason reason) {
        if (active != null) active.pause();
        finish(reason);
    }

    private void resumeUnmetered(Ota.Transfer transfer) {
        if (active != transfer) return;
        pendingRetry = null;
        if (getSystemService(ConnectivityManager.class).isActiveNetworkMetered()) {
            finish(Ota.Reason.METERED);
            return;
        }
        state.error = null;
        downloads.execute(() -> run(transfer, false));
    }

    private void interrupted(Ota.Transfer transfer, Exception cause, boolean transientFailure) {
        if (active != transfer) return;
        // Socket errors name addresses, ports and hosts: log them, never show them.
        android.util.Log.w("SystemUpdater", "Download stopped", cause);
        Ota.Reason reason = cause instanceof Ota.Failure ? ((Ota.Failure) cause).reason
                : transientFailure || cause instanceof javax.net.ssl.SSLException
                        || cause instanceof java.net.ProtocolException ? Ota.Reason.NETWORK : Ota.Reason.OTHER;
        if (retried || !transientFailure) {
            finish(reason);
            return;
        }
        retried = true;
        state.error = reason;
        postNotification(NOTIF, progressNotification(state.done, state.total, alert(this, "ota_alert_retry")));
        pendingRetry = () -> resumeUnmetered(transfer);
        main.postDelayed(pendingRetry, 30_000);
    }

    private void finish(Ota.Reason reason) {
        if (pendingRetry != null) main.removeCallbacks(pendingRetry);
        pendingRetry = null;
        if (reason != null && reason.failed)
            postNotification(FAILURE, simple(alert(this, "ota_alert_stopped"), reason.text(this)));
        // A legacy check ran before metadata arrived. Keep the comparison
        // hash when the transfer ends, without replacing an alert.
        if (active != null && active.deferredCheck) {
            String digest = active.downloadSha;
            if (digest != null && Ota.prefs(this).getString("notified_sha", null) == null)
                Ota.prefs(this).edit().putString("notified_sha", digest).apply();
        }
        inFlight = null;
        active = null;
        state.error = reason;
        state.running = false;
        stopForeground(STOP_FOREGROUND_REMOVE);
        stopSelf(latestStartId); // preserve a successor start still queued by the framework
        notifyUi();
    }

    private void run(Ota.Transfer transfer, boolean allowMetered) {
        PowerManager.WakeLock wl = getSystemService(PowerManager.class)
                .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "systemupdater:download");
        wl.setReferenceCounted(false);
        try {
            transfer.check();
            wl.acquire(6 * 60 * 60 * 1000L);
            catchUp(this);
            Ota.Meta m = Ota.fetch(this, transfer);
            transfer.check();
            // Check every fresh response, including retries and framework redelivery,
            // before touching the old package, requesting bytes or claiming this digest.
            // Another variant was never acceptable: show what the server has, as for a replaced build.
            if (!m.identity().equals(transfer.accepted) || !m.sameVariant()) {
                main.post(() -> offer(transfer, m));
                return;
            }
            transfer.downloadSha = m.sha256;
            if (!m.offerable()) throw new Ota.Failure("No newer build on the server.", Ota.Reason.REPLACED);
            if (Ota.readyFor(this, m)) {
                main.post(() -> offer(transfer, m));
                return;
            }
            // The process may have died after rename but before the preference write.
            // Recheck the file itself, never infer verification from size or part_sha.
            // An unreadable file is another account's: publication renames over it.
            if (Ota.ZIP.isFile() && Ota.ZIP.canRead() && Ota.ZIP.length() == m.size) {
                String published = Ota.sha256(Ota.ZIP, (done, total) -> {
                    transfer.check();
                    progress(transfer, "verify", done, total);
                });
                if (m.sha256.equals(published)) {
                    main.post(() -> { if (active == transfer) publish(m, false); });
                    return;
                }
            }
            transfer.check();
            download(m, transfer, allowMetered);
            transfer.check();
            progress(transfer, "verify", 0, m.size);
            String sha = Ota.sha256(Ota.PART, (done, total) -> {
                transfer.check(); // every checksum block, including the last
                if (done == total || done % (16 << 20) == 0) progress(transfer, "verify", done, total);
            });
            main.post(() -> verified(transfer, m, sha));
        } catch (Exception e) {
            // A body that ends before its Content-Length arrives as a ProtocolException, not as end of stream.
            boolean retry = e instanceof Ota.ServerFailure || e instanceof java.net.SocketException || e instanceof java.net.SocketTimeoutException
                    || e instanceof java.net.UnknownHostException || e instanceof java.io.EOFException
                    || e instanceof java.net.ProtocolException;
            main.post(() -> interrupted(transfer, e, retry));
        } finally {
            if (wl.isHeld()) wl.release();
        }
    }

    // Serialize the short publication step with main-thread pause, timeout and restart callbacks.
    private boolean postNotification(int id, Notification notification) {
        try {
            getSystemService(NotificationManager.class).notify(id, notification);
            return true;
        } catch (SecurityException denied) {
            // Notification access can change while downloading. Finish the transfer
            // and keep verified update state available in the updater UI.
            return false;
        }
    }

    static Ota.Transfer inFlight; // main-thread callbacks only
    private String notifiedVersionAtStart;

    private void verified(Ota.Transfer transfer, Ota.Meta m, String sha) {
        if (active != transfer) return;
        if (!sha.equals(m.sha256)) {
            Ota.PART.delete();
            finish(Ota.Reason.DAMAGED);
            return;
        }
        publish(m, true);
    }

    // Called with Ota.class held, the same lock as installAndReboot and cleanup.
    private boolean recoveryPending() {
        return Ota.recoveryPending(Ota.prefs(this));
    }

    private void publish(Ota.Meta m, boolean replace) {
        Ota.Reason error = null;
        synchronized (Ota.class) {
            // Recovery installs a fixed path. Protect both its bytes and its receipt,
            // including when rechecking an existing ZIP after process death.
            if (recoveryPending()) {
                error = Ota.Reason.QUEUED;
            } else if (replace && !Ota.prefs(this).edit().remove("verified_sha").remove("verified_version").commit()) {
                // A crash must not leave the previous digest attached to new bytes.
                android.util.Log.w("SystemUpdater", "Could not save update state.", null);
                error = Ota.Reason.OTHER;
            } else if (replace && !Ota.PART.renameTo(Ota.ZIP)) {
                android.util.Log.w("SystemUpdater", "Could not finalize the download.", null);
                error = Ota.Reason.OTHER;
            } else {
                Ota.prefs(this).edit().putString("verified_sha", m.sha256)
                        .putString("verified_version", m.version).apply();
            }
        }
        if (error != null) {
            finish(error);
            return;
        }
        // A check on the main thread may have announced a replacement during transfer.
        String announced = Ota.prefs(this).getString("notified_sha", "");
        String version = Ota.prefs(this).getString("notified", "");
        boolean changed = active.availabilityPosted || !announced.equals(active.notifiedBaseline)
                || !version.equals(notifiedVersionAtStart);
        boolean superseded = changed && !(version.equals(m.version) && announced.equals(m.sha256));
        boolean replaces = version.equals(m.version) || (Ota.validVersion(version) && Ota.compare(version, m.version) < 0);
        if (!superseded && postNotification(2, simple(alert(this, "ota_alert_ready", m.version), alert(this, "ota_alert_install")))
                && replaces) {
            // The ready alert replaces availability as the last shown package.
            Ota.prefs(this).edit().putString("notified", m.version).putString("notified_sha", m.sha256).apply();
            try {
                getSystemService(NotificationManager.class).cancel(3);
            } catch (SecurityException denied) {
                // Losing notification permission must not interrupt verified completion.
            }
        }
        offer(active, m);
    }

    private void offer(Ota.Transfer transfer, Ota.Meta m) {
        if (active != transfer) return;
        state.offer = m;
        finish(null);
    }

    // A conflicting full response may repair a damaged prefix. Keep the original until EOF.
    private void replaceConflict(InputStream in, java.io.RandomAccessFile saved, long matched,
            byte[] incoming, int count, Ota.Meta m, Ota.Transfer transfer) throws Exception {
        if (Ota.DIR.getUsableSpace() < m.size + (512L << 20))
            {
            long needed = m.size + (512L << 20), free = Ota.DIR.getUsableSpace();
            throw new Ota.Failure("Not enough space to replace conflicting update.",
                    Ota.Reason.space(ceilMiB(Math.max(1, needed - free)), ceilMiB(needed), free >> 20));
        }
        java.io.File stage = new java.io.File(Ota.DIR, "update.zip.replay");
        try {
            java.security.MessageDigest digest = java.security.MessageDigest.getInstance("SHA-256");
            try (FileOutputStream file = new FileOutputStream(stage);
                 java.security.DigestOutputStream stream = new java.security.DigestOutputStream(file, digest)) {
                saved.seek(0);
                byte[] buf = new byte[1 << 16];
                for (long left = matched; left > 0; ) {
                    transfer.check();
                    int n = (int) Math.min(buf.length, left);
                    saved.readFully(buf, 0, n);
                    stream.write(buf, 0, n);
                    left -= n;
                }
                stream.write(incoming, 0, count);
                for (long done = matched + count, last = done; done < m.size; ) {
                    transfer.check();
                    int n = in.read(buf, 0, (int) Math.min(buf.length, m.size - done));
                    if (n <= 0) throw new java.io.EOFException("Connection lost.");
                    stream.write(buf, 0, n);
                    done += n;
                    if (done - last > (4 << 20)) { last = done; progress(transfer, "download", done, m.size); }
                }
                file.getFD().sync();
            }
            transfer.check();
            // Keep the reusable prefix until the conflicting replay authenticates.
            StringBuilder hex = new StringBuilder(64);
            for (byte value : digest.digest()) {
                hex.append(Character.forDigit((value >>> 4) & 15, 16));
                hex.append(Character.forDigit(value & 15, 16));
            }
            if (!m.sha256.equals(hex.toString()))
                throw new Ota.Failure("Checksum mismatch.", Ota.Reason.DAMAGED);
            // Serialize only the rename with Transfer.pause(), never the digest or sync.
            synchronized (transfer) {
                transfer.check();
                if (!stage.renameTo(Ota.PART)) throw new Ota.Failure("Could not replace partial download.", Ota.Reason.OTHER);
            }
        } finally {
            stage.delete();
        }
    }

    private static java.io.RandomAccessFile openPartial(Ota.Transfer transfer) throws Exception {
        // Stream acquisition can finish after cancellation. Leave the partial file untouched.
        transfer.check();
        return new java.io.RandomAccessFile(Ota.PART, "rw");
    }

    private void download(Ota.Meta m, Ota.Transfer transfer, boolean allowMetered) throws Exception {
        // The serialized writer may have been killed during a conflicting replay.
        java.io.File stale = new java.io.File(Ota.DIR, "update.zip.replay");
        if (stale.exists() && !stale.delete()) throw new Ota.Failure("Could not clear interrupted update.", Ota.Reason.OTHER);
        long have = Ota.reusableBytes(this, m);
        if (have == 0) java.nio.file.Files.deleteIfExists(Ota.PART.toPath());
        Ota.prefs(this).edit().putString("part_sha", m.sha256)
                .putString("part_version", m.version).apply();
        if (have == m.size) return;
        // Bind the ZIP socket to the network we checked. A default-route change
        // after this check must not silently move a large download onto mobile data.
        Network network = null;
        if (!allowMetered) {
            ConnectivityManager cm = getSystemService(ConnectivityManager.class);
            network = cm.getActiveNetwork();
            NetworkCapabilities caps = network == null ? null : cm.getNetworkCapabilities(network);
            if (caps == null || !caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED))
                throw new Ota.Failure("Metered or unknown network.", Ota.Reason.METERED);
        }
        long free = Ota.DIR.getUsableSpace();
        long neededBytes = (m.size - have) + (512L << 20);
        // Keep a previous download unless reclaiming it can make this one fit.
        if (free < neededBytes && Ota.ZIP.isFile() && Ota.ZIP.length() >= neededBytes - free) {
            synchronized (Ota.class) {
                transfer.check();
                if (!recoveryPending()
                        && !Ota.readyFor(this, m) && Ota.ZIP.delete()) {
                    Ota.prefs(this).edit().remove("verified_sha").remove("verified_version").apply();
                    free = Ota.DIR.getUsableSpace();
                }
            }
        }
        if (free < neededBytes)
            throw new Ota.Failure("Not enough space.",
                    Ota.Reason.space(ceilMiB(neededBytes - free), ceilMiB(neededBytes), free >> 20));
        HttpURLConnection h = transfer.open(m.url(), network);
        h.setConnectTimeout(20000);
        h.setReadTimeout(60000);
        if (have > 0) h.setRequestProperty("Range", "bytes=" + have + "-");
        try {
            int code = h.getResponseCode();
            transfer.check();
            if (code >= 500 && code < 600) throw new Ota.ServerFailure(code);
            if (code == 404) throw new Ota.Failure("The build was replaced on the server. Check again.", Ota.Reason.REPLACED);
            // Reject a known short response before truncating or appending to the partial ZIP.
            if (code == 200 || code == 206) {
                long length = h.getContentLengthLong();
                long needed = code == 206 ? m.size - have : m.size;
                if (length >= 0 && length < needed)
                    throw new Ota.Failure("Incomplete server response.", Ota.Reason.NETWORK);
            }
            boolean replay = code == 200 && have > 0;
            if (replay) { have = 0; }
            else if (code != 200 && code != 206) throw new Ota.Failure("Server answered " + code + ".", Ota.Reason.NETWORK);
            // Only append a response that covers the requested suffix of this build.
            if (code == 206) {
                String range = h.getHeaderField("Content-Range");
                String expected = "bytes " + have + "-" + (m.size - 1) + "/" + m.size;
                if (have == 0 || range == null || !expected.equalsIgnoreCase(range.trim()))
                    throw new Ota.Failure("Unexpected download range.", Ota.Reason.NETWORK);
            }
            transfer.check(); // Header lookup can finish after cancellation.
            try (InputStream in = h.getInputStream(); java.io.RandomAccessFile out = openPartial(transfer)) {
                byte[] b = new byte[1 << 16];
                if (replay) {
                    // A 200 ignored Range. Consume matching bytes without rewriting them.
                    byte[] saved = new byte[b.length];
                    long prefix = out.length();
                    while (have < prefix) {
                        transfer.check();
                        int n = in.read(b, 0, (int) Math.min(b.length, prefix - have));
                        if (n <= 0) throw new java.io.EOFException("Connection lost.");
                        // A pending prefix read can finish after pause. Do not start a replacement or another read.
                        transfer.check();
                        out.readFully(saved, 0, n);
                        if (!java.util.Arrays.equals(saved, 0, n, b, 0, n)) {
                            replaceConflict(in, out, have, b, n, m, transfer);
                            return;
                        }
                        have += n;
                    }
                } else {
                    if (have == 0) out.setLength(0);
                    out.seek(have);
                }
                long done = have, last = 0;
                // Bound disk usage even if the response extends past the expected build size.
                while (done < m.size) {
                    transfer.check();
                    int n = in.read(b, 0, (int) Math.min(b.length, m.size - done));
                    if (n <= 0) break;
                    transfer.check();
                    out.write(b, 0, n);
                    done += n;
                    if (done - last > (4 << 20)) { last = done; progress(transfer, "download", done, m.size); }
                }
                transfer.check();
                out.getFD().sync();
                if (done != m.size) throw new java.io.EOFException("Connection lost.");
            }
        } finally {
            transfer.close(h);
        }
    }

    private void progress(Ota.Transfer transfer, String phase, long done, long total) {
        main.post(() -> {
            if (active != transfer) return;
            state.phase = phase;
            state.done = done;
            state.total = total;
            notifyUi();
            long now = android.os.SystemClock.elapsedRealtime();
            if (done != total && phase.equals(lastProgressPhase) && now - lastProgressAt < 500L) return;
            lastProgressAt = now;
            lastProgressPhase = phase;
            postNotification(NOTIF, progressNotification(done, total,
                    phase.equals("verify") ? alert(this, "ota_alert_verifying") : alert(this, "ota_alert_downloading")));
        });
    }

    // Both the shortfall and the requirement are positive. Round up independently.
    private static long ceilMiB(long bytes) {
        return 1 + ((bytes - 1) >> 20);
    }

    static String alert(Context c, String key, Object... args) {
        int id = c.getResources().getIdentifier(key, "string", c.getPackageName());
        return c.getString(id, args);
    }

    /** Says that the recorded attempt failed, on the screens and in the notification. */
    static String failureText(Context c, String version) {
        String text = alert(c, "ota_last_update_failed", version) + "\n"
                + alert(c, "ota_result_still", Ota.currentVersion());
        String why = Ota.prefs(c).getString("result_why", null);
        return why == null ? text : text + "\n" + alert(c, why);
    }

    /** The boot cleanup, if BOOT_COMPLETED has not run it in this boot. Not on the main thread. */
    static void catchUp(Context c) {
        if (Ota.cleanupMissed(c)) announce(c);
    }

    /** One notification for the result Ota.cleanup has just recorded. The screens keep showing a failure. */
    static void announce(Context c) {
        String result = Ota.prefs(c).getString("result", "");
        boolean ok = result.startsWith("ok:");
        try {
            NotificationManager nm = c.getSystemService(NotificationManager.class);
            if (ok) ensureChannel(c); // the quiet channel
            else nm.createNotificationChannel(new NotificationChannel(RESULT_CHANNEL,
                    alert(c, "ota_result_channel"), NotificationManager.IMPORTANCE_DEFAULT));
            String text = ok ? alert(c, "ota_result_ok", Ota.currentVersion())
                    : failureText(c, result.substring(5)) + "\n" + alert(c, "ota_result_again");
            nm.notify(RESULT, new Notification.Builder(c, ok ? CHANNEL : RESULT_CHANNEL)
                    .setSmallIcon(updateIcon(c, true))
                    .setContentTitle(alert(c, ok ? "ota_result_ok_title" : "ota_result_fail_title"))
                    .setContentText(text).setStyle(new Notification.BigTextStyle().bigText(text))
                    .setAutoCancel(true)
                    .setContentIntent(PendingIntent.getActivity(c, 0, new Intent(c, MainActivity.class),
                            PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT))
                    .build());
        } catch (RuntimeException e) {
            android.util.Log.w("SystemUpdater", "Could not announce the update result", e);
        }
    }

    static void ensureChannel(Context c) {
        updateChannel(c, true);
    }

    // A language change alone should not create a channel or block opening the UI.
    static void refreshChannel(Context c) {
        try {
            updateChannel(c, false);
            NotificationManager nm = c.getSystemService(NotificationManager.class);
            NotificationChannel results = nm.getNotificationChannel(RESULT_CHANNEL);
            if (results != null && !alert(c, "ota_result_channel").contentEquals(results.getName())) {
                results.setName(alert(c, "ota_result_channel"));
                nm.createNotificationChannel(results);
            }
        } catch (RuntimeException e) {
            android.util.Log.w("SystemUpdater", "Could not refresh notification channel title", e);
        }
    }

    private static void updateChannel(Context c, boolean create) {
        NotificationManager nm = c.getSystemService(NotificationManager.class);
        NotificationChannel channel = nm.getNotificationChannel(CHANNEL);
        if (channel == null) {
            if (create) nm.createNotificationChannel(new NotificationChannel(CHANNEL,
                    alert(c, "ota_alert_channel"), NotificationManager.IMPORTANCE_LOW));
            return;
        }
        // A cosmetic rename must not interrupt a download using an existing channel.
        try {
            String title = alert(c, "ota_alert_channel");
            CharSequence current = channel.getName();
            if (current == null || !title.contentEquals(current)) {
                channel.setName(title);
                nm.createNotificationChannel(channel);
            }
        } catch (RuntimeException e) {
            android.util.Log.w("SystemUpdater", "Could not rename existing notification channel", e);
        }
    }

    private PendingIntent openApp() {
        return PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class),
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
    }

    static int updateIcon(Context context, boolean ready) {
        String name = ready ? "ic_system_ready" : "ic_system_update";
        int id = context.getResources().getIdentifier(name, "drawable", context.getPackageName());
        if (id != 0) return id;
        return ready ? android.R.drawable.stat_sys_download_done : android.R.drawable.stat_sys_download;
    }

    private Notification progressNotification(long done, long total, String title) {
        int pct = total > 0 ? (int) (done * 100 / total) : 0;
        return new Notification.Builder(this, CHANNEL)
                .setSmallIcon(DownloadService.updateIcon(this, false))
                .setContentTitle(title)
                .setContentText(total > 0 ? alert(this, "ota_alert_progress",
                        pct, done / (1 << 20), total / (1 << 20)) : "")
                .setProgress(100, pct, total == 0)
                .setOngoing(true)
                .setOnlyAlertOnce(true)
                .setContentIntent(openApp())
                .build();
    }

    private Notification simple(String title, String text) {
        return new Notification.Builder(this, CHANNEL)
                .setSmallIcon(DownloadService.updateIcon(this, true))
                .setContentTitle(title).setContentText(text)
                .setAutoCancel(true).setContentIntent(openApp()).build();
    }

    @Override
    public IBinder onBind(Intent intent) { return null; }
}
