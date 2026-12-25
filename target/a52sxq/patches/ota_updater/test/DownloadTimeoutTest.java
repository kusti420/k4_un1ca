package com.android.systemupdater;

import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.security.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.function.BooleanSupplier;

/** Local platform and HTTP fixtures used by download_timeout.py. */
public class DownloadTimeoutTest {
    static final BlockingQueue<Runnable> main = new LinkedBlockingQueue<>();
    static final CountDownLatch blocked = new CountDownLatch(1);
    static final CountDownLatch resume = new CountDownLatch(1);
    static final CountDownLatch disconnectEntered = new CountDownLatch(1);
    static final CountDownLatch disconnectReleased = new CountDownLatch(1);
    static final byte[] payload = new byte[5 << 20];
    static final int prefix = 65536;
    static String test, expected;
    // Synthetic documentation addresses in the format emitted by Android IoBridge.
    static final String SOCKET_DETAIL = "failed to connect to /192.0.2.1 (port 443)"
            + " from /198.51.100.7 (port 40401) after 15000ms";
    static final String IO_DETAIL = "cannot read fixture-private-file";
    static volatile boolean zipOpened, lateRead, stalled, ready, metadataOpened;
    static volatile int replayReads, responses;
    static volatile int acquired, released, hashes, notifications, staleProgress;
    static volatile String lastRange;
    static volatile int zipRequests;
    static volatile String jobSha;

    static void require(boolean value, String message) { if (!value) throw new AssertionError(message); }
    /** The reason the screen would resolve: a resource key, with its arguments if any. */
    static String reason() {
        Object why = DownloadService.state.error;
        return why == null ? null : why.toString();
    }
    static void await(CountDownLatch latch) {
        try { require(latch.await(4, TimeUnit.SECONDS), "fixture timed out"); }
        catch (InterruptedException e) { throw new AssertionError(e); }
    }
    static void until(BooleanSupplier done) throws Exception {
        long end = System.nanoTime() + TimeUnit.SECONDS.toNanos(4);
        while (!done.getAsBoolean()) {
            require(System.nanoTime() < end, "worker did not finish");
            Thread.sleep(2);
        }
    }
    static void drain() { for (Runnable r; (r = main.poll()) != null;) r.run(); }

    static volatile boolean oldResponse;
    static class Connection extends HttpURLConnection {
        final boolean meta, stall;
        Connection(URL url) {
            super(url);
            meta = url.getPath().endsWith("ota.json");
            stall = !stalled && ((meta && (test.equals("metadata-timeout") || test.startsWith("job-late"))) || (!meta && test.equals("pause-resume")));
            if (stall) stalled = true;
        }
        public void connect() {}
        public boolean usingProxy() { return false; }
        public void disconnect() {
            if (meta && requested != null && (test.equals("meter-after-meta")
                    || test.equals("meter-redelivery"))) unmetered = false;
            if (stall) {
                disconnectEntered.countDown();
                await(disconnectReleased); // even a slow disconnect must not block the lifecycle callback
                resume.countDown();
            }
        }
        public long getContentLengthLong() {
            if (meta) return 1;
            return test.startsWith("short") ? 17 : -1;
        }
        public int getResponseCode() throws IOException {
            if (test.equals("private-socket")) throw new SocketTimeoutException(SOCKET_DETAIL);
            if (test.equals("private-io")) throw new IOException(IO_DETAIL);
            if (meta && stall) { blocked.countDown(); await(resume); }
            if (!meta && test.equals("offer-retry") && ++responses == 1) return 503;
            if (!meta && test.startsWith("retry-")) { responses++; return 503; }
            if (!meta && test.startsWith("disk-")) responses++;
            lastRange = meta ? lastRange : getRequestProperty("Range");
            if (!meta && test.startsWith("http-") && ++responses == 1)
                return Integer.parseInt(test.substring(5));
            if (!meta) {
                if (test.equals("offer-url")) require(url.getPath().endsWith("/update.zip"), "used expired URL");
                zipRequests++;
                if (test.equals("removed-build")) return 404;
            }
            return !meta && lastRange != null && !test.equals("short200") && !test.equals("state-repair") && !(test.equals("replaced-range") || test.startsWith("replay-")) ? 206 : 200;
        }
        public String getHeaderField(String key) {
            if (!"Content-Range".equalsIgnoreCase(key) || test.equals("missing-range")) return null;
            if (test.startsWith("range-stop-")) { blocked.countDown(); await(resume); }
            if (test.startsWith("lost-") || test.startsWith("state-"))
                return "bytes " + rangeStart() + "-" + (payload.length - 1) + "/" + payload.length;
            if (test.equals("eof-retry"))
                return "bytes " + (responses == 1 ? prefix + 17 : prefix * 2 + 48) + "-" + (payload.length - 1) + "/" + payload.length;
            return (test.equals("mixed-case") ? "  BYTES " : "bytes ") + (test.equals("wrong-range") ? 0 : prefix) + "-" + (payload.length-(test.equals("wrong-end") ? 2 : 1))
                    + "/" + (test.equals("wrong-total") ? payload.length+1 : payload.length);
        }
        public InputStream getInputStream() {
            if (meta) metadataOpened = true;
            else zipOpened = true;
            if ((meta && test.startsWith("stream-")) || (!meta && test.startsWith("zipstream-"))) {
                blocked.countDown();
                await(resume);
                return new ByteArrayInputStream(new byte[]{1}) {
                    public int read(byte[] b, int off, int len) {
                        lateRead = true;
                        return super.read(b, off, len);
                    }
                };
            }
            if (meta && firstOffer) return new ByteArrayInputStream("offerA".getBytes());
            if (meta) return new ByteArrayInputStream(oldResponse ? "old".getBytes() : new byte[]{1});
            if (test.endsWith("-partial")) return new ByteArrayInputStream(payload, 0, prefix);
            if (test.equals("eof-response") && zipRequests == 1)
                return new ByteArrayInputStream(payload, 0, prefix);
            if (test.startsWith("replay-read-")) return new InputStream() {
                public int read() { throw new AssertionError(); }
                public int read(byte[] b, int off, int len) {
                    if (++replayReads > 1) return -1;
                    blocked.countDown();
                    await(resume);
                    Arrays.fill(b, off, off + len, (byte) 0); // matches saved prefix
                    return len;
                }
            };
            if (stall) return new InputStream() {
                int reads;
                public int read() { throw new AssertionError(); }
                public int read(byte[] b, int off, int len) {
                    if (reads++ == 0) {
                        System.arraycopy(payload, 0, b, off, prefix);
                        return prefix;
                    }
                    blocked.countDown();
                    await(resume);
                    return -1;
                }
            };
            if (test.equals("eof-retry")) {
                int offset = lastRange == null ? 0 : Integer.parseInt(lastRange.substring(6, lastRange.length()-1));
                responses++;
                int count = responses == 1 ? prefix + 17 : responses == 2 ? prefix + 31 : payload.length - offset;
                return new ByteArrayInputStream(payload, offset, count);
            }
            if (test.startsWith("lost-")) {
                int offset = rangeStart(), end = ++responses == 1 ? LOST_AT : payload.length;
                // The platform's HTTP client reports a body shorter than its Content-Length this way, never as -1.
                return new ByteArrayInputStream(payload, offset, end - offset) {
                    public int read(byte[] b, int off, int len) {
                        int n = super.read(b, off, len);
                        if (n < 0 && (test.equals("lost-power") || test.equals("lost-count"))) crash();
                        if (n < 0) sneak(new ProtocolException("unexpected end of stream"));
                        return n;
                    }
                };
            }
            if (test.equals("rotate-build") && ++responses == 1)
                return new ByteArrayInputStream(payload, 0, prefix + 17);
            if (test.equals("state-repair")) // the first response stops in the middle
                return new ByteArrayInputStream(payload, 0, zipRequests == 1 ? LOST_AT : payload.length);
            if (test.startsWith("state-")) return new ByteArrayInputStream(payload, rangeStart(), payload.length - rangeStart());
            int off = lastRange != null && !(test.equals("replaced-range") || test.startsWith("replay-")) ? prefix : 0;
            if (test.startsWith("extra-"))
                return new ByteArrayInputStream(Arrays.copyOf(payload, payload.length+131073), off, payload.length+131073-off);
            return new ByteArrayInputStream(payload, test.equals("wrong-range") ? 0 : off, payload.length - off);
        }
    }

    static final int LOST_AT = (3 << 20) + 17;
    static int rangeStart() {
        return lastRange == null ? 0 : Integer.parseInt(lastRange.substring(6, lastRange.length() - 1));
    }
    @SuppressWarnings("unchecked")
    static <T extends Throwable> void sneak(Throwable e) throws T { throw (T) e; }

    /** The connection ends in the middle of the ZIP; then nothing else, a killed process or a crash of the phone. */
    static void lost(String name) throws Exception {
        DownloadService first = new DownloadService();
        first.onStartCommand(accepted(), 0, 1);
        until(() -> released == 1);
        drain();
        require(Ota.PART.length() == LOST_AT, "lost partial");
        int resumeAt = LOST_AT;
        if (name.equals("lost-link")) {
            require(delayed != null && DownloadService.state.running, "a closed connection was not retried");
            fireRetry();
        } else {
            first.onStartCommand(new Intent().setAction("cancel"), 0, 2);
            delayed = null;
            if (torn != null) {
                // What the crash left, not what the worker still did afterwards.
                Files.write(Ota.PART.toPath(), torn);
                Context.prefs.values.clear();
                Context.prefs.values.putAll(crashed);
                if (name.equals("lost-power") && durable > 0) resumeAt = durable;
            }
            // After a stop the user sees, a restart of the phone costs nothing.
            if (!name.equals("lost-process")) Settings.Global.restarts++;
            new DownloadService().onStartCommand(accepted(), 0, 3);
        }
        until(() -> released == 2);
        drain();
        require(ready && reason() == null, "the resumed download did not finish: " + reason());
        require(rangeStart() == resumeAt, "resumed at " + rangeStart() + ", not " + resumeAt);
        require(Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "wrong bytes");
        if (name.equals("lost-power")) require(resumeAt >= 2 << 20, "too little of the download survived");
    }

    static byte[] torn;
    static int durable;
    static Map<String,String> crashed;
    /** f2fs keeps the length of a file whose last pages never reached the flash: they read as zeros. */
    static void crash() {
        try {
            crashed = new HashMap<>(Context.prefs.values);
            durable = (int) Context.prefs.getLong("part_synced", 0);
            torn = Files.readAllBytes(Ota.PART.toPath());
            // Without a boot count nothing says that the phone restarted; only the process was killed.
            if (test.equals("lost-power")) Arrays.fill(torn, durable, torn.length, (byte) 0);
        } catch (IOException e) { throw new UncheckedIOException(e); }
    }

    static Ota.Meta meta(String version, String sha) {
        Ota.Meta m = new Ota.Meta();
        m.version = version;
        m.variant = "";
        m.sha256 = sha;
        m.size = payload.length;
        return m;
    }
    static void put(File file, byte[] bytes, String kind, String sha, String version) throws Exception {
        Files.write(file.toPath(), bytes);
        if (kind == null) return;
        Context.prefs.values.put(kind + "_sha", sha);
        Context.prefs.values.put(kind + "_version", version);
    }
    /** The records and files of the package, to show that a refused event changed nothing. */
    static String snapshot() throws Exception {
        StringBuilder s = new StringBuilder(new TreeMap<>(Context.prefs.values).toString());
        for (File f : new File[]{Ota.ZIP, Ota.PART, Ota.REPLAY})
            s.append(f.exists() ? Arrays.hashCode(Files.readAllBytes(f.toPath())) : 0).append(',');
        return s.toString();
    }
    static void download(int runs) throws Exception {
        new DownloadService().onStartCommand(accepted(), 0, 1);
        until(() -> released == runs);
        drain();
    }
    /** Waits for what a finished transfer or a check left to the thread that writes the partial file. */
    static void settled() throws Exception {
        java.lang.reflect.Field worker = DownloadService.class.getDeclaredField("downloads");
        worker.setAccessible(true);
        ((ExecutorService) worker.get(null)).submit(() -> {}).get(10, TimeUnit.SECONDS);
    }
    static void reboot() {
        Settings.Global.restarts++;
        Ota.cleanup(new Context());
    }

    /** Every state of the package: the process dies, the phone restarts, and the next download goes on from there. */
    static void states(String state) throws Exception {
        final String next = "9.3.198", old = "e".repeat(64);
        Context c = new Context();
        Files.delete(Ota.ZIP.toPath());
        Context.prefs.values.put("meta", "new");
        Ota.cleanup(c); // this boot's cleanup is done
        byte[] part = Arrays.copyOf(payload, prefix);
        boolean job = Set.of("queued", "failed", "installed").contains(state);
        switch (state) {
            case "none": break;
            case "paused": put(Ota.PART, part, "part", expected, next); break;
            case "complete": put(Ota.PART, payload, "part", expected, next); break;
            case "renamed": // died between the rename and the record
                put(Ota.ZIP, payload, "part", expected, next); break;
            default: put(Ota.ZIP, payload, "verified", expected, next);
        }
        if (job) {
            queueInstall(Path.of("k4-update-script"));
            for (String[] v : new String[][]{{"installing", next}, {"install_boot", "2"}, {"install_build", Build.DISPLAY},
                    {"install_state", "queued"}}) Context.prefs.values.put(v[0], v[1]);
        }
        String before = snapshot();
        Ota.cleanup(c); // the process died and the updater is opened again in the same boot
        require(before.equals(snapshot()), "a new process changed the state");
        if (state.equals("queued")) {
            download(1);
            require(zipRequests == 0 && Ota.ORS.exists() && Ota.ZIP.length() == payload.length
                    && next.equals(Context.prefs.getString("installing", "")), "the queued package was touched");
            return;
        }
        if (job) Files.delete(Ota.ORS.toPath()); // the recovery took the job
        if (state.equals("installed")) Build.DISPLAY = "a52sxq_OneUI9.3.198.20261201";
        reboot();
        String after = snapshot();
        reboot();
        require(after.replaceAll("cleanup_boot=\\d+", "").equals(snapshot().replaceAll("cleanup_boot=\\d+", "")),
                "a second restart moved the state: " + after + " to " + snapshot());
        require(Context.prefs.getString("result", "").equals(state.equals("failed") ? "fail:" + next
                : state.equals("installed") ? "ok:" + next : ""), "result " + Context.prefs.values.get("result"));
        if (state.equals("installed")) {
            require(!Ota.ZIP.exists() && !Context.prefs.contains("verified_sha"), "installed package kept");
            download(1);
            require(zipRequests == 0 && "ota_fail_replaced".equals(reason()), "installed version downloaded again");
            return;
        }
        require(Ota.readyFor(c, meta(next, expected)) == (state.equals("verified") || state.equals("failed")), "ready");
        download(1);
        boolean fetch = state.equals("none") || state.equals("paused");
        require(zipRequests == (fetch ? 1 : 0) && Objects.equals(lastRange, state.equals("paused")
                ? "bytes=" + prefix + "-" : null), "requests " + zipRequests + " from " + lastRange);
        require(Ota.readyFor(c, meta(next, expected)) && reason() == null && !Ota.PART.exists()
                && !Context.prefs.contains("part_sha"), "did not reach verified: " + snapshot());
    }

