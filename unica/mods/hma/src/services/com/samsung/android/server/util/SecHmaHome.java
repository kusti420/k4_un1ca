package com.samsung.android.server.util;

import android.app.role.OnRoleHoldersChangedListener;
import android.app.role.RoleManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Binder;
import android.os.UserHandle;
import android.util.Slog;

import com.android.internal.os.BackgroundThread;

import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;

/**
 * The home app of each started user, for the Hide My Applist package filter (ComputerEngine.isCallerHome).
 * PackageManagerService runs that filter while it holds its package lock. The role service asks PackageManager while
 * it holds its own locks, so asking it from the filter could stop both for ever. The filter only reads this map.
 *
 * follow() is called before a user starts (UserManagerService.onBeforeStartUser: a known user's home app is read from
 * its role file before its launcher can run) and after the services have started it
 * (UserController.Injector.onUserStarting: the role service has granted a new user's default roles by then). For the
 * owner that second call returns before the first launcher is started. Every later change comes from the role service.
 * A user without an entry has no home app here: a hidden app stays hidden.
 */
public final class SecHmaHome extends BroadcastReceiver implements OnRoleHoldersChangedListener, Executor {
    private static final String TAG = "SecHmaHome";
    private static final String HOME = "android.app.role.HOME";

    /** Never changed in place. A followed user whose home app is not known or does not exist maps to null. */
    private static volatile Map<Integer, String> sHomes = Collections.emptyMap();
    private static boolean sStarted;

    private final Context mContext;

    private SecHmaHome(Context context) {
        mContext = context;
    }

    /** The filter's question. Takes no lock. */
    public static String of(int user) {
        return sHomes.get(user);
    }

    /** Call without any lock held. */
    public static void follow(Context context, int user) {
        long identity = Binder.clearCallingIdentity();
        try {
            SecHmaHome reader = new SecHmaHome(context);
            synchronized (SecHmaHome.class) {
                // Listen first: a change made before the read is not missed.
                boolean first = !sStarted && reader.start();
                reader.read(user);
                if (first) {
                    // An earlier refused start may have missed changes of the users read since.
                    for (int known : sHomes.keySet()) if (known != user) reader.read(known);
                }
            }
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "home app of user " + user + " not followed", e);
        } finally {
            Binder.restoreCallingIdentity(identity);
        }
    }

    private boolean start() {
        try {
            mContext.getSystemService(RoleManager.class)
                    .addOnRoleHoldersChangedListenerAsUser(this, this, UserHandle.ALL);
            sStarted = true;
        } catch (RuntimeException e) {
            Slog.w(TAG, "role changes not followed, next user start tries again", e);
            return false;
        }
        try {
            mContext.registerReceiver(this, new IntentFilter("android.intent.action.USER_REMOVED"), null,
                    BackgroundThread.getHandler(), Context.RECEIVER_NOT_EXPORTED);
        } catch (RuntimeException e) {
            // Only leaves the name of a user that no longer exists; a new user with that number is read again.
            Slog.w(TAG, "removed users not followed", e);
        }
        return true;
    }

    /** The role service's own thread, so a new user's first home app is here before the start of that user goes on. */
    @Override
    public void execute(Runnable change) {
        change.run();
    }

    @Override
    public void onRoleHoldersChanged(String role, UserHandle user) {
        if (!HOME.equals(role)) return;
        synchronized (SecHmaHome.class) {
            // A user that has not started yet is read when it does; a removed one must not come back.
            if (sHomes.containsKey(user.getIdentifier())) read(user.getIdentifier());
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        synchronized (SecHmaHome.class) {
            Map<Integer, String> homes = new HashMap<>(sHomes);
            homes.remove(intent.getIntExtra("android.intent.extra.user_handle", -1));
            sHomes = homes;
        }
    }

    /** Read and publish under one lock, so an older answer never replaces a newer one. */
    private void read(int user) {
        String home = null;
        try {
            List<String> holders = mContext.getSystemService(RoleManager.class)
                    .getRoleHoldersAsUser(HOME, UserHandle.of(user));
            if (!holders.isEmpty()) home = holders.get(0);
        } catch (RuntimeException e) {
            Slog.w(TAG, "home app of user " + user + " not read", e);
        }
        Map<Integer, String> homes = new HashMap<>(sHomes);
        homes.put(user, home);
        sHomes = homes;
    }
}
