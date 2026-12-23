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

    public static void main(String[] args) throws Exception {
        SystemProperties.MAP.clear();
        SystemProperties.level = 4;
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

        // another process writes the property directly: no callback, still seen
        SystemProperties.MAP.put("persist.sys.hma_list.0", "com.other");
        SystemProperties.MAP.remove("persist.sys.hma_list.1");
        check(HideAppListStore.apps(DEFAULTS).equals(set("com.other")), "outside change not seen");
        SystemProperties.MAP.put("persist.sys.hma_list.edited", "pending");
        check(HideAppListStore.apps(DEFAULTS).equals(set(DEFAULTS)), "import pending: the default list");
        SystemProperties.MAP.put("persist.sys.hma_list.edited", "1");
        check(HideAppListStore.apps(DEFAULTS).equals(set("com.other")), "after the import");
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
