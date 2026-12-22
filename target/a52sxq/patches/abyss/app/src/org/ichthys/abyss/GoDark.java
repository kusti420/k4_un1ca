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

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.ConnectivityManager;
import android.net.wifi.WifiManager;
import android.os.SystemClock;
import android.os.UserManager;
import android.provider.Settings;
import android.util.Log;

import java.io.File;

/**
 * What the main OS switches off right before entering Abyss, and puts back after the return.
 *
 * <p>Done here (not in abyss.rc) because these are framework settings: system_server must still
 * be running to apply them. Saved in device-protected storage so {@link BootReceiver} can restore
 * them at LOCKED_BOOT_COMPLETED after Android comes back.
 *
 * <ul>
 * <li>Bluetooth hand-over first ({@link BtHandoff}): the A2DP headphones connected right now,
 *     so Abyss connects the same ones when something starts to play.</li>
 * <li>Wi-Fi hand-over ({@link WifiHandoff}): the saved networks, the current BSSID/channel
 *     and address, while the Wi-Fi service still has them.</li>
 * <li>Mobile-data hand-over ({@link MobileHandoff}): the SIM's internet APN and operator, so
 *     abyssd can bring the modem up on its own for a lease (rild is stopped then; abyss.rc
 *     starts it again before the framework comes back).</li>
 * <li>Airplane mode on: modem, Wi-Fi and Bluetooth radios off. Airplane mode is a framework
 *     setting only: it blocks nothing in the kernel (no rfkill on the QCA WLAN driver), so abyssd
 *     can still bring Wi-Fi up on its own for a lease while the modem stays off.</li>
 * <li>Wi-Fi really off before entering: if the user lets Wi-Fi stay on in airplane mode, it is
 *     switched off here, before airplane mode so that choice is kept (and back on after the
 *     return), and we wait until it is down, so
 *     ConnectivityService has removed its network from netd before system_server stops (a left
 *     over network would hold wlan0 and break both Abyss and Android Wi-Fi after the return).</li>
 * <li>Double-tap-to-wake off: otherwise the touch controller keeps scanning with the screen off.</li>
 * </ul>
 */
final class GoDark {
    private static final String TAG = "AbyssEntry";
    private static final String PREFS = "go_dark";
    private static final String K_HANDOFF_BOOT = "handoff_boot";
    private static final String K_HANDOFF_START = "handoff_start";
    private static final String K_SAVED = "saved";
    private static final String K_AIRPLANE = "airplane";
    private static final String K_DT2W = "dt2w";
    /** We switched Wi-Fi off ourselves (it stayed on in airplane mode): switch it back on. */
    private static final String K_WIFI = "wifi_forced_off";
    /** Waits for Wi-Fi to reach DISABLED (background thread; Enter.request). */
    private static final long WIFI_AIRPLANE_WAIT_MS = 1500;
    private static final long WIFI_OFF_WAIT_MS = 2000;
    /** ConnectivityService tears the network down right after the Wi-Fi state change. */
    private static final long NETWORK_TEARDOWN_MS = 300;
    private static final String DT2W = "double_tap_to_wake";
    /**
     * One UI port: Samsung keeps double-tap-to-wake in Settings.System under this key (sic,
     * "tab"; SecSettings DoubleTapToWakeUpPreferenceController). The AOSP Secure key above does
     * not exist there (reads 0, never written). Saved and restored the same way.
     */
    private static final String DT2W_SEM = "double_tab_to_wake_up";
    private static final String K_DT2W_SEM = "dt2w_sem";
    /** Secure setting the Wi-Fi service keeps: 1 = Wi-Fi stays on in airplane mode. */
    private static final String WIFI_APM_STATE = "wifi_apm_state";
    /** How old a hand-over file may be for a retry to keep it ({@link #fresh}). */
    private static final long RETRY_KEEP_MS = 10 * 60 * 1000;
    /** We switched Bluetooth off ourselves: make sure it is on again after the return. */
    private static final String K_BT = "bt_forced_off";
    /** From asking Bluetooth to turn off until we stop waiting for it (other work runs meanwhile). */
    private static final long BT_OFF_WAIT_MS = 2500;

    private GoDark() {}

