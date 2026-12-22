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
import android.bluetooth.BluetoothClass;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.os.ParcelUuid;
import android.system.ErrnoException;
import android.system.Os;
import android.text.TextUtils;
import android.util.Log;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Hands Android's Bluetooth state over to Abyss: /data/misc/abyss/handoff/bluetooth.json,
 * written right before entering, while Android's Bluetooth is still on (GoDark calls it before
 * airplane mode goes on), read by abyssd at its start (abyssd/src/bt_auto.rs has the format),
 * deleted by {@link BootReceiver} after the return. Mode 0640 system:system (setgid dir), like
 * the Wi-Fi hand-over.
 *
 * <p>What goes in: whether Bluetooth was on, and the A2DP headphones that were connected at
 * that moment (address + name), or none. Abyss takes this as its default: Bluetooth turns on by
 * itself only for those headphones, and only when something starts to play (owner, 2026-11-10).
 *
 * <p>Which device: the active A2DP device (the one Android plays on); if that cannot be asked,
 * the first bonded A2DP sink with an open connection. All calls are synchronous binder calls to
 * the Bluetooth app; the system uid passes their permission checks by uid, so no new
 * privileged permission is declared (an unlisted one would crash-loop system_server in privapp
 * enforce mode).
 */
final class BtHandoff {
    private static final String TAG = "AbyssEntry";
    static final String FILE = "/data/misc/abyss/handoff/bluetooth.json";
    /** A2DP sink (headphones / speaker) service class UUID. */
    private static final ParcelUuid A2DP_SINK =
            ParcelUuid.fromString("0000110B-0000-1000-8000-00805F9B34FB");

    private BtHandoff() {}

    /** Never throws. A failure leaves no file: Abyss then keeps Bluetooth off. */
    static void write(Context c) {
        try {
            JSONObject root = build(c);
            File f = new File(FILE);
            File tmp = new File(FILE + ".tmp");
            try (FileOutputStream out = new FileOutputStream(tmp)) {
                out.write(root.toString().getBytes(StandardCharsets.UTF_8));
                out.getFD().sync();
            }
            Os.chmod(tmp.getPath(), 0640);
            if (!tmp.renameTo(f)) {
                throw new IOException("rename " + tmp + " -> " + f);
            }
            JSONObject d = root.optJSONObject("a2dp");
            Log.i(TAG, "bluetooth hand-over: adapter " + (root.optBoolean("adapter_on") ? "on" : "off")
                    + ", headphones " + (d == null ? "none" : d.optString("name") + " ("
                    + d.optString("addr") + ", " + root.optString("how") + ")"));
        } catch (IOException | JSONException | ErrnoException | RuntimeException e) {
            Log.w(TAG, "bluetooth hand-over failed; Abyss will keep Bluetooth off", e);
            clear();
        }
    }

    /** After the return. */
    static void clear() {
        // Also a left-over .tmp (a write that failed half-way holds the same secrets).
        for (String path : new String[] {FILE, FILE + ".tmp"}) {
            File f = new File(path);
            if (f.exists() && !f.delete()) {
                Log.w(TAG, "could not delete " + path);
            }
        }
    }

    private static JSONObject build(Context c) throws JSONException {
        JSONObject root = new JSONObject();
        root.put("v", 1);
        root.put("written_ms", System.currentTimeMillis());
        BluetoothManager bm = c.getSystemService(BluetoothManager.class);
        BluetoothAdapter adapter = bm == null ? null : bm.getAdapter();
        boolean on = false;
        try {
            on = adapter != null && adapter.isEnabled();
        } catch (RuntimeException e) {
            Log.w(TAG, "bluetooth hand-over: adapter state", e);
        }
        root.put("adapter_on", on);
        if (!on) {
            return root;
        }
        String how = "active";
        BluetoothDevice dev = active(adapter);
        if (dev == null) {
            how = "connected";
            dev = connectedSink(adapter);
        }
        if (dev != null) {
            JSONObject d = new JSONObject();
            d.put("addr", dev.getAddress().toUpperCase(Locale.ROOT));
            d.put("name", nameOf(dev));
            root.put("a2dp", d);
            root.put("how", how);
        }
        return root;
    }

    /** The A2DP device Android plays on right now, or null. */
    private static BluetoothDevice active(BluetoothAdapter adapter) {
        try {
            List<BluetoothDevice> l = adapter.getActiveDevices(BluetoothProfile.A2DP);
            if (l != null) {
                for (BluetoothDevice d : l) {
                    if (d != null) {
                        return d;
                    }
                }
            }
        } catch (RuntimeException e) {
            // BLUETOOTH_PRIVILEGED is checked by uid (system passes); logged if that changes.
            Log.w(TAG, "bluetooth hand-over: active A2DP device", e);
        }
        return null;
    }

    /** The first bonded A2DP sink with an open connection, or null. */
    private static BluetoothDevice connectedSink(BluetoothAdapter adapter) {
        try {
            Set<BluetoothDevice> bonded = adapter.getBondedDevices();
            if (bonded == null) {
                return null;
            }
            for (BluetoothDevice d : bonded) {
                if (isSink(d) && d.isConnected()) {
                    return d;
                }
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "bluetooth hand-over: connected devices", e);
        }
        return null;
    }

    private static boolean isSink(BluetoothDevice d) {
        ParcelUuid[] uuids = d.getUuids();
        if (uuids != null) {
            for (ParcelUuid u : uuids) {
                if (A2DP_SINK.equals(u)) {
                    return true;
                }
            }
        }
        BluetoothClass c = d.getBluetoothClass();
        return c != null && c.getMajorDeviceClass() == BluetoothClass.Device.Major.AUDIO_VIDEO;
    }

    private static String nameOf(BluetoothDevice d) {
        String n = d.getAlias();
        if (TextUtils.isEmpty(n)) {
            n = d.getName();
        }
        return TextUtils.isEmpty(n) ? d.getAddress() : n;
    }
}
