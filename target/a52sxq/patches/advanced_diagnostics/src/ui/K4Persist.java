package com.android.systemui.k4;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.regex.Pattern;

/**
 * Bounded on-disk ring of already filtered timeline lines, in SystemUI's
 * device-protected storage. Two segments per boot, the current and the
 * previous boot only: at most 4 x SEGMENT bytes. Writes are batched; the
 * caller decides when to flush, and a flush that is not forced syncs at most
 * once per SYNC_MS. No Android classes, so the host JVM tests the real code.
 */
final class K4Persist {
    static final long SYNC_MS = 30000;
    static final int SEGMENT = 512 * 1024;
    static final int RESTORE = 32 * 1024;   // same bound as the in-memory events buffer
    static final int EXPORT = 60 * 1024;    // below the Settings timeline limit of 65536
    // Only lines this recorder writes. Settings validates every key and value again on export.
    private static final Pattern LINE = Pattern.compile("[0-9]{1,16}\t[a-z0-9_]{1,40}\t[a-z0-9_]{1,40}\tunknown");
    private static final Pattern BOOT = Pattern.compile("([0-9a-f-]{1,40}|unknown) [0-9]{1,12}");
    private static final long SAME_START_S = 120; // fallback when boot_id is unreadable

    private final File dir;
    // Callers append under this object's lock, which never covers disk work.
    // Files are only touched under DISK, so a slow fsync never blocks a caller of append().
    private final StringBuilder pending = new StringBuilder();
    private final Object DISK = new Object();
    private boolean ready; // guarded by DISK, true only after publishing this boot
    private long lastSync = Long.MIN_VALUE / 2;
    int syncs, failures, dropped;

    private final int segment;

    K4Persist(File dir) { this(dir,SEGMENT); }
    K4Persist(File dir, int segment) { this.dir = dir; this.segment = segment; }

    private File f(String name) { return new File(dir, name); }

    /**
     * Rotates the files on a new boot and returns the surviving tail of this
     * boot's timeline after a process restart, or "" on a new boot.
     */
    String open(String bootId, long startSeconds) {
        synchronized (DISK) { return openLocked(bootId, startSeconds); }
    }

    private String openLocked(String bootId, long startSeconds) {
        ready = false;
        try {
            if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("no directory");
            if (f("boot.next").exists()) finishRotation();
            String header = bootId + " " + startSeconds;
            String saved = read(f("boot"), 128).trim();
            if (same(saved, bootId, startSeconds)) {
                ready = true;
                return tail("cur", RESTORE);
            }
            for (String name : new String[]{"cur.0", "cur.1", "prev.0", "prev.1", "boot", "boot.prev"}) {
                File file = f(name);
                if (file.exists() && !file.isFile()) throw new IOException("invalid segment");
            }
            write(f("boot.tmp"), header, false);
            // Clear unmatched older segments before publishing the pending header.
            // After that point an absent source means its move already succeeded.
            for (String suffix : new String[]{".0", ".1"}) {
                File prev = f("prev" + suffix);
                if (!f("cur" + suffix).exists() && prev.exists() && !prev.delete())
                    throw new IOException("stale segment");
            }
            if (!f("boot").exists() && f("boot.prev").exists() && !f("boot.prev").delete())
                throw new IOException("stale header");
            move(f("boot.tmp"), f("boot.next"));
            finishRotation();
            ready = true;
        } catch (IOException | RuntimeException e) {
            failures++;
        }
        return "";
    }

    // Android rename replaces a file atomically. Never unlink the destination first.
    private static void move(File from, File to) throws IOException {
        if (!from.renameTo(to)) throw new IOException("rotation failed");
    }

    private void finishRotation() throws IOException {
        if (!BOOT.matcher(read(f("boot.next"), 128)).matches()) throw new IOException("invalid pending header");
        for (String suffix : new String[]{".0", ".1"}) {
            File cur = f("cur" + suffix);
            if (cur.exists()) move(cur, f("prev" + suffix));
        }
        if (f("boot").exists()) move(f("boot"), f("boot.prev"));
        move(f("boot.next"), f("boot"));
    }

    private static boolean same(String saved, String bootId, long startSeconds) {
        if (!BOOT.matcher(saved).matches()) return false;
        int space = saved.indexOf(' ');
        if (!saved.substring(0, space).equals(bootId)) return false;
        if (!"unknown".equals(bootId)) return true;
        return Math.abs(Long.parseLong(saved.substring(space + 1)) - startSeconds) <= SAME_START_S;
    }

    /** True once this boot owns the files. Until then flush() keeps the lines for a later open(). */
    boolean ready() { synchronized (DISK) { return ready; } }

    /** Disk work that failed since the process started or since Clear. Each one may have cost lines. */
    int lost() { synchronized (DISK) { return failures + dropped; } }

    synchronized void append(String lines) { pending.append(lines); }
    synchronized boolean dirty() { return pending.length() > 0; }

