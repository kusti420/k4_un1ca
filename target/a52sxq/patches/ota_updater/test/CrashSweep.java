package com.android.systemupdater;

import com.android.systemupdater.DownloadTimeoutTest.*;

import java.io.*;
import java.nio.file.Files;
import java.util.*;

/**
 * Stops the updater at every disk step of a run, by a power cut and by a refused step, and starts it again.
 * Model of the disk: a name counts once its folder (or the file itself) was flushed and may count before; the bytes
 * behind the last flush of a file may read as zeros; apply() may or may not have been written, commit() has been.
 */
class CrashSweep {
    static final class Node {
        long synced;
        byte[] gone; // the bytes, once the name was removed or taken by another file
    }
    static final class Image {
        String step;
        boolean killed; // also what a dead process leaves, without a restart of the phone
        final Map<File, byte[]> files = new LinkedHashMap<>();
        Map<String, String> records;
    }

    static boolean on;
    static int steps, refuse;
    static String refused;
    static final Map<File, Node> now = new LinkedHashMap<>(), disk = new LinkedHashMap<>();
    static final List<Map<String, String>> records = new ArrayList<>(); // since the last commit
    static final Map<String, Image> images = new LinkedHashMap<>();
    static final Map<Integer, byte[]> pool = new HashMap<>();
    static final File[] FILES = {Ota.ZIP, Ota.PART, Ota.REPLAY};

    static class DiskFile extends File {
        DiskFile(File dir, String name) { super(dir, name); }
        @Override public boolean delete() {
            synchronized (CrashSweep.class) {
                if (!on || !exists()) return super.delete();
                if (!step("delete " + getName())) return false;
                leave(this);
                boolean done = super.delete();
                capture("delete " + getName());
                return done;
            }
        }
        @Override public boolean renameTo(File to) {
            synchronized (CrashSweep.class) {
                if (!on) return super.renameTo(to);
                if (!step("rename " + getName())) return false;
                Node moved = node(this);
                if (to.exists()) leave(to);
                boolean done = super.renameTo(to);
                now.remove(this);
                now.put(to, moved);
                capture("rename " + getName());
                return done;
            }
        }
    }

    static class Disk extends RandomAccessFile {
        final File file;
        Disk(File file, String mode) throws IOException { super(file, mode); this.file = file; }
        void flushed() throws IOException { getFD().sync(); CrashSweep.flushed(file); }
        // Android's file streams report a refused write like this; the file size limit stands in for full storage.
        @Override public void write(byte[] b, int off, int len) throws IOException {
            try { super.write(b, off, len); }
            catch (IOException e) { throw new IOException("write failed: ENOSPC", new Ownership.ErrnoException(Ownership.ENOSPC)); }
        }
        @Override public void setLength(long length) throws IOException {
            super.setLength(length);
            if (on) synchronized (CrashSweep.class) { node(file).synced = Math.min(node(file).synced, length); }
        }
    }

    static synchronized void flushed(File file) throws IOException {
        if (!on) return;
        capture("before flush " + file.getName());
        if (!step("flush " + file.getName())) throw new IOException("refused");
        node(file).synced = file.length();
        disk.put(file, node(file));
        capture("flush " + file.getName());
    }
    static synchronized boolean folder(String path) {
        if (!on) return true;
        for (File f : FILES) if (path.equals(f.getPath())) {
            try { flushed(f); return true; } catch (IOException e) { return false; }
        }
        if (!path.equals(Ota.DIR.getPath())) return true;
        if (!step("flush folder")) return false;
        disk.clear();
        for (File f : FILES) if (f.exists()) disk.put(f, node(f));
        capture("flush folder");
        return true;
    }
    static synchronized boolean save(boolean commit) {
        if (!on) return true;
        if (commit) {
            if (!step("commit")) return false;
            records.clear();
        }
        records.add(new HashMap<>(Context.prefs.values));
        capture(commit ? "commit" : "apply");
        return true;
    }

    static boolean step(String name) {
        if (++steps != refuse) return true;
        refused = name;
        return false;
    }
    static Node node(File f) { return now.computeIfAbsent(f, k -> new Node()); }
    static byte[] read(File f) {
        try { return Files.readAllBytes(f.toPath()); } catch (IOException e) { throw new UncheckedIOException(e); }
    }
    static void leave(File f) { node(f).gone = read(f); now.remove(f); }

