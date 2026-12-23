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

import android.app.ActivityManager;
import android.content.Context;
import android.os.IBinder;
import android.os.ServiceManager;
import android.os.SystemClock;
import android.os.SystemProperties;
import android.os.UserManager;
import android.telecom.TelecomManager;
import android.telephony.TelephonyManager;
import android.util.Log;

import java.io.FileOutputStream;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * The one way into Abyss, shared by the control center's "Enter Abyss" ({@link EntryActivity})
 * and the power menu's countdown ({@link EnterCountdownActivity}): {@link GoDark} (hand-overs,
 * radios off), then {@code sys.abyss.request=enter}; init (abyss.rc) stops the framework, which
 * ends this process. Property protocol: abyss/INTEGRATION.md.
 *
 * <p>One attempt at a time per process ({@link #inFlight}), whichever screen started it, and a
 * re-created activity does not start a second one. An attempt that init does not pick up is
 * rolled back ({@link #rollback}): Android as before, hand-over files (Wi-Fi passphrases, an
 * APN password) deleted at once instead of at the next boot.
 */
final class Enter {
    private static final String TAG = "AbyssEntry";

    static final String PROP_REQUEST = "sys.abyss.request";
    static final String PROP_STATE = "sys.abyss.state";
    static final String STATE_OFF = "off";

    /** If init has not picked the request up by then, the attempt failed: roll back. */
    static final long TIMEOUT_MS = 5000;

    /** {@link #request} results. STARTED: init took the request (this process ends soon). */
    static final int STARTED = 0;
    /** Not entered; Android is as it was (rolled back). The caller says "Could not start Abyss". */
    static final int FAILED = 1;
    /** Another attempt is running (the other screen, or this one before it was re-created). */
    static final int BUSY = 2;
    /** Not the system user (a secondary user or guest): never entered from there. */
    static final int NOT_OWNER = 3;
    /** A call is going on (also an emergency call, ringing or being dialled): never entered. */
    static final int IN_CALL = 4;

    private static final AtomicBoolean sInFlight = new AtomicBoolean();

    private Enter() {}

    /**
     * The master switch (One UI port: Settings › K4_UN1CA Settings › Abyss). Not "1" = Abyss is turned
     * off: abyss.rc has armed nothing, {@link #state} is "" and /data/misc/abyss may not exist.
     */
    static final String PROP_ENABLED = "persist.abyss.enabled";

    /**
     * sys.abyss.state; "" means Abyss is turned off ({@link #enabled} is false; abyss.rc sets "off"
     * only when it is turned on), or this build has no Abyss at all.
     */
    static String state() {
        return SystemProperties.get(PROP_STATE, "");
    }

    /** Abyss is turned on in Settings. While it is not, this app changes and writes nothing. */
    static boolean enabled() {
        return "1".equals(SystemProperties.get(PROP_ENABLED, ""));
    }

    static boolean ready() {
        return STATE_OFF.equals(state());
    }

    /** An attempt is running in this process (GoDark, or waiting for init). */
    static boolean inFlight() {
        return sInFlight.get();
    }

    /**
     * Only the system user enters: GoDark's saved state lives in the calling user's storage and
     * BootReceiver restores airplane mode for that user only, so from a secondary user or a guest
     * Android would stay in airplane mode after the return.
     */
    static boolean owner(Context c) {
        return ownerState(c) > 0;
    }

    /** This process belongs to the system user, whoever is in the foreground. No answer counts as no. */
    static boolean systemUser(Context c) {
        try {
            UserManager um = c.getSystemService(UserManager.class);
            return um != null && um.isSystemUser();
        } catch (RuntimeException e) {
            Log.w(TAG, "user check failed", e);
            return false;
        }
    }

    /**
     * 1: the owner is in the foreground. 0: another user is, or a switch is pending. -1: the user
     * services did not answer. Entry treats -1 as "not the owner"; a saved wake restore waits.
     */
    static int ownerState(Context c) {
        try {
            UserManager um = c.getSystemService(UserManager.class);
            if (um == null) {
                return -1;
            }
            // An owner activity can leave a worker running across a foreground user switch.
            // UserManager checks the current user. ActivityManager includes a pending target.
            return um.isSystemUser() && um.isUserForeground()
                    && ActivityManager.getCurrentUser() == 0 ? 1 : 0;
        } catch (RuntimeException e) {
            Log.w(TAG, "user check failed", e);
            return -1;
        }
    }

    /**
     * Whether any call is going on: Telecom's calls (managed and self-managed, ringing, dialling,
     * active, on hold), an emergency call, or a non-idle TelephonyManager call state. On One UI
     * getCallState also uses Telecom. Abyss stops the framework and goes into airplane mode,
     * which would end the call (owner decision 2026-11-14: no Abyss during a call). The system
     * uid passes Telecom's READ_PRIVILEGED_PHONE_STATE / MODIFY_PHONE_STATE and telephony's READ_PHONE_STATE checks
     * (listed in the manifest anyway). A check that fails counts as "no call" (logged): a broken
     * telephony stack must not lock Abyss out.
     */
    static boolean inCall(Context c) {
        try {
            TelecomManager tm = c.getSystemService(TelecomManager.class);
            if (tm != null && (tm.isInCall() || tm.isInEmergencyCall())) {
                return true;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "call check (telecom) failed", e);
        }
        try {
            TelephonyManager t = c.getSystemService(TelephonyManager.class);
            if (t != null && t.getCallState() != TelephonyManager.CALL_STATE_IDLE) {
                return true;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "call check (telephony) failed", e);
        }
        return false;
    }

    /**
     * init SIGKILLs system_server on enter, so BatteryStats loses everything since its last
     * periodic write (2026-11-17: 07:35 to 07:50 vanished, the battery page showed the gap as
     * Abyss). Same as `dumpsys batterystats --write`: synchronous, system uid passes the dump
     * permission check. Best effort: a failure only costs history.
     */
    private static void flushBatteryStats() {
        IBinder stats = ServiceManager.getService("batterystats");
        if (stats == null) return;
        try (FileOutputStream sink = new FileOutputStream("/dev/null")) {
            stats.dump(sink.getFD(), new String[] {"--write"});
            Log.i(TAG, "battery stats written before enter");
        } catch (Exception e) {
            Log.w(TAG, "battery stats write failed", e);
        }
    }

    /**
     * Goes dark, asks init to enter and waits {@link #TIMEOUT_MS} for it. Blocks for several
     * seconds (GoDark waits for Wi-Fi and Bluetooth to go down): never on the UI thread. Returns
     * one of {@link #STARTED}, {@link #FAILED} (rolled back), {@link #BUSY}, {@link #NOT_OWNER},
     * {@link #IN_CALL} (nothing changed).
     */
    static int request(Context c) {
        if (!owner(c)) {
            Log.w(TAG, "enter refused: not the system user");
            return NOT_OWNER;
        }
        if (!sInFlight.compareAndSet(false, true)) {
            Log.i(TAG, "enter already in progress");
            return BUSY;
        }
        try {
            if (!ready()) {
                // Re-checked here: the caller's check ran before the thread started.
                return FAILED;
            }
            // Here, right before anything changes, so both the control center and the power
            // menu's countdown (a call can come in during its 3 s) refuse.
            if (inCall(c)) {
                Log.i(TAG, "enter refused: a call is going on");
                return IN_CALL;
            }
            // Stopping Android during a GPU trial would either count time in Abyss
            // as stable or look like a crash on return. Cover the gap before init
            // starts settle. After a timeout, testing can persist until reboot.
            if ("testing".equals(SystemProperties.get("persist.sys.gpudrv.trial", ""))
                    && "0".equals(SystemProperties.get("ro.gpudrv.rootfree", ""))) {
                String settle = SystemProperties.get("init.svc.gpudrv_settle", "");
                if (settle.isEmpty() || "running".equals(settle)) {
                    Log.i(TAG, "enter refused during GPU driver trial");
                    return FAILED;
                }
            }
            BootReceiver.setEntering(true);
            // Radios and screen-off touch gestures off while system_server can still apply it;
            // BootReceiver puts them back after the return.
            if (!GoDark.apply(c)) {
                rollback(c);
                return FAILED;
            }
            flushBatteryStats();
            // The handoffs, radio waits and synchronous stats dump can all block.
            // Revalidate before asking init to stop the framework.
            if (inCall(c)) {
                rollback(c);
                return IN_CALL;
            }
            if (!owner(c)) {
                rollback(c);
                return NOT_OWNER;
            }
            try {
                SystemProperties.set(PROP_REQUEST, "enter");
            } catch (RuntimeException e) {
                // SELinux denial or property service error: sys.abyss.request is settable by
                // system_app only through abyss/sepolicy/private/abyss_entry.te.
                Log.e(TAG, "setprop " + PROP_REQUEST + " failed", e);
                rollback(c);
                return FAILED;
            }
            Log.i(TAG, "requested enter");
            // init stops the framework within this, which ends this process.
            SystemClock.sleep(TIMEOUT_MS);
            // "off": init did not take it. "": Abyss was turned off in Settings in the meantime
            // (abyss.rc disarmed and dropped the request). Either way Android is still running.
            if (ready() || state().isEmpty()) {
                Log.w(TAG, "init did not pick up the enter request within " + TIMEOUT_MS + " ms");
                rollback(c);
                return FAILED;
            }
            return STARTED;
        } finally {
            BootReceiver.setEntering(false);
            sInFlight.set(false);
        }
    }

    /**
     * Undo a failed attempt: the request is withdrawn (so init cannot still act on it later,
     * e.g. once sys.boot_completed is set, with Android lit again and no hand-overs), GoDark's
     * changes put back, and every hand-over file deleted. Never throws.
     */
    static void rollback(Context c) {
        try {
            if ("enter".equals(SystemProperties.get(PROP_REQUEST, ""))) {
                SystemProperties.set(PROP_REQUEST, "");
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "could not withdraw " + PROP_REQUEST, e);
        }
        GoDark.restore(c);
        WifiHandoff.clear();
        MobileHandoff.clear();
        BtHandoff.clear();
        GoDarkHandoff.clear();
        Log.i(TAG, "enter rolled back: radios and double-tap wake restored, hand-overs deleted");
    }
}