    /** Writes and syncs the batch. Unforced calls sync at most once per SYNC_MS. */
    boolean flush(long now, boolean force) {
        synchronized (DISK) {
            String batch;
            synchronized (this) {
                if (pending.length() == 0) return false;
                if (!ready) {
                    // Keep the newest whole lines, no more than one segment.
                    int extra = pending.length() - segment;
                    if (extra > 0) {
                        pending.delete(0, pending.indexOf("\n", extra - 1) + 1);
                        dropped++;
                    }
                    return false;
                }
                if (!force && now - lastSync < SYNC_MS) return false;
                batch = pending.toString();
                pending.setLength(0);
                lastSync = now;
            }
            return write(batch);
        }
    }

    private boolean write(String batch) {
        try {
            // A segment never exceeds SEGMENT: drop the oldest part of an oversized batch and
            // rotate before a write that would not fit.
            if (batch.length() > segment) {
                int cut = batch.indexOf('\n', batch.length() - segment - 1);
                batch = batch.substring(cut + 1);
                dropped++;
            }
            File cur = f("cur.0");
            if (cur.length() + batch.length() > segment) {
                move(cur, f("cur.1"));
            }
            write(cur, batch, true);
            syncs++;
            return true;
        } catch (IOException | RuntimeException e) {
            failures++;
            return false;
        }
    }

    /** The newest lines of this boot, as far as they are on disk. */
    String current() { synchronized (DISK) { return ready ? tail("cur", EXPORT) : ""; } }

    /** The newest lines of the previous boot, without a partial first or last line. */
    String previous() { synchronized (DISK) { return f("boot.next").exists() ? "" : tail("prev", EXPORT); } }

    /** Previous boot start in Unix seconds rounded down to the minute, or -1. */
    long previousStart() {
        synchronized (DISK) { return f("boot.next").exists() ? -1 : previousStartLocked(); }
    }

    private long previousStartLocked() {
        try {
            String s = read(f("boot.prev"), 128).trim();
            if (!BOOT.matcher(s).matches()) return -1;
            long t = Long.parseLong(s.substring(s.indexOf(' ') + 1));
            return t - t % 60;
        } catch (IOException | RuntimeException e) {
            return -1;
        }
    }

    void clear() {
        synchronized (this) { pending.setLength(0); }
        synchronized (DISK) { clearLocked(); }
    }

    private void clearLocked() {
        ready = false;
        failures = dropped = 0;
        for (String s : new String[]{"boot.next", "cur.0", "cur.1", "prev.0", "prev.1", "boot", "boot.prev", "boot.tmp"}) f(s).delete();
    }

    // A crash can cut the last write short: keep only whole lines that this recorder could have written.
    private String tail(String prefix, int limit) {
        String text;
        try {
            // The ring rotates between records. Never splice a torn write into the next
            // segment, and count the full raw suffix against the budget before filtering.
            String newest = read(f(prefix + ".0"), limit + 1);
            text = complete(newest, limit);
            int remaining = limit - newest.length();
            if (remaining > 0) text = complete(read(f(prefix + ".1"), remaining + 1), remaining) + text;
        } catch (IOException | RuntimeException e) {
            failures++;
            return "";
        }
        StringBuilder out = new StringBuilder(text.length());
        for (String line : text.split("\n")) {
            if (LINE.matcher(line).matches()) out.append(line).append('\n');
        }
        return out.toString();
    }

    // Read one byte of lookbehind. A newline there means the first record fits exactly.
    private static String complete(String suffix, int limit) {
        int start = suffix.length() > limit ? suffix.indexOf('\n') + 1 : 0;
        return suffix.substring(start, suffix.lastIndexOf('\n') + 1);
    }

    private static String read(File file, int limit) throws IOException {
        if (!file.isFile()) return "";
        try (RandomAccessFile in = new RandomAccessFile(file, "r")) {
            long length = in.length();
            int n = (int) Math.min(length, limit);
            byte[] bytes = new byte[n];
            in.seek(length - n);
            in.readFully(bytes);
            return new String(bytes, StandardCharsets.US_ASCII);
        }
    }

    private static void write(File file, String text, boolean append) throws IOException {
        try (FileOutputStream out = new FileOutputStream(file, append)) {
            out.write(text.getBytes(StandardCharsets.US_ASCII));
            out.getFD().sync();
        }
    }

    static String bootId() {
        try (FileInputStream in = new FileInputStream("/proc/sys/kernel/random/boot_id")) {
            byte[] b = new byte[64];
            int n = in.read(b);
            String id = n <= 0 ? "" : new String(b, 0, n, StandardCharsets.US_ASCII).trim();
            return id.matches("[0-9a-f-]{1,40}") ? id : "unknown";
        } catch (IOException | RuntimeException e) {
            return "unknown";
        }
    }
}