    static void capture(String step) {
        if (refuse != 0) return;
        Map<File, Node> live = new LinkedHashMap<>();
        for (File f : FILES) if (f.exists()) live.put(f, node(f));
        Map<Node, byte[]> bytes = new IdentityHashMap<>();
        for (Map.Entry<File, Node> e : live.entrySet()) bytes.put(e.getValue(), read(e.getKey()));
        for (Map<File, Node> names : List.of(live, new LinkedHashMap<>(disk))) for (boolean torn : new boolean[]{false, true}) {
            Map<File, byte[]> files = new LinkedHashMap<>();
            StringBuilder content = new StringBuilder();
            for (Map.Entry<File, Node> e : names.entrySet()) {
                Node n = e.getValue();
                byte[] b = n.gone != null ? n.gone : bytes.get(n);
                if (torn && n.synced < b.length) Arrays.fill(b = b.clone(), (int) n.synced, b.length, (byte) 0);
                int hash = Arrays.hashCode(b);
                byte[] known = pool.putIfAbsent(hash, b); // the same bytes once, or the images fill the heap
                files.put(e.getKey(), known == null ? b : known);
                content.append(e.getKey().getName()).append(hash);
            }
            for (Map<String, String> saved : records) {
                String key = content + new TreeMap<>(saved).toString();
                if (images.containsKey(key)) continue;
                Image i = new Image();
                i.step = step + (names == live ? "" : ", old names") + (torn ? ", torn" : "");
                i.files.putAll(files);
                i.records = saved;
                i.killed = names == live && !torn;
                images.put(key, i);
            }
        }
    }

    static final String NEXT = "9.3.198", OTHER = "e".repeat(64);
    static final byte[] OLD = "previous verified zip".getBytes();
    static int runs;

    static void load(Map<File, byte[]> files, Map<String, String> saved) throws Exception {
        for (File f : FILES) Files.deleteIfExists(f.toPath());
        for (Map.Entry<File, byte[]> e : files.entrySet()) Files.write(e.getKey().toPath(), e.getValue());
        Context.prefs.values.clear();
        Context.prefs.values.putAll(saved);
        DownloadTimeoutTest.main.clear();
        DownloadTimeoutTest.delayed = null;
        DownloadService.state.running = false;
        DownloadService.state.error = null;
        DownloadService.inFlight = null;
    }
    static void download() throws Exception {
        NotificationManager.cancels = 0;
        DownloadTimeoutTest.ready = false;
        DownloadTimeoutTest.lastRange = null;
        DownloadService service = new DownloadService();
        service.onStartCommand(DownloadTimeoutTest.accepted(), 0, 1);
        int target = ++runs;
        // Hundreds of downloads on a busy PC: only a worker that hangs may end this, not a slow one.
        long end = System.nanoTime() + 60_000_000_000L;
        while (DownloadTimeoutTest.released != target) {
            DownloadTimeoutTest.require(System.nanoTime() < end, "worker hangs");
            Thread.sleep(1);
        }
        DownloadTimeoutTest.drain();
        service.onStartCommand(new Intent().setAction("cancel"), 0, 2);
        DownloadTimeoutTest.drain();
        DownloadTimeoutTest.settled(); // the end of a transfer may delete an outdated part
    }

    static final byte BAD = 0x55; // damage that was on the disk before the run; bytes a crash lost are zeros
    static byte[] damaged(int good) {
        byte[] part = Arrays.copyOf(DownloadTimeoutTest.payload, 2 << 20);
        Arrays.fill(part, good, part.length, BAD);
        return part;
    }

    /** {files, flushed length of PART, records} before the run. */
    static Map<File, byte[]> begin(String scenario) throws Exception {
        byte[] payload = DownloadTimeoutTest.payload;
        String sha = DownloadTimeoutTest.expected;
        Map<File, byte[]> files = new LinkedHashMap<>();
        Map<String, String> r = new HashMap<>();
        r.put("meta", "new");
        r.put("cleanup_boot", Integer.toString(Ota.bootCount(new Context())));
        files.put(Ota.ZIP, OLD);
        r.put("verified_sha", OTHER);
        r.put("verified_version", "9.3.197");
        byte[] part = null;
        long synced = 0;
        switch (scenario) {
            case "fresh": files.clear(); r.remove("verified_sha"); r.remove("verified_version"); break;
            case "replace": break;
            case "resume": part = Arrays.copyOf(payload, 2 << 20); synced = 1 << 20; break;
            case "legacy": part = Arrays.copyOf(payload, 2 << 20); synced = 2 << 20; break; // 9.3.247: no flushed length
            case "other": part = new byte[3 << 20]; synced = 3 << 20; break;
            case "conflict": part = damaged(0); synced = 2 << 20; break; // a server without ranges, damaged prefix
            case "repair": part = damaged((1 << 20) + 17); synced = 2 << 20; break; // damaged from the middle
            case "written": part = payload; synced = 4 << 20; break; // killed after the last byte, before its flush
            case "renamed": files.put(Ota.ZIP, payload); r.remove("verified_sha"); r.remove("verified_version"); break;
            default: throw new AssertionError(scenario);
        }
        if (part != null) {
            files.put(Ota.PART, part);
            r.put("part_sha", scenario.equals("other") ? "d".repeat(64) : sha);
            r.put("part_version", scenario.equals("other") ? "9.3.197" : NEXT);
            if (!scenario.equals("legacy")) {
                r.put("part_synced", Long.toString(synced));
                r.put("part_boot", Integer.toString(Ota.bootCount(new Context())));
            }
        }
        load(files, r);
        now.clear();
        disk.clear();
        records.clear();
        for (File f : files.keySet()) node(f).synced = f == Ota.PART ? synced : files.get(f).length;
        disk.putAll(now);
        records.add(r);
        return files;
    }

