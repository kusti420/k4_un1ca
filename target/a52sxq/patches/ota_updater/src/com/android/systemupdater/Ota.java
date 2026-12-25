package com.android.systemupdater;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Network;
import android.os.Build;
import android.os.UserHandle;
import android.os.PowerManager;
import android.provider.Settings;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Shared logic of the OTA client.
 *
 * Server side: the R2 bucket holds exactly one build plus ota.json (written by r2_index.sh):
 *   {"version":"9.3.135","file":"a52sxq_K4_UN1CA_OneUI9.3.135.zip","size":7024306915,"sha256":"...",
 *    "uploaded":"2026-11-17T18:00:00Z","changelog":"..."}
 * There is never an older build to fall back to, so the client only ever offers "the build in the bucket" and only
 * when it is newer than the running one. If the bucket changes while a download is running (the old zip is deleted
 * first), the download fails on the next request and the next check offers the new build.
 *
 * The system software is the owner's: only the system user checks, downloads, installs or schedules
 * ({@link #systemUser}). Every user's copy of this app holds the same permissions and shares {@link #DIR}.
 *
 * Variants: ota.json names the variant of its build in "variant" (absent for the normal build). It is only offered
 * to a phone whose ro.build.version.rom_variant is the same, so installing an update never changes the variant.
 *
 * Install: TWRP reads files in /data/ota_package without the user's credentials (CE storage stays locked in TWRP),
 * so the zip is downloaded there. /cache/recovery/openrecoveryscript then tells TWRP to clear Samsung's
 * "boot to recovery" param flag (byte 0 of the param partition: 1 = normal, 2 = set by "reboot recovery"; TWRP never
 * clears it, so without this every later reboot would land in TWRP again), install the zip and reboot.
 */
final class Ota {
    static final String BASE_URL = baseUrl();
    static final String META_URL = BASE_URL + "ota.json";
    static final File DIR = new File("/data/ota_package");
    static final File ZIP = new File(DIR, "update.zip");
    static final File PART = new File(DIR, "update.zip.part");
    /** Written by older versions while they repaired a part. It can never be resumed, only deleted. */
    static final File REPLAY = new File(DIR, "update.zip.replay");
    static final File ORS = new File("/cache/recovery/openrecoveryscript");
    static final String PREFS = "ota";
    static final String VARIANT = runningVariant();

    /** Bytes the downloader can reuse, including a complete file awaiting verification. */
    static long reusableBytes(Context c, Meta m) {
        // Another account's private file cannot be resumed; the download replaces it.
        if (!m.sha256.equals(prefs(c).getString("part_sha", "")) || !PART.isFile()
                || !PART.canRead() || !PART.canWrite()) return 0;
        long have = PART.length();
        if (have > m.size) return 0;
        // After a crash or a power cut f2fs can keep the length of pages it never wrote, and they read as zeros.
        // So the length counts only in the boot that wrote it; later, what had been flushed (synced()) counts.
        // Downloads of 247 and earlier have no such record and are used as before.
        SharedPreferences p = prefs(c);
        if (!p.contains("part_synced")) return have;
        int boot = bootCount(c), written = p.getInt("part_boot", -1);
        boolean restarted = boot >= 0 && written >= 0 && boot != written; // an unreadable count proves nothing
        return restarted ? Math.min(have, p.getLong("part_synced", 0)) : have;
    }

    // The package on disk. Its state is these files with their records "part_*" and "verified_*" (and "install_*"
    // once it is queued). Only this class writes them, holding its lock, and only on these events:
    //   beginPart         none, or another build's part -> downloading (paused is the same state without a transfer)
    //   partFlushed       downloading -> downloading, more of it survives a crash
    //   partDamaged       downloading -> downloading, only the bytes the server confirmed count from here on
    //   dropOutdatedPart  paused, but the server has a newer build -> none
    //   discardPart       complete, wrong checksum -> none
    //   publish           complete, right checksum -> verified; the package before it goes here
    //   rejectZip         update.zip without its record, wrong checksum -> known not to be this build
    //   reclaimPrevious   verified, but not the build being downloaded -> none, when there is no room otherwise
    //   installAndReboot  verified -> queued, and back when the restart is refused
    //   cleanup           queued -> installed (files deleted) or failed (package kept for another try)
    // An event that does not fit the state is refused and changes nothing.

    /** The next bytes belong to this build. Keeps a partial file only if reusableBytes() accepted some of it. */
    static synchronized void beginPart(Context c, Meta m, long reusable) throws IOException {
        if (reusable <= 0) {
            Files.deleteIfExists(PART.toPath());
            syncFolder(DIR); // or a crash brings the old file back under the new record
        }
        var e = prefs(c).edit().putString("part_sha", m.sha256).putString("part_version", m.version);
        if (reusable > 0) {
            e.apply();
            return;
        }
        // On disk before the new file exists: a crash must not count the old file's bytes for the new one.
        if (!e.putLong("part_synced", 0).commit())
            android.util.Log.w("SystemUpdater", "Could not record the new download", null);
    }

    /**
     * This many bytes of the partial file have been flushed. On disk before more is written: a crash must find a
     * record that does not count what came after it.
     */
    static synchronized void partFlushed(Context c, Meta m, long bytes) {
        SharedPreferences p = prefs(c);
        if (!m.sha256.equals(p.getString("part_sha", null)))
            throw new IllegalStateException("not the build being downloaded");
        if (!p.edit().putLong("part_synced", bytes).putInt("part_boot", bootCount(c)).commit())
            android.util.Log.w("SystemUpdater", "Could not record the download progress", null);
    }

    /**
     * After the first "good" bytes the partial file differs from the build on the server. The caller may cut it there
     * when this returns: with the old count still on disk, a crash would count bytes that were never written.
     */
    static synchronized void partDamaged(Context c, Meta m, long good) throws IOException {
        SharedPreferences p = prefs(c);
        if (!m.sha256.equals(p.getString("part_sha", null)))
            throw new IllegalStateException("not the build being downloaded");
        if (!p.edit().putLong("part_synced", good).commit())
            throw new IOException("Could not record the damaged download.");
    }

    /**
     * The server holds one build. Once that is a newer one, nothing can complete a part of an older build. Only
     * DownloadService calls this, on the thread that writes the part and with no transfer left.
     */
    static synchronized void dropOutdatedPart(Context c) {
        SharedPreferences p = prefs(c);
        Meta server = cached(c);
        if (server != null && server.offerable() && partOlderThan(p, server)) deleteWithRecord(p, PART, "part");
    }

    /** The complete file has the wrong checksum. Nothing says which part of it is bad. */
    static synchronized void discardPart(Context c) {
        deleteWithRecord(prefs(c), PART, "part");
    }

    /**
     * The checksum of the complete file is known: PART, or with "inPlace" a ZIP whose record is missing. Returns why
     * it could not be published, or null.
     */
    static synchronized Reason publish(Context c, Meta m, String sha, boolean inPlace) {
        SharedPreferences p = prefs(c);
        // Recovery installs a fixed path. Protect both its bytes and its receipt,
        // including when rechecking an existing ZIP after process death.
        if (recoveryPending(p)) return Reason.QUEUED;
        File file = inPlace ? ZIP : PART;
        if (!m.sha256.equals(sha) || file.length() != m.size
                || !inPlace && !m.sha256.equals(p.getString("part_sha", null))) {
            android.util.Log.w("SystemUpdater", "Not a complete download of this build.", null);
            return Reason.OTHER;
        }
        // A crash must not leave the previous digest attached to new bytes.
        if (!inPlace && !p.edit().remove("verified_sha").remove("verified_version").remove("verified_not").commit()) {
            android.util.Log.w("SystemUpdater", "Could not save update state.", null);
            return Reason.OTHER;
        }
        if (!inPlace && !PART.renameTo(ZIP)) {
            android.util.Log.w("SystemUpdater", "Could not finalize the download.", null);
            return Reason.OTHER;
        }
        // The new name must be on disk before the records say so: a crash could otherwise bring back PART without its
        // record, and the next try would download everything again. If this fails, the next try only rechecks the file.
        if (!downloadFolderSaved()) return Reason.OTHER;
        p.edit().putString("verified_sha", m.sha256).putString("verified_version", m.version).apply();
        dropSuperseded(p, m);
        return null;
    }

    /** update.zip has the size of this build but another checksum: there is no point in checking it again. */
    static synchronized void rejectZip(Context c, Meta m) {
        prefs(c).edit().putString("verified_not", m.sha256).apply();
    }

    /** Deletes the previous package, which only the download of another build may ask for. */
    static synchronized void reclaimPrevious(Context c, Meta m) {
        SharedPreferences p = prefs(c);
        if (!recoveryPending(p) && !readyFor(c, m) && ZIP.delete() && downloadFolderSaved())
            forget(p, "verified");
    }

    private Ota() {}

    /** The release bucket; debug.systemupdater.url (only settable over adb) points a test at another server. */
    private static String baseUrl() {
        String u = "";
        try {
            Process p = Runtime.getRuntime().exec(new String[]{"getprop", "debug.systemupdater.url"});
            byte[] b = new byte[512];
            int n = p.getInputStream().read(b);
            if (n > 0) u = new String(b, 0, n, StandardCharsets.UTF_8).trim();
        } catch (Exception ignored) {
        }
        if (!u.matches("https?://[^\\s]+/")) u = "https://pub-6767d80b221d428f97378974ab2f32f0.r2.dev/";
        return u;
    }

    /** "" for the normal build; null when unreadable, which matches no build. */
    private static String runningVariant() {
        try {
            Process p = Runtime.getRuntime().exec(new String[]{"getprop", "ro.build.version.rom_variant"});
            byte[] b = new byte[128];
            int n = p.getInputStream().read(b); // an unset property still prints an empty line
            if (n > 0) return new String(b, 0, n, StandardCharsets.UTF_8).trim();
        } catch (Exception e) {
            android.util.Log.w("SystemUpdater", "The build variant cannot be read", e);
        }
        return null;
    }

    /** Version of the running build, from ro.build.display.id (a52sxq_OneUI9.3.134.202611171656 ...). */
    static String currentVersion() {
        Matcher m = Pattern.compile("OneUI(\\d+(?:\\.\\d+)*)").matcher(Build.DISPLAY);
        if (!m.find()) return "0";
        StringBuilder v = new StringBuilder();
        for (String p : m.group(1).split("\\.")) {
            if (p.length() >= 8) break;             // the trailing build timestamp (202611171656)
            if (v.length() > 0) v.append('.');
            v.append(p);
        }
        return v.toString();
    }

    /** Numeric dotted compare: 9.3.10 > 9.3.9. */
    static int compare(String a, String b) {
        String[] x = a.split("\\."), y = b.split("\\.");
        for (int i = 0; i < Math.max(x.length, y.length); i++) {
            long p = i < x.length ? parse(x[i]) : 0, q = i < y.length ? parse(y[i]) : 0;
            if (p != q) return p < q ? -1 : 1;
        }
        return 0;
    }

    private static long parse(String s) {
        try { return Long.parseLong(s); } catch (NumberFormatException e) { return 0; }
    }

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static final class Meta {
        private String json;

        void publish(Context context) {
            prefs(context).edit().putString("meta", json)
                    .putLong("checked", System.currentTimeMillis()).apply();
        }

        String version, variant, file, sha256, uploaded, changelog;
        long size;

        // A release may move to another URL without changing the package the user accepted.
        String identity() { return version + "|" + size + "|" + sha256; }

        String url() { return BASE_URL + file; }

        boolean sameVariant() { return variant.equals(VARIANT); }

        /** The only rule for what may be announced, downloaded or installed. */
        boolean offerable() { return sameVariant() && compare(version, currentVersion()) > 0; }

        static Meta parse(String json) throws Exception {
            JSONObject o = new JSONObject(json);
            Meta m = new Meta();
            m.json = json;
            m.version = o.getString("version");
            m.variant = o.optString("variant", "");
            m.file = o.getString("file");
            m.size = o.getLong("size");
            m.sha256 = o.getString("sha256").toLowerCase();
            m.uploaded = o.optString("uploaded", "");
            m.changelog = o.optString("changelog", "");
            if (!validVersion(m.version) || !m.sha256.matches("[0-9a-f]{64}")
                    || m.size <= 0 || m.file.contains("/"))
                throw new IllegalArgumentException("bad ota.json");
            return m;
        }
    }

    /**
     * Why a transfer or an install stopped. The screen and the notification turn it into text; the raw exception
     * only goes to the log.
     */
    static final class Reason {
        static final Reason NETWORK = new Reason("STR_DM_CONNECT_FAIL", true);
        static final Reason DAMAGED = new Reason("ota_fail_damaged", true);
        static final Reason REPLACED = new Reason("ota_fail_replaced", true);
        static final Reason METERED = new Reason("ota_fail_metered", true);
        static final Reason QUEUED = new Reason("ota_fail_queued", true);
        static final Reason OTHER = new Reason("ota_fail_other", true);
        /** A pause the user did not ask for: shown, but not as a failure. */
        static final Reason TIME_LIMIT = new Reason("ota_pause_time_limit", false);

        /** The storage filled up during the download. */
        static Reason full(long free) {
            return new Reason("ota_fail_storage", true, free);
        }

        static Reason space(long free, long required, long available) {
            return new Reason("ota_alert_space", true, free, required, available);
        }

        final String key; // string resource
        final boolean failed;
        private final Object[] args;

        private Reason(String key, boolean failed, Object... args) {
            this.key = key;
            this.failed = failed;
            this.args = args;
        }

        String text(Context c) {
            return c.getString(c.getResources().getIdentifier(key, "string", c.getPackageName()), args);
        }

        @Override public String toString() {
            return args.length == 0 ? key : key + ":" + Arrays.toString(args);
        }
    }

    static class Failure extends IOException {
        final Reason reason;
        Failure(String detail, Reason reason) {
            super(detail);
            this.reason = reason;
        }
    }

    static final class ServerFailure extends Failure {
        ServerFailure(int status) { super("Server answered " + status + ".", Reason.NETWORK); }
    }

    /** Logs why an install could not start and returns what to show for it. */
    static Reason installFailure(Exception e) {
        android.util.Log.w("SystemUpdater", "Could not start the install", e);
        return e instanceof Failure ? ((Failure) e).reason : Reason.OTHER;
    }

    /** Logs why a check for updates failed and returns what to show for it. */
    static Reason checkFailure(Exception e) {
        android.util.Log.w("SystemUpdater", "The check for updates failed", e);
        return e instanceof Failure ? ((Failure) e).reason : e instanceof IOException ? Reason.NETWORK : Reason.OTHER;
    }

    /** One worker owns the connection. Pause must never wait for blocked network I/O on the main thread. */
    static final class Transfer {
        final String accepted;
        Transfer() { this(null); }
        Transfer(String accepted) { this.accepted = accepted; }

        volatile String downloadSha;
        boolean deferredCheck;
        // Main-thread only. A migrated legacy receipt is not a new announcement.
        String notifiedBaseline;
        boolean availabilityPosted;
        private volatile boolean paused;
        private HttpURLConnection connection;

        void check() throws IOException {
            if (paused) throw new IOException("Download paused.");
        }

        HttpURLConnection open(String url) throws IOException {
            return open(url, null);
        }

        HttpURLConnection open(String url, Network network) throws IOException {
            URL target = new URL(url);
            HttpURLConnection next = (HttpURLConnection) (network == null
                    ? target.openConnection() : network.openConnection(target));
            synchronized (this) {
                check();
                connection = next;
            }
            return next;
        }

        void close(HttpURLConnection current) {
            synchronized (this) {
                if (connection != current) return; // pause took responsibility for disconnect
                connection = null;
            }
            current.disconnect();
        }

        void pause() {
            HttpURLConnection current;
            synchronized (this) {
                paused = true;
                current = connection;
                connection = null;
            }
            if (current != null) new Thread(current::disconnect, "ota-disconnect").start();
        }
    }

    /** Fetches ota.json (a few hundred bytes) and caches it. Network: call off the main thread. */
    static Meta fetch(Context c) throws Exception {
        return fetch(c, new Transfer());
    }

    static Meta fetch(Context c, Transfer transfer) throws Exception {
        Meta m = query(transfer);
        synchronized (transfer) {
            transfer.check();
            m.publish(c);
        }
        return m;
    }

    // The periodic job publishes on the main thread only after accepting the result.
    static Meta query(Transfer transfer) throws Exception {
        if (!systemUser()) throw new IOException("Not the system user.");
        // Without it no build matches, and "up to date" would be a guess.
        if (VARIANT == null) throw new Failure("The build variant cannot be read.", Reason.OTHER);
        HttpURLConnection h = transfer.open(META_URL + "?t=" + System.currentTimeMillis());
        h.setConnectTimeout(15000);
        h.setReadTimeout(15000);
        h.setUseCaches(false);
        try {
            int code = h.getResponseCode();
            transfer.check();
            if (code >= 500 && code < 600) throw new ServerFailure(code);
            if (code != 200) throw new Failure("server answered " + code, Reason.NETWORK);
            InputStream in = h.getInputStream();
            transfer.check();
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] b = new byte[8192];
            for (int n; (n = in.read(b)) > 0; ) {
                transfer.check();
                out.write(b, 0, n);
                if (out.size() > 256 * 1024) throw new Exception("ota.json too large");
            }
            transfer.check();
            String json = out.toString("UTF-8");
            return Meta.parse(json);
        } finally {
            transfer.close(h);
        }
    }

    static Meta cached(Context c) {
        try {
            String s = prefs(c).getString("meta", null);
            return s == null ? null : Meta.parse(s);
        } catch (Exception e) {
            android.util.Log.w("SystemUpdater", "The saved update information is damaged, the next check replaces it", e);
            return null;
        }
    }

    /** True when update.zip is complete and verified for exactly this build, and the build is offerable. */
    static boolean readyFor(Context c, Meta m) {
        SharedPreferences p = prefs(c);
        return m != null && m.offerable() && ZIP.isFile() && ZIP.canRead() && ZIP.length() == m.size
                && m.sha256.equals(p.getString("verified_sha", ""));
    }

    /** update.zip may be this build: the process died before its record was written, or the record was lost. */
    static boolean zipUnchecked(Context c, Meta m) {
        SharedPreferences p = prefs(c);
        return ZIP.isFile() && ZIP.canRead() && ZIP.length() == m.size
                && !m.sha256.equals(p.getString("verified_sha", "")) && !m.sha256.equals(p.getString("verified_not", ""));
    }

    /** All bytes of this build seem to be here: a download only checks them, unless they turn out to be wrong. */
    static boolean recheckable(Context c, Meta m) {
        return zipUnchecked(c, m) || reusableBytes(c, m) == m.size;
    }

    static String sha256(File f, ProgressCb cb) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        long total = f.length(), done = 0;
        try (FileInputStream in = new FileInputStream(f)) {
            byte[] b = new byte[1 << 20];
            for (int n; (n = in.read(b)) > 0; ) {
                md.update(b, 0, n);
                done += n;
                if (cb != null) cb.progress(done, total);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (byte x : md.digest()) sb.append(String.format("%02x", x));
        return sb.toString();
    }

    interface ProgressCb { void progress(long done, long total) throws IOException; }

    private static String script() {
        return "set tw_screen_timeout_secs 0\n"
                + "set tw_no_screen_timeout 1\n"
                // Samsung param flag back to "normal boot" first: even a failed install then reboots to the system
                + "cmd printf '\\001' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc\n"
                + "install " + ZIP.getAbsolutePath() + "\n"
                + "reboot\n";
    }

    // TWRP reads only the script above (and deletes "command" when it restarts the phone). K4 recovery reads only
    // "command". The same job is queued in both forms. Android's cleanup after a boot removes the script and our
    // receipts but keeps "command", so cleanup() knows that one by its text: it names this updater's own download.
    private static String command() {
        return "--update_package=" + ZIP.getAbsolutePath() + "\n";
    }

    private static File commandFile() {
        return new File(ORS.getParentFile(), "command");
    }

    private static File stagedScript() {
        return new File(ORS.getParentFile(), "k4-update-script");
    }

    private static File stagedCommand() {
        return new File(ORS.getParentFile(), "k4-update-command");
    }

    private static boolean exists(File f) {
        return Files.exists(f.toPath(), LinkOption.NOFOLLOW_LINKS);
    }

    private static boolean has(File f, String text) throws IOException {
        byte[] expected = text.getBytes(StandardCharsets.UTF_8);
        return Files.isRegularFile(f.toPath(), LinkOption.NOFOLLOW_LINKS) && f.length() == expected.length
                && Arrays.equals(Files.readAllBytes(f.toPath()), expected);
    }

    // Never replaces an existing name: a job that appeared meanwhile makes this fail.
    private static void link(File job, File staged) throws IOException {
        Files.createLink(job.toPath(), staged.toPath());
    }

    // Names added to or removed from the job folder must be on disk before /data records it: a power cut would
    // otherwise lose a queued job (a false "not installed") or bring back a job that was taken back.
    private static void syncJobFolder() throws IOException {
        syncFolder(ORS.getAbsoluteFile().getParentFile());
    }

    /** False when the names in the download folder may not survive a crash: the records must then stay as they are. */
    private static boolean downloadFolderSaved() {
        try {
            syncFolder(DIR);
            return true;
        } catch (IOException e) {
            android.util.Log.w("SystemUpdater", "Could not save the download folder", e);
            return false;
        }
    }

    private static void syncFolder(File folder) throws IOException {
        try {
            java.io.FileDescriptor fd = android.system.Os.open(folder.getPath(), android.system.OsConstants.O_RDONLY, 0);
            try {
                android.system.Os.fsync(fd);
            } finally {
                android.system.Os.close(fd);
            }
        } catch (android.system.ErrnoException e) {
            throw new IOException("Could not save the folder.", e);
        }
    }

    private static boolean owns(File job, File staged, String text) throws IOException {
        return Files.isRegularFile(staged.toPath(), LinkOption.NOFOLLOW_LINKS) && has(job, text)
                && Files.isSameFile(job.toPath(), staged.toPath());
    }

    private static boolean ownsScript() throws IOException {
        return owns(ORS, stagedScript(), script());
    }

    private static boolean ownsCommand() throws IOException {
        return owns(commandFile(), stagedCommand(), command());
    }

    private static void stage(File staged, String text) throws IOException {
        // A previous process may have died before publishing. Removing the private
        // name never changes the contents of another job, including a hard link.
        Files.deleteIfExists(staged.toPath());
        Files.createFile(staged.toPath());
        try (FileOutputStream o = new FileOutputStream(staged)) {
            o.write(text.getBytes(StandardCharsets.UTF_8));
            o.getFD().sync();
        }
    }

    static int bootCount(Context c) {
        try {
            return Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
        } catch (RuntimeException unavailable) {
            android.util.Log.w("SystemUpdater", "Boot count unavailable", unavailable);
            return -1;
        }
    }

    static boolean systemUser() {
        return UserHandle.getUserHandleForUid(0).equals(android.os.Process.myUserHandle());
    }

    static boolean installPowerOk(Context c) {
        return InstallPower.ok(c);
    }

    static final class LowBatteryException extends IOException {
        LowBatteryException() { super("Low battery"); }
    }

    private static Failure queueFailure(IOException cause) {
        Failure failure = new Failure("Could not queue update.",
                cause instanceof java.nio.file.FileAlreadyExistsException ? Reason.QUEUED : Reason.OTHER);
        failure.initCause(cause);
        return failure;
    }

    // The receipt's state, "install_state": "prepared" (saved, the job not yet known to be published), "queued"
    // (both names published), "withdrawn" (taken back). cleanup() finishes it: it removes the receipt and writes
    // "result". Only this class writes it. Receipts of 242 and earlier have no state and mean what "queued" does.
    private static boolean published(SharedPreferences p) {
        return "queued".equals(p.getString("install_state", "queued"));
    }

    // Recorded before our names are removed, so a process that stops halfway does not leave a receipt that reads
    // as "the recovery took the job".
    private static void withdraw(SharedPreferences p) {
        if (!p.edit().putString("install_state", "withdrawn").commit())
            android.util.Log.w("SystemUpdater", "Could not record the withdrawn job", null);
    }

    /** True while a recovery could still run a job: the download it names must not change. */
    static boolean recoveryPending(SharedPreferences p) {
        return ORS.exists() || p.contains("installing") && (published(p) || commandFile().exists());
    }

    /** Publish only a complete script, keeping its inode under our own name as a receipt. */
    static synchronized void installAndReboot(Context c, Meta m) throws Exception {
        if (!systemUser()) throw new IllegalStateException("not the system user");
        if (!readyFor(c, m)) throw new IllegalStateException("update not downloaded and verified");
        SharedPreferences p = prefs(c);
        File staged = stagedScript();
        int boot = bootCount(c);
        if (boot < 0) throw new IOException("Could not save update state.");
        File command = commandFile();
        if (exists(ORS) || exists(command)) {
            if (exists(ORS) && !ownsScript() || exists(command) && !ownsCommand()
                    || !m.version.equals(p.getString("installing", null)))
                throw new Failure("Another recovery operation is already queued.", Reason.QUEUED);
            // A retry can precede delayed BOOT_COMPLETED on a later boot.
            if (!p.edit().putInt("install_boot", boot).commit())
                throw new IOException("Could not save update state.");
            // A process that died between the two names left half of the job.
            try {
                if (!exists(ORS)) link(ORS, staged);
                if (!exists(command)) link(command, stagedCommand());
                syncJobFolder();
            } catch (IOException e) {
                clearScript(p);
                throw queueFailure(e);
            }
        } else {
            if (!installPowerOk(c)) throw new LowBatteryException();
            stage(staged, script());
            stage(stagedCommand(), command());
            // What cleanup() needs after the reboot to tell the outcomes apart.
            if (!p.edit().putString("installing", m.version).putInt("install_boot", boot)
                    .putString("install_build", Build.DISPLAY).putString("install_sha", m.sha256)
                    .putLong("install_log", recoveryLog().lastModified())
                    .putString("install_state", "prepared").commit()) {
                // Even a failed commit updated the process map. Undo it before
                // another preference write can persist a job we never queued.
                discardPreparation(p);
                throw new IOException("Could not save update state.");
            }
            // Staging and committing may have taken time since the UI check.
            if (!installPowerOk(c)) {
                discardPreparation(p);
                throw new LowBatteryException();
            }
            try {
                link(ORS, staged);
                link(command, stagedCommand());
                syncJobFolder();
            } catch (IOException e) {
                clearScript(p);
                throw queueFailure(e);
            }
        }
        try {
            // Both names are on disk from here on. Without this record the next boot reports no failure.
            if (!p.edit().putString("install_state", "queued").commit())
                throw new IOException("Could not save update state.");
            // Includes retries of an already published job. The finally block
            // retracts only our own script if power changed after publication.
            if (!installPowerOk(c)) throw new LowBatteryException();
            c.getSystemService(PowerManager.class).reboot("recovery");
            throw new IOException("Recovery reboot did not start.");
        } finally {
            // An accepted reboot does not return. Clear only a job we still own.
            clearScript(p);
        }
    }

    private static void clearScript(SharedPreferences p) throws IOException {
        if (p.contains("installing")) withdraw(p);
        // Reverse of publication: "command" never exists without the script having been published.
        if (ownsCommand()) Files.delete(commandFile().toPath());
        if (ownsScript()) Files.delete(ORS.toPath());
        // The removals must be on disk before the record of this job goes. If not, "withdrawn" stays.
        syncJobFolder();
        discardPreparation(p);
    }

    private static void discardPreparation(SharedPreferences p) throws IOException {
        try {
            // Retry a transient disk failure before a later boot can misreport
            // a cancelled preparation as an installation attempt.
            for (int attempt = 0; attempt < 2; attempt++)
                if (p.edit().remove("installing").remove("install_boot").remove("install_state").commit()) return;
            throw new IOException("Could not clear cancelled update state.");
        } finally {
            Files.deleteIfExists(stagedScript().toPath());
            Files.deleteIfExists(stagedCommand().toPath());
        }
    }

    // Keep malformed version components out of compare(), where they would count as zero.
    static boolean validVersion(String version) {
        return version != null && version.matches("[0-9]{1,7}(?:\\.[0-9]{1,7})*+");
    }

    // A different user can have a newer download in this shared directory.
    // Our cached version applies only to files created by this updater UID.
    // False only when our own file is still there: its record must then stay, or no later boot would find it.
    private static boolean deleteOwnedDownload(File file) {
        try {
            if (android.system.Os.lstat(file.getPath()).st_uid != android.os.Process.myUid()
                    || file.delete() || !exists(file)) return true;
            android.util.Log.w("SystemUpdater", "Could not delete " + file, null);
            return false;
        } catch (android.system.ErrnoException ignored) {
            // Missing or inaccessible. Never guess which account owns it.
            return true;
        }
    }

    /** The record goes last: until the deletion is on disk, a crash can bring the file back. */
    private static void deleteWithRecord(SharedPreferences p, File file, String kind) {
        if (deleteOwnedDownload(file) && downloadFolderSaved()) forget(p, kind);
    }

    private static void forget(SharedPreferences p, String kind) {
        var edit = p.edit().remove(kind + "_sha").remove(kind + "_version");
        if (kind.equals("part")) edit.remove("part_synced").remove("part_boot");
        else edit.remove("verified_not");
        edit.apply();
    }

    /** With this package verified, a part of it or of an older version is never needed again. A newer one is. */
    private static void dropSuperseded(SharedPreferences p, Meta ready) {
        if (partOlderThan(p, ready) || ready.sha256.equals(p.getString("part_sha", null))) deleteWithRecord(p, PART, "part");
    }

    private static boolean partOlderThan(SharedPreferences p, Meta m) {
        String version = p.getString("part_version", null);
        return validVersion(version) && compare(version, m.version) < 0;
    }

    /** True when a job in the recovery's folder, ours or not, still names the package. */
    private static boolean namedByJob() {
        for (File job : new File[]{ORS, commandFile()}) {
            if (!exists(job)) continue;
            try {
                if (new String(Files.readAllBytes(job.toPath()), StandardCharsets.UTF_8).contains(ZIP.getAbsolutePath()))
                    return true;
            } catch (IOException unreadable) {
                return true;
            }
        }
        return false;
    }

    private static void cleanupDownload(SharedPreferences p, File file, String kind,
                                        Meta cached, String legacyVersion) {
        String digest = p.getString(kind + "_sha", null);
        String version = p.getString(kind + "_version", null);
        if (version == null) {
            if (cached != null && digest != null && !digest.equals(cached.sha256)) return;
            version = legacyVersion;
        }
        if (validVersion(version) && compare(version, currentVersion()) <= 0) {
            if (file == ZIP && namedByJob()) return;
            deleteWithRecord(p, file, kind);
        }
    }

    /** K4 and stock recovery describe their last install here. TWRP does not. */
    private static File recoveryLog() {
        return new File(ORS.getParentFile(), "last_install");
    }

    /**
     * Why the recovery refused or stopped our package, as a string resource name; null when it left no word about
     * this attempt, "" when it reports our package failed with a code we have no words for. Format: package path, 1 or 0, then lines such as "error: 21" (otautil/error_code.h).
     */
    private static String recoveryReason(long before) {
        try {
            File log = recoveryLog();
            if (log.lastModified() == before) return null;
            String[] lines = new String(Files.readAllBytes(log.toPath()), StandardCharsets.ISO_8859_1).split("\n");
            if (lines.length < 3 || !lines[0].equals(ZIP.getAbsolutePath()) || !lines[1].equals("0")) return null;
            for (String line : lines) {
                switch (line) {
                    case "error: 20": return "ota_result_battery";
                    case "error: 21": case "error: 22": case "error: 26": return "ota_result_file";
                    case "error: 24": case "error: 25": case "error: 27": case "error: 28":
                        return "ota_result_installer";
                }
            }
            return "";
        } catch (IOException e) {
            android.util.Log.w("SystemUpdater", "Could not read the recovery's install log", e);
        }
        return null;
    }

    /**
     * Clean up our own unconsumed job and record the result after a new boot. This is the only writer of "result".
     * True when this call recorded one, which happens once per attempt. An attempt is recorded as failed only when a
     * recovery finished our published job, or itself reports that it ran our package, and the same build is still
     * running; anything else that is not a success is silent. A job never published leaves the earlier result.
     * Finishes once per boot: "cleanup_boot" is written after a run that decided everything (nothing to do, a job
     * of this boot, or the receipt finished). After a disk error or a dead process the next call does it again. A
     * boot count that cannot be read does not limit it.
     */
    static synchronized boolean cleanup(Context c) {
        // Preferences are per user, but the recovery queue and downloads are shared.
        if (!systemUser()) return false;
        SharedPreferences p = prefs(c);
        int boot = bootCount(c);
        if (boot >= 0 && p.getInt("cleanup_boot", -1) == boot) return false;
        Boolean recorded = finishLastBoot(c, p);
        if (recorded == null) return false;
        if (boot >= 0) {
            // A download runs this first, so in this boot nobody has written a second copy yet.
            deleteOwnedDownload(REPLAY);
            p.edit().putInt("cleanup_boot", boot).apply();
        }
        return recorded;
    }

    /**
     * For the screen, the daily check and a download, in case BOOT_COMPLETED never arrived. Without a boot count
     * a job of this boot cannot be told from an old one, so only the broadcast cleans up then.
     */
    static boolean cleanupMissed(Context c) {
        return bootCount(c) >= 0 && cleanup(c);
    }

    /** As cleanup(); null when the disk refused a step, so the work is not finished. */
    private static Boolean finishLastBoot(Context c, SharedPreferences p) {
        String installing = p.getString("installing", null);
        if (installing != null && p.contains("install_boot")) {
            int boot = bootCount(c);
            int queued = p.getInt("install_boot", -1);
            if (boot < 0 || boot == queued) return false;
            if (queued < 0) {
                // Older jobs could record -1. Establish a baseline, then wait
                // for a proven boot change before consuming the receipt.
                p.edit().putInt("install_boot", boot).apply();
                return false;
            }
        }
        boolean published = published(p);
        // Both recoveries remove "command" when they leave. Still there: none has finished our job.
        boolean unfinished;
        try {
            unfinished = has(commandFile(), command());
            // Older versions have no inode receipt. Their recorded version and exact
            // legacy script are the only evidence that they left work for us to remove.
            if (installing != null && !p.contains("install_boot") && has(ORS, script()))
                Files.delete(ORS.toPath());
            if (unfinished && installing != null) withdraw(p);
            if (has(commandFile(), command())) Files.delete(commandFile().toPath());
            if (ownsScript()) Files.delete(ORS.toPath());
            Files.deleteIfExists(stagedScript().toPath());
            Files.deleteIfExists(stagedCommand().toPath());
            // Before the receipt goes: a power cut must not bring back a job that no receipt names.
            syncJobFolder();
        } catch (IOException e) {
            android.util.Log.w("SystemUpdater", "Could not clean up recovery job", e);
            return null;
        }
        Meta m = cached(c);
        // A later check can advertise a different build, including a rollback.
        // Fall back to the cache only for legacy downloads with matching identity.
        String version = m != null ? m.version : installing;
        cleanupDownload(p, ZIP, "verified", m, version);
        cleanupDownload(p, PART, "part", m, version);
        if (m == null) {
            // Require a fresh hash before declaring a complete ZIP ready again.
            p.edit().remove("verified_sha").apply();
        }
        if (readyFor(c, m)) dropSuperseded(p, m);
        if (installing == null) {
            String result = p.getString("result", "");
            String failedOn = p.getString("result_build", null);
            // Updated since, by any route: the failure is no longer about this system.
            if (result.startsWith("fail:") && (compare(currentVersion(), result.substring(5)) >= 0
                    || failedOn != null && !failedOn.equals(Build.DISPLAY)))
                p.edit().remove("result").apply();
            return false;
        }
        boolean hadBoot = p.contains("install_boot");
        int queuedBoot = p.getInt("install_boot", -1);
        String build = p.getString("install_build", null);
        String sha = p.getString("install_sha", null);
        long log = p.getLong("install_log", 0);
        String state = p.getString("install_state", null);
        var edit = p.edit();
        String outcome = null;
        if (compare(currentVersion(), installing) >= 0) {
            outcome = "ok:" + installing;
        } else if (!unfinished && Build.DISPLAY.equals(p.getString("install_build", null))) {
            String why = recoveryReason(p.getLong("install_log", 0));
            // Without the "queued" record only the recovery's own report says that it ran our package.
            if (published || why != null) {
                outcome = "fail:" + installing;
                if (why == null || why.isEmpty()) edit.remove("result_why"); else edit.putString("result_why", why);
                edit.putString("result_build", Build.DISPLAY)
                        .putString("result_sha", p.getString("install_sha", null));
            }
        }
        if (outcome != null) edit.putString("result", outcome);
        else if (published || !Build.DISPLAY.equals(p.getString("install_build", null))) edit.remove("result");
        boolean saved = edit.remove("installing").remove("install_boot").remove("install_build")
                .remove("install_sha").remove("install_log")
                .remove("install_state").commit();
        if (saved) return outcome != null;
        // A failed commit still changed the process map. Put the receipt back.
        if (installing != null) {
            var again = p.edit().putString("installing", installing).putString("install_build", build)
                    .putString("install_sha", sha).putLong("install_log", log).putString("install_state", state);
            if (hadBoot) again.putInt("install_boot", queuedBoot);
            again.apply();
        }
        return null;
    }
}
