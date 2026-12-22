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

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.TrafficStats;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.SystemClock;
import android.telephony.SignalStrength;
import android.telephony.SubscriptionInfo;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import android.util.Log;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The recorder behind {@link NetLog}: a foreground service (its notification tells the user that recording is on)
 * with two logcat children and two threads, the 1 Hz counter sampler with the stall detector, and the path probe.
 * Costs while the screen is off: the logcat rings only (the threads sleep with the phone, there is no wake lock).
 */
public class NetLogService extends Service {
    static final String ACTION_MARK = "org.ichthys.abyss.netlog.MARK";
    private static final String EXTRA_TILE = "tile";
    private static final String CHANNEL = "netlog";
    private static final int NOTE_ID = 0x4e4c;
    /** Probe target: a TCP connect to a well-known anycast address measures the path without sending any data. */
    private static final String PROBE_HOST = "1.1.1.1";
    private static final int PROBE_PORT = 443, PROBE_TIMEOUT_MS = 2000;

    private volatile boolean running;
    private Process radio, main;
    private Thread sampler, prober;
    private File dir;

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        boolean manual = intent != null && ACTION_MARK.equals(intent.getAction());
        if (!NetLog.isOn(this)) {
            // Started with startForegroundService (boot, tile, a mark racing the switch): the promise to go foreground
            // must be kept even when there is nothing to record, or the system kills the whole app 10 s later.
            if (!running) {
                foreground();
                stopForeground(STOP_FOREGROUND_REMOVE);
            }
            if (manual) Toast.makeText(this, R.string.zzz_net_turn_on, Toast.LENGTH_SHORT).show();
            stopSelf();
            return START_NOT_STICKY;
        }
        start();
        if (manual) {
            int success = intent.getBooleanExtra(EXTRA_TILE, false)
                    ? R.string.zzz_net_tile_marked : R.string.zzz_net_marked;
            boolean saved = mark("MARK", "user marked a problem");
            Toast.makeText(this, saved ? success : R.string.zzzzzz_net_mark_failed, Toast.LENGTH_SHORT).show();
        }
        return START_STICKY;
    }

    private void foreground() {
        NotificationManager nm = getSystemService(NotificationManager.class);
        nm.createNotificationChannel(new NotificationChannel(CHANNEL, getString(R.string.zzz_net_title), NotificationManager.IMPORTANCE_LOW));
        PendingIntent open = PendingIntent.getActivity(this, 0, new Intent(this, NetLogActivity.class),
                PendingIntent.FLAG_IMMUTABLE);
        Notification n = new Notification.Builder(this, CHANNEL)
                .setSmallIcon(android.R.drawable.stat_notify_sync_noanim)
                .setContentTitle(getString(R.string.zzz_net_notification))
                .setContentText(getString(R.string.zzz_net_actions))
                .setContentIntent(open)
                .setOngoing(true)
                .build();
        if (Build.VERSION.SDK_INT >= 34) {
            startForeground(NOTE_ID, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
        } else {
            startForeground(NOTE_ID, n);
        }
    }

    private synchronized void start() {
        if (running) return;
        running = true;
        dir = NetLog.begin(this);
        foreground();
        NetLog.append(dir, new File(dir, "stalls.log"), "=== START " + NetLog.now() + " " + Build.DISPLAY + " uptime "
                + SystemClock.elapsedRealtime() / 1000 + " s");
        radio = logcat("radio", "radio.log", NetLog.RADIO_KB, NetLog.RADIO_FILES);
        main = logcat("main,system,crash", "main.log", NetLog.MAIN_KB, NetLog.MAIN_FILES);
        sampler = new Thread(this::sample, "netlog-1hz");
        prober = new Thread(this::probe, "netlog-probe");
        sampler.start();
        prober.start();
        Log.i(NetLog.TAG, "recording to " + dir);
    }

    private Process logcat(String buffers, String file, int kb, int files) {
        try {
            // Resolve rotations relative to this directory inode. After Delete, an old child
            // cannot reopen its ring in the new directory at the same path.
            return new ProcessBuilder("logcat", "-b", buffers, "-v", "threadtime", "-f", file,
                    "-r", String.valueOf(kb), "-n", String.valueOf(files)).directory(dir).redirectErrorStream(true).start();
        } catch (IOException e) {
            NetLog.append(dir, new File(dir, "stalls.log"), "=== logcat " + buffers + " failed: " + e);
            return null;
        }
    }

    @Override
    public void onDestroy() {
        running = false;
        if (radio != null) radio.destroy();
        if (main != null) main.destroy();
        if (sampler != null) sampler.interrupt();
        if (prober != null) prober.interrupt();
        NetLog.finish(dir);
        super.onDestroy();
    }

    // ---- 1 Hz counters and the stall detector ----

    /** rx packets, tx packets, rx bytes, tx bytes per interface, from /proc/net/dev or (when unreadable) TrafficStats. */
    private Map<String, long[]> counters() {
        Map<String, long[]> m = new LinkedHashMap<>();
        try (BufferedReader r = new BufferedReader(new FileReader("/proc/net/dev"))) {
            for (String l; (l = r.readLine()) != null; ) {
                int c = l.indexOf(':');
                if (c < 0) continue;
                String name = l.substring(0, c).trim();
                if (!(name.startsWith("rmnet") || name.startsWith("wlan") || name.startsWith("tun") || name.startsWith("swlan"))) continue;
                String[] f = l.substring(c + 1).trim().split("\\s+");
                if (f.length < 10) continue;
                m.put(name, new long[] {Long.parseLong(f[1]), Long.parseLong(f[9]), Long.parseLong(f[0]), Long.parseLong(f[8])});
            }
            if (!m.isEmpty()) return m;
        } catch (IOException | RuntimeException ignored) {
        }
        for (String name : interfaces()) {
            m.put(name, new long[] {TrafficStats.getRxPackets(name), TrafficStats.getTxPackets(name),
                    TrafficStats.getRxBytes(name), TrafficStats.getTxBytes(name)});
        }
        return m;
    }

    private List<String> interfaces() {
        List<String> out = new ArrayList<>();
        ConnectivityManager cm = getSystemService(ConnectivityManager.class);
        for (Network n : cm.getAllNetworks()) {
            LinkProperties lp = cm.getLinkProperties(n);
            if (lp != null && lp.getInterfaceName() != null && !out.contains(lp.getInterfaceName())) out.add(lp.getInterfaceName());
        }
        if (!out.contains("rmnet_ipa0")) out.add("rmnet_ipa0");
        return out;
    }

    /** Interface of the default network's physical link (under a VPN: the link the VPN rides on), or null. */
    private String physicalDefault() {
        ConnectivityManager cm = getSystemService(ConnectivityManager.class);
        Network link = cm.getActiveNetwork();
        if (link == null) return null;
        NetworkCapabilities caps = cm.getNetworkCapabilities(link);
        if (caps == null) return null;
        if (caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) {
            // Missing or multiple underlays cannot identify one physical counter stream.
            List<Network> underlays = caps.getUnderlyingNetworks();
            if (underlays == null || underlays.size() != 1) return null;
            link = underlays.get(0);
            if (link == null) return null;
            caps = cm.getNetworkCapabilities(link);
            if (caps == null || caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) return null;
        }
        LinkProperties lp = cm.getLinkProperties(link);
        return lp == null ? null : lp.getInterfaceName();
    }

    private void sample() {
        File f = new File(dir, "net1hz.log"), stalls = new File(dir, "stalls.log");
        // Three prior readings plus this reading span three intervals on one continuous link.
        long[][] history = new long[3][];
        long[] times = new long[3];
        int count = 0;
        String windowIface = null;
        long lastStall = 0;
        int tick = 0;
        while (running) {
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                return;
            }
            try {
                Map<String, long[]> cur = counters();
                long now = SystemClock.elapsedRealtime();
                String def = physicalDefault();
                StringBuilder b = new StringBuilder(NetLog.now()).append(" default=").append(def);
                for (Map.Entry<String, long[]> e : cur.entrySet()) {
                    long[] v = e.getValue();
                    if (v[0] == 0 && v[1] == 0) continue;          // an interface that never carried a packet
                    b.append(' ').append(e.getKey()).append(" rxp=").append(v[0]).append(" txp=").append(v[1])
                            .append(" rxb=").append(v[2]).append(" txb=").append(v[3]);
                }
                NetLog.append(dir, f, b.toString());
                long[] current = def == null ? null : cur.get(def);
                if (current == null || current[0] < 0 || current[1] < 0) {
                    count = 0;
                } else {
                    if (count > 0) {
                        long[] last = history[count - 1];
                        if (!def.equals(windowIface) || current[0] < last[0] || current[1] < last[1]) count = 0;
                    }
                    if (count == 3) {
                        long tx = current[1] - history[0][1];
                        // Allow scheduler jitter only while the whole window still rounds to three seconds.
                        if (now - times[0] < 3500 && tx >= 5 && current[0] == history[0][0] && now - lastStall > 15000) {
                            lastStall = now;
                            mark("STALL", "default=" + def + " tx+" + tx + " rx+0 in 3 s");
                        }
                        System.arraycopy(history, 1, history, 0, 2);
                        System.arraycopy(times, 1, times, 0, 2);
                        count--;
                    }
                    windowIface = def;
                    history[count] = current;
                    times[count++] = now;
                }
                if (++tick % 600 == 0) {
                    NetLog.cap(dir, f);
                    NetLog.cap(dir, stalls);
                    NetLog.cap(dir, new File(dir, "probe.log"));
                }
            } catch (RuntimeException e) {
                count = 0;
                NetLog.append(dir, stalls, "=== sampler error " + e);
            }
        }
    }

    // ---- path probe ----

    private void probe() {
        File f = new File(dir, "probe.log");
        PowerManager pm = getSystemService(PowerManager.class);
        ConnectivityManager cm = getSystemService(ConnectivityManager.class);
        // A present handle lost its last probe. True means its current loss streak was reported.
        Map<Long, Boolean> previousLosses = new LinkedHashMap<>();
        while (running) {
            try {
                Thread.sleep(3000);
            } catch (InterruptedException e) {
                return;
            }
            if (!pm.isInteractive()) {
                previousLosses.clear();
                continue;
            }
            try {
                Map<Long, Boolean> losses = new LinkedHashMap<>();
                List<String> newlyStalled = new ArrayList<>();
                StringBuilder b = new StringBuilder(NetLog.now());
                for (Network n : cm.getAllNetworks()) {
                    NetworkCapabilities c = cm.getNetworkCapabilities(n);
                    LinkProperties lp = cm.getLinkProperties(n);
                    if (c == null || lp == null || !c.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) continue;
                    String kind = c.hasTransport(NetworkCapabilities.TRANSPORT_VPN) ? "vpn"
                            : c.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) ? "wifi"
                            : c.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) ? "mobile" : "other";
                    String r = connect(n);
                    if ("LOSS".equals(r)) {
                        long handle = n.getNetworkHandle();
                        Boolean reported = previousLosses.get(handle);
                        if (Boolean.FALSE.equals(reported)) {
                            newlyStalled.add(kind + "(" + lp.getInterfaceName() + ") handle=" + handle);
                        }
                        losses.put(handle, reported != null);
                    }
                    b.append(' ').append(kind).append('(').append(lp.getInterfaceName()).append(")=").append(r);
                }
                NetLog.append(dir, f, b.toString());
                // A missing network, successful connection or per-path error breaks that handle's streak.
                previousLosses = losses;
                if (!newlyStalled.isEmpty()) mark("STALL", "probe lost twice: " + String.join(", ", newlyStalled));
            } catch (RuntimeException e) {
                previousLosses.clear();
                NetLog.append(dir, f, NetLog.now() + " probe error " + e);
            }
        }
    }

    /** Milliseconds a TCP connect over {@code n} took, or LOSS / the error. */
    private static String connect(Network n) {
        long t = SystemClock.elapsedRealtime();
        try (Socket s = n.getSocketFactory().createSocket()) {
            s.connect(new InetSocketAddress(PROBE_HOST, PROBE_PORT), PROBE_TIMEOUT_MS);
            return String.valueOf(SystemClock.elapsedRealtime() - t);
        } catch (java.net.SocketTimeoutException e) {
            return "LOSS";
        } catch (IOException | RuntimeException e) {
            return "ERR:" + e.getClass().getSimpleName();
        }
    }

    // ---- marks ----

    /** The line in stalls.log is the marker. Its network snapshot is optional and capped. */
    private boolean mark(String kind, String what) {
        String line = "=== " + kind + " " + NetLog.now() + " " + what;
        boolean saved = NetLog.append(dir, new File(dir, "stalls.log"), line);
        if (saved) Log.i(NetLog.TAG, line);
        File snapshot = NetLog.snapshotFile(dir, kind);
        if (snapshot == null) return saved;
        // State collection can block. Recheck ownership on publication, never hold the lock over Binder.
        NetLog.append(dir, snapshot, line + "\n" + state());
        return saved;
    }

    /** Radio, Wi-Fi and network state in text, from public APIs (no dumpsys: the app may not run it). */
    String state() {
        StringBuilder b = new StringBuilder();
        try {
            TelephonyManager tm = getSystemService(TelephonyManager.class);
            for (int slot = 0; slot < tm.getActiveModemCount(); slot++) {
                b.append("slot").append(slot).append(" simState=").append(tm.getSimState(slot)).append('\n');
            }
            List<SubscriptionInfo> subs = getSystemService(SubscriptionManager.class).getActiveSubscriptionInfoList();
            int dataSub = SubscriptionManager.getDefaultDataSubscriptionId();
            if (subs != null) {
                for (SubscriptionInfo si : subs) {
                    TelephonyManager t = tm.createForSubscriptionId(si.getSubscriptionId());
                    b.append(si.getSubscriptionId() == dataSub ? "* " : "  ").append("sub").append(si.getSubscriptionId())
                            .append(" slot").append(si.getSimSlotIndex()).append(" operator=").append(t.getNetworkOperatorName())
                            .append(" mccmnc=").append(t.getNetworkOperator()).append(" dataNetworkType=").append(t.getDataNetworkType())
                            .append(" voiceNetworkType=").append(t.getVoiceNetworkType()).append(" dataState=").append(t.getDataState())
                            .append(" dataEnabled=").append(t.isDataEnabled()).append(" roaming=").append(t.isNetworkRoaming()).append('\n');
                    b.append("    serviceState=").append(t.getServiceState()).append('\n');
                    SignalStrength ss = t.getSignalStrength();
                    b.append("    signal=").append(ss).append('\n');
                }
            }
        } catch (RuntimeException e) {
            b.append("telephony: ").append(e).append('\n');
        }
        try {
            WifiInfo wi = getSystemService(WifiManager.class).getConnectionInfo();
            if (wi != null) {
                b.append("wifi rssi=").append(wi.getRssi()).append(" linkSpeed=").append(wi.getLinkSpeed()).append(" freq=")
                        .append(wi.getFrequency()).append(" standard=").append(wi.getWifiStandard()).append(" state=")
                        .append(wi.getSupplicantState()).append('\n');
            }
        } catch (RuntimeException e) {
            b.append("wifi: ").append(e).append('\n');
        }
        try {
            ConnectivityManager cm = getSystemService(ConnectivityManager.class);
            Network active = cm.getActiveNetwork();
            for (Network n : cm.getAllNetworks()) {
                b.append(n.equals(active) ? "* " : "  ").append("network ").append(n).append(' ')
                        .append(cm.getNetworkCapabilities(n)).append('\n').append("    ").append(cm.getLinkProperties(n)).append('\n');
            }
        } catch (RuntimeException e) {
            b.append("connectivity: ").append(e).append('\n');
        }
        b.append("counters:");
        for (Map.Entry<String, long[]> e : counters().entrySet()) {
            if (e.getValue()[0] == 0 && e.getValue()[1] == 0) continue;
            b.append(' ').append(e.getKey()).append(" rxp=").append(e.getValue()[0]).append(" txp=").append(e.getValue()[1]);
        }
        return b.append('\n').toString();
    }

    static void requestMark(Context c) {
        Intent request = new Intent(c, NetLogService.class).setAction(ACTION_MARK)
                .putExtra(EXTRA_TILE, c instanceof MarkTile);
        try {
            if (c.startForegroundService(request) != null) return;
        } catch (IllegalStateException | SecurityException ignored) {
            // No service callback if the system rejects the request.
        }
        Toast.makeText(c, R.string.zzzzzz_net_mark_failed, Toast.LENGTH_SHORT).show();
    }
}