    static String check(boolean oldKept) throws Exception {
        Context c = new Context();
        String verified = Context.prefs.getString("verified_sha", "");
        boolean good = Ota.ZIP.exists() && Arrays.equals(DownloadTimeoutTest.payload, read(Ota.ZIP));
        if (Ota.readyFor(c, DownloadTimeoutTest.meta(NEXT, DownloadTimeoutTest.expected)) && !good) return "WRONG PACKAGE OFFERED";
        if (verified.equals(OTHER) && Ota.ZIP.exists() && !Arrays.equals(OLD, read(Ota.ZIP))) return "OLD RECORD ON OTHER BYTES";
        int counted = (int) Ota.reusableBytes(c, DownloadTimeoutTest.meta(NEXT, DownloadTimeoutTest.expected));
        byte[] part = counted > 0 ? read(Ota.PART) : null;
        for (int i = 0; i < counted; i++)
            if (part[i] != DownloadTimeoutTest.payload[i] && part[i] != BAD) return "UNWRITTEN BYTES COUNT from " + i + " of " + counted;
        boolean whole = good || Ota.PART.exists() && Arrays.equals(DownloadTimeoutTest.payload, read(Ota.PART));
        if (oldKept && !whole && !(Ota.ZIP.exists() && Arrays.equals(OLD, read(Ota.ZIP)))) return "OLD PACKAGE LOST";
        return null;
    }
    static void restart() {
        Settings.Global.restarts++;
        Ota.cleanup(new Context());
    }
    static String recover(boolean oldKept) throws Exception {
        String wrong = check(oldKept);
        if (wrong != null) return wrong;
        for (int i = 0; i < 2; i++) {
            download();
            wrong = check(false);
            if (wrong != null) return wrong;
            if (Ota.readyFor(new Context(), DownloadTimeoutTest.meta(NEXT, DownloadTimeoutTest.expected))) break;
        }
        if (!Ota.readyFor(new Context(), DownloadTimeoutTest.meta(NEXT, DownloadTimeoutTest.expected)))
            return "STUCK: " + DownloadTimeoutTest.reason() + " " + Context.prefs.values;
        // The record of a part that is gone may wait for the next restart, a file may not.
        if (Ota.DIR.list().length == 1 && Context.prefs.contains("part_sha")) restart();
        if (Ota.DIR.list().length != 1 || Context.prefs.contains("part_sha"))
            return "LEFT BEHIND: " + Arrays.toString(Ota.DIR.list()) + " " + Context.prefs.values;
        return null;
    }

    static void run(String scenario) throws Exception {
        Build.DISPLAY = "a52sxq_OneUI9.3.196.20261201";
        Ownership.flush = CrashSweep::folder;
        String mode = scenario.equals("conflict") || scenario.equals("repair") ? "replaced-range" : DownloadTimeoutTest.test;
        DownloadTimeoutTest.test = mode;
        boolean old = !scenario.equals("fresh") && !scenario.equals("renamed");
        Set<String> wrong = new LinkedHashSet<>();
        runs = DownloadTimeoutTest.released;

        begin(scenario);
        steps = refuse = 0;
        on = true;
        capture("start");
        download();
        on = false;
        int count = steps;
        DownloadTimeoutTest.require(Ota.readyFor(new Context(), DownloadTimeoutTest.meta(NEXT, DownloadTimeoutTest.expected)),
                "the undisturbed run failed: " + DownloadTimeoutTest.reason());
        for (Image i : images.values()) {
            load(i.files, i.records);
            restart();
            String bad = recover(old);
            if (bad != null) wrong.add("power cut at " + i.step + ": " + bad);
            if (!i.killed) continue;
            load(i.files, i.records);
            bad = recover(old);
            if (bad != null) wrong.add("killed at " + i.step + ": " + bad);
        }
        for (int k = 1; k <= count; k++) {
            begin(scenario);
            steps = 0;
            refuse = k;
            on = true;
            download();
            on = false;
            String bad = recover(old);
            if (bad != null) wrong.add("refused " + refused + " (step " + k + "): " + bad);
        }
        System.out.println("sweep " + scenario + ": " + images.size() + " power cuts, " + count + " refused steps, "
                + wrong.size() + " wrong");
        DownloadTimeoutTest.require(wrong.isEmpty(), String.join("\n", wrong));
    }
}
