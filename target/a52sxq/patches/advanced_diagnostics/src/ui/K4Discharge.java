package com.android.systemui.k4;

import android.content.Context;
import android.os.BatteryManager;
import android.os.SystemClock;

/** Owner of the screen-on discharge record. One interval runs from a screen on to the next screen off,
 * unplugged and in one process, so also in one boot. Read on those two edges only: no timer, no wake
 * lock. A plug event, a missing end value or a restart leaves no verdict. The record is delivered at
 * the next wake, when the recorder is certainly listening. */
final class K4Discharge {
    static final long MIN_MS = 600000, MAX_MS = 6 * 3600000L;
    // Mean current that counts as a finding. A coarse fixed limit, not a calibrated baseline.
    static final long HIGH_MA = 1000;
    private static final String UNKNOWN = "unknown";
    private final Context context;
    private final K4Network.Sink sink;
    private int plugged = -1, temperature = -1;
    private boolean waiting; // awake since the last screen edge, no interval started yet
    private long start = -1;
    private int startCharge, startTemperature;
    private String verdict;
    private long seconds, from, to;
    private int heatFrom, heatTo;

    K4Discharge(Context context, K4Network.Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    /** Every battery broadcast: plug state and temperature in tenths of a degree, -1 if absent. */
    void battery(int plug, int deci) {
        plugged = plug;
        temperature = deci;
        if (plug != 0) {
            if (start >= 0) verdict = UNKNOWN;
            start = -1;
            waiting = false;
        } else if (waiting) begin();
    }

    /** Screen on, after the recorder has accepted it. */
    void wake() {
        if (verdict != null) {
            if ("bad".equals(verdict)) sink.event("drain",UNKNOWN); // one finding per interval
            if (!UNKNOWN.equals(verdict)) {
                sink.event("drain_s",Long.toString(seconds));
                sink.event("drain_q0",Long.toString(from));
                sink.event("drain_q1",Long.toString(to));
                sink.event("drain_c0",Integer.toString(heatFrom));
                sink.event("drain_c1",Integer.toString(heatTo));
            }
            sink.event("drain",verdict);
            verdict = null;
        }
        start = -1;
        waiting = true;
        if (plugged == 0) begin();
    }

    /** Screen off. */
    void sleep() {
        waiting = false;
        if (start < 0) return;
        long ms = SystemClock.elapsedRealtime() - start;
        start = -1;
        if (ms < MIN_MS) return; // too short to judge, says nothing
        int charge = charge();
        verdict = UNKNOWN;
        if (ms > MAX_MS || plugged != 0 || temperature < 0 || charge < 0 || charge > startCharge) return;
        // uAh over ms to mA: uAh * 3600 / ms.
        verdict = (startCharge - charge) * 3600L / ms >= HIGH_MA ? "bad" : "ok";
        seconds = ms / 1000;
        from = startCharge / 1000;
        to = charge / 1000;
        heatFrom = startTemperature;
        heatTo = temperature;
    }

    private void begin() {
        if (temperature < 0) return;
        int charge = charge();
        if (charge < 0) return;
        waiting = false;
        start = SystemClock.elapsedRealtime();
        startCharge = charge;
        startTemperature = temperature;
    }

    // uAh. Outside a phone battery's range the counter is unsupported or in another unit.
    private int charge() {
        try {
            int value = context.getSystemService(BatteryManager.class)
                    .getIntProperty(BatteryManager.BATTERY_PROPERTY_CHARGE_COUNTER);
            return value >= 100000 && value <= 30000000 ? value : -1;
        } catch (RuntimeException unavailable) {
            return -1;
        }
    }
}
