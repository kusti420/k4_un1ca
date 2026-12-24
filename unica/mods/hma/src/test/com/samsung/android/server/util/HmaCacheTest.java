package com.samsung.android.server.util;

import android.os.SystemProperties;

import com.samsung.android.core.compat.HideAppListStore;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicReference;

/** The cached set behind every package visibility check. */
public final class HmaCacheTest {
    private static final String DEFAULTS = "com.default.a,com.default.b";

    private static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError(what);
    }

    private static Set<String> set(String raw) {
        return new HashSet<>(Arrays.asList(raw.split(",")));
    }

    private static String list(String prefix) {
        StringBuilder sb = new StringBuilder(prefix + "0");
        for (int i = 1; i < 30; i++) sb.append(',').append(prefix).append(i);
        return sb.toString(); // several 91-character pieces
    }

    private static final String STAMP = "persist.sys.hma_list.stamp";

    /**
     * Each writer against a reader that looks after every single property write (another process, so no shared lock),
     * and once the writer returned or died there: never an older list than the stored one, and the stamp moves last.
     */
    private static void everyStep() {
        String prior = list("com.prior.n"), next = list("com.next.n");
        for (String writer : new String[] {"write", "import"}) {
            for (int dies = 0; dies <= 40; dies++) {
                SystemProperties.MAP.clear();
                SystemProperties.level = writer.equals("write") ? 4 : 3;
                check(SecHmaMigration.store(prior), "seed");
                SecHmaMigration.settleStamp();
                HideAppListStore.apps(DEFAULTS);
                int stop = dies;
                int[] sets = {0};
                String[] last = {null};
                SystemProperties.afterSet = key -> {
                    if (key.startsWith("persist.sys.hma_list.") && !key.contains("undo")) last[0] = key;
                    HideAppListStore.apps(DEFAULTS);
                    if (++sets[0] == stop) throw new Killed();
                };
                boolean killed = false;
                try {
                    if (writer.equals("write")) {
                        check(HideAppListStore.write(next), "write");
                    } else {
                        HmaStoreTest.FakeSettings s = new HmaStoreTest.FakeSettings();
                        s.tab("secure", 0).put("sec_ext_hma_list", next);
                        check(SecHmaMigration.moveHmaList(s, new int[] {0}, "com.next.n0"), "import");
                    }
                } catch (Killed e) {
                    killed = true;
                } finally {
                    SystemProperties.afterSet = null;
                }
                check(killed == (stop > 0 && sets[0] == stop), "kill");
                String stored = HideAppListStore.read();
                Set<String> want = set(stored == null ? DEFAULTS : stored);
                check(HideAppListStore.apps(DEFAULTS).equals(want), writer + " died after set " + stop + ": old list kept");
                if (!killed) {
                    check(want.equals(set(next)), writer + ": new list not stored");
                    check(STAMP.equals(last[0]), writer + ": last write was " + last[0]);
                }
            }
        }
        SystemProperties.MAP.clear();
        SystemProperties.MAP.put("persist.sys.hma_list.edited", "1");
        SystemProperties.MAP.put("persist.sys.hma_list.0", "com.whole");
        SystemProperties.MAP.put(STAMP, "8");
    }

    /** The process is gone: not a RuntimeException, so no writer can clean up. */
    private static final class Killed extends Error {}

    public static void main(String[] args) throws Exception {
        SystemProperties.MAP.clear();
        SystemProperties.level = 4;
        // no stamp (first boot after a build without one): every change is seen, nothing is remembered
        for (String old : new String[] {"com.v1", "com.v2"}) {
            SystemProperties.MAP.put("persist.sys.hma_list.0", old);
            for (int n = 0; n < 2; n++) check(HideAppListStore.apps(DEFAULTS).equals(set(old)), "no stamp: list remembered");
        }
        SystemProperties.MAP.clear();
        Set<String> unset = HideAppListStore.apps(DEFAULTS);
        check(unset.equals(set(DEFAULTS)), "nothing stored: the default list");
        check(unset == HideAppListStore.apps(DEFAULTS), "unchanged default parsed twice");

        String one = list("com.one.n"), two = list("com.two.n");
        check(HideAppListStore.write(one), "write");
        Set<String> first = HideAppListStore.apps(DEFAULTS);
        check(first.equals(set(one)), "change not seen on the next call");
        check(first == HideAppListStore.apps(DEFAULTS), "unchanged list parsed twice");
        try {
            first.add("x");
            check(false, "the cached set can be changed");
        } catch (UnsupportedOperationException expected) {
        }

        // an unchanged list costs one property read per check
        long before = SystemProperties.reads.get();
        for (int i = 0; i < 1000; i++) HideAppListStore.apps(DEFAULTS);
        long reads = SystemProperties.reads.get() - before;
        check(reads == 1000, "1000 checks of an unchanged list read " + reads + " properties");
        check(HideAppListStore.apps("com.else").equals(set(one)), "other defaults, stored list");

        // another process writes (its own copy of the class, no callback): still seen
        SystemProperties.MAP.put("persist.sys.hma_list.0", "com.other");
        SystemProperties.MAP.remove("persist.sys.hma_list.1");
        SystemProperties.MAP.put("persist.sys.hma_list.stamp", "2");
        check(HideAppListStore.apps(DEFAULTS).equals(set("com.other")), "outside change not seen");
        SystemProperties.MAP.put("persist.sys.hma_list.edited", "pending");
        SystemProperties.MAP.put("persist.sys.hma_list.stamp", "4");
        check(HideAppListStore.apps(DEFAULTS).equals(set(DEFAULTS)), "import pending: the default list");
        SystemProperties.MAP.put("persist.sys.hma_list.edited", "1");
        check(HideAppListStore.apps(DEFAULTS).equals(set("com.other")), "after the import");
        // a writer that died half way: its stamp stays odd, nothing is remembered
        SystemProperties.MAP.put("persist.sys.hma_list.stamp", "5");
        for (String now : new String[] {"com.half", "com.whole"}) {
            SystemProperties.MAP.put("persist.sys.hma_list.0", now);
            check(HideAppListStore.apps(DEFAULTS).equals(set(now)), "list remembered during a write");
        }
        // the next boot gives a missing or odd stamp a new even one, and leaves an even one alone
        for (String old : new String[] {null, "5"}) {
            if (old == null) SystemProperties.MAP.remove(STAMP); else SystemProperties.MAP.put(STAMP, old);
            SecHmaMigration.settleStamp();
            String settled = SystemProperties.MAP.get(STAMP);
            check(settled != null && Long.parseLong(settled) % 2 == 0, "stamp not settled from " + old);
            check(HideAppListStore.apps(DEFAULTS).equals(set("com.whole")), "after settling");
            before = SystemProperties.reads.get();
            HideAppListStore.apps(DEFAULTS);
            check(SystemProperties.reads.get() - before == 1, "settled list not remembered");
            SecHmaMigration.settleStamp();
            check(settled.equals(SystemProperties.MAP.get(STAMP)), "even stamp replaced");
        }
        everyStep();
        SystemProperties.level = 4;
        // every write that fails part way leaves readers with what is really stored
        java.util.Random random = new java.util.Random(1224);
        String[] faults = {"none", "get", "before", "drop", "after", "global", "sticky"};
        for (int i = 0; i < 20000; i++) {
            SystemProperties.inject(faults[random.nextInt(faults.length)], random.nextInt(8));
            String next = random.nextInt(8) == 0 ? "," : list("com.r" + random.nextInt(4) + ".n").substring(0, 11 + random.nextInt(300));
            HideAppListStore.write(next);
            SystemProperties.fault = null;
            SystemProperties.failureKey = null;
            SystemProperties.failSets = false;
            String stored = HideAppListStore.read();
            Set<String> want = ",".equals(stored) ? new HashSet<>() : set(stored == null ? DEFAULTS : stored);
            for (int n = 0; n < 2; n++) check(HideAppListStore.apps(DEFAULTS).equals(want), "round " + i + ": not what is stored");
        }
        check(HideAppListStore.write(","), "write empty");
        check(HideAppListStore.apps(DEFAULTS).isEmpty(), "\",\" hides nothing");

        check(HideAppListStore.write(one), "write");
        Set<String> a = set(one), b = set(two);
        AtomicReference<Throwable> failed = new AtomicReference<>();
        List<Thread> readers = new ArrayList<>();
        boolean[] seen = new boolean[2];
        Thread writer = new Thread(() -> {
            for (int i = 0; i < 2000; i++) check(HideAppListStore.write(i % 2 == 0 ? two : one), "write");
            check(HideAppListStore.write(two), "write");
        });
        writer.setUncaughtExceptionHandler((t, e) -> failed.set(e));
        for (int i = 0; i < 4; i++) {
            Thread reader = new Thread(() -> {
                do {
                    Set<String> got = HideAppListStore.apps(DEFAULTS);
                    if (got.equals(a)) seen[0] = true;
                    else if (got.equals(b)) seen[1] = true;
                    else throw new AssertionError("torn list: " + got);
                } while (writer.isAlive());
                check(HideAppListStore.apps(DEFAULTS).equals(b), "stale after the last write");
            });
            reader.setUncaughtExceptionHandler((t, e) -> failed.set(e));
            readers.add(reader);
        }
        writer.start();
        for (Thread t : readers) t.start();
        writer.join();
        for (Thread t : readers) t.join();
        if (failed.get() != null) throw new AssertionError(failed.get());

        // indication only: host JVM, fake property store
        int n = 200000, sink = 0;
        long oldNs = 0, newNs = 0;
        for (int round = 0; round < 2; round++) {
            long t0 = System.nanoTime();
            for (int i = 0; i < n; i++) sink += new HashSet<>(Arrays.asList(HideAppListStore.read().split(","))).size();
            long t1 = System.nanoTime();
            for (int i = 0; i < n; i++) sink += HideAppListStore.apps(DEFAULTS).size();
            oldNs = (t1 - t0) / n;
            newNs = (System.nanoTime() - t1) / n;
        }
        System.out.println("HmaCacheTest: ok; 30 entries, host: old read " + oldNs + " ns, new " + newNs
                + " ns" + (sink == 0 ? "?" : ""));
    }
}
