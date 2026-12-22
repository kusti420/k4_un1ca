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
import android.net.wifi.WifiManager;
import android.provider.Settings;
import android.system.ErrnoException;
import android.system.Os;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

/**
 * What {@link GoDark} left switched off, read back right before the enter request, for abyssd's
 * going-dark screen (abyssd/src/descent.rs: "SWITCHED OFF · checked by Abyss"). abyssd cannot ask
 * the framework once it is stopped, so the entry app writes what it sees; abyssd shows a line it
 * has no file for as "?" instead of a tick.
 *
 * <p>{@code /data/misc/abyss/handoff/godark.json}, one writer (this class), 0640 so abyssd reads
 * it through group system; deleted after the return ({@link BootReceiver}) and on a rollback
 * ({@link Enter#rollback}). Holds no secrets. Format:
 * {@code {"v":1,"airplane_on":true,"wifi_off":true,"bt":"off|turning_off|was_off|on","dt2w_off":true}}.
 */
final class GoDarkHandoff {
    private static final String TAG = "AbyssEntry";
    static final String FILE = "/data/misc/abyss/handoff/godark.json";
    /** AOSP Secure key, and One UI's own (Settings.System, sic "tab"; GoDark on the One UI port). */
    private static final String DT2W = "double_tap_to_wake";
    private static final String DT2W_SEM = "double_tab_to_wake_up";

    private GoDarkHandoff() {}

    /** The JSON text (pure; host-tested). {@code bt}: off, turning_off, was_off or on. */
    static String json(boolean airplaneOn, boolean wifiOff, String bt, boolean dt2wOff) {
        return "{\"v\":1,\"airplane_on\":" + airplaneOn + ",\"wifi_off\":" + wifiOff
                + ",\"bt\":\"" + bt + "\",\"dt2w_off\":" + dt2wOff + "}";
    }

    /** Bluetooth's state word: {@code forced} = GoDark asked it to turn off. */
    static String btWord(boolean forced, Integer state) {
        if (state == null || state == BluetoothAdapter.STATE_OFF) {
            return forced ? "off" : "was_off";
        }
        return state == BluetoothAdapter.STATE_TURNING_OFF ? "turning_off" : "on";
    }

    /** Reads back what is off now and writes the file. Never throws; a failure leaves no file. */
    static void write(Context c, boolean btForced) {
        try {
            boolean airplane = Settings.Global.getInt(c.getContentResolver(),
                    Settings.Global.AIRPLANE_MODE_ON, 0) == 1;
            WifiManager wm = c.getSystemService(WifiManager.class);
            boolean wifiOff = wm == null || wm.getWifiState() == WifiManager.WIFI_STATE_DISABLED;
            BluetoothManager bm = c.getSystemService(BluetoothManager.class);
            BluetoothAdapter a = bm == null ? null : bm.getAdapter();
            String bt = btWord(btForced, a == null ? null : a.getState());
            boolean dt2wOff = Settings.Secure.getInt(c.getContentResolver(), DT2W, 0) == 0
                    && Settings.System.getInt(c.getContentResolver(), DT2W_SEM, 0) == 0;
            String text = json(airplane, wifiOff, bt, dt2wOff);
            File f = new File(FILE);
            File tmp = new File(FILE + ".tmp");
            try (FileOutputStream out = new FileOutputStream(tmp)) {
                out.write(text.getBytes(StandardCharsets.UTF_8));
                out.getFD().sync();
            }
            Os.chmod(tmp.getPath(), 0640);
            if (!tmp.renameTo(f)) {
                throw new IOException("rename " + tmp + " -> " + f);
            }
            Log.i(TAG, "go dark hand-over: " + text);
        } catch (IOException | ErrnoException | RuntimeException e) {
            Log.w(TAG, "go dark hand-over failed; Abyss shows those lines unchecked", e);
            clear();
        }
    }

    /** After the return, and on a rollback. */
    static void clear() {
        for (String path : new String[] {FILE, FILE + ".tmp"}) {
            File f = new File(path);
            if (f.exists() && !f.delete()) {
                Log.w(TAG, "could not delete " + path);
            }
        }
    }
}