    private static SharedPreferences prefs(Context c) {
        return c.createDeviceProtectedStorageContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /**
     * Save the current state and switch everything off. Never throws.
     *
     * <p>A retry (an earlier attempt in this cycle already saved, K_SAVED still set: it was not
     * rolled back, e.g. the process or screen went away before the timeout) keeps the saved
     * pre-Abyss values and the hand-overs written then: by now airplane mode is on and Wi-Fi,
     * Bluetooth and double-tap wake are off because of that attempt, so saving again would make
     * restore() put back the dark state, and the hand-overs would say "no headphones, no
     * connection". Only flags for things this attempt newly switches off are added.
     */
    static synchronized boolean apply(Context c) {
        sSession++;
        boolean radiosOnly = false;
        boolean btForced = false;
        long btAsked = 0;
        try {
            SharedPreferences p = prefs(c);
            boolean retry = p.getBoolean(K_SAVED, false);
            if (retry && !p.contains(K_AIRPLANE)) {
                Log.w(TAG, "go dark: missing saved airplane mode");
                return false;
            }
            int mode = Settings.Global.getInt(
                    c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, -1);
            // An unknown preference must never authorize enabling the modem on return.
            if (mode != 0 && mode != 1) {
                Log.w(TAG, "go dark: airplane mode unavailable");
                return false;
            }
            boolean airplane = mode == 1;
            // The user's own airplane mode, as it was before Abyss: on a retry the first attempt
            // may already have turned it on, so the saved value counts, not the current one.
            boolean userAirplane = retry ? p.getBoolean(K_AIRPLANE, airplane) : airplane;
            int dt2w = initialWake(c, DT2W, false);
            int dt2wSem = initialWake(c, DT2W_SEM, true);
            // Commit a complete snapshot before any shutdown. A retry preserves the
            // original state and adds wake settings switched on since that snapshot.
            // A wake setting still waiting for its restore reads as off because of
            // the previous session. Carry the verified value instead of saving our zero.
            WakeRetry owed = retry ? null : new WakeRetry(c, sSession);
            int savedWake = retry ? p.getInt(K_DT2W, 0) : owed.carry(p, false);
            int savedSem = retry ? p.getInt(K_DT2W_SEM, 0) : owed.carry(p, true);
            boolean saveWifi = retry && p.getBoolean(K_WIFI, false);
            boolean saveBt = retry && p.getBoolean(K_BT, false);
            // A retry can follow process death and a network time correction. Keep the
            // original boot-relative deadline, even when a retry itself is interrupted.
            int boot;
            try {
                boot = Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
            } catch (RuntimeException unavailable) {
                boot = -1;
            }
            long now = SystemClock.elapsedRealtime();
            long start = p.getLong(K_HANDOFF_START, -1);
            int savedBoot = p.getInt(K_HANDOFF_BOOT, -1);
            boolean unknown = boot < 0 || savedBoot < 0;
            boolean keep = retry && !unknown && boot == savedBoot
                    && start >= 0 && start <= now && now - start < RETRY_KEEP_MS;
            boolean legacy = retry && unknown;
            if (!keep && !legacy) {
                // Invalidate prior files before publishing a new cycle. A process death
                // between commit and write must never make old credentials current.
                for (String path : new String[]{BtHandoff.FILE, WifiHandoff.FILE, MobileHandoff.FILE}) {
                    File file = new File(path);
                    if (file.exists() && !file.delete()) return false;
                }
            }
            boolean committed = false;
            try {
                committed = p.edit().clear()
                        .putBoolean(K_SAVED, true)
                        .putInt(K_HANDOFF_BOOT, legacy ? savedBoot : boot)
                        .putLong(K_HANDOFF_START, keep || legacy ? start : now)
                        .putBoolean(K_AIRPLANE, userAirplane)
                        .putInt(K_DT2W, savedWake != 0 ? savedWake : dt2w)
                        .putInt(K_DT2W_SEM, savedSem != 0 ? savedSem : dt2wSem)
                        .putBoolean(K_WIFI, saveWifi)
                        .putBoolean(K_BT, saveBt)
                        .commit();
            } finally {
                // SharedPreferences publishes a failed write to its in-process cache.
                // Discard a failed first snapshot before rollback or another attempt.
                // A retry still owes restoration of the previous dark session.
                if (!committed && !retry) {
                    discard(p);
                }
            }
            if (!committed) {
                Log.w(TAG, "go dark: cannot persist restore state");
                return false;
            }
            radiosOnly = !retry;
            // Which Bluetooth headphones are connected right now (airplane mode below ends that).
            // A retry keeps the first attempt's file: that attempt already turned Bluetooth off.
            if (!fresh(BtHandoff.FILE, keep, legacy)) {
                BtHandoff.write(c);
            }
            // Bluetooth off the clean way, now, so connected headphones are told (a proper
            // disconnect) instead of losing the link when the Bluetooth app is killed: after a
            // lost link they spend about half a minute not listening (2026-11-11: the BTR5
            // answered no page for ~40 s), after a disconnect they can be connected at once.
            // Airplane mode alone does not do it: with headphones connected Android keeps
            // Bluetooth on in airplane mode.
            boolean btWasOn = bluetoothOn(c);
            if (btWasOn) {
                remember(c, p, K_BT);
            }
            btAsked = SystemClock.uptimeMillis();
            btForced = btWasOn && btOff(c);
            // Same for Wi-Fi (the current connection is gone once it is off).
            if (!fresh(WifiHandoff.FILE, keep, legacy)) {
                WifiHandoff.write(c);
            }
            // Wi-Fi that airplane mode would leave on is switched off BEFORE airplane mode, like
            // Bluetooth: switched off while airplane mode is on, the Wi-Fi service records "Wi-Fi
            // turns off in airplane mode" (WifiSettingsStore.handleWifiToggled sets Secure
            // wifi_apm_state), which erased the user's "keep Wi-Fi on in airplane mode" choice on
            // every entry. Switched off before it, only the plain Wi-Fi switch changes, and
            // restore() turns it on again. Wi-Fi that airplane mode turns off is left to it (and
            // comes back with airplane mode off), as before.
            boolean beforeAirplane = airplane || wifiStaysOnInAirplane(c);
            boolean wifiWasOn = wifiOn(c);
            if (beforeAirplane && wifiWasOn) {
                remember(c, p, K_WIFI);
            }
            boolean forced = beforeAirplane && wifiWasOn && wifiOffAsk(c);
            // Mobile data for Abyss (APN, operator, data/roaming switches) while telephony runs;
            // a retry keeps the first attempt's (the modem is in airplane mode by now). With the
            // user's airplane mode: on before Abyss = no mobile data in Abyss at all (abyssd
            // mobile/handoff.rs refusal).
            if (!fresh(MobileHandoff.FILE, keep, legacy)) {
                MobileHandoff.write(c, userAirplane);
            }
            requireEntry(c);
            radiosOnly = false;
            if (!airplane) {
                c.getSystemService(ConnectivityManager.class).setAirplaneMode(true);
            }
            // Enter rolls back the complete snapshot on failure. Never hand off
            // while a requested wake gesture is still active or unreadable.
            if (dt2w != 0) {
                disableWake(c, false);
            }
            if (dt2wSem != 0) {
                disableWake(c, true);
            }
            if (wifiOff(c, p, forced, wifiWasOn)) {
                forced = true;
            }
            String bt = btForced ? btWaitOff(c, btAsked) : "not on";
            Log.i(TAG, "go dark: airplane on (was " + airplane + ", user's " + userAirplane
                    + "), double-tap wake off (was " + dt2w + ", One UI " + dt2wSem
                    + "), wifi switched off by us: " + forced + ", bluetooth: " + bt
                    + (retry ? " (retry)" : ""));
            // What is off now, for abyssd's going-dark screen (abyssd/src/descent.rs).
            GoDarkHandoff.write(c, btForced);
            return true;
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark failed; cancelling entry", e);
            if (btForced) {
                // A queued disable may still report ON. Give it the normal bounded
                // shutdown interval before rollback decides whether to re-enable.
                btWaitOff(c, btAsked);
            }
            if (radiosOnly) {
                // Entry stopped before airplane mode or wake settings were touched.
                restore(c, false);
            }
            return false;
        }
    }

    // Handoff collection can block while a user switch or a call starts.
    // Use the ordinary apply failure path to unwind any radios already changed.
    private static void requireEntry(Context c) {
        // Telecom is also a blocking Binder call. Sample the foreground user last.
        if (Enter.inCall(c) || !Enter.owner(c)) {
            throw new IllegalStateException("Abyss entry interrupted by user switch or call");
        }
    }

    private static void disableWake(Context c, boolean samsung) {
        String key = samsung ? DT2W_SEM : DT2W;
        boolean accepted = samsung ? Settings.System.putInt(c.getContentResolver(), key, 0)
                : Settings.Secure.putInt(c.getContentResolver(), key, 0);
        if (!accepted || readWake(c, key, samsung) != 0) {
            throw new IllegalStateException("cannot disable " + key);
        }
    }

    // getInt returns the default for an unavailable provider as well as an absent
    // gesture. Only a successful empty query confirms there is nothing to disable.
    private static int initialWake(Context c, String key, boolean samsung) {
        int value = readWake(c, key, samsung);
        if (value >= 0) {
            return value;
        }
        try (Cursor cursor = c.getContentResolver().query(
                samsung ? Settings.System.getUriFor(key) : Settings.Secure.getUriFor(key),
                new String[]{"value"}, null, null, null)) {
            if (cursor == null) {
                throw new IllegalStateException("wake setting unavailable: " + key);
            }
            if (cursor.getCount() == 0) {
                return 0;
            }
            if (!cursor.moveToFirst()) {
                throw new IllegalStateException("wake setting unreadable: " + key);
            }
            int confirmed = Integer.parseInt(cursor.getString(0));
            if (confirmed < 0) {
                throw new IllegalStateException("invalid wake setting: " + key);
            }
            return confirmed;
        }
    }

    private static int readWake(Context c, String key, boolean samsung) {
        return samsung ? Settings.System.getInt(c.getContentResolver(), key, -1)
                : Settings.Secure.getInt(c.getContentResolver(), key, -1);
    }

    /**
     * A hand-over file a retry keeps: written by an attempt of this cycle, minutes ago at most
     * (an attempt abandoned long ago, e.g. its process died, must not hand over old headphones
     * or an old connection).
     */
    private static boolean fresh(String path, boolean keep, boolean legacy) {
        File f = new File(path);
        if (!legacy) return keep && f.exists();
        // Pre-upgrade snapshots and unreadable boot counts retain the old expiry rule.
        long age = System.currentTimeMillis() - f.lastModified();
        return f.exists() && age >= 0 && age < RETRY_KEEP_MS;
    }

    /**
     * Whether turning airplane mode on would leave Wi-Fi on: Wi-Fi is not an airplane-mode radio,
     * or the user chose "keep Wi-Fi on in airplane mode" (the same two checks as AOSP
     * WifiSettingsStore isAirplaneSensitive / handleAirplaneModeToggled).
     */
    private static boolean wifiStaysOnInAirplane(Context c) {
        try {
            String radios = Settings.Global.getString(c.getContentResolver(),
                    Settings.Global.AIRPLANE_MODE_RADIOS);
            if (radios != null && !radios.contains(Settings.Global.RADIO_WIFI)) {
                return true;
            }
            return Settings.Secure.getInt(c.getContentResolver(), WIFI_APM_STATE, 0) == 1;
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark: wifi airplane-mode setting", e);
            return false;
        }
    }

    private static boolean wifiOn(Context c) {
        try {
            WifiManager wm = c.getSystemService(WifiManager.class);
            return wm != null && isWifiOn(wm.getWifiState());
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark: wifi state unknown", e);
            return false;
        }
    }

    private static boolean isWifiOn(int state) {
        return state == WifiManager.WIFI_STATE_ENABLED || state == WifiManager.WIFI_STATE_ENABLING;
    }

    /** Request shutdown before airplane mode. The hand-over runs while Wi-Fi shuts down. */
    private static boolean wifiOffAsk(Context c) {
        try {
            WifiManager wm = c.getSystemService(WifiManager.class);
            return wm != null && wm.setWifiEnabled(false);
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark: wifi off", e);
            return false;
        }
    }

    /**
     * Wait until Wi-Fi is disabled. If airplane mode did not finish shutting it down, request
     * shutdown here. Return true only if this request should be undone on return.
     * After our own ask it only waits: asking again under airplane mode is what would reset the
     * user's "keep Wi-Fi on in airplane mode".
     */
    private static boolean wifiOff(Context c, SharedPreferences p, boolean asked, boolean wasOn) {
        WifiManager wm = c.getSystemService(WifiManager.class);
        if (wm == null) {
            return false;
        }
        int state = wm.getWifiState();
        if (state == WifiManager.WIFI_STATE_DISABLED) {
            return false;
        }
        boolean forced = false;
        if (asked) {
            if (!waitDisabled(wm, WIFI_AIRPLANE_WAIT_MS + WIFI_OFF_WAIT_MS)) {
                Log.w(TAG, "go dark: Wi-Fi still not off (state " + wm.getWifiState() + "); entering anyway");
                return false;
            }
        } else if (!waitDisabled(wm, WIFI_AIRPLANE_WAIT_MS)) {
            // A slow shutdown or unknown state still needs the teardown backstop. An accepted
            // disable is not proof the user's switch was on. Keep an earlier positive observation
            // even if airplane mode has started shutting the radio down in the meantime.
            int current = wm.getWifiState();
            if (current != WifiManager.WIFI_STATE_DISABLED) {
                boolean restore = wasOn || isWifiOn(state) || isWifiOn(current);
                if (restore) {
                    remember(c, p, K_WIFI);
                } else {
                    requireEntry(c);
                }
                forced = wm.setWifiEnabled(false) && restore;
            }
            if (!waitDisabled(wm, WIFI_OFF_WAIT_MS)) {
                Log.w(TAG, "go dark: Wi-Fi still not off (state " + wm.getWifiState() + "); entering anyway");
                return forced;
            }
        }
        SystemClock.sleep(NETWORK_TEARDOWN_MS);
        return forced;
    }

    private static BluetoothAdapter adapter(Context c) {
        BluetoothManager bm = c.getSystemService(BluetoothManager.class);
        return bm == null ? null : bm.getAdapter();
    }

    /**
     * Sample radios after their hand-overs. A user can turn them off during those calls.
     * Save before disabling, even if the process dies inside the service call. On failure
     * undo the in-memory flag so rollback does not enable a radio we never disabled.
     */
    private static void remember(Context c, SharedPreferences p, String key) {
        if (p.getBoolean(key, false)) {
            requireEntry(c);
            return;
        }
        boolean armed = false;
        try {
            if (!p.edit().putBoolean(key, true).commit()) {
                throw new IllegalStateException("Cannot persist restore flag: " + key);
            }
            // The synchronous save can stall. Check after it, just before the radio
            // request. Cancellation must only undo flags added by this attempt.
            requireEntry(c);
            armed = true;
        } finally {
            if (!armed && !p.edit().putBoolean(key, false).commit()) {
                Log.w(TAG, "could not undo failed restore flag on disk: " + key);
            }
        }
    }

    private static boolean bluetoothOn(Context c) {
        try {
            BluetoothAdapter a = adapter(c);
            return a != null && a.isEnabled();
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark: Bluetooth state unavailable", e);
            return false;
        }
    }

    /** Asks Bluetooth to turn off (not remembered: it is on again after the return). */
    private static boolean btOff(Context c) {
        try {
            BluetoothAdapter a = adapter(c);
            if (a == null || !a.isEnabled()) {
                return false;
            }
            try {
                return a.disable(false);
            } catch (SecurityException e) {
                // BLUETOOTH_PRIVILEGED is checked by uid (system passes); if that ever changes,
                // the plain call does it and restore() turns Bluetooth back on.
                Log.w(TAG, "go dark: bluetooth disable(false)", e);
                return a.disable();
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "go dark: bluetooth off", e);
            return false;
        }
    }

    /** Waits for the rest of BT_OFF_WAIT_MS until Bluetooth is off; says how it went. */
    private static String btWaitOff(Context c, long askedAt) {
        try {
            BluetoothAdapter a = adapter(c);
            long end = askedAt + BT_OFF_WAIT_MS;
            while (a != null && a.getState() != BluetoothAdapter.STATE_OFF
                    && SystemClock.uptimeMillis() < end) {
                SystemClock.sleep(50);
            }
            long ms = SystemClock.uptimeMillis() - askedAt;
            return a != null && a.getState() == BluetoothAdapter.STATE_OFF
                    ? "off after " + ms + " ms" : "still turning off after " + ms + " ms";
        } catch (RuntimeException e) {
            return "state unknown (" + e + ")";
        }
    }

    private static boolean waitDisabled(WifiManager wm, long ms) {
        long end = SystemClock.uptimeMillis() + ms;
        while (SystemClock.uptimeMillis() < end) {
            if (wm.getWifiState() == WifiManager.WIFI_STATE_DISABLED) {
                return true;
            }
            SystemClock.sleep(100);
        }
        return wm.getWifiState() == WifiManager.WIFI_STATE_DISABLED;
    }

    // A worker can be dropped after the receiver returns. Replace the consumed
    // snapshot with only the failed gestures, bound to this boot and provider rows.
    private static final String K_PENDING_BOOT = "pending_boot";
    private static final String K_SECURE_ID = "secure_revision";
    private static final String K_SYSTEM_ID = "system_revision";
    private static volatile long sSession;

    static synchronized Runnable restoreLocked(Context c) {
        WakeRetry pending = new WakeRetry(c, ++sSession);
        restore(c, true, pending);
        return pending.hasWork() ? pending : null;
    }

    private static final class WakeRetry implements Runnable {
        private static final long LIMIT_MS = 5000;
        private final Context context;
        private final long session;
        private final long start = SystemClock.elapsedRealtime();
        private long secureId = -1;
        private long systemId = -1;
        private SharedPreferences store;
        private int writes;
        private int boot = -1;
        private int secureValue;
        private int systemValue;

        WakeRetry(Context c, long session) {
            context = c;
            this.session = session;
        }

        boolean hasWork() {
            return secureId >= 0 || systemId >= 0;
        }

        private int currentBoot() {
            return Settings.Global.getInt(context.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
        }

        // Every call holds GoDark.class. Never let a superseded worker clear
        // a new session, and never persist the full radio snapshot for a retry.
        void checkpoint(SharedPreferences p) {
            if (session != sSession) return;
            store = p;
            // A failed commit also changes the in-process map. Rebuild the
            // pending-only record on a second attempt before invalidating it.
            for (int attempt = 0; hasWork() && attempt < 2; attempt++) {
                try {
                    if (boot < 0) boot = currentBoot();
                    if (boot >= 0) {
                        var edit = p.edit().clear().putInt(K_PENDING_BOOT, boot);
                        if (secureId >= 0) {
                            edit.putInt(K_DT2W, secureValue).putLong(K_SECURE_ID, secureId);
                        }
                        if (systemId >= 0) {
                            edit.putInt(K_DT2W_SEM, systemValue).putLong(K_SYSTEM_ID, systemId);
                        }
                        if (edit.commit()) {
                            Log.i(TAG, "pending wake restore saved for boot " + boot);
                            return;
                        }
                    }
                    Log.w(TAG, "cannot persist verified wake restore");
                } catch (RuntimeException e) {
                    Log.w(TAG, "wake restore checkpoint failed", e);
                }
            }
            discard(p);
        }

        // Only the row this app left at zero in this boot. An edit, another
        // writer or a reboot makes the current value the user's choice.
        int carry(SharedPreferences p, boolean samsung) {
            try {
                int saved = p.getInt(K_PENDING_BOOT, -1);
                long id = p.getLong(samsung ? K_SYSTEM_ID : K_SECURE_ID, -1);
                int value = p.getInt(samsung ? K_DT2W_SEM : K_DT2W, 0);
                if (saved < 0 || id < 0 || value <= 0 || saved != currentBoot()
                        || revision(samsung) != id) {
                    return 0;
                }
                Log.i(TAG, "carrying pending wake restore into the new entry");
                return value;
            } catch (RuntimeException e) {
                Log.w(TAG, "pending wake restore unreadable", e);
                return 0;
            }
        }

        void resume(SharedPreferences p) {
            boot = p.getInt(K_PENDING_BOOT, -1);
            if (boot < 0) return;
            int current = currentBoot();
            if (current < 0) {
                Log.w(TAG, "boot count unavailable for wake restore");
                return;
            }
            int owner = Enter.ownerState(context);
            if (current != boot || owner == 0) {
                discard(p);
                return;
            }
            if (owner < 0) {
                // A failed user query is not a user change. Wait for another callback.
                Log.w(TAG, "foreground user unavailable for wake restore");
                return;
            }
            secureValue = p.getInt(K_DT2W, 0);
            systemValue = p.getInt(K_DT2W_SEM, 0);
            secureId = p.getLong(K_SECURE_ID, -1);
            systemId = p.getLong(K_SYSTEM_ID, -1);
            Log.i(TAG, "checking pending wake restore for boot " + boot);
            attempt(true);
            checkpoint(p);
        }

        // SettingsState assigns a new _id on a change, including on then off.
        // Match both the writer and revision so an edited zero stays off.
        private long revision(boolean samsung) {
            try (Cursor cursor = context.getContentResolver().query(
                    samsung ? Settings.System.getUriFor(DT2W_SEM) : Settings.Secure.getUriFor(DT2W),
                    new String[]{"value", "_id", "package"}, null, null, null)) {
                if (cursor == null) throw new IllegalStateException("wake provider unavailable");
                if (cursor.moveToFirst() && "0".equals(cursor.getString(0))
                        && context.getOpPackageName().equals(cursor.getString(2))) {
                    return Long.parseLong(cursor.getString(1));
                }
            }
            return -1;
        }

        private boolean lockedWindow() {
            return !context.getSystemService(UserManager.class).isUserUnlocked()
                    && SystemClock.elapsedRealtime() - start < LIMIT_MS;
        }

        void remember(SharedPreferences p, boolean samsung) {
            try {
                if (session != sSession || !Enter.owner(context) || !lockedWindow()) {
                    return;
                }
                if (samsung) {
                    systemValue = p.getInt(K_DT2W_SEM, 0);
                    if (systemValue > 0) {
                        systemId = revision(true);
                    }
                } else {
                    secureValue = p.getInt(K_DT2W, 0);
                    if (secureValue > 0) {
                        secureId = revision(false);
                    }
                }
            } catch (RuntimeException e) {
                Log.w(TAG, "cannot verify failed wake setting", e);
            }
        }

        private boolean retry(boolean samsung, long id, int value, boolean bootDelivery) {
            if (id < 0 || value <= 0) {
                return false;
            }
            String key = samsung ? DT2W_SEM : DT2W;
            try {
                if (session != sSession) return false;
                int owner = Enter.ownerState(context);
                if (owner <= 0) return owner < 0;
                if (!bootDelivery && !lockedWindow()) return true;
                if (revision(samsung) != id) {
                    Log.i(TAG, "wake retry canceled after change to " + key);
                    return false;
                }
                owner = Enter.ownerState(context);
                if (owner <= 0) return owner < 0;
                if (!bootDelivery && !lockedWindow()) return true;
                writes++;
                boolean accepted = samsung ? Settings.System.putInt(context.getContentResolver(), key, value)
                        : Settings.Secure.putInt(context.getContentResolver(), key, value);
                if (accepted && readWake(context, key, samsung) == value) {
                    Log.i(TAG, "wake retry restored " + key);
                    return false;
                }
                Log.w(TAG, "wake retry rejected or not applied for " + key);
            } catch (RuntimeException e) {
                Log.w(TAG, "wake retry failed for " + key, e);
            }
            return true;
        }

        private void attempt(boolean bootDelivery) {
            if (!retry(false, secureId, secureValue, bootDelivery)) secureId = -1;
            if (!retry(true, systemId, systemValue, bootDelivery)) systemId = -1;
        }

        @Override
        public void run() {
            Log.i(TAG, "locked wake retry started");
            for (int delay = 1000; delay <= 2000; delay += 1000) {
                long remaining = LIMIT_MS - (SystemClock.elapsedRealtime() - start);
                if (remaining <= 0) break;
                long wait = remaining > delay ? delay : remaining / 2;
                if (wait > 0) SystemClock.sleep(wait);
                synchronized (GoDark.class) {
                    if (session != sSession) return;
                    if (SystemClock.elapsedRealtime() - start >= LIMIT_MS) break;
                    long secure = secureId;
                    long system = systemId;
                    attempt(false);
                    if (secure != secureId || system != systemId) {
                        checkpoint(store);
                    }
                    if (!hasWork()) return;
                }
            }
            Log.w(TAG, "locked wake retry incomplete after "
                    + (SystemClock.elapsedRealtime() - start) + " ms, writes=" + writes);
        }
    }

    /** Put back what {@link #apply} changed, once. Never throws. */
    static synchronized void restore(Context c) {
        restore(c, true);
    }

    private static void restore(Context c, boolean settingsChanged) {
        sSession++;
        restore(c, settingsChanged, null);
    }

    private static void restore(Context c, boolean settingsChanged, WakeRetry pending) {
        SharedPreferences p;
        try {
            p = prefs(c);
            if (!p.getBoolean(K_SAVED, false)) {
                if (p.getInt(K_PENDING_BOOT, -1) >= 0) {
                    // A failed new entry can roll back before the new snapshot
                    // replaces our record. Never replay the old session then.
                    if (Enter.inFlight() || !settingsChanged) discard(p);
                    else if (pending == null) new WakeRetry(c, sSession).resume(p);
                }
                return;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "restore state unavailable", e);
            return;
        }
        try {
            boolean wifiAllowed = !settingsChanged || (p.contains(K_AIRPLANE)
                    && (p.getBoolean(K_AIRPLANE, true) || leaveAirplaneMode(c)));
            if (wifiAllowed && p.getBoolean(K_WIFI, false)) {
                restoreWifi(c, p);
            }
            long start = SystemClock.elapsedRealtime();
            boolean retrySecure = settingsChanged && restoreWake(c, p, false, start, false, pending);
            boolean retrySystem = settingsChanged && restoreWake(c, p, true, start, false, pending);
            try {
                if (p.getBoolean(K_BT, false)) {
                    BluetoothAdapter a = adapter(c);
                    if (a != null && !a.isEnabled()) {
                        Log.i(TAG, "back from Abyss: turning Bluetooth on again: " + a.enable());
                    }
                }
            } finally {
                // A provider may have recovered while the other gesture and Bluetooth
                // were restored. Only verified failed rows can be retried later.
                if (retrySecure) {
                    restoreWake(c, p, false, start, true, pending);
                }
                if (retrySystem) {
                    restoreWake(c, p, true, start, true, pending);
                }
            }
            Log.i(TAG, "back from Abyss: initial restore pass finished");
        } catch (RuntimeException e) {
            Log.w(TAG, "restore after Abyss failed", e);
        } finally {
            if (pending == null) discard(p);
            else pending.checkpoint(p);
        }
    }

    private static void discard(SharedPreferences p) {
        try {
            if (p.edit().clear().commit()) {
                return;
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "restore state clear failed", e);
        }
        // A second clear may be a no-op on an already empty in-memory map.
        // Force a new write marking the snapshot consumed.
        try {
            if (!p.edit().clear().putBoolean(K_SAVED, false).commit()) {
                Log.w(TAG, "could not invalidate restore state on disk");
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "restore state invalidation failed", e);
        }
    }

    /** Returns true only for a transient failure eligible for one last attempt. */
    private static boolean restoreWake(Context c, SharedPreferences p, boolean samsung,
            long start, boolean lastAttempt, WakeRetry pending) {
        String key = samsung ? DT2W_SEM : DT2W;
        try {
            int value = p.getInt(samsung ? K_DT2W_SEM : K_DT2W, 0);
            if (value == 0) {
                return false;
            }
            for (int attempt = lastAttempt ? 2 : 0; attempt < 3; attempt++) {
                if (attempt != 0) {
                    int current = readWake(c, key, samsung);
                    if (current == value) {
                        return false;
                    }
                    if (current != 0 || c.getSystemService(UserManager.class).isUserUnlocked()
                            || SystemClock.elapsedRealtime() - start >= 500) {
                        break;
                    }
                }
                try {
                    boolean accepted = samsung ? Settings.System.putInt(c.getContentResolver(), key, value)
                            : Settings.Secure.putInt(c.getContentResolver(), key, value);
                    if (accepted && readWake(c, key, samsung) == value) {
                        return false;
                    }
                } catch (IllegalStateException unavailable) {
                    if (lastAttempt) {
                        throw unavailable;
                    }
                }
                if (attempt == 1) {
                    return true;
                }
            }
            Log.w(TAG, "back from Abyss: wake restore rejected for " + key);
        } catch (RuntimeException e) {
            Log.w(TAG, "back from Abyss: wake restore failed for " + key, e);
        }
        if (pending != null) {
            pending.remember(p, samsung);
        }
        return false;
    }

    /** A failed request must not skip wake and Bluetooth, or opt Wi-Fi into airplane mode. */
    private static boolean leaveAirplaneMode(Context c) {
        try {
            c.getSystemService(ConnectivityManager.class).setAirplaneMode(false);
            return true;
        } catch (RuntimeException e) {
            Log.w(TAG, "back from Abyss: airplane mode restore failed", e);
            try {
                return Settings.Global.getInt(c.getContentResolver(),
                        Settings.Global.AIRPLANE_MODE_ON, -1) == 0;
            } catch (RuntimeException unavailable) {
                return false;
            }
        }
    }

    private static void restoreWifi(Context c, SharedPreferences p) {
        try {
            WifiManager wifi = c.getSystemService(WifiManager.class);
            // Retry only an explicit refusal in the same locked boot callback.
            // Never queue a request for unlock, when the user may have changed the switch.
            long start = SystemClock.elapsedRealtime();
            boolean eligible = canRetryWifi(c, p, wifi);
            if (wifi.setWifiEnabled(true)) {
                return;
            }
            if (eligible && canRetryWifi(c, p, wifi)
                    && SystemClock.elapsedRealtime() - start < 500 && wifi.setWifiEnabled(true)) {
                return;
            }
            Log.w(TAG, "back from Abyss: Wi-Fi restore rejected");
        } catch (RuntimeException e) {
            // Wi-Fi service errors must not skip the remaining wake and Bluetooth settings.
            Log.w(TAG, "back from Abyss: Wi-Fi restore failed", e);
        }
    }

    private static boolean canRetryWifi(Context c, SharedPreferences p, WifiManager wifi) {
        try {
            return p.getBoolean(K_SAVED, false) && p.getBoolean(K_WIFI, false)
                    && !p.getBoolean(K_AIRPLANE, true)
                    && wifi.getWifiState() == WifiManager.WIFI_STATE_DISABLED
                    && Settings.Global.getInt(c.getContentResolver(), Settings.Global.WIFI_ON, -1) == 0
                    && Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, -1) == 0
                    && !c.getSystemService(UserManager.class).isUserUnlocked();
        } catch (RuntimeException e) {
            return false;
        }
    }
}
