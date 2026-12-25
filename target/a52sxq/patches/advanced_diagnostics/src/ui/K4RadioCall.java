package com.android.systemui.k4;

import android.content.ContentProviderClient;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;
import android.os.SystemClock;
import android.provider.Settings;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.BiConsumer;

/** The Android side of K4Moments. The Binder call and the log read never run on main. */
final class K4RadioCall {
    private K4RadioCall() {}
    static final String AUTHORITY = "com.android.settings.k4radio";
    private static ExecutorService worker;

    static K4Moments create(Context context, BiConsumer<String,String> record) {
        Handler main = new Handler(Looper.getMainLooper());
        return new K4Moments(since -> {
            Bundle extras = new Bundle();
            extras.putLong("since",since);
            // Unstable: a stable client is killed together with the provider's process.
            try (ContentProviderClient client = context.getContentResolver().acquireUnstableContentProviderClient(AUTHORITY)) {
                Bundle answer = client == null ? null : client.call("radio",null,extras);
                return answer == null ? null : answer.getString("radio");
            } catch (RemoteException died) { return null; }
        }, new K4Moments.Host() {
            @Override public boolean airplane() {
                return Settings.Global.getInt(context.getContentResolver(),Settings.Global.AIRPLANE_MODE_ON,0) == 1;
            }
            @Override public int dataSub() {
                try { return SubscriptionManager.getDefaultDataSubscriptionId(); }
                catch (RuntimeException unavailable) { return -1; }
            }
            // Unreadable counts as on: better a loss too many than a silent one.
            @Override public boolean dataOn() {
                int sub = dataSub();
                if (sub < 0) return true;
                try {
                    return context.getSystemService(TelephonyManager.class).createForSubscriptionId(sub)
                            .isDataEnabledForReason(TelephonyManager.DATA_ENABLED_REASON_USER);
                } catch (RuntimeException unavailable) { return true; }
            }
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public void record(String key, String value) { record.accept(key,value); }
            @Override public void worker(Runnable task) { executor().execute(task); }
            @Override public void main(Runnable task) { main.post(task); }
        });
    }

    /** The screen changed: Settings reads the kernel's wakeup counters once (K4Wake). */
    static void wake(Context context, boolean on, long at) {
        executor().execute(() -> {
            Bundle extras = new Bundle();
            extras.putLong("at",at);
            try (ContentProviderClient client = context.getContentResolver().acquireUnstableContentProviderClient(AUTHORITY)) {
                if (client != null) client.call(on ? "wake_on" : "wake_off",null,extras);
            } catch (RemoteException | RuntimeException unavailable) { /* this interval is missing */ }
        });
    }

    static void run(Runnable task) { executor().execute(task); }

    /** Hands the step ring to Settings, which owns the result. Nothing comes back. */
    static void path(Context context, java.util.function.Supplier<Bundle> journal) {
        executor().execute(() -> {
            try (ContentProviderClient client = context.getContentResolver().acquireUnstableContentProviderClient(AUTHORITY)) {
                if (client != null) client.call("path",null,journal.get());
            } catch (RemoteException | RuntimeException unavailable) { /* the ring keeps the steps for the next time */ }
        });
    }

    // Own thread: a slow log read must not hold back the timeline's disk writes.
    private static synchronized ExecutorService executor() {
        if (worker == null) worker = Executors.newSingleThreadExecutor(task -> {
            Thread thread = new Thread(task,"k4radio");
            thread.setDaemon(true);
            return thread;
        });
        return worker;
    }
}
