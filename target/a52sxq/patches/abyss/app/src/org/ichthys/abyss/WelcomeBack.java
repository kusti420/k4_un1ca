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

import android.content.Context;

import java.util.Map;

/**
 * "Back from Abyss": the data of the welcome-back card in the control center (abyss-design
 * DECISIONS "Added 15:50 (optimist-2)": time in Abyss, battery used, estimate vs actual, "calls
 * did not reach the phone"; "Added 16:25": snapshots at enter/exit only, no wake for logging;
 * reports/optimist2.md #2 "only measured numbers"; #6 the crash variant).
 *
 * <p>Everything comes from files abyssd already writes (one writer each, read only here):
 * <ul>
 * <li>{@code out/energy.jsonl}: the last finished session (energy.rs record v1: start/end, levels,
 *     measured mAh from charge_counter, charging time, and since the estimator the additive
 *     {@code estimate.first} = the hours estimate shown at the start).</li>
 * <li>{@code out/energy_live.json} while Abyss is NOT running: a session that never reached its
 *     clean exit (crash, SIGKILL, battery dead, force restart); abyssd appends it to the ledger as
 *     "crash" at its next start.</li>
 * <li>{@code out/safe.json} (safe.rs): whether the next session will start as music only.</li>
 * </ul>
 * Shown in the app only (no notification: notification-listener apps could read it, a
 * concealment rule on the One UI port), until the user taps OK. Only the display labels use Android resources.
 * Calculations and formatting are host-tested.
 */
final class WelcomeBack {
    static final String LEDGER = "/data/misc/abyss/out/energy.jsonl";
    static final String LIVE = "/data/misc/abyss/out/energy_live.json";
    static final String SAFE = "/data/misc/abyss/out/safe.json";
    /** Why the last session left (abyss.rc LEAVE writes sys.abyss.leave_why; mtime = when). */
    static final String LAST_LEAVE = "/data/misc/abyss/last_leave";
    /** abyssd's own log of the last session (truncated at each start, kept after a crash). */
    static final String SESSION_LOG = "/data/misc/abyss/out/session.log";
    /** Log lines shown under an unexpected end. */
    static final int LOG_TAIL_LINES = 6;
    /** safe.rs SAFE_AFTER. */
    static final int SAFE_AFTER = 2;
    /** Below this much measured charge (2 gauge steps of 4.5 mAh) the pace is not compared. */
    static final double MIN_COMPARE_MAH = 9.0;
    static final long MIN_COMPARE_MS = 10 * 60 * 1000;
    /** The estimate's mode must cover this share of the time off the charger (estimate.rs uses the
     *  same 70 % for its "sessions" basis), else the whole-session pace is not the same thing. */
    static final double MIN_MODE_SHARE = 0.7;

    /** Why there is no pace to compare: too short, or the session was mostly something else. */
    enum NoPace { SHORT, MIXED }

    private WelcomeBack() {}

    /** One session as the card shows it. Numbers are null when the record lacks them. */
    static final class Card {
        long startMs;
        long endMs;
        long durationMs;
        long chargingMs;
        /** Did not end cleanly (end_reason crash, or a live file found while Abyss is off). */
        boolean crashed;
        Integer levelStart;
        Integer levelEnd;
        Double measuredMah;
        /** The estimate shown at the start (estimate.first), if any. */
        Double estHours;
        Double estLo;
        Double estHi;
        Double estMa;
        String estMode;
        /** Hours the battery would have lasted at this session's measured pace, scaled like the
         *  estimate (estimate hours × estimate mA ÷ measured average mA); null = not comparable. */
        Double paceHours;
        /** Set when {@link #paceHours} is null but an estimate exists. */
        NoPace noPace;
    }

    private static Double num(Object o) {
        return o instanceof Number ? ((Number) o).doubleValue() : null;
    }

    private static long lng(Object o) {
        return o instanceof Number ? ((Number) o).longValue() : 0;
    }

    /** A card from one energy.jsonl record (ModJson map); null if it is not a v1 record. */
    static Card fromRecord(Map<String, Object> r, boolean live) {
        if (r == null || lng(r.get("version")) != 1) {
            return null;
        }
        Card c = new Card();
        c.startMs = lng(r.get("start_ms"));
        c.endMs = lng(r.get("end_ms"));
        c.durationMs = lng(r.get("duration_ms"));
        c.chargingMs = lng(r.get("charging_ms"));
        c.crashed = live || "crash".equals(r.get("end_reason"));
        Double ls = num(r.get("level_start"));
        Double le = num(r.get("level_end"));
        c.levelStart = ls == null ? null : (int) Math.round(ls);
        c.levelEnd = le == null ? null : (int) Math.round(le);
        c.measuredMah = num(r.get("measured_mah"));
        Object est = r.get("estimate");
        if (est instanceof Map) {
            Object first = ((Map<?, ?>) est).get("first");
            if (first instanceof Map) {
                Map<?, ?> f = (Map<?, ?>) first;
                c.estHours = num(f.get("hours"));
                c.estLo = num(f.get("hours_lo"));
                c.estHi = num(f.get("hours_hi"));
                c.estMa = num(f.get("ma"));
                Object m = f.get("mode");
                c.estMode = m instanceof String ? (String) m : null;
            }
        }
        long dischargeMs = c.durationMs - c.chargingMs;
        if (c.estHours == null || c.estMa == null || c.estMa <= 0) {
            return c;
        }
        if (c.measuredMah == null || c.measuredMah < MIN_COMPARE_MAH || dischargeMs < MIN_COMPARE_MS) {
            c.noPace = NoPace.SHORT;
            return c;
        }
        // Only a music mode, and only when the session was mostly spent in it: the start estimate
        // is for that mode with the screen off; the measured average covers the whole session.
        long modeMs = 0;
        Object modes = r.get("modes");
        if (modes instanceof Map && c.estMode != null) {
            modeMs = lng(((Map<?, ?>) modes).get(c.estMode));
        }
        boolean music = c.estMode != null && !c.estMode.startsWith("idle");
        if (!music || modeMs < MIN_MODE_SHARE * dischargeMs) {
            c.noPace = NoPace.MIXED;
            return c;
        }
        double measuredMa = c.measuredMah / (dischargeMs / 3_600_000.0);
        if (measuredMa > 0) {
            c.paceHours = c.estHours * c.estMa / measuredMa;
        }
        return c;
    }

