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
 * DECISIONS "Added 15:50 (optimist-2)": time in Abyss, battery used, "calls
 * did not reach the phone"; "Added 16:25": snapshots at enter/exit only, no wake for logging;
 * reports/optimist2.md #2 "only measured numbers"; #6 the crash variant).
 *
 * <p>Everything comes from files abyssd already writes (one writer each, read only here):
 * <ul>
 * <li>{@code out/energy.jsonl}: the last finished session (energy.rs record v1: start/end, levels,
 *     measured mAh from charge_counter, charging time).</li>
 * <li>{@code out/energy_live.json} while Abyss is NOT running: a session that never reached its
 *     clean exit (crash, SIGKILL, battery dead, force restart); abyssd appends it to the ledger as
 *     "crash" at its next start.</li>
 * </ul>
 * The abyssd in this ROM has no battery-life estimate and no "music only" start after crashes, so
 * the card says nothing about them (test/entry/daemon_files.py: no field here that abyssd lacks).
 * Shown in the app only (no notification: notification-listener apps could read it, a
 * concealment rule on the One UI port), until the user taps OK. Only the display labels use Android resources.
 * Calculations and formatting are host-tested.
 */
final class WelcomeBack {
    static final String LEDGER = "/data/misc/abyss/out/energy.jsonl";
    static final String LIVE = "/data/misc/abyss/out/energy_live.json";
    /** Why the last session left (abyss.rc LEAVE writes sys.abyss.leave_why; mtime = when). */
    static final String LAST_LEAVE = "/data/misc/abyss/last_leave";
    /** abyssd's own log of the last session (truncated at each start, kept after a crash). */
    static final String SESSION_LOG = "/data/misc/abyss/out/session.log";
    /** Log lines shown under an unexpected end. */
    static final int LOG_TAIL_LINES = 6;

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
        return c;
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
}
