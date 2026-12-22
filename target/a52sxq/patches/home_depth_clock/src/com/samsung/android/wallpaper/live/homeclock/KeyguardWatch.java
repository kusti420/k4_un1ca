package com.samsung.android.wallpaper.live.homeclock;

import android.app.KeyguardManager;
import android.content.Context;
import android.util.Log;

/**
 * Keyguard state for the shared home+lock instance: its single surface is the lock screen, AOD and home wallpaper at
 * once, so its clock is drawn only while the keyguard is gone (and the display is ON, see DepthClock.showing).
 * Installed once per process, only when such a clock is about to be built (needs SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE,
 * which SpriteWallpaper holds). On a change every engine with a clock redraws if its clock is now stale (shown <->
 * hidden), visible or not, so the next frame shown is already right.
 * Fail closed: {@link #locked} stays true until the listener is registered and the state was read; if that fails no
 * shared clock is built at all (HomeDepthClock.afterBuild) and the next build tries again.
 */
final class KeyguardWatch {
    static volatile boolean locked = true; // until known: never risk a clock on the lock screen
    private static KeyguardManager.KeyguardLockedStateListener active;

    private KeyguardWatch() {}

    /** True once the listener is registered and {@link #locked} follows the keyguard. */
    static synchronized boolean ensure(Context context) {
        if (active != null) {
            return true;
        }
        KeyguardManager km = null;
        KeyguardManager.KeyguardLockedStateListener listener = null;
        try {
            km = context.getSystemService(KeyguardManager.class);
            if (km == null) {
                Log.w(HomeDepthClock.TAG, "keyguard watch: no KeyguardManager");
                return false;
            }
            java.util.concurrent.Executor executor = context.getApplicationContext().getMainExecutor();
            final KeyguardManager manager = km;
            listener = new KeyguardManager.KeyguardLockedStateListener() {
                @Override
                public void onKeyguardLockedStateChanged(boolean isLocked) {
                    synchronized (KeyguardWatch.class) {
                        // An unlock may already be queued when a failed attempt is removed.
                        if (this != active) return;
                        // A queued unlock can arrive after a relock, even on a replacement engine.
                        // Hide immediately on lock and confirm an unlock before exposing the clock.
                        try {
                            locked = isLocked || manager.isKeyguardLocked();
                        } catch (Throwable unavailable) {
                            locked = true;
                            Log.w(HomeDepthClock.TAG, "keyguard watch: cannot confirm unlock", unavailable);
                        }
                    }
                    for (EngineState st : HomeDepthClock.states()) {
                        st.redrawIfStale(locked ? "keyguard shown" : "keyguard gone", true);
                    }
                }
            };
            // Subscribe first so a change after the initial read reaches the listener under this lock.
            km.addKeyguardLockedStateListener(executor, listener);
            locked = km.isKeyguardLocked();
            active = listener;
            Log.i(HomeDepthClock.TAG, "keyguard watch installed, locked=" + locked);
            return true;
        } catch (Throwable t) {
            locked = true;
            active = null;
            // KeyguardManager adds to its local map before calling WindowManager. A leftover entry would
            // make the next add skip the remote registration and leave the clock blind to lock changes.
            if (listener != null) {
                try {
                    km.removeKeyguardLockedStateListener(listener);
                } catch (Throwable cleanup) {
                    Log.w(HomeDepthClock.TAG, "keyguard watch: listener cleanup failed", cleanup);
                }
            }
            Log.e(HomeDepthClock.TAG, "keyguard watch: not installed, the shared clock stays off", t);
            return false;
        }
    }
}