    /** Events that do not fit the state. Each is refused and leaves files and records alone. */
    static void illegal() throws Exception {
        Context c = new Context();
        Ota.Meta a = meta("9.3.198", expected), b = meta("9.3.199", "e".repeat(64));
        List<String> wrong = new ArrayList<>();
        Object[][] events = {
            {"publish nothing", (Callable<Object>) () -> Ota.publish(c, a, expected, false), "none"},
            {"publish a partial file", (Callable<Object>) () -> Ota.publish(c, a, expected, false), "partial"},
            {"publish without a checksum", (Callable<Object>) () -> Ota.publish(c, a, null, false), "complete"},
            {"publish a wrong checksum", (Callable<Object>) () -> Ota.publish(c, a, b.sha256, false), "complete"},
            {"publish as another build", (Callable<Object>) () -> Ota.publish(c, b, b.sha256, false), "complete"},
            {"publish over a queued package", (Callable<Object>) () -> Ota.publish(c, a, expected, false), "queued"},
            {"publish an incomplete package in place", (Callable<Object>) () -> Ota.publish(c, a, expected, true), "short"},
            {"count bytes for another build", (Callable<Object>) () -> { Ota.partFlushed(c, b, 1); return null; }, "partial"},
            {"count bytes for no download", (Callable<Object>) () -> { Ota.partFlushed(c, a, 1); return null; }, "none"},
            {"cut the part of another build", (Callable<Object>) () -> { Ota.partDamaged(c, b, 1); return null; }, "partial"},
            {"reclaim the offered package", (Callable<Object>) () -> { Ota.reclaimPrevious(c, a); return "kept"; }, "verified"},
            {"reclaim a queued package", (Callable<Object>) () -> { Ota.reclaimPrevious(c, b); return "kept"; }, "queued"},
            {"install a partial file", (Callable<Object>) () -> { Ota.installAndReboot(c, a); return null; }, "partial"},
            {"install an unverified package", (Callable<Object>) () -> { Ota.installAndReboot(c, a); return null; }, "short"},
        };
        for (Object[] event : events) {
            Context.prefs.values.clear();
            for (File f : new File[]{Ota.ZIP, Ota.PART, Ota.ORS, new File("k4-update-script")}) Files.deleteIfExists(f.toPath());
            String state = (String) event[2];
            if (state.equals("partial")) put(Ota.PART, Arrays.copyOf(payload, prefix), "part", expected, a.version);
            if (state.equals("complete") || state.equals("queued")) put(Ota.PART, payload, "part", expected, a.version);
            if (state.equals("verified")) put(Ota.ZIP, payload, "verified", expected, a.version);
            if (state.equals("short")) put(Ota.ZIP, new byte[9], null, null, null);
            if (state.equals("queued")) {
                put(Ota.ZIP, new byte[9], "verified", "f".repeat(64), "9.3.197");
                queueInstall(Path.of("k4-update-script"));
            }
            String before = snapshot();
            Object answer;
            try { answer = ((Callable<?>) event[1]).call(); } catch (IllegalStateException refused) { answer = refused; }
            if (answer == null) wrong.add(event[0] + " was accepted");
            if (!before.equals(snapshot())) wrong.add(event[0] + " changed the package");
        }
        require(wrong.isEmpty(), wrong.toString());
    }

