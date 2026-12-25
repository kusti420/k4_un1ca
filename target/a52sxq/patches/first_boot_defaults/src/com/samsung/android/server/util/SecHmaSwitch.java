package com.samsung.android.server.util;

import android.content.ContentResolver;
import android.content.Context;
import android.database.ContentObserver;
import android.provider.Settings;
import android.util.Slog;

import com.android.internal.os.BackgroundThread;
import com.samsung.android.core.compat.HideAppListUtils;

/**
 * Keeps the Hide My Applist switch (Settings.System sec_ext_hma, owner) in memory for system_server's package filter.
 * PackageManagerService asks the filter while it holds its own lock; the Settings provider asks PackageManager while it
 * holds its lock. A filter that waits for the provider there can lock both up and restart the phone. The value is only
 * read and published on the background thread, so the newest read wins. Until the first one the filter reads Settings
 * itself.
 */
final class SecHmaSwitch extends ContentObserver implements Runnable {
    private static final String TAG = "SecHmaSwitch";
    private static final String KEY = "sec_ext_hma";
    private static final int UNKNOWN = -1;

    private static boolean sStarted;

    private final ContentResolver mResolver;

    private SecHmaSwitch(ContentResolver resolver) {
        super(BackgroundThread.getHandler());
        mResolver = resolver;
    }

    /** finishBooting can run twice in one boot: one observer. A refused registration leaves the direct read. */
    static synchronized void start(Context context) {
        if (sStarted || context == null) return;
        try {
            ContentResolver resolver = context.getContentResolver();
            SecHmaSwitch follower = new SecHmaSwitch(resolver);
            // Listen first: a change made before the first read is not missed.
            resolver.registerContentObserver(Settings.System.getUriFor(KEY), false, follower);
            sStarted = true;
            BackgroundThread.getHandler().post(follower);
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "switch not followed", e);
        }
    }

    @Override
    public void onChange(boolean selfChange) {
        run();
    }

    @Override
    public void run() {
        try {
            int value = UNKNOWN;
            try {
                value = Settings.System.getInt(mResolver, KEY, 1) == 1 ? 1 : 0;
            } catch (RuntimeException e) {
                Slog.w(TAG, "switch not read", e);
            }
            HideAppListUtils.setSwitch(value);
        } catch (LinkageError e) {
            Slog.w(TAG, "no Hide My Applist in this build", e);
        }
    }
}