    /** The real pace is inside the estimate's 80 % range (null = nothing to compare). */
    static Boolean inside(Card c) {
        if (c.paceHours == null || c.estLo == null || c.estHi == null) {
            return null;
        }
        return c.paceHours >= c.estLo && c.paceHours <= c.estHi;
    }

    @SuppressWarnings("unchecked")
    private static Map<String, Object> record(String line) {
        try {
            Object value = ModJson.parse(line.trim());
            if (value instanceof Map && lng(((Map<?, ?>) value).get("version")) == 1
                    && lng(((Map<?, ?>) value).get("start_ms")) > 0) {
                return (Map<String, Object>) value;
            }
        } catch (RuntimeException e) {
            // Torn line or snapshot. Keep the last valid completion.
        }
        return null;
    }

    /** The last append wins after clock corrections. Only a pending live file can override it. */
    static Card newest(String ledger, String live, boolean abyssRunning) {
        Card snapshot = live == null || abyssRunning ? null : fromRecord(record(live), true);
        Card last = null;
        if (ledger != null) {
            String[] lines = ledger.split("\n");
            for (int i = lines.length - 1; i >= 0; i--) {
                Map<String, Object> completed = record(lines[i]);
                if (completed == null) continue;
                if (last == null) last = fromRecord(completed, false);
                // Only scan earlier lines if a live file might still be stale.
                if (snapshot == null || !BatterySession.pending(snapshot.startMs,
                        lng(completed.get("start_ms")))) {
                    return last;
                }
            }
        }
        return snapshot;
    }

    /**
     * Whether the NEXT session starts as music only (safe.rs): with "running" still set (Abyss is
     * not running now, so the last session never reached its clean exit) the next start adds one.
     */
    static boolean musicOnlyNext(String safe, boolean abyssRunning) {
        if (safe == null || abyssRunning) {
            return false;
        }
        try {
            Object v = ModJson.parse(safe.trim());
            if (!(v instanceof Map)) {
                return false;
            }
            Map<?, ?> m = (Map<?, ?>) v;
            if (lng(m.get("v")) != 1) {
                return false;
            }
            long crashes = lng(m.get("crashes"));
            if (Boolean.TRUE.equals(m.get("running"))) {
                crashes++;
            }
            return crashes >= SAFE_AFTER;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** The reason word from last_leave ("" when unreadable). */
    static String leaveWhy(String text) {
        if (text == null) {
            return "";
        }
        String w = text.trim();
        return w.matches("[a-z-]{1,32}") ? w : "";
    }

    /** The end was not the person's own choice (the card then shows the log's last lines). */
    static boolean unexpected(String why) {
        return !why.isEmpty() && !why.equals("user") && !why.equals("guard-hold");
    }

    /** The last {@code n} non-empty lines of {@code text}. */
    static String tail(String text, int n) {
        if (text == null) {
            return "";
        }
        String[] l = text.split("\n");
        StringBuilder sb = new StringBuilder();
        int taken = 0;
        for (int i = l.length - 1; i >= 0 && taken < n; i--) {
            String s = l[i].trim();
            if (s.isEmpty()) {
                continue;
            }
            sb.insert(0, (s.length() > 160 ? s.substring(0, 160) + "…" : s) + (taken > 0 ? "\n" : ""));
            taken++;
        }
        return sb.toString();
    }

    /** "3.5 mm", "USB DAC", "Bluetooth" (+ " radio"), "nothing playing" for an estimator mode. */
    static String modeLabel(Context context, String mode) {
        if (mode == null || mode.isEmpty()) {
            return null;
        }
        if (mode.startsWith("idle")) {
            return context.getString(R.string.zz_return_idle);
        }
        String[] p = mode.split("/", 2);
        String out = p[0].equals("jack") ? context.getString(R.string.zz_return_jack)
                : p[0].startsWith("usb") ? context.getString(R.string.zz_return_usb)
                : p[0].equals("bt") ? "Bluetooth" : p[0];
        return p.length > 1 && p[1].equals("stream")
                ? context.getString(R.string.zz_return_radio, out) : out;
    }

    /** "7 h 40 min", "35 min", "under a minute". */
    static String duration(Context context, long ms) {
        long min = ms / 60_000;
        if (min < 1) {
            return context.getString(R.string.zz_return_short);
        }
        if (min < 60) {
            return context.getString(R.string.zz_return_minutes, min);
        }
        return context.getString(R.string.zz_return_elapsed, min / 60, min % 60);
    }

    /** Hours as the estimator prints them: "≈ 58 h", "≈ 40 min". */
    static String hours(Context context, double h) {
        return h >= 1 ? context.getString(R.string.zz_return_hours, Math.round(h))
                : context.getString(R.string.zz_return_minutes, Math.round(h * 60));
    }
}