    // What a crash keeps: every record, but of the download folder only the names at its last flush.
    static final Map<File, byte[]> names = new HashMap<>();
    static boolean refuseFlush;
    static void settle() {
        try {
            for (File f : new File[]{Ota.ZIP, Ota.PART})
                if (f.exists()) names.put(f, Files.readAllBytes(f.toPath())); else names.remove(f);
        } catch (IOException e) { throw new UncheckedIOException(e); }
    }
    static void powerCut() throws Exception {
        for (File f : new File[]{Ota.ZIP, Ota.PART}) {
            Files.deleteIfExists(f.toPath());
            if (names.containsKey(f)) Files.write(f.toPath(), names.get(f));
        }
    }
    static void folder(String name) throws Exception {
        final String next = "9.3.198", other = "e".repeat(64);
        Context c = new Context();
        Ota.Meta a = meta(next, expected);
        Build.DISPLAY = "a52sxq_OneUI9.3.196.20261201";
        Ownership.flush = path -> {
            if (!path.equals(Ota.DIR.getPath())) return true;
            if (refuseFlush) return false;
            settle();
            return true;
        };
        if (name.equals("records")) { records(c, a, other); return; }
        // publish-*: over an older package. inplace-*: the process died after the rename, before its record.
        boolean inPlace = name.startsWith("inplace");
        Context.prefs.values.put("meta", "new");
        put(Ota.ZIP, "previous verified zip".getBytes(), "verified", other, "9.3.197");
        put(Ota.PART, payload, "part", expected, next);
        Context.prefs.values.put("part_synced", Integer.toString(payload.length));
        Context.prefs.values.put("part_boot", "2");
        settle();
        if (inPlace) {
            Context.prefs.values.remove("verified_sha");
            Context.prefs.values.remove("verified_version");
            Files.move(Ota.PART.toPath(), Ota.ZIP.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }
        refuseFlush = !name.endsWith("-crash");
        Ota.Reason answer = Ota.publish(c, a, expected, inPlace);
        if (refuseFlush) {
            require(answer == Ota.Reason.OTHER, "published without the rename on disk");
            require(expected.equals(Context.prefs.getString("part_sha", null)) && !Context.prefs.contains("verified_sha"),
                    "records after a refused flush: " + snapshot());
        } else {
            require(answer == null && Ota.readyFor(c, a), "not published");
        }
        refuseFlush = false;
        if (!name.endsWith("-retry")) {
            powerCut();
            reboot();
        }
        download(1);
        require(zipRequests == 0, "downloaded again from " + lastRange);
        require(Ota.readyFor(c, a) && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())) && !Ota.PART.exists()
                && !Context.prefs.contains("part_sha"), "did not reach verified: " + snapshot());
    }

    /** A deleted file that a crash brings back must still have its record; so must one whose deletion was not flushed. */
    static void records(Context c, Ota.Meta a, String other) throws Exception {
        List<String> wrong = new ArrayList<>();
        Object[][] events = {
            {"discard", Ota.PART, "part", expected, a.version, (Callable<Object>) () -> { Ota.discardPart(c); return null; }},
            {"reclaim", Ota.ZIP, "verified", other, "9.3.197", (Callable<Object>) () -> { Ota.reclaimPrevious(c, a); return null; }},
            {"installed package", Ota.ZIP, "verified", other, "9.3.195", (Callable<Object>) () -> { reboot(); return null; }},
            {"installed part", Ota.PART, "part", other, "9.3.195", (Callable<Object>) () -> { reboot(); return null; }},
            {"outdated part", Ota.PART, "part", other, "9.3.197", (Callable<Object>) () -> { Ota.dropOutdatedPart(c); return null; }},
            {"superseded part", Ota.PART, "part", other, "9.3.197", (Callable<Object>) () -> { reboot(); return null; }},
        };
        for (boolean refuse : new boolean[]{false, true}) for (Object[] event : events) {
            String label = event[0] + (refuse ? ", flush refused" : ", crash");
            File file = (File) event[1];
            String record = event[2] + "_sha";
            Context.prefs.values.clear();
            Context.prefs.values.put("meta", "new");
            for (File f : new File[]{Ota.ZIP, Ota.PART}) Files.deleteIfExists(f.toPath());
            if (event[0].equals("superseded part")) put(Ota.ZIP, payload, "verified", expected, a.version);
            put(file, payload, (String) event[2], (String) event[3], (String) event[4]);
            settle();
            refuseFlush = refuse;
            ((Callable<?>) event[5]).call();
            refuseFlush = false;
            if (refuse && !Context.prefs.contains(record)) wrong.add(label + ": record gone");
            powerCut();
            if (file.exists() && !Context.prefs.contains(record)) wrong.add(label + ": file back without its record");
            if (!refuse && file.exists()) wrong.add(label + ": deletion lost");
            ((Callable<?>) event[5]).call();
            powerCut();
            if (file.exists() || Context.prefs.contains(record)) wrong.add(label + ": not finished by the next try");
        }
        // A part of 9.3.246 or earlier, of another build, without a flushed length: its bytes never count for this one.
        for (boolean refuse : new boolean[]{false, true}) {
            Context.prefs.values.clear();
            Files.deleteIfExists(Ota.ZIP.toPath());
            put(Ota.PART, payload, "part", other, "9.3.197");
            settle();
            refuseFlush = refuse;
            boolean stopped = false;
            try { Ota.beginPart(c, a, 0); } catch (IOException e) { stopped = true; }
            refuseFlush = false;
            if (stopped != refuse) wrong.add("begin: stopped " + stopped + ", flush refused " + refuse);
            powerCut();
            Settings.Global.restarts++;
            if (Ota.reusableBytes(c, a) != 0) wrong.add("begin, flush refused " + refuse + ": old bytes count for the new build");
        }
        require(wrong.isEmpty(), wrong.toString());
    }

    /** Which package may go, and when. */
    static void superseded() throws Exception {
        Context c = new Context();
        String other = "e".repeat(64);
        byte[] old = "previous verified zip".getBytes();
        Context.prefs.values.put("meta", "new");
        Build.DISPLAY = "a52sxq_OneUI9.3.196.20261201";
        // The older package stays while the newer one is incomplete, also over restarts. Then only the newer one is left.
        put(Ota.ZIP, old, "verified", other, "9.3.197");
        test = "lost-old-package";
        download(1);
        reboot();
        require(Ota.PART.length() == LOST_AT && Arrays.equals(old, Files.readAllBytes(Ota.ZIP.toPath()))
                && other.equals(Context.prefs.getString("verified_sha", "")), "older package gone before the newer was verified");
        delayed = null;
        DownloadService.state.running = false;
        download(2);
        require(Ota.readyFor(c, meta("9.3.198", expected)) && Ota.DIR.list().length == 1, "left: " + Arrays.toString(Ota.DIR.list()));

        // {version of the part, its digest, kept}: next to the verified 9.3.198 that the server offers.
        for (Object[] row : new Object[][]{{"9.3.197", other, false}, {"9.3.198", expected, false}, {"9.3.198", other, true},
                {"9.3.199", other, true}, {null, other, true}, {"9.3.broken", other, true}}) {
            put(Ota.PART, new byte[9], "part", (String) row[1], row[0] == null ? "" : (String) row[0]);
            if (row[0] == null) Context.prefs.values.remove("part_version");
            reboot();
            require(Ota.PART.exists() == (boolean) row[2] && Context.prefs.contains("part_sha") == (boolean) row[2]
                    && Ota.ZIP.exists(), "part " + Arrays.toString(row));
        }
        Files.delete(Ota.PART.toPath());

        // Nothing newer is verified: a restart alone decides nothing, an answer of the server does (outdatedPart).
        Context.prefs.values.remove("verified_sha");
        put(Ota.PART, new byte[9], "part", other, "9.3.197");
        reboot();
        require(Ota.PART.exists(), "older part gone without a verified package");

        // The copy of a repair that a dead process left behind can never be resumed.
        put(Ota.REPLAY, new byte[9], null, null, null);
        reboot();
        require(!Ota.REPLAY.exists(), "abandoned copy kept");

        // Installed, but a job of someone else still names the file: only when that is gone.
        Build.DISPLAY = "a52sxq_OneUI9.3.198.20261201";
        put(Ota.ZIP, payload, "verified", expected, "9.3.198");
        Files.writeString(Ota.ORS.toPath(), "print hello\ninstall " + Ota.ZIP.getAbsolutePath() + "\n");
        reboot();
        require(Ota.ZIP.exists() && Context.prefs.contains("verified_sha"), "a package in a queued job was deleted");
        Files.writeString(Ota.ORS.toPath(), "print hello\n");
        // A refused deletion keeps the record, so the next boot tries again.
        require(Ota.DIR.setWritable(false), "fixture");
        reboot();
        require(Ota.ZIP.exists() && "9.3.198".equals(Context.prefs.getString("verified_version", "")), "lost the record");
        require(Ota.DIR.setWritable(true), "fixture");
        reboot();
        require(!Ota.ZIP.exists() && !Context.prefs.contains("verified_version"), "installed package kept");
    }

    /** The storage fills up in the middle (a file size limit from download_timeout.py stands in for it). */
    static void full() throws Exception {
        download(1);
        long kept = Ota.PART.length();
        // 300 MB are free; the rest of the package and 512 MB must fit.
        String advice = "ota_fail_storage:[" + (212 + 1 + ((payload.length - kept - 1) >> 20)) + "]";
        require(advice.equals(reason()) && !DownloadService.state.running && !ready && delayed == null, "full storage: " + reason());
        require(advice.equals(NotificationManager.failure.text), "notification: " + NotificationManager.failure.text);
        MainActivity page = new MainActivity();
        page.meta = meta("9.3.198", expected);
        page.drawAvailable(DownloadService.state);
        require(advice.equals(page.body.text), "screen: " + page.body.text);
        require(kept >= 2 << 20 && kept < payload.length, "kept " + kept);
        roomy = true;
        require(new ProcessBuilder("prlimit", "--pid", Long.toString(ProcessHandle.current().pid()), "--fsize=unlimited:")
                .inheritIO().start().waitFor() == 0, "fixture");
        reboot();
        long counted = Context.prefs.getLong("part_synced", 0);
        download(2);
        require(rangeStart() == counted && counted > kept - 65536, "resumed at " + rangeStart() + " of " + kept);
        require(ready && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "wrong bytes");
    }

    static boolean roomy; // state-full: the user has made room

    /** A damaged part and a server without ranges, with only the space that the missing bytes need. */
    static void repair() throws Exception {
        Files.delete(Ota.ZIP.toPath());
        put(Ota.PART, Arrays.copyOf(Arrays.copyOf(payload, (1 << 20) + 17), 2 << 20), "part", expected, "9.3.198");
        Context.prefs.values.put("part_synced", Integer.toString(2 << 20));
        Context.prefs.values.put("part_boot", "2");
        download(1);
        require("STR_DM_CONNECT_FAIL".equals(reason()), "repair refused: " + reason());
        require(Arrays.equals(Arrays.copyOf(payload, LOST_AT), Files.readAllBytes(Ota.PART.toPath())), "damaged bytes kept");
        require(Ota.DIR.list().length == 1 && Context.prefs.getLong("part_synced", 0) == LOST_AT, "left " + snapshot());
        delayed = null;
        DownloadService.state.running = false;
        reboot();
        download(2);
        require(ready && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "not repaired: " + reason());
    }

    /** A part of an older build goes with the first answer that offers a newer one, but never during a transfer. */
    static void outdatedPart() throws Exception {
        resume.countDown(); // job- fixtures gate the digest
        Build.DISPLAY = "a52sxq_OneUI9.3.196.20261201";
        String other = "e".repeat(64);
        byte[] old = "previous verified zip".getBytes();
        put(Ota.ZIP, old, "verified", other, "9.3.197");
        List<String> wrong = new ArrayList<>();
        // {version of the part, the server went back to 9.3.197, kept}
        for (Object[] row : new Object[][]{{"9.3.197", false, false}, {"9.3.198", false, true}, {"9.3.199", false, true},
                {null, false, true}, {"9.3.broken", false, true}, {"9.3.198", true, true}}) for (boolean screen : new boolean[]{false, true}) {
            put(Ota.PART, new byte[9], "part", "d".repeat(64), row[0] == null ? "" : (String) row[0]);
            if (row[0] == null) Context.prefs.values.remove("part_version");
            oldResponse = (boolean) row[1];
            if (screen) {
                new MainActivity().check();
                until(() -> !ui.isEmpty());
                ui.remove().run();
            } else checkUpdate();
            settled();
            if (Ota.PART.exists() != (boolean) row[2] || Context.prefs.contains("part_sha") != (boolean) row[2])
                wrong.add((screen ? "screen " : "daily ") + Arrays.toString(row));
        }
        oldResponse = false;
        // The older build is still being downloaded: only its end decides.
        put(Ota.PART, new byte[9], "part", "d".repeat(64), "9.3.197");
        DownloadService service = new DownloadService();
        java.lang.reflect.Field active = DownloadService.class.getDeclaredField("active");
        active.setAccessible(true);
        active.set(service, DownloadService.inFlight = new Ota.Transfer());
        DownloadService.inFlight.downloadSha = "d".repeat(64);
        DownloadService.state.running = true;
        checkUpdate();
        settled();
        if (!Ota.PART.exists()) wrong.add("deleted during the transfer");
        service.onStartCommand(new Intent().setAction("cancel"), 0, 1);
        settled();
        if (Ota.PART.exists()) wrong.add("kept after the transfer");
        if (!Arrays.equals(old, Files.readAllBytes(Ota.ZIP.toPath())) || !other.equals(Context.prefs.getString("verified_sha", "")))
            wrong.add("verified package touched");
        require(wrong.isEmpty(), wrong.toString());
    }

    /** All bytes are here and only their check is missing, on mobile data. */
    static void recheck(String state) throws Exception {
        boolean damaged = state.equals("damaged"), part = state.equals("part");
        byte[] bytes = payload.clone();
        if (damaged) bytes[9] ^= 1;
        put(part ? Ota.PART : Ota.ZIP, bytes, "part", expected, "9.3.198"); // update.zip without a record of its own
        MainActivity page = new MainActivity();
        page.meta = meta("9.3.198", expected);
        screenMetered = true;
        page.drawAvailable(DownloadService.state);
        require(page.body.text.startsWith("ota_recheck_body") && page.shownButton.startsWith("ota_recheck_button"),
                "offered as: " + page.body.text + " " + page.shownButton);
        page.confirmDownload();
        require(AlertDialog.message == null && requested != null, "asked: " + AlertDialog.message);
        new DownloadService().onStartCommand(requested, 0, 1);
        until(() -> released == 1);
        drain();
        require(zipRequests == 0, "used mobile data");
        if (!damaged) {
            require(ready && Ota.readyFor(page, page.meta), "not ready: " + reason());
            return;
        }
        require("ota_fail_metered".equals(reason()) && !ready, "after a damaged file: " + reason());
        DownloadService.state.error = null;
        page.drawAvailable(DownloadService.state);
        require(page.shownButton.startsWith("STR_BTN_DOWNLOAD") && page.body.text.startsWith("STR_FOTA_DOWNLOAD_CONFIRM_MOBILE"),
                "second offer: " + page.body.text + " " + page.shownButton);
        page.confirmDownload();
        require(AlertDialog.message.startsWith("ota_mobile_data_body"), "no approval");
        AlertDialog.accept.accept(null, 1);
        new DownloadService().onStartCommand(requested, 0, 2);
        until(() -> released == 2);
        drain();
        require(ready && zipRequests == 1 && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath()))
                && !Context.prefs.contains("verified_not"), "not replaced: " + reason());
    }

    /** Gate the real SHA loop inside its first digest update, keeping the partial file regular. */
    public static class SlowDigest extends MessageDigestSpi {
        final MessageDigest real;
        public SlowDigest() throws Exception { real = MessageDigest.getInstance("SHA-256", "SUN"); }
        protected void engineUpdate(byte b) { real.update(b); }
        protected void engineUpdate(byte[] bytes, int off, int len) {
            if (++hashes == 1 && !test.startsWith("replay-")) { blocked.countDown(); await(resume); }
            real.update(bytes, off, len);
        }
        protected byte[] engineDigest() {
            if (test.startsWith("replay-")) { blocked.countDown(); await(resume); }
            return real.digest();
        }
        protected void engineReset() { real.reset(); }
    }

    static void checkUpdate() throws Exception { checkUpdate(false); }

    static void checkUpdate(boolean again) throws Exception {
        int count = JobService.finishes;
        require(new CheckJobService().onStartJob(new JobParameters()), "check did not start");
        until(() -> { drain(); return JobService.finishes > count; });
        require(JobService.finishes == count + 1 && JobService.retry == again, "wrong job completion");
    }

    static void checkDuringTransfer(DownloadService service, String name, String replacement,
            byte[] previous) throws Exception {
        // Block at metadata for late cases or hashing for known transfers.
        await(blocked);
        if (name.startsWith("job-legacy")) {
            boolean roundTrip = name.equals("job-legacy-roundtrip");
            jobSha = roundTrip || name.endsWith("changed") ? replacement : expected;
            require(expected.equals(DownloadService.inFlight.downloadSha), "fixture");
            NotificationManager.enabled = !name.contains("denied");
            checkUpdate();
            if (roundTrip) {
                // A second real announcement can restore the migrated digest.
                jobSha = expected;
                checkUpdate();
            }
            boolean posted = roundTrip || name.equals("job-legacy-changed");
            require(NotificationManager.posts == (roundTrip ? 2 : posted ? 1 : 0), "unexpected legacy post");
            NotificationManager.enabled = true;
            resume.countDown();
            until(() -> released == 1);
            drain();
            require(expected.equals(Context.prefs.getString("verified_sha", "")), "missing verified ZIP");
            require(ready != posted && NotificationManager.available == posted, "wrong legacy alert " + name);
            require((posted ? "9.3.197" : "9.3.198").equals(Context.prefs.getString("notified", "")),
                    "wrong legacy version");
            require((posted ? jobSha : expected).equals(Context.prefs.getString("notified_sha", "")),
                    "wrong legacy digest");
            return;
        }
        if (name.startsWith("job-late")) {
            boolean same = name.endsWith("-same");
            jobSha = same ? expected : replacement;
            require(DownloadService.inFlight.downloadSha == null, "early digest");
            new CheckJobService().onStartJob(new JobParameters());
            until(() -> { drain(); return JobService.finishes == 1; });
            require(JobService.retry == !name.equals("job-late-local-same") && NotificationManager.posts == 0, "missing retry");
            jobSha = null;
            disconnectReleased.countDown(); resume.countDown();
            until(() -> released == 1);
            require(expected.equals(DownloadService.inFlight.downloadSha), "wrong transfer");
            boolean local = name.startsWith("job-late-local");
            boolean denied = name.startsWith("job-late-denied");
            if (!local && !denied) service.onTimeout(1,1);
            drain();
            require(!ready && Arrays.equals(local || denied ? payload : previous,
                    Files.readAllBytes(Ota.ZIP.toPath())), "late publication");
            if (local) require(!zipOpened, "unnecessary download");
            if (denied) require(NotificationManager.denied == 2, "ready not attempted");
            jobSha = same ? expected : replacement;
            checkUpdate();
            checkUpdate();
            require(NotificationManager.posts == (same ? 0 : 1), "missed late replacement");
            return;
        }
        boolean blockedChannel = name.equals("job-channel-change");
        boolean denied = blockedChannel || name.startsWith("job-denied");
        boolean same = name.endsWith("-same");
        jobSha = same ? expected : replacement;
        NotificationManager.enabled = blockedChannel || !denied;
        NotificationChannel original = NotificationManager.channel;
        if (blockedChannel) NotificationManager.channel = new NotificationChannel(
                DownloadService.CHANNEL, "System updates", NotificationManager.IMPORTANCE_NONE);
        checkUpdate();
        require(NotificationManager.posts == (denied || same ? 0 : 1), "first availability");
        if (denied) service.onTimeout(1, 1);
        resume.countDown();
        until(() -> released == 1);
        drain();
        require(!DownloadService.state.running && DownloadService.inFlight == null, "stale transfer");
        require(Arrays.equals(denied ? previous : payload, Files.readAllBytes(Ota.ZIP.toPath())), "ZIP changed");
        require(ready == (same && !denied), "incorrect ready alert");
        if (blockedChannel) {
            require(expected.equals(Context.prefs.getString("notified_sha", "")), "lost blocked-channel baseline");
            NotificationManager.channel = original;
        }
        NotificationManager.enabled = true;
        checkUpdate();
        checkUpdate();
        require(NotificationManager.posts == (same ? 0 : 1), "lost or duplicate availability");
        require(jobSha.equals(Context.prefs.getString("notified_sha", "")), "wrong alert digest");
    }

    static class SystemClock {
        static long now = 10000;
        static long elapsedRealtime() { return now; }
    }

    static void progressGate() throws Exception {
        DownloadService service = new DownloadService();
        Ota.Transfer transfer = new Ota.Transfer();
        java.lang.reflect.Field active = DownloadService.class.getDeclaredField("active");
        active.setAccessible(true);
        active.set(service, transfer);
        DownloadService.inFlight = transfer;
        DownloadService.State state = DownloadService.state;
        state.running = true;
        state.phase = "download";
        java.lang.reflect.Method progress = DownloadService.class.getDeclaredMethod(
                "progress", Ota.Transfer.class, String.class, long.class, long.class);
        progress.setAccessible(true);
        // Milliseconds since first callback, completed units, expected cumulative posts.
        // The 499 ms callback must not move the deadline for the next notification.
        long[][] samples = {{0, 1, 1}, {499, 2, 1}, {500, 3, 2}, {501, 4, 2},
                {502, 0, 3}, {503, 5, 3}, {1001, 6, 3}, {1002, 7, 4}, {1003, 10, 5}};
        int[] callbacks = {0};
        DownloadService.listener = () -> callbacks[0]++;
        for (int i = 0; i < samples.length; i++) {
            long[] sample = samples[i];
            SystemClock.now = 10000 + sample[0];
            String phase = i < 4 ? "download" : "verify";
            progress.invoke(service, transfer, phase, sample[1], 10L);
            drain();
            String where = phase + " at " + sample[0] + " ms";
            require(callbacks[0] == i + 1, "missing UI update " + where);
            require(state.phase.equals(phase) && state.done == sample[1] && state.total == 10,
                    "stale UI progress " + where);
            require(NotificationManager.progressPosts == sample[2], "wrong notification count " + where);
        }
    }

    static void channelLocale() {
        Context c = new Context();
        NotificationChannel muted = new NotificationChannel("updates", "Old title", NotificationManager.IMPORTANCE_NONE);
        NotificationManager.channel = muted;
        DownloadService.ensureChannel(c);
        require(NotificationManager.channel == muted && "ota_alert_channel".equals(muted.getName())
                && muted.getImportance() == NotificationManager.IMPORTANCE_NONE && NotificationManager.writes == 1,
                "stale or replaced muted channel");
        Intent locale = new Intent().setAction(Intent.ACTION_LOCALE_CHANGED);
        BootReceiver receiver = new BootReceiver();
        muted.setName("Previous locale");
        receiver.onReceive(c, locale);
        receiver.onReceive(c, locale);
        require(NotificationManager.channel == muted && "ota_alert_channel".equals(muted.getName())
                && NotificationManager.writes == 2, "locale refresh missing or repeated");
        NotificationManager.channel = null;
        receiver.onReceive(c, locale);
        require(NotificationManager.writes == 2, "locale event created an unused channel");
        DownloadService.ensureChannel(c);
        require("updates".equals(NotificationManager.channel.id)
                && NotificationManager.channel.getImportance() == NotificationManager.IMPORTANCE_LOW
                && NotificationManager.writes == 3, "new channel defaults");
        muted.setName("Previous locale");
        NotificationManager.channel = muted;
        NotificationManager.rejectWrite = true;
        DownloadService.ensureChannel(c);
        require(NotificationManager.attempts == 4 && NotificationManager.writes == 3,
                "denied rename should leave the existing channel usable");
        NotificationManager.channel = null;
        try {
            DownloadService.ensureChannel(c);
            throw new AssertionError("initial channel creation failure was hidden");
        } catch (SecurityException expected) {
            // Foreground notification setup still requires an initial channel.
        }
        NotificationManager.rejectWrite = false;
        muted.setName(null);
        NotificationManager.channel = muted;
        DownloadService.ensureChannel(c);
        require("ota_alert_channel".equals(muted.getName()) && NotificationManager.writes == 4,
                "missing channel name was not repaired");
        NotificationManager.channel = null;
    }

    /** What the user reads on the screen, in the dialog and in the notification after each way a download stops. */
    static void screen(String name) throws Exception {
        if (name.equals("screen-install")) {
            MainActivity page = new MainActivity();
            Ota.Meta m = new Ota.Meta();
            m.version = "9.3.198";
            m.variant = "";
            m.sha256 = expected;
            m.size = payload.length;
            page.install(m); // nothing downloaded: the install must be refused
            fireRetry();
            require(AlertDialog.message != null && AlertDialog.message.matches("ota_fail_[a-z]+"),
                    "install dialog shows: " + AlertDialog.message);
            return;
        }
        test = name.equals("screen-network") ? "private-socket" : name.equals("screen-io") ? "private-io" : name;
        boolean pause = name.equals("screen-pause") || name.equals("screen-timeout");
        DownloadService service = new DownloadService();
        service.onStartCommand(accepted(), 0, 1);
        if (name.equals("screen-pause")) service.onStartCommand(new Intent().setAction("cancel"), 0, 2);
        else if (name.equals("screen-timeout")) service.onTimeout(1, 1);
        else {
            until(() -> released == 1);
            drain();
            if (name.equals("screen-network")) {
                fireRetry();
                until(() -> released == 2);
                drain();
            }
        }
        require(!DownloadService.state.running, "still running");
        MainActivity page = new MainActivity();
        page.meta = new Ota.Meta();
        page.meta.version = "9.3.198";
        page.meta.sha256 = expected;
        page.meta.size = payload.length;
        screenMetered = true;
        page.drawAvailable(DownloadService.state);
        String shown = page.body.text, heading = page.title.text;
        boolean failedTitle = heading.startsWith("STR_FOTA_DOWNLOAD_FAIL_TITLE");
        if (name.equals("screen-pause")) {
            require(shown != null && shown.startsWith("STR_FOTA_DOWNLOAD_CONFIRM_MOBILE_WARNING"), "after pause: " + shown);
        } else {
            String key = name.equals("screen-network") ? "STR_DM_CONNECT_FAIL" : name.equals("screen-damaged")
                    ? "ota_fail_damaged" : name.equals("screen-timeout") ? "ota_pause_time_limit" : "ota_fail_other";
            require(key.equals(shown), "screen shows: " + shown);
        }
        require(failedTitle != pause, "title " + heading);
        if (pause) require(!NotificationManager.failed, "pause announced as failure");
        else require(shown.equals(NotificationManager.failure.text), "notification: " + NotificationManager.failure.text);
    }

    static void failurePrivacy(boolean socket) throws Exception {
        test = socket ? "private-socket" : "private-io";
        int start = released;
        DownloadService service = new DownloadService();
        service.onStartCommand(accepted(), 0, 1);
        until(() -> released == start + 1);
        drain();
        if (socket) {
            require(!NotificationManager.failed && delayed != null, "premature connection failure");
            fireRetry();
            until(() -> released == start + 2);
            drain();
        }
        Notification notice = NotificationManager.failure;
        require(NotificationManager.failed && notice != null && !DownloadService.state.running
                && delayed == null && "ota_alert_stopped".equals(notice.title), "missing failure alert");
        require(Log.messages.contains(socket ? SOCKET_DETAIL : IO_DETAIL), "raw detail not logged");
        require((socket ? "STR_DM_CONNECT_FAIL" : "ota_fail_other").equals(reason()), "reason " + reason());
        require((socket ? "STR_DM_CONNECT_FAIL" : "ota_fail_other").equals(notice.text),
                "unexpected failure notification body: " + notice.text);
    }

    static Intent accepted() {
        Ota.Meta offer = new Ota.Meta();
        offer.version = "9.3.198";
        offer.sha256 = expected;
        offer.size = payload.length;
        DownloadService.start(new Context(), offer, test.equals("retry-metered"));
        return requested;
    }

    static Intent requested;
    static volatile boolean unmetered, boundZip, screenMetered;
    static boolean firstOffer;
    static void metering(String name) throws Exception {
        MainActivity page = new MainActivity();
        DownloadService.listener = page::render;
        unmetered = true;
        page.meta = Ota.fetch(page);
        page.render();
        boolean partial = name.equals("meter-after-meta");
        if (partial) {
            Files.write(Ota.PART.toPath(), Arrays.copyOf(payload, prefix));
            Context.prefs.values.put("part_sha", expected);
        }
        page.confirmDownload();
        require(requested != null && AlertDialog.accept == null, "unexpected Wi-Fi prompt");
        if (name.equals("meter-before-service")) unmetered = false;
        boolean redelivery = name.equals("meter-redelivery");
        if (redelivery) requested.putExtra("allowMetered", true);
        new DownloadService().onStartCommand(requested, redelivery ? Service.START_FLAG_REDELIVERY : 0, 1);
        until(() -> released == 1);
        drain();
        if (name.equals("meter-stable") || name.equals("meter-route-change")) {
            require(boundZip && zipRequests == 1 && ready, "ZIP not bound to checked Wi-Fi");
            return;
        }
        require(!unmetered && !zipOpened && zipRequests == 0 && !ready && !DownloadService.state.running,
                name + " without approval zipRequests=" + zipRequests);
        require("download".equals(page.screen), "no way to approve mobile data");
        if (partial) require(Ota.PART.length() == prefix, "lost partial on switch");
        requested = null;
        page.confirmDownload();
        require(AlertDialog.accept != null && requested == null, "approval bypass");
        AlertDialog.accept.accept(null, 1);
        require(requested != null, "missing approved request");
        new DownloadService().onStartCommand(requested, 0, 2);
        until(() -> released == 2);
        drain();
        require(ready && zipRequests == 1 && "install".equals(page.screen), "approved transfer failed");
        if (partial) require(("bytes=" + prefix + "-").equals(lastRange), "lost approved Range");
    }
    static final BlockingQueue<Runnable> ui = new LinkedBlockingQueue<>();
    static void offer(String name) throws Exception {
        MainActivity page = new MainActivity();
        DownloadService.listener = page::render;
        firstOffer = true;
        Ota.Meta a = Ota.fetch(page);
        firstOffer = false;
        Ota.Meta b = Ota.query(new Ota.Transfer());
        page.meta = a;
        page.render();
        require("download".equals(page.screen), "no initial offer");
        if (name.startsWith("offer-install")) {
            Files.write(Ota.ZIP.toPath(), payload);
            Context.prefs.values.put("verified_sha", a.sha256);
            page.confirmInstall();
            require(AlertDialog.title.contains(a.version), "wrong install title");
            if (name.equals("offer-install")) page.meta = b;
            AlertDialog.accept.accept(null, 1);
            page.meta = b;
            Context.prefs.values.put("verified_sha", b.sha256);
            fireRetry();
            require("ota_fail_other".equals(AlertDialog.message)
                    && Log.messages.contains("update not downloaded and verified"), "install switched offers");
            return;
        }
        if (name.equals("offer-stale")) {
            oldResponse = true;
            page.check();
            until(() -> !ui.isEmpty());
            oldResponse = false;
            page.meta = a;
        }
        page.confirmDownload();
        require(AlertDialog.message.contains(Long.toString(a.size)), "wrong mobile quote");
        if (name.equals("offer-dialog")) page.meta = b;
        AlertDialog.accept.accept(null, 1);
        require(requested != null, "service not requested");
        boolean local = name.equals("offer-local") || name.equals("offer-rehash");
        if (name.equals("offer-ready") || local) {
            Files.write(Ota.ZIP.toPath(), payload);
            if (!name.equals("offer-rehash")) Context.prefs.values.put("verified_sha", b.sha256);
            if (local) page.meta = Ota.Meta.parse("old"); // Only a service outcome can replace this.
        }
        if (name.equals("offer-redelivery")) unmetered = true;
        if (name.equals("offer-pause")) {
            Files.write(Ota.PART.toPath(), Arrays.copyOf(payload, prefix));
            Context.prefs.values.put("part_sha", a.sha256);
        }
        if (name.equals("offer-detached")) DownloadService.detachUi();
        DownloadService first = new DownloadService();
        first.onStartCommand(name.equals("offer-missing") ? new Intent() : requested,
                unmetered ? Service.START_FLAG_REDELIVERY : 0, 1);
        until(() -> released == 1);
        drain();
        if (local) {
            require("install".equals(page.screen) && Ota.readyFor(page, page.meta) && !zipOpened
                    && zipRequests == 0, "missing local completion");
            return;
        }
        if (name.equals("offer-detached")) {
            DownloadService.listener = page::render;
            page.render();
        }
        if (name.equals("offer-pause")) {
            require(Ota.reusableBytes(page, a) == prefix, "lost paused A before consent");
        }
        if (name.equals("offer-retry")) {
            require(delayed != null, "missing retry");
            expected = "d".repeat(64);
            unmetered = true;
            fireRetry();
            until(() -> released == 2);
            drain();
            require(responses == 1 && zipRequests == 0 && !ready && !DownloadService.state.running
                    && expected.equals(page.meta.sha256), "retry switched offers");
            return;
        }
        if (!name.equals("offer-same") && !name.equals("offer-url")) {
            require(!zipOpened && zipRequests == 0 && !ready && !DownloadService.state.running,
                    "transferred unapproved package");
            require(page.meta.sha256.equals(b.sha256) && page.meta.size == b.size
                    && page.meta.version.equals(b.version), "replacement missing");
            if (name.equals("offer-ready")) {
                require("install".equals(page.screen), "ready B hidden");
                return;
            }
            require("download".equals(page.screen), "cannot accept replacement");
            unmetered = false;
            AlertDialog.accept = null;
            page.confirmDownload();
            require(AlertDialog.message.contains(Long.toString(b.size)), "replacement quote");
            AlertDialog.accept.accept(null, 1);
            new DownloadService().onStartCommand(requested, 0, 2);
            until(() -> released == 2);
            drain();
        }
        if (name.equals("offer-stale")) ui.remove().run();
        require("install".equals(page.screen) && ready && zipRequests == 1
                && Ota.readyFor(page, page.meta) && Ota.cached(page).sha256.equals(expected),
                "completion did not show verified B");
    }

    static void reopen(String name) throws Exception {
        test = "private-io";
        if (!name.equals("reopen-empty"))
            Context.prefs.values.put("meta", name.substring("reopen-".length()));
        new DownloadService().onStartCommand(accepted(), 0, 1);
        until(() -> released == 1); // metadata failed, completion still queued
        MainActivity page = new MainActivity();
        page.meta = Ota.cached(page);
        boolean available = name.equals("reopen-new");
        require((page.meta != null) == (available || name.equals("reopen-old")), "cache fixture");
        require(DownloadService.state.running, "service already stopped");
        page.check();
        DownloadService.listener = page::render;
        page.render();
        require("progress".equals(page.screen), "lost progress");
        drain();
        require(reason() != null && !DownloadService.state.running, "not failed");
        require((available ? "download" : "ERROR").equals(page.screen), "unverified " + page.screen);

        // A later successful check can still confirm the installed release.
        test = "normal";
        Build.DISPLAY = "a52sxq_OneUI9.3.198.20261201";
        page.check();
        until(() -> !ui.isEmpty());
        ui.remove().run();
        require("LATEST".equals(page.screen), "lost confirmed latest");
        test = "private-io";
        page.check();
        until(() -> !ui.isEmpty());
        ui.remove().run();
        require("ERROR".equals(page.screen), "failed check retained latest");
    }

    /**
     * Which build runs is not known, so no answer of the server can be judged: nothing is offered, confirmed as the
     * latest, installed or deleted, and the daily check runs again.
     */
    static void unreadableVariant() throws Exception {
        require(Ota.VARIANT == null, "fixture");
        Context.prefs.values.put("meta", "new"); // from a check that could read it
        Files.write(Ota.ZIP.toPath(), payload);
        Files.write(Ota.PART.toPath(), new byte[] {1, 2, 3});
        Context.prefs.values.put("verified_sha", expected);
        Context.prefs.values.put("part_sha", "0".repeat(64));
        Context.prefs.values.put("part_version", "9.3.1");
        Map<String, String> before = new HashMap<>(Context.prefs.values);

        checkUpdate(true);
        require(NotificationManager.posts == 0, "daily check announced an update");
        MainActivity page = new MainActivity();
        page.meta = Ota.cached(page);
        require(page.meta != null && !page.meta.offerable() && !Ota.readyFor(page, page.meta), "offered without a variant");
        page.check();
        until(() -> !ui.isEmpty());
        ui.remove().run();
        require("ERROR".equals(page.screen) && page.checkFailed == Ota.Reason.OTHER, "manual check showed " + page.screen);
        try {
            Ota.installAndReboot(page, Ota.cached(page));
            throw new AssertionError("installed without a variant");
        } catch (IllegalStateException refused) {
            require(refused.getMessage().contains("not downloaded and verified"), refused.getMessage());
        }
        require(!Ota.ORS.exists(), "queued without a variant");

        // A download accepted earlier and only now reaching the service.
        DownloadService.listener = page::render;
        new DownloadService().onStartCommand(accepted(), 0, 1);
        until(() -> released == 1);
        drain();
        require(zipRequests == 0 && DownloadService.state.error == Ota.Reason.OTHER, zipRequests + " ZIP requests, reason " + reason());
        require("ERROR".equals(page.screen), "queued download showed " + page.screen);
        require(Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())) && Ota.PART.length() == 3, "deleted a download");
        for (String key : before.keySet())
            require(before.get(key).equals(Context.prefs.values.get(key)), "changed the record " + key);
        require(!Context.prefs.contains("checked"), "recorded a good check");
    }

    /** Every path to an update, with the variant of the running and of the offered build from the environment. */
    static void variant() throws Exception {
        boolean offered = Boolean.parseBoolean(System.getenv("EXPECT_OFFER"));
        resume.countDown(); // job- fixtures gate the digest; nothing here needs to interleave
        if ("unreadable".equals(System.getenv("RUNNING_VARIANT"))) { unreadableVariant(); return; }
        checkUpdate();
        require(NotificationManager.posts == (offered ? 1 : 0), "daily check announced " + NotificationManager.posts);
        MainActivity page = new MainActivity();
        page.check();
        until(() -> !ui.isEmpty());
        ui.remove().run();
        require((offered ? "download" : "LATEST").equals(page.screen), "manual check showed " + page.screen);

        // A download finished before this updater knew about variants.
        Files.write(Ota.ZIP.toPath(), payload);
        Context.prefs.values.put("verified_sha", expected);
        page.render();
        require((offered ? "install" : "LATEST").equals(page.screen), "finished download showed " + page.screen);
        require(Ota.readyFor(page, page.meta) == offered, "wrong ready state");
        if (!offered) {
            try {
                Ota.installAndReboot(page, page.meta);
                throw new AssertionError("installed another variant");
            } catch (IllegalStateException refused) {
                require(refused.getMessage().contains("not downloaded and verified"), refused.getMessage());
            }
            require(!Ota.ORS.exists(), "queued another variant");
        }

        // A download accepted earlier and only now reaching the service.
        Files.delete(Ota.ZIP.toPath());
        Context.prefs.values.remove("verified_sha");
        DownloadService.listener = page::render;
        new DownloadService().onStartCommand(accepted(), 0, 1);
        until(() -> released == 1);
        drain();
        require(zipRequests == (offered ? 1 : 0), "ZIP requests " + zipRequests);
        require(reason() == null && !NotificationManager.failed,
                "error shown: " + reason());
        require((offered ? "install" : "LATEST").equals(page.screen), "queued download showed " + page.screen);
    }

    /** BOOT_COMPLETED never came: the first way into the updater finishes the old job, and says so once. */
    static void missedBoot(String entry) throws Exception {
        resume.countDown();
        for (String[] value : new String[][] {{"installing", "9.3.198"}, {"install_boot", "1"},
                {"install_build", Build.DISPLAY}, {"install_state", "queued"}})
            Context.prefs.values.put(value[0], value[1]);
        if (entry.equals("screen")) new MainActivity().check();
        else if (entry.equals("daily")) new CheckJobService().onStartJob(new JobParameters());
        else new DownloadService().onStartCommand(new Intent(), 0, 1);
        until(() -> { drain(); return NotificationManager.results > 0; });
        require(!Context.prefs.contains("installing") && Context.prefs.values.get("result").startsWith("fail:"),
                "the old job still blocks downloads");
        new BootReceiver().onReceive(new Context(), new Intent().setAction(Intent.ACTION_BOOT_COMPLETED));
        for (Thread t : Thread.getAllStackTraces().keySet()) if (t.getName().equals("ota-boot")) t.join(4000);
        new MainActivity().check();
        Thread.sleep(300);
        drain();
        require(NotificationManager.results == 1, "result announced " + NotificationManager.results + " times");
        System.exit(0); // the download worker is still alive
    }

    /** Each way into the updater, as the system user or (SECOND_USER) as another account. */
    static void user() throws Exception {
        resume.countDown(); // job- fixtures gate the digest
        boolean system = System.getenv("SECOND_USER") == null;
        List<String> wrong = new ArrayList<>();

        MainActivity page = new MainActivity();
        page.onCreate(null);
        if (page.shown != system || page.finished == system) wrong.add("activity");

        Context.scheduler.pending = new JobInfo(CheckJobService.JOB); // left by an older version
        new BootReceiver().onReceive(new Context(), new Intent().setAction(Intent.ACTION_BOOT_COMPLETED));
        for (Thread t : Thread.getAllStackTraces().keySet()) if (t.getName().equals("ota-boot")) t.join(4000);
        if ((Context.scheduler.pending != null) != system) wrong.add("boot schedule");

        Context.scheduler.pending = new JobInfo(CheckJobService.JOB);
        int finished = JobService.finishes;
        boolean started = new CheckJobService().onStartJob(new JobParameters());
        if (started) until(() -> { drain(); return JobService.finishes > finished; });
        if (started != system || (Context.scheduler.pending != null) != system) wrong.add("job");

        Ota.Meta offer = Ota.Meta.parse("new");
        boolean queried = true;
        try { Ota.query(new Ota.Transfer()); } catch (IOException refused) { queried = false; }
        if (queried != system || metadataOpened != system) wrong.add("check");

        requested = null;
        DownloadService.start(new Context(), offer, false);
        if ((requested != null) != system) wrong.add("start");

        DownloadService service = new DownloadService();
        service.onStartCommand(new Intent().putExtra("accepted", offer.identity()), 0, 1); // redelivered
        if (system) {
            until(() -> released == 1);
            drain();
        }
        if (zipRequests != (system ? 1 : 0) || DownloadService.state.running || service.stops != 1
                || service.foreground) wrong.add("service");

        if (!system) {
            Files.write(Ota.ZIP.toPath(), payload);
            Context.prefs.values.put("verified_sha", expected);
            try {
                Ota.installAndReboot(page, offer);
                wrong.add("install");
            } catch (IllegalStateException refused) {
                if (!refused.getMessage().equals("not the system user")) wrong.add("install: " + refused.getMessage());
            } catch (Exception | AssertionError reached) {
                wrong.add("install: " + reached);
            }
            if (Ota.ORS.exists()) wrong.add("queued");
        }
        require(wrong.isEmpty(), (system ? "system user: " : "second user: ") + wrong);
    }

    /** A download of the right size or a partial one that only its own account may open. */
    static void unreadable(File file, byte[] left, String receipt) throws Exception {
        resume.countDown(); // job- fixtures gate the digest
        Files.write(file.toPath(), left);
        Context.prefs.values.put(receipt, expected);
        require(file.setReadable(false, false) && file.setWritable(false, false) && !file.canRead(), "fixture");
        DownloadService service = new DownloadService();
        service.onStartCommand(accepted(), 0, 1);
        until(() -> released == 1);
        drain();
        require(reason() == null, "owner blocked: " + reason());
        require(zipRequests == 1 && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "not replaced");
    }

    static void queueInstall(Path receipt) throws Exception {
        Context.prefs.values.put("installing", "9.3.197");
        java.lang.reflect.Method script = Ota.class.getDeclaredMethod("script");
        script.setAccessible(true);
        Files.writeString(Ota.ORS.toPath(), (String) script.invoke(null));
        Files.createLink(receipt, Ota.ORS.toPath());
    }

    static void run(String name) throws Exception {
        test = name;
        if (name.equals("redelivered")) channelLocale();
        if (name.equals("progress-gate")) { progressGate(); return; }
        new Random(7).nextBytes(payload);
        StringBuilder hex = new StringBuilder();
        for (byte b : MessageDigest.getInstance("SHA-256").digest(payload)) hex.append(String.format("%02x", b));
        expected = name.equals("hash-mismatch") || name.equals("screen-damaged") ? "0".repeat(64) : hex.toString();
        if (name.equals("hash-timeout") || name.startsWith("job-") || name.startsWith("replay-")) {
            Provider provider = new Provider("fixture", "1", "gated digest") {};
            provider.put("MessageDigest.SHA-256", SlowDigest.class.getName());
            Security.insertProviderAt(provider, 1);
        }
        URL.setURLStreamHandlerFactory(protocol -> new URLStreamHandler() {
            protected URLConnection openConnection(URL u) { return new Connection(u); }
        });
        Files.createDirectory(Ota.DIR.toPath());
        byte[] previous = "previous verified zip".getBytes();
        Files.write(Ota.ZIP.toPath(), previous);
        if (name.startsWith("screen-recheck-")) { recheck(name.substring("screen-recheck-".length())); return; }
        if (name.equals("job-outdated-part")) { outdatedPart(); return; }
        if (name.startsWith("screen-")) { screen(name); return; }
        if (name.equals("job-variant")) { variant(); return; }
        if (name.equals("job-user")) { user(); return; }
        if (name.startsWith("job-missed-")) { missedBoot(name.substring("job-missed-".length())); return; }
        if (name.equals("job-unreadable-zip")) { unreadable(Ota.ZIP, new byte[payload.length], "verified_sha"); return; }
        if (name.equals("job-unreadable-part")) { unreadable(Ota.PART, new byte[prefix], "part_sha"); return; }
        if (name.startsWith("reopen-")) { reopen(name); return; }
        if (name.startsWith("meter-")) { metering(name); return; }
        if (name.startsWith("offer-")) { offer(name); return; }
        if (name.startsWith("lost-")) { lost(name); return; }
        if (name.equals("state-illegal")) { illegal(); return; }
        if (name.equals("state-superseded")) { superseded(); return; }
        if (name.equals("state-full")) { full(); return; }
        if (name.equals("state-repair")) { repair(); return; }
        if (name.startsWith("folder-")) { folder(name.substring("folder-".length())); return; }
        if (name.startsWith("state-sweep-")) { CrashSweep.run(name.substring("state-sweep-".length())); return; }
        if (name.startsWith("state-")) { states(name.substring("state-".length())); return; }
        if (name.equals("stop-before-delivery")) {
            CheckJobService job = new CheckJobService();
            JobParameters params = new JobParameters();
            require(job.onStartJob(params), "job did not start");
            until(() -> !main.isEmpty());
            require(job.onStopJob(new JobParameters(params.getJobId())), "job not stopped");
            drain();
            require(JobService.finishes == 0 && !Context.prefs.contains("meta")
                    && !Context.prefs.contains("checked"), "undelivered job published");
            // Leave another stopped callback queued across a restart of the same job.
            require(job.onStartJob(params), "second job did not start");
            until(() -> !main.isEmpty());
            require(job.onStopJob(new JobParameters(params.getJobId())), "second job not stopped");
            oldResponse = true; // Active jobs may still publish an intentional server rollback.
            require(job.onStartJob(params), "replacement job did not start");
            job.onStopJob(new JobParameters(CheckJobService.JOB + 1));
            until(() -> { drain(); return JobService.finishes > 0; });
            require(JobService.finishes == 1 && !JobService.retry, "wrong replacement completion");
            require("old".equals(Context.prefs.values.get("meta")) && Context.prefs.contains("checked"), "live job lost");
            return;
        }
        if (name.startsWith("stopped-") || name.startsWith("rollback-")) {
            CheckJobService job = new CheckJobService();
            boolean stopped = name.startsWith("stopped-");
            if (stopped) {
                oldResponse = true;
                JobParameters params = new JobParameters();
                require(job.onStartJob(params), "job did not start");
                await(blocked);
                require(job.onStopJob(new JobParameters(params.getJobId())), "job not stopped");
                oldResponse = false;
            }
            new DownloadService().onStartCommand(accepted(), 0, 1);
            until(() -> released == 1);
            drain();
            boolean partial = name.endsWith("-partial");
            Path file = (partial ? Ota.PART : Ota.ZIP).toPath();
            byte[] saved = Arrays.copyOf(payload, partial ? prefix : payload.length);
            require(Arrays.equals(saved, Files.readAllBytes(file)), "fixture download failed");
            if (stopped) {
                Context.prefs.values.put("checked", "123");
                resume.countDown();
                until(() -> !main.isEmpty());
                drain();
                require(JobService.finishes == 0, "stopped job finished");
            } else {
                oldResponse = true;
                Ota.fetch(job);
                require("old".equals(Context.prefs.values.get("meta")), "rollback ignored");
            }
            Ota.cleanup(job);
            require(Files.exists(file) && Arrays.equals(saved, Files.readAllBytes(file)), "boot discarded newer download");
            require(expected.equals(Context.prefs.values.get(partial ? "part_sha" : "verified_sha")), "lost digest");
            if (stopped) require("9.3.198".equals(Ota.cached(job).version)
                    && "123".equals(Context.prefs.values.get("checked")), "stale job published");
            Build.DISPLAY = "a52sxq_OneUI9.3.198.20261201";
            Ota.cleanup(job);
            require(!Files.exists(file), "installed download retained");
            return;
        }
        if (name.startsWith("boot-")) {
            Context owner = new Context();
            boolean partial = name.endsWith("-part");
            byte[] saved = Arrays.copyOf(payload, partial ? prefix : payload.length);
            if (name.equals("boot-damaged")) saved[0] ^= 1;
            Path path = (partial ? Ota.PART : Ota.ZIP).toPath();
            Files.write(path, saved);
            Context.prefs.values.put(partial ? "part_sha" : "verified_sha", expected);
            if (name.equals("boot-stale-part")) Context.prefs.values.put("part_sha", "old");
            if (name.equals("boot-invalid-part")) Context.prefs.values.put("meta", "invalid");
            if (name.equals("boot-bad-version")) Context.prefs.values.put("meta", "bad-version");
            if (name.equals("boot-wrong-type")) Context.prefs.values.put("meta", "wrong-type");
            Ota.cleanup(owner);
            require(Files.exists(path) && Arrays.equals(saved, Files.readAllBytes(path)), "lost download on boot");
            require(!Context.prefs.contains("verified_sha"), "unchecked ZIP still ready");
        }
        if (name.startsWith("disk-")) {
            int length = name.equals("disk-prefix") ? prefix : payload.length;
            byte[] damaged = Arrays.copyOf(payload, length);
            damaged[length-1] ^= 1;
            Files.write(Ota.PART.toPath(), damaged);
            Context.prefs.values.put("part_sha", expected);
        }
        boolean invalid = name.startsWith("short") || name.startsWith("wrong-") || name.equals("missing-range");
        if (name.startsWith("space-")) Files.deleteIfExists(Ota.ZIP.toPath());
        if (invalid || name.equals("space-resume") || name.equals("redelivered") || name.startsWith("http-") || name.startsWith("range-stop-") || name.equals("mixed-case") || name.equals("extra-resume")) {
            Files.write(Ota.PART.toPath(), Arrays.copyOf(payload,prefix));
            Context.prefs.values.put("part_sha", expected);
        }
        if (name.equals("replaced-range") || name.startsWith("replay-")) {
            Files.write(Ota.PART.toPath(), new byte[prefix]);
            Context.prefs.values.put("part_sha", expected);
        }
        switch (name) {
            case "stale-build-part":
                Files.write(Ota.PART.toPath(), new byte[prefix]);
                Context.prefs.values.put("part_sha", "old");
                break;
            case "oversized-part":
                Files.write(Ota.PART.toPath(), Arrays.copyOf(payload, payload.length + 1));
                Context.prefs.values.put("part_sha", expected);
                break;
            case "complete-part":
                Files.write(Ota.PART.toPath(), payload);
                Context.prefs.values.put("part_sha", expected);
                break;
        }
        if (name.startsWith("job-legacy")) Build.DISPLAY = "a52sxq_OneUI9.3.195.20261201";
        String announced = name.startsWith("job-legacy") ? "9.3.197" : name.equals("newer-alert") ? "9.3.199"
                : name.equals("unknown-alert") ? "preview" : name.startsWith("older-") ? "9.3.99" : "9.3.198";
        Context.prefs.values.put("notified", announced);
        Context icons = new Context();
        require(DownloadService.updateIcon(icons, false) == 101, "download icon");
        require(DownloadService.updateIcon(icons, true) == 102, "ready icon");
        icons.resources.missing = true;
        require(DownloadService.updateIcon(icons, false) == 11, "download fallback");
        require(DownloadService.updateIcon(icons, true) == 12, "ready fallback");
        String replacement = (expected.startsWith("0") ? "1" : "0") + expected.substring(1);
        require(!replacement.equals(expected), "fixture digest collision");
        if (name.equals("prior-alert") || name.startsWith("older-")) Context.prefs.values.put("notified_sha", replacement);
        if (name.equals("job-disk-change") || name.equals("job-disk-same")) {
            // Legacy version-only notification with a verified ZIP already on disk.
            Files.write(Ota.ZIP.toPath(), payload);
            Context.prefs.values.put("verified_sha", expected);
            require(!Context.prefs.values.containsKey("notified_sha"), "unexpected alert digest");
            jobSha = expected;
            checkUpdate();
            require(NotificationManager.posts == 0, "verified package announced");
            boolean changed = name.equals("job-disk-change");
            jobSha = changed ? replacement : expected;
            for (int i = 0; i < 2; i++) {
                checkUpdate();
                require(NotificationManager.posts == (changed ? 1 : 0), "lost or duplicate disk availability");
                require(jobSha.equals(Context.prefs.getString("notified_sha", "")), "wrong disk alert digest");
            }
            require(expected.equals(Context.prefs.getString("verified_sha", "")), "verified digest changed");
            require(Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "verified ZIP changed");
            require(!zipOpened && DownloadService.inFlight == null, "unexpected transfer");
            return;
        }
        if (name.startsWith("job-late-local")) {
            Files.write(Ota.ZIP.toPath(), payload);
            Context.prefs.values.put("verified_sha", expected);
        }
        boolean queued = name.endsWith("-queued");
        Path receipt = Path.of("k4-update-script");
        String oldSha = null;
        if (queued) {
            Build.DISPLAY = "a52sxq_OneUI9.3.196.20261201";
            if (name.equals("rehash-queued")) {
                previous = payload;
                Files.write(Ota.ZIP.toPath(), previous);
            }
            oldSha = Ota.sha256(Ota.ZIP, null);
            Context.prefs.edit().putString("verified_sha", oldSha)
                    .putString("verified_version", "9.3.197").apply();
            if (name.equals("rehash-queued")) {
                // A missing digest triggers verification of the existing ZIP in place.
                Context.prefs.values.remove("verified_sha");
                oldSha = "";
            }
            if (name.equals("tight-queued")) Context.prefs.values.put("installing", "9.3.197");
            else if (!name.equals("roomy-queued")) queueInstall(receipt);
            if (name.equals("script-queued")) Context.prefs.values.remove("installing");
        }
        if (name.equals("after-rename")) {
            Files.write(Ota.PART.toPath(), payload);
            Context.prefs.values.put("part_sha", expected);
            Files.move(Ota.PART.toPath(), Ota.ZIP.toPath(), StandardCopyOption.REPLACE_EXISTING);
            // Restart with only the old verified receipt, as after process death.
            Context.prefs.values.put("verified_sha", "old");
        }
        DownloadService first = new DownloadService();
        int restart = first.onStartCommand(accepted(), name.equals("redelivered") ? Service.START_FLAG_REDELIVERY : 0, 1);
        if (name.startsWith("job-")) {
            checkDuringTransfer(first, name, replacement, previous);
            return;
        }
        if (name.equals("normal")) first.onStartCommand(accepted(), 0, 2);
        boolean timeout = name.endsWith("timeout"), retry = name.equals("pause-resume");
        if (timeout || retry || name.startsWith("range-stop-") || name.startsWith("replay-") || name.startsWith("parse-") || name.startsWith("stream-") || name.startsWith("zipstream-")) {
            if (name.equals("publication-timeout")) until(() -> released == 1); // verified result queued for main
            else await(blocked);
            if (name.equals("publication-timeout") || name.equals("metadata-timeout"))
                DownloadService.inFlight.deferredCheck = true;
            if (timeout) first.onTimeout(1, 1);
            else first.onStartCommand(new Intent().setAction("cancel"), 0, 2);
            require(first.stops == 1 && !first.foreground && !DownloadService.state.running, "service still running");
            require(first.stopId == (timeout ? 1 : 2), "stop must target the last delivered start");
            if (name.equals("publication-timeout"))
                require(expected.equals(Context.prefs.getString("notified_sha", "")), "lost late digest");
            if (name.equals("metadata-timeout"))
                require(!Context.prefs.values.containsKey("notified_sha"), "guessed digest");
            String reason = reason();
            require(java.util.Objects.equals(reason, timeout ? "ota_pause_time_limit" : null), "pause reason " + reason);
            if (name.startsWith("range-stop-")) {
                resume.countDown();
                until(() -> released == 1);
                drain();
                require(("bytes=" + prefix + "-").equals(lastRange), "wrong resume request");
                require(Arrays.equals(Arrays.copyOf(payload,prefix), Files.readAllBytes(Ota.PART.toPath())), "lost prefix");
                require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost ZIP");
                require(java.util.Objects.equals(reason, reason()) && !ready, "late publication");
                require(!zipOpened, "opened ZIP after cancellation");
                return;
            }
            if (name.startsWith("parse-") || name.startsWith("stream-") || name.startsWith("zipstream-")) {
                Context.prefs.values.put("meta", "newer result");
                Context.prefs.values.put("checked", "123");
                resume.countDown();
                until(() -> released == 1);
                drain();
                require(!lateRead, "read after cancellation");
                require("newer result".equals(Context.prefs.values.get("meta")), "late metadata overwrite");
                require("123".equals(Context.prefs.values.get("checked")), "late check timestamp");
                require(java.util.Objects.equals(reason, reason()) && !ready && !Ota.PART.exists(), "late download");
                require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost ZIP");
                return;
            }
            if (retry || name.equals("metadata-timeout")) await(disconnectEntered);
            if (retry) {
                require(Ota.PART.length() == prefix, "lost partial");
                first.onDestroy();
                DownloadService second = new DownloadService();
                second.onStartCommand(accepted(), 0, 3);
                require(second.foreground && DownloadService.state.running, "successor did not start");
                require(acquired == 1, "overlapping writers");
            }
            if (name.startsWith("replay-")) {
                resume.countDown();
                until(() -> released == 1);
                drain();
                if (name.startsWith("replay-read-")) require(replayReads == 1, "second read after cancellation");
                require(!ready && notifications == 0 && java.util.Objects.equals(reason, reason()), "late completion");
                require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost ZIP");
                require(!Files.exists(Ota.DIR.toPath().resolve("update.zip.replay")), "staging leak");
                boolean conflict = !name.startsWith("replay-read-");
                // Without a conflict the part is untouched; the damaged one was repaired in place and stays complete.
                require(Arrays.equals(conflict ? payload : new byte[prefix], Files.readAllBytes(Ota.PART.toPath())), "part after pause");
                if (conflict) {
                    new DownloadService().onStartCommand(accepted(), 0, 3);
                    until(() -> released == 2);
                    drain();
                    require(ready && zipRequests == 1 && Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "repair lost");
                }
                return;
            }
            disconnectReleased.countDown();
            if (name.equals("hash-timeout")) resume.countDown();
            until(() -> released == (retry ? 2 : 1));
            drain();
            if (timeout) {
                if (name.equals("metadata-timeout")) require(!metadataOpened, "opened metadata stream after timeout");
                require(first.stops == 1 && !ready && notifications == 0 && staleProgress == 0, "stale notification or cleanup");
                require(java.util.Objects.equals(reason, reason()), "worker overwrote timeout");
                require(!Context.prefs.values.containsKey("verified_sha"), "published canceled hash");
                require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "replaced previous zip");
                if (!name.equals("metadata-timeout")) require(Ota.PART.length() == payload.length, "lost partial");
                if (name.equals("hash-timeout")) require(hashes == 1, "hashed remaining blocks after timeout");
                return;
            }
            require(("bytes=" + prefix + "-").equals(lastRange), "did not resume remaining range");
        } else {
            until(() -> released == 1);
            if (name.equals("normal") || name.endsWith("-alert")) {
                require(DownloadService.inFlight != null &&
                        expected.equals(DownloadService.inFlight.downloadSha), "missing active digest " + name);
            }
            // Install can be queued after transfer but before its main-thread callback.
            if (name.equals("roomy-queued")) queueInstall(receipt);
            // Change the announced package while verified() waits on the main queue.
            if (name.equals("replacement-alert")) Context.prefs.values.put("notified_sha", replacement);
            if (name.equals("older-rollback-alert")) {
                // A new announcement can reuse the digest of a previously advertised package.
                announced = "9.3.98";
                Context.prefs.values.put("notified", announced);
            }
            if (name.equals("matching-alert")) Context.prefs.values.put("notified_sha", expected);
            drain();
        }
        if (name.startsWith("retry-")) {
            require(delayed != null && DownloadService.state.running, "no automatic retry");
            require(restart == Service.START_REDELIVER_INTENT, "system kill loses download");
            if (name.equals("retry-stop")) {
                first.onStartCommand(new Intent().setAction("cancel"), 0, 2);
                require(delayed == null && !DownloadService.state.running && responses == 1, "retry after pause");
            } else {
                fireRetry();
                if (name.equals("retry-metered")) {
                    require(responses == 1 && NotificationManager.failed && !DownloadService.state.running, "metered retry");
                    return;
                }
                until(() -> released == 2);
                drain();
                require(responses == 2 && delayed == null && !DownloadService.state.running
                        && NotificationManager.failed, "missing final failure or unbounded retry");
                require("STR_DM_CONNECT_FAIL".equals(NotificationManager.failure.text)
                        && Log.messages.contains("Server answered 503."), "missing server status");
                failurePrivacy(true);
                failurePrivacy(false);
            }
            return;
        }
        if (name.equals("removed-build") || name.equals("eof-response")) {
            String message = name.equals("removed-build") ? "ota_fail_replaced" : "STR_DM_CONNECT_FAIL";
            require(!ready && notifications == 0 && reason().contains(message), "wrong error " + reason());
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost previous ZIP");
            if (name.equals("eof-response")) {
                require(Ota.PART.length() == prefix, "lost partial on EOF");
                fireRetry();
                until(() -> released == 2);
                drain();
                require(("bytes=" + prefix + "-").equals(lastRange), "wrong retry range");
            }
        }
        if (name.equals("removed-build")) {
            require(!DownloadService.state.running && Service.stoppedForeground, "service did not stop");
            require(reason().equals(NotificationManager.failure.text), "lost replacement advice");
            return;
        }
        if (name.equals("complete-part")) require(zipRequests == 0, "redownloaded complete part");
        if (name.equals("stale-build-part") || name.equals("oversized-part"))
            require(zipRequests == 1 && lastRange == null, "resumed invalid partial");
        if (name.equals("http-503") || name.equals("rotate-build") || name.equals("eof-retry"))
            require(DownloadService.state.running && delayed != null && first.foreground, "missing foreground retry");
        else require(!DownloadService.state.running && Service.stoppedForeground, "service did not stop");
        if (name.startsWith("disk-")) {
            boolean suffix = name.equals("disk-prefix");
            require(responses == (suffix ? 1 : 0) && zipOpened == suffix, "unexpected ZIP request");
            if (suffix) require(("bytes=" + prefix + "-").equals(lastRange), "wrong suffix");
            require(reason().equals("ota_fail_damaged") && !Ota.PART.exists(), "damaged partial retained");
            require(!ready && notifications == 0 && !Context.prefs.values.containsKey("verified_sha"), "premature ready");
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost old ZIP");
            first.onDestroy();
            zipOpened = false;
            new DownloadService().onStartCommand(accepted(), 0, 2);
            until(() -> released == 2);
            drain();
            require(responses == (suffix ? 2 : 1) && zipOpened && lastRange == null, "retry did not start fresh");
        }
        if (name.startsWith("http-")) {
            boolean gone = name.equals("http-404");
            require((gone ? "ota_fail_replaced" : "STR_DM_CONNECT_FAIL").equals(reason())
                    && Log.messages.contains(gone ? "The build was replaced on the server. Check again."
                            : "Server answered " + name.substring(5) + "."), "wrong error " + reason());
            require(!zipOpened && !ready && notifications == 0 && responses == 1, "read or published error body");
            require(("bytes=" + prefix + "-").equals(lastRange), "wrong first range");
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost old ZIP");
            require(Arrays.equals(Arrays.copyOf(payload,prefix), Files.readAllBytes(Ota.PART.toPath())), "lost prefix");
            require(expected.equals(Context.prefs.values.get("part_sha")), "lost resume digest");
            lastRange = null;
            if (name.equals("http-503")) {
                fireRetry();
            } else {
                first.onDestroy();
                new DownloadService().onStartCommand(accepted(), 0, 2);
            }
            until(() -> released == 2);
            drain();
            require(responses == 2 && zipOpened && ("bytes=" + prefix + "-").equals(lastRange), "failed suffix retry");
        }
        if (name.equals("rotate-build")) {
            require(reason().equals("STR_DM_CONNECT_FAIL") && !ready && notifications == 0, "missing interruption");
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "old ZIP changed");
            require(Arrays.equals(Arrays.copyOf(payload,prefix+17), Files.readAllBytes(Ota.PART.toPath())), "wrong prefix");
            require(expected.equals(Context.prefs.values.get("part_sha")), "wrong initial digest");
            first.onDestroy();
            new Random(8).nextBytes(payload);
            hex.setLength(0);
            for (byte b : MessageDigest.getInstance("SHA-256").digest(payload)) hex.append(String.format("%02x", b));
            expected = hex.toString();
            require(!expected.equals(Context.prefs.values.get("part_sha")), "unchanged digest");
            new DownloadService().onStartCommand(accepted(), 0, 2);
            until(() -> released == 2);
            drain();
            require(responses == 2 && lastRange == null, "stale range reused");
        }
        if (name.equals("eof-retry")) {
            DownloadService current = first;
            require(lastRange == null, "unexpected fresh range");
            for (int attempt = 1; attempt <= 2; attempt++) {
                int bytes = attempt == 1 ? prefix + 17 : prefix * 2 + 48;
                require(responses == attempt && !ready && notifications == 0, "premature notification");
                require(reason().equals("STR_DM_CONNECT_FAIL"), "missing retry message");
                require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost old ZIP");
                require(Arrays.equals(Arrays.copyOf(payload, bytes), Files.readAllBytes(Ota.PART.toPath())), "wrong prefix");
                current.onDestroy();
                current = new DownloadService();
                current.onStartCommand(accepted(), 0, attempt + 1);
                int target = attempt + 1;
                until(() -> released == target);
                drain();
                require(("bytes=" + bytes + "-").equals(lastRange), "wrong retry range");
                System.out.println("retry " + attempt + " " + lastRange);
            }
            require(responses == 3 && !DownloadService.state.running, "incomplete retry");
        }
        if (name.equals("normal")) require(first.stopId == 2 && acquired == 1, "duplicate start");
        if (name.startsWith("short")) {
            require(("bytes="+prefix+"-").equals(lastRange), "missing resume range");
            require(reason().equals("STR_DM_CONNECT_FAIL"), "short response read");
        }
        if (invalid) {
            require(!ready && notifications==0 && reason()!=null, "bad range accepted");
            require(Arrays.equals(previous,Files.readAllBytes(Ota.ZIP.toPath())), "lost previous ZIP");
            require(Ota.PART.exists() && Arrays.equals(Arrays.copyOf(payload,prefix),Files.readAllBytes(Ota.PART.toPath())), "lost valid prefix");
            return;
        }
        if (queued) {
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost queued ZIP");
            if (name.equals("tight-queued")) require(!Ota.ORS.exists(), "unexpected recovery script");
            else require(Files.isSameFile(receipt, Ota.ORS.toPath()), "lost queued job");
            String pending = name.equals("script-queued") ? "" : "9.3.197";
            require(pending.equals(Context.prefs.getString("installing", "")), "changed pending install");
            require(oldSha.equals(Context.prefs.getString("verified_sha", ""))
                    && "9.3.197".equals(Context.prefs.getString("verified_version", "")), "lost verification");
            require(!ready && reason() != null, "reported queued replacement ready");
            if (name.equals("roomy-queued")) {
                require(Arrays.equals(payload, Files.readAllBytes(Ota.PART.toPath())), "lost resumable ZIP");
                Files.delete(Ota.ORS.toPath());
                Files.delete(receipt);
                Context.prefs.values.remove("installing");
                new DownloadService().onStartCommand(accepted(), 0, 2);
                until(() -> released == 2);
                drain();
                require(zipRequests == 1 && ready && !Ota.PART.exists(), "failed to reuse completed part");
                require(Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath()))
                        && expected.equals(Context.prefs.getString("verified_sha", "")), "wrong resumed ZIP");
                return;
            }
            if (!name.equals("tight-queued")) return;
        }
        if (name.startsWith("space-") || name.equals("tight-queued")) {
            String advice = name.equals("space-fresh") ? "ota_alert_space:[257, 517, 260]"
                    : name.equals("space-resume") ? "ota_alert_space:[1, 517, 515]"
                    : "ota_alert_space:[1, 517, 516]";
            require(!zipOpened && advice.equals(reason()), "wrong storage advice: " + reason());
            require(advice.equals(NotificationManager.failure.text), "wrong notification advice");
            if (name.equals("space-resume")) require(Ota.PART.length() == prefix, "lost partial");
            if (!name.equals("tight-queued")) return;
            require(!zipOpened && Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost queued ZIP");
            return;
        }
        if (name.equals("tight-space")) require(zipOpened, "stale ZIP blocked download");
        if (name.equals("redelivered")) require(("bytes=" + prefix + "-").equals(lastRange), "lost redelivered range");
        if (name.equals("after-rename")) require(!zipOpened, "downloaded published ZIP again");
        if (name.startsWith("boot-")) {
            require(metadataOpened, "missing fresh metadata");
            if (name.equals("boot-damaged") || name.equals("boot-stale-part"))
                require(zipRequests == 1 && lastRange == null, "wrong bytes reused");
            else if (name.endsWith("-part"))
                require(zipRequests == 1 && ("bytes=" + prefix + "-").equals(lastRange), "lost resumable prefix");
            else require(zipRequests == 0, "redownloaded good package");
        }
        require(!DownloadService.state.running && Service.stoppedForeground && delayed == null, "unfinished retry");
        boolean matched = !name.equals("newer-alert") && !name.equals("unknown-alert") && ready;
        if (name.equals("older-alert")) require(ready && !NotificationManager.available, "old availability beside ready");
        require((matched ? "9.3.198" : announced).equals(Context.prefs.values.get("notified")),
                "wrong last shown version after " + name);
        if (matched) require(expected.equals(Context.prefs.values.get("notified_sha")), "ready digest not retained");
        if (name.equals("replacement-alert")) require(replacement.equals(Context.prefs.values.get("notified_sha")), "replacement overwritten");
        require(DownloadService.inFlight == null, "stale transfer after " + name);
        String lastShown = matched ? expected : (name.equals("replacement-alert") || name.startsWith("older-")) ? replacement : "";
        require(lastShown.equals(Context.prefs.getString("notified_sha", "")),
                "wrong last shown digest after " + name);
        require(NotificationManager.cancels == (matched ? 1 : 0), "availability cancellation count");
        require(NotificationManager.available == (!matched || name.equals("deny-cancel")), "stale availability alert");
        if (name.equals("hash-mismatch")) {
            require(!ready && !Ota.PART.exists() && reason().equals("ota_fail_damaged"), "bad digest accepted");
            require(Arrays.equals(previous, Files.readAllBytes(Ota.ZIP.toPath())), "lost old ZIP on mismatch");
        } else {
            int denied = name.equals("deny-both") ? 3 : (name.equals("deny-ready") || name.equals("older-denied")) ? 2 : name.equals("deny-progress") ? 1 : 0;
            require(NotificationManager.denied == denied, "unexpected notification denial mask");
            boolean visible = (denied & 2) == 0 && !name.equals("replacement-alert") && !name.equals("older-rollback-alert");
            require(ready == visible && notifications == (visible ? 1 : 0), "ready notification");
            require(!Ota.PART.exists() && reason() == null, "completion");
            require(Arrays.equals(payload, Files.readAllBytes(Ota.ZIP.toPath())), "wrong ZIP bytes");
            require(expected.equals(Context.prefs.values.get("verified_sha")), "wrong verified hash");
        }
    }
    public static void main(String[] args) {
        try { run(args[0]); System.out.println("PASS " + args[0]); System.exit(0); }
        catch (Throwable t) { t.printStackTrace(); System.exit(1); }
    }

    static Runnable delayed;
    static void fireRetry() {
        require(delayed != null, "no automatic retry");
        Runnable pending = delayed;
        delayed = null;
        pending.run();
    }
    static class Handler {
        void postDelayed(Runnable r, long delay) {
            require(delay > 0 && delayed == null, "invalid retry");
            delayed = r;
        }
        boolean hasCallbacks(Runnable r) { return main.contains(r); } void removeCallbacks(Runnable r) { if (delayed == r) delayed = null; main.removeIf(q -> q == r); } Handler(Looper l) {} void post(Runnable r) { main.add(r); } }
    static class Looper { static Looper getMainLooper() { return null; } }
    // startJob and stopJob are separate Binder calls, each with its own parcel.
    static class JobParameters {
        private final int id;
        JobParameters() { this(CheckJobService.JOB); }
        JobParameters(int id) { this.id = id; }
        int getJobId() { return id; }
    }
    static class ComponentName { ComponentName(Context c, Class<?> cls) {} }
    static class JobInfo {
        static final int NETWORK_TYPE_ANY = 1;
        final int id;
        JobInfo(int id) { this.id = id; }
        static class Builder {
            final int id;
            Builder(int id, ComponentName component) { this.id = id; }
            Builder setRequiredNetworkType(int type) { return this; }
            Builder setPeriodic(long interval, long flex) { return this; }
            Builder setPersisted(boolean persisted) { return this; }
            JobInfo build() { return new JobInfo(id); }
        }
    }
    static class JobScheduler {
        JobInfo pending;
        JobInfo getPendingJob(int id) { return pending != null && pending.id == id ? pending : null; }
        void cancel(int id) { if (getPendingJob(id) != null) pending = null; }
        int schedule(JobInfo job) { pending = job; return 1; }
    }
    static abstract class JobService extends Service {
        static int finishes;
        static boolean retry;
        public abstract boolean onStartJob(JobParameters params);
        public abstract boolean onStopJob(JobParameters params);
        Executor getMainExecutor() { return r -> new Handler(Looper.getMainLooper()).post(r); }
        void jobFinished(JobParameters params, boolean reschedule) {
            retry = reschedule;
            finishes++;
        }
    }
    static class Drawable { static int stat_sys_download = 11, stat_sys_download_done = 12; }
    static class ServiceInfo { static int FOREGROUND_SERVICE_TYPE_DATA_SYNC; }
    static class MainActivity extends Context {
        // download_timeout.py inserts the production UI decision and action methods here.
        Ota.Reason checkFailed;
        // PRODUCTION_ACTIVITY
        final Widget title = new Widget(), body = new Widget(), progressContainer = new Widget(),
                bar = new Widget(), remain = new Widget(), percent = new Widget();
        String shownButton;
        void showInfoMode(boolean info) {}
        void resetSpeed() {}
        void subContent(String screen, boolean install) {}
        String sizes(long done, long total) { return done + "/" + total; }
        void buttons(String m, Runnable ma, String h, Runnable ha, boolean enabled, boolean busy) { shownButton = h; }
        boolean checking, shown;
        String screen;
        final Handler main = new Handler(null);
        enum Info { CHECKING, ERROR, LATEST }
        void renderInfo(Info i) { screen = i.name(); }
        void renderProgress(DownloadService.State s) { screen = "progress"; }
        void renderReady() { screen = "install"; }
        void renderAvailable(DownloadService.State s) { screen = "download"; }
        void runOnUiThread(Runnable r) { ui.add(r); }
        String str(String key, Object... args) { return key + Arrays.toString(args); }
        int res(String type, String key) { return 1; }
    }
    static class View { static final int VISIBLE = 0, GONE = 8; }
    static class Widget {
        String text;
        void setText(CharSequence t) { text = t == null ? null : t.toString(); }
        void setVisibility(int v) { if (v == View.GONE) text = null; }
        void setIndeterminate(boolean b) {}
        void setProgress(int p) {}
    }
    static class BatteryManager {
        static int BATTERY_PROPERTY_CAPACITY;
        int getIntProperty(int i) { return 90; }
        boolean isCharging() { return false; }
    }
    static class Formatter {
        static String formatFileSize(Context c, long bytes) { return Long.toString(bytes); }
    }
    static class AlertDialog {
        interface Click { void accept(Object dialog, int button); }
        static Click accept;
        static String message, title;
        static class Builder {
            Builder(Context c) {}
            Builder setTitle(String s) { title=s; return this; }
            Builder setMessage(String s) { message=s; return this; }
            Builder setPositiveButton(String s, Click c) { accept=c; return this; }
            Builder setNegativeButton(String s, Click c) { return this; }
            Builder setView(int v) { return this; }
            Builder setCancelable(boolean v) { return this; }
            AlertDialog create() { return new AlertDialog(); }
            void show() {}
        }
        void setCanceledOnTouchOutside(boolean b) {}
        void show() {}
        void dismiss() {}
    }
    static class IBinder {}
    static class PendingIntent {
        static int FLAG_IMMUTABLE, FLAG_UPDATE_CURRENT;
        static PendingIntent getActivity(Context c, int i, Intent t, int f) {return null;}
    }
    static class Notification {
        String title, text;
        static class BigTextStyle { BigTextStyle bigText(String s) {return this;} }
        static class Builder {
            final Notification value = new Notification();
            Builder(Context c, String channel) {}
            Builder setContentIntent(PendingIntent p) {return this;}
            Builder setSmallIcon(int i) {return this;}
            Builder setContentTitle(String s) {value.title = s; return this;}
            Builder setContentText(String s) {value.text = s; return this;}
            Builder setProgress(int i,int p,boolean b) {return this;}
            Builder setOngoing(boolean b) {return this;}
            Builder setOnlyAlertOnce(boolean b) {return this;}
            Builder setAutoCancel(boolean b) {return this;}
            Builder setStyle(BigTextStyle s) {return this;}
            Notification build() {return value;}
        }
    }
    static class NotificationManager {
        static final int IMPORTANCE_NONE = 0, IMPORTANCE_LOW = 2, IMPORTANCE_DEFAULT = 3;
        static boolean failed;
        static Notification failure;
        static int denied, cancels, posts, progressPosts, results;
        static boolean enabled = true;
        static NotificationChannel channel;
        static int attempts, writes;
        static boolean rejectWrite;
        boolean areNotificationsEnabled() {return enabled;}
        static boolean available = true;
        void cancel(int id) {
            if (id == 4) { failed = false; failure = null; return; }
            if (id == 2 && test.startsWith("job-")) { ready = false; return; }
            require(id == 3 && ready && cancels++ == 0, "wrong or premature alert cancellation");
            if (test.equals("deny-cancel")) throw new SecurityException();
            available = false;
        }
        NotificationChannel getNotificationChannel(String s) {return channel != null && channel.id.equals(s) ? channel : null;}
        void createNotificationChannel(NotificationChannel c) {
            attempts++;
            if (rejectWrite) throw new SecurityException("channel write denied");
            writes++;
            if (test.startsWith("job-") || test.equals("redelivered")) channel = c;
        }
        void notify(int id, Notification n) {
            if (id == 5) { results++; return; }
            if (id == 4) { failed = true; failure = n; return; }
            if (id == 1) progressPosts++;
            if (test.equals("deny-both") || (id == 1 && test.equals("deny-progress"))
                    || (id == 2 && (test.equals("deny-ready") || test.equals("older-denied") || test.startsWith("job-late-denied")))) {
                denied |= id;
                throw new SecurityException("notification access revoked");
            }
            if (id == 3) {
                require("ota_alert_available".equals(n.title) && n.text.startsWith("ota_alert_version:"), "untranslated update notice");
                available = true;
                posts++;
            }
            if (id == 2) { ready = true; notifications++; }
            if (id == 1 && !DownloadService.state.running) staleProgress++;
        }
    }
    static class NotificationChannel {
        final int importance;
        final String id;
        CharSequence name;
        NotificationChannel(String s,String title,int i) {id = s; name = title; importance = i;}
        CharSequence getName() {return name;}
        void setName(CharSequence title) {name = title;}
        int getImportance() {return importance;}
    }
    static class Resources {
        final java.util.List<String> names = new java.util.ArrayList<>();
        boolean missing;
        int getIdentifier(String name, String type, String pkg) {
            if ("string".equals(type) && "com.android.systemupdater".equals(pkg)) {
                require(name.matches("(ota_alert|ota_fail|ota_pause|ota_result)_.*") || name.equals("ota_last_update_failed") || name.equals("STR_DM_CONNECT_FAIL"), "wrong alert key");
                names.add(name);
                return names.size();
            }
            require("drawable".equals(type) && "com.android.systemupdater".equals(pkg), "icon lookup");
            if (missing) return 0;
            if ("ic_system_ready".equals(name)) return 102;
            if ("ic_system_update".equals(name)) return 101;
            throw new AssertionError(name);
        }
    }
    static class UserHandle { static String getUserHandleForUid(int uid) {return "owner";} }
    static class AndroidProcess { static String myUserHandle() {return System.getenv("SECOND_USER") == null ? "owner" : "guest";} }
    static class Bundle {}
    static class FixtureDirectory extends File {
        FixtureDirectory(String path) {super(path);}
        public long getUsableSpace() {
            if (test.equals("space-fresh")) return (261L << 20) - 1;
            if (test.equals("space-resume")) return (516L << 20) - prefix;
            if (test.equals("state-full")) return (zipRequests == 0 || roomy ? 9000L : 300L) << 20;
            if (test.equals("state-repair")) // room for the missing bytes only
                return (512L << 20) + payload.length - Ota.PART.length() - Ota.REPLAY.length();
            if (!test.startsWith("tight-")) return super.getUsableSpace();
            return (512L << 20) + payload.length - (Ota.ZIP.exists() ? 1 : 0);
        }
    }
    static class Network {
        final boolean free;
        Network(boolean free) { this.free = free; }
        URLConnection openConnection(URL url) throws IOException {
            Connection connection = new Connection(url);
            if (!connection.meta) boundZip = free;
            return connection;
        }
    }
    static class NetworkCapabilities {
        static final int NET_CAPABILITY_NOT_METERED = 11;
        final Network network;
        NetworkCapabilities(Network network) { this.network = network; }
        boolean hasCapability(int cap) { return cap == NET_CAPABILITY_NOT_METERED && network.free; }
    }
    static class ConnectivityManager {
        Network getActiveNetwork() { return new Network(!isActiveNetworkMetered()); }
        NetworkCapabilities getNetworkCapabilities(Network n) {
            if (test.equals("meter-route-change")) unmetered = false;
            if (test.equals("meter-unknown")) {
                unmetered = false;
                return null;
            }
            return new NetworkCapabilities(n);
        }
        boolean isActiveNetworkMetered() { return screenMetered || test.equals("retry-metered")
                    || ((test.startsWith("offer-") || test.startsWith("meter-")) && !unmetered); }
    }
    static class Context {
        final Resources resources = new Resources();
        Resources getResources() { return resources; }
        String getString(int id, Object... args) {
            String name = resources.names.get(id - 1);
            if ("ota_alert_space".equals(name) || "ota_fail_storage".equals(name)) return name + ":" + Arrays.toString(args);
            if ("ota_alert_version".equals(name)) {
                require(args.length == 2 && args[0] instanceof String && args[1] instanceof Long, "version arguments");
                return name + ":" + args[0] + ":" + args[1];
            }
            return name;
        }
        String getPackageName() { return "com.android.systemupdater"; }
        static int MODE_PRIVATE;
        static final SharedPreferences prefs = new SharedPreferences();
        SharedPreferences getSharedPreferences(String s,int mode) {return prefs;}
        Object getContentResolver() {return null;}
        static final JobScheduler scheduler = new JobScheduler();
        <T> T getSystemService(Class<T> type) {
            if (type == BatteryManager.class) return type.cast(new BatteryManager());
            if (type == ConnectivityManager.class) return type.cast(new ConnectivityManager());
            if (type == JobScheduler.class) return type.cast(scheduler);
            return type.cast(type == PowerManager.class ? new PowerManager() : new NotificationManager());
        }
        void startForegroundService(Intent i) { requested = i; } void startService(Intent i) {}
        boolean finished;
        protected void onCreate(Bundle state) {}
        void finish() { finished = true; }
    }
    static class Service extends Context {
        static int START_FLAG_REDELIVERY = 1, START_REDELIVER_INTENT = 3, START_NOT_STICKY, STOP_FOREGROUND_REMOVE;
        static boolean stoppedForeground;
        int stops, stopId; boolean foreground;
        void startForeground(int id, Notification n, int type) {foreground = true;}
        void stopForeground(int flag) {foreground = false; stoppedForeground = true;}
        void stopSelf() {stops++;}
        void stopSelf(int id) {stops++; stopId = id;}
        public int onStartCommand(Intent i,int flags,int id) {return 0;}
        public void onTimeout(int id,int type) {}
        public void onDestroy() {}
        public IBinder onBind(Intent i) {return null;}
    }
    static abstract class BroadcastReceiver {
        abstract void onReceive(Context c, Intent i);
        static class PendingResult { void finish() {} }
        PendingResult goAsync() {
            if (!test.equals("job-user") && !test.startsWith("job-missed-")) throw new AssertionError("locale entered boot work");
            return new PendingResult();
        }
    }
    static class Intent {
        static final String ACTION_BOOT_COMPLETED = "boot", ACTION_LOCALE_CHANGED = "locale";
        String action;
        Map<String,String> extras = new HashMap<>();
        Map<String,Boolean> flags = new HashMap<>();
        Intent putExtra(String key,boolean value) { flags.put(key,value); return this; }
        boolean getBooleanExtra(String key,boolean fallback) { return flags.getOrDefault(key,fallback); }
        Intent putExtra(String key,String value) { extras.put(key,value); return this; }
        String getStringExtra(String key) { return extras.get(key); }
        Intent() {} Intent(Context c,Class<?> cls) {}
        Intent setAction(String s) {action=s; return this;}
        String getAction() {return action;}
    }
    static class PowerManager {
        static int PARTIAL_WAKE_LOCK;
        void reboot(String target) {throw new AssertionError();}
        WakeLock newWakeLock(int type,String tag) {return new WakeLock();}
        static class WakeLock {
            boolean held;
            void setReferenceCounted(boolean ref) {}
            void acquire(long timeout) {acquired++; held=true;}
            boolean isHeld() {return held;}
            void release() {held=false; released++;}
        }
    }
    static class Build { static String DISPLAY="a52sxq_OneUI9.3.197.20261201"; }
    static class Log {
        static final java.util.List<String> messages = new java.util.concurrent.CopyOnWriteArrayList<>();
        static void w(String name,String s,Throwable e) { if (e != null) messages.add(String.valueOf(e.getMessage())); }
    }
    static class Settings {
        static class Global {
            static String BOOT_COUNT;
            static int restarts;
            static int getInt(Object resolver,String key,int fallback) {
                String boot = System.getenv("BOOT");
                return boot == null ? fallback : Integer.parseInt(boot) + restarts;
            }
        }
    }
    static class SharedPreferences {
        final Map<String,String> values=new ConcurrentHashMap<>();
        boolean contains(String k) {return values.containsKey(k);}
        String getString(String k,String d) {
            if (k.equals("meta") && "wrong-type".equals(values.get(k))) throw new ClassCastException("cached type");
            return values.getOrDefault(k,d);
        }
        int getInt(String k,int d) {return Integer.parseInt(values.getOrDefault(k,Integer.toString(d)));}
        SharedPreferences edit() {return this;}
        void checkPublication(String key) {
            if ((test.equals("normal") || test.equals("after-rename")) && key.startsWith("verified_"))
                require(Thread.holdsLock(Ota.class), "verification change outside install lock");
        }
        SharedPreferences putString(String k,String v) {checkPublication(k);if (v == null) values.remove(k); else values.put(k,v);return this;}
        SharedPreferences putLong(String k,long v) {values.put(k,Long.toString(v));return this;}
        long getLong(String k,long d) {return Long.parseLong(values.getOrDefault(k,Long.toString(d)).toString());}
        SharedPreferences putInt(String k,int v) {values.put(k,Integer.toString(v));return this;}
        SharedPreferences remove(String k) {checkPublication(k);values.remove(k);return this;}
        boolean commit() {return CrashSweep.save(true);}
        void apply() {CrashSweep.save(false);}
    }
    static class JSONObject {
        final String json;
        JSONObject(String json) {
            this.json = json;
            if (test.startsWith("stopped-") && json.equals("old")) {
                blocked.countDown();
                await(resume);
            }
            if (json.equals("invalid")) throw new IllegalArgumentException("corrupt cached JSON");
            if (test.startsWith("parse-")) { blocked.countDown(); await(resume); }
        }
        String getString(String key) {
            if (key.equals("version") && test.startsWith("job-legacy") && jobSha != null) return "9.3.197";
            if (json.equals("offerA")) {
                if (key.equals("version") && (test.equals("offer-version") || test.startsWith("offer-install")))
                    return "9.3.199";
                if (key.equals("file") && test.equals("offer-url")) return "expired.zip";
                if (key.equals("sha256") && !Set.of("offer-size", "offer-version", "offer-url",
                        "offer-same", "offer-local", "offer-rehash", "offer-retry").contains(test)) return "e".repeat(64);
            }
            if (key.equals("version") && json.equals("bad-version")) return "9.3.broken";
            if (json.equals("old")) {
                if (key.equals("version")) return "9.3.197";
                if (key.equals("sha256")) return "f".repeat(64);
            }
            if (key.equals("file")) return "update.zip";
            if (!key.equals("sha256")) return "9.3.198";
            String digest = test.startsWith("job-") ? jobSha : null;
            return digest != null ? digest : expected;
        }
        long getLong(String key) {
            if (json.equals("offerA") && test.equals("offer-larger")) return payload.length / 2;
            if (json.equals("offerA") && test.equals("offer-size")) return payload.length - 1;
            return payload.length;
        }
        String optString(String k,String d) {
            String variant = System.getenv("OFFER_VARIANT");
            return k.equals("variant") && variant != null ? variant : d;
        }
    }
}
