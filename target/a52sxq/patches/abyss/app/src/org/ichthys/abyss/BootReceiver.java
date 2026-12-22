/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.SystemProperties;
import android.os.UserManager;
import android.util.Log;

/**
 * Back from Abyss. Leaving Abyss restarts the framework (not the kernel), which sends
 * LOCKED_BOOT_COMPLETED and BOOT_COMPLETED again, so this covers both the normal "leave" path
 * and a real reboot while Abyss was active.
 * <ul>
 * <li>{@link GoDark#restore}: radios and double-tap wake as they were before entering.</li>
 * <li>{@link WifiHandoff#clear}: the Wi-Fi hand-over (it holds passphrases) is deleted.</li>
 * <li>{@link MobileHandoff#clear}: the mobile-data hand-over (an APN may have a password) too.</li>
 * <li>{@link BtHandoff#clear}: the Bluetooth hand-over (it is only valid for the session it was
 *     written for).</li>
 * <li>{@link GoDarkHandoff#clear}: what GoDark switched off (for abyssd's going-dark screen).</li>
 * <li>A stale persist.abyss.after_leave (an older abyssd wrote "light" to open Abyss Light) is
 *     cleared. Abyss Light is retired (owner, 2026-11-07): nothing is ever opened from here.</li>
 * </ul>
 * persist.abyss.after_leave is abyss_after_leave_prop; system_app may get/set it
 * (abyss_entry.te).
 */
public final class BootReceiver extends BroadcastReceiver {
    private static final String TAG = "AbyssEntry";
    static final String PROP_AFTER_LEAVE = "persist.abyss.after_leave";

    // The owner receiver and both entry activities share a process. A boot
    // broadcast can arrive long after sys.boot_completed permits another entry.
    // Wait for earlier cleanup on the entry worker, never for entry on the main thread.
    private static boolean entering;

    static synchronized void setEntering(boolean value) {
        entering = value;
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (!Intent.ACTION_LOCKED_BOOT_COMPLETED.equals(action)
                && !Intent.ACTION_BOOT_COMPLETED.equals(action)) {
            return;
        }
        // Profile processes get separate broadcasts but share the handoff directory.
        // Restore the owner even when a different user is now in the foreground.
        UserManager users = context.getSystemService(UserManager.class);
        if (users == null || !users.isSystemUser()) {
            return;
        }
        Runnable retry = restoreIfIdle(context, action);
        if (retry != null) {
            finishRestore(retry);
        }
    }

    private static synchronized Runnable restoreIfIdle(Context context, String action) {
        String state = Enter.state();
        if (entering || "entering".equals(state) || "active".equals(state)) {
            return null;
        }
        Runnable retry = null;
        if (Intent.ACTION_LOCKED_BOOT_COMPLETED.equals(action)) {
            retry = GoDark.restoreLocked(context);
        } else {
            GoDark.restore(context);
        }
        WifiHandoff.clear();
        MobileHandoff.clear();
        BtHandoff.clear();
        GoDarkHandoff.clear();
        if (!SystemProperties.get(PROP_AFTER_LEAVE, "").isEmpty()) {
            try {
                SystemProperties.set(PROP_AFTER_LEAVE, "");
            } catch (RuntimeException e) {
                Log.w(TAG, "could not clear " + PROP_AFTER_LEAVE, e);
            }
        }
        return retry;
    }

    private void finishRestore(Runnable retry) {
        PendingResult result = goAsync();
        if (result == null) {
            return;
        }
        boolean started = false;
        try {
            new Thread(() -> {
                try {
                    retry.run();
                } finally {
                    result.finish();
                }
            }, "AbyssWakeRestore").start();
            started = true;
        } catch (RuntimeException e) {
            Log.w(TAG, "cannot start locked wake retry", e);
        } finally {
            if (!started) {
                result.finish();
            }
        }
    }
}
