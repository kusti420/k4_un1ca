package com.samsung.android.da.daagent.utils;

import android.content.Context;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

public class DAUtility {
    public static volatile String installed = "", published;
    public static volatile boolean fail, rejected;
    public static final AtomicInteger queries = new AtomicInteger(), running = new AtomicInteger();
    public static volatile Thread worker;
    public static final CountDownLatch blocked = new CountDownLatch(1), resume = new CountDownLatch(1);

    public static boolean publishWhitelistChecked(Context context) {
        if (running.incrementAndGet() != 1) throw new AssertionError("parallel writes");
        try {
            worker = Thread.currentThread();
            queries.incrementAndGet();
            String snapshot = installed;
            if (snapshot.equals("blocked")) {
                blocked.countDown();
                if (!resume.await(3, TimeUnit.SECONDS)) throw new AssertionError("receiver blocked");
            }
            if (fail) throw new IllegalStateException("PM unavailable");
            if (rejected) return false;
            published = snapshot;
            return true;
        } catch (InterruptedException ex) {
            throw new AssertionError(ex);
        } finally {
            running.decrementAndGet();
        }
    }
}
