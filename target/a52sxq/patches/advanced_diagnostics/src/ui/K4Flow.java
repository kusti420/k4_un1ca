package com.android.systemui.k4;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.TrafficStats;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/** Runs only while the screen is on and mobile data carries the default network. The one owner of the
 * mobile connection's "validated" (as data_flow=unvalidated); K4Network's wifi_valid covers Wi-Fi only.
 * Does the mobile connection still carry traffic while the screen is on? A connection can stay
 * "connected" and receive nothing, and locking the phone can end that before a report is made.
 * Samples the default network's interface after a wake and once more at screen off.
 * While Wi-Fi is the default network the same samples feed wifi_rx (see stall), not data_flow.
 * Records fixed labels only: no interface, address, byte count or app. Main thread only. */
final class K4Flow {
    // Seconds after the wake. Reports say the loss shows within the first minutes.
    static final int[] AT = {20, 60, 120, 180, 300};
    static final long STALL_MS = 60000, STALL_PACKETS = 5;
    static final int WEAK_DBM = -75;
    private final Context context;
    private final K4Network.Sink sink;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable tick = () -> { sample(); next(); };
    private boolean awake, mobile, wifi, running, stalled;
    private long at, waited, unanswered;
    private int step;
    private String iface, last;
    private long rx, tx;

    K4Flow(Context context, K4Network.Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    void screen(boolean on) {
        // The state the user locked the phone in.
        if (!on && running) sample();
        awake = on;
        stop();
        start();
    }

    // From the default network callback.
    void mobile(boolean carries) {
        if (carries == mobile) return;
        mobile = carries;
        stop();
        start();
    }

    // The same samples while Wi-Fi carries the default network, reported as wifi_rx.
    void wifi(boolean carries) {
        if (carries == wifi) return;
        wifi = carries;
        stop();
        start();
    }

    // The first sample is posted: its binder calls stay out of the wake itself.
    private void start() {
        if (!awake || !(mobile || wifi)) return;
        running = true;
        handler.postDelayed(tick, 0);
    }

    void stop() {
        running = false;
        step = 0;
        iface = last = null;
        waited = unanswered = 0;
        // A verdict about a connection no longer watched does not stand.
        if (stalled) { stalled = false; sink.event("wifi_rx","unknown"); }
        handler.removeCallbacks(tick);
    }

    private void next() {
        if (!running || step >= AT.length) return;
        int delay = AT[step] - (step == 0 ? 0 : AT[step-1]);
        step++;
        handler.postDelayed(tick, delay * 1000L);
    }

    private void sample() {
        try {
            ConnectivityManager cm = context.getSystemService(ConnectivityManager.class);
            Network network = cm.getActiveNetwork();
            NetworkCapabilities caps = network == null ? null : cm.getNetworkCapabilities(network);
            LinkProperties link = network == null ? null : cm.getLinkProperties(network);
            if (caps == null || link == null || link.getInterfaceName() == null
                    || !caps.hasTransport(mobile ? NetworkCapabilities.TRANSPORT_CELLULAR
                            : NetworkCapabilities.TRANSPORT_WIFI)) {
                iface = last = null;
                return;
            }
            String name = link.getInterfaceName();
            long in = TrafficStats.getRxPackets(name), out = TrafficStats.getTxPackets(name);
            boolean compare = name.equals(iface);
            long received = in - rx, sent = out - tx;
            iface = name;
            rx = in;
            tx = out;
            long now = SystemClock.elapsedRealtime(), elapsed = now - at;
            at = now;
            if (!compare || in < 0 || out < 0) return;
            if (!mobile) { stall(received,sent,elapsed,caps.getSignalStrength()); return; }
            // Nothing sent and nothing received also covers a stopped uplink queue.
            String value = received > 0
                    ? caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED) ? "ok" : "unvalidated"
                    : sent > 0 ? "no_rx" : "idle";
            if (!value.equals(last)) sink.event("data_flow", last = value);
        } catch (RuntimeException unavailable) {
            iface = last = null;
        }
    }

    // Packets left and none arrived for STALL_MS with the access point in good range. A quiet interval,
    // a weak or unreported signal or any received packet starts over. Nothing is sent to test the link.
    private void stall(long received, long sent, long elapsed, int rssi) {
        boolean visible = rssi >= WEAK_DBM && rssi < 0;
        if (received > 0 || sent <= 0 || !visible) {
            waited = unanswered = 0;
            if (received > 0) { stalled = false; report("ok"); }
            return;
        }
        waited += elapsed;
        unanswered += sent;
        if (waited >= STALL_MS && unanswered >= STALL_PACKETS) { stalled = true; report("bad"); }
    }

    private void report(String value) {
        if (!value.equals(last)) sink.event("wifi_rx", last = value);
    }
}
