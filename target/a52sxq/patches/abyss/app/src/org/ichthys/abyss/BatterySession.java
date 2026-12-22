package org.ichthys.abyss;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.NoSuchFileException;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** One completed or interrupted energy.rs record. Missing measurements must stay distinct from zero. */
final class BatterySession {
    final long start, duration, charging;
    final double total;
    final boolean coarse, crashed, mixed, partial, unavailable, clockShift;
    private final Map<?, ?> parts;

    private BatterySession(Map<?, ?> r, boolean interrupted) {
        start = (long) number(r.get("start_ms"));
        duration = (long) number(r.get("duration_ms"));
        charging = (long) number(r.get("charging_ms"));
        total = number(r.get("measured_mah"));
        Object source = r.get("measured_source");
        mixed = "mixed".equals(source);
        partial = "partial".equals(source);
        unavailable = "unavailable".equals(source);
        coarse = !mixed && !partial && !unavailable && !"charge_counter".equals(source);
        double wallEnd = number(r.get("end_ms"));
        // Android and daemon clocks are sampled separately. A wall-clock correction
        // cannot be assigned precisely to a day or two-hour graph bucket.
        clockShift = r.containsKey("end_ms") && (!Double.isFinite(wallEnd)
                || Math.abs(wallEnd - start - duration) > 2000);
        crashed = interrupted || "crash".equals(r.get("end_reason"));
        parts = (Map<?, ?>) r.get("parts");
    }

    // start_ms identifies a session. A snapshot newer than every completed session
    // can represent an interruption. Equal means finalized, older snapshots are stale.
    static boolean pending(long snapshot, long completed) {
        return snapshot > completed;
    }

    // Only confirmed absence permits treating a lone snapshot as interrupted.
    static boolean hasLedger(File file) throws IOException {
        BasicFileAttributes attrs;
        try {
            attrs = Files.readAttributes(file.toPath(), BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
        } catch (NoSuchFileException absent) {
            return false;
        }
        if (!attrs.isRegularFile() || attrs.size() > 4194304) throw new IOException("Invalid ledger");
        return true;
    }

    /** Return true when input was unreadable. Keep valid ledger records even if a snapshot fails. */
    static boolean read(File dir, String state, List<BatterySession> rows) {
        TreeMap<Long, BatterySession> records = new TreeMap<>();
        boolean invalid = false;
        File ledger = new File(dir, "energy.jsonl");
        File live = new File(dir, "energy_live.json");
        try {
            if (hasLedger(ledger)) {
                try (BufferedReader in = Files.newBufferedReader(ledger.toPath())) {
                    for (String line; (line = in.readLine()) != null; ) {
                        BatterySession s = parse(line);
                        if (s == null) invalid = true;
                        else {
                            records.put(s.start, s);
                            if (records.size() > 200) { // energy.rs KEEP_RECORDS
                                records.pollFirstEntry();
                                invalid = true;
                            }
                        }
                    }
                }
            }
        } catch (IOException | SecurityException e) {
            // Keep any completed rows already read, but completion of live is unknown.
            rows.addAll(records.descendingMap().values());
            return true;
        }
        // Match WelcomeBack. The final ledger record wins if a crash left both copies.
        try {
            if (("off".equals(state) || "".equals(state)) && live.isFile()) {
                if (live.length() > 4194304) throw new IOException("Oversized snapshot");
                String json = new String(Files.readAllBytes(live.toPath()), StandardCharsets.UTF_8);
                BatterySession s = parse(json, true);
                if (s == null) invalid = true;
                else if (pending(s.start, records.isEmpty() ? 0 : records.lastKey())) records.put(s.start, s);
            }
        } catch (IOException | SecurityException e) {
            invalid = true;
        }
        rows.addAll(records.descendingMap().values());
        return invalid;
    }

    static BatterySession parse(String line) {
        return parse(line, false);
    }

    private static BatterySession parse(String line, boolean interrupted) {
        try {
            Map<?, ?> record = (Map<?, ?>) ModJson.parse(line);
            if (record == null || number(record.get("version")) != 1
                    || !positiveMillis(record.get("start_ms"))
                    || !positiveMillis(record.get("duration_ms"))) return null;
            if (record.containsKey("charging_ms")) {
                double charging = number(record.get("charging_ms"));
                if (!Double.isFinite(charging) || charging != Math.floor(charging)) return null;
            }
            BatterySession s = new BatterySession(record, interrupted);
            if (s.start <= 0 || s.charging > s.duration || !Double.isFinite(s.total)
                    || s.parts == null || s.parts.isEmpty()) return null;
            double assigned = 0;
            String[] keys = {"screen", "cpu", "mobile", "wifi", "bluetooth", "audio", "standby"};
            int known = 0;
            for (String part : keys) {
                if (!s.parts.containsKey(part)) continue;
                double mah = s.value(part, "mah");
                if (!Double.isFinite(mah)) return null;
                known++;
                assigned += mah;
            }
            if (known == 0 || (known == keys.length && Math.abs(assigned - s.total) > 0.001)) return null;
            return assigned <= s.total + 0.001 ? s : null;
        } catch (RuntimeException invalid) {
            return null;
        }
    }

    private static boolean positiveMillis(Object value) {
        double n = number(value);
        return n > 0 && n < 0x1p53 && n == Math.floor(n);
    }

    private static double number(Object v) {
        double n = v instanceof Number ? ((Number) v).doubleValue() : Double.NaN;
        return Double.isFinite(n) && n >= 0 ? n : Double.NaN;
    }

    double value(String key, String field) {
        Object part = parts.get(key);
        return part instanceof Map ? number(((Map<?, ?>) part).get(field)) : Double.NaN;
    }

    boolean split() {
        double ms = 0, mah = 0;
        for (String type : new String[]{"lte", "nr", "other"}) {
            ms += value("mobile", type + "_ms");
            mah += value("mobile", type + "_mah");
        }
        return ms == value("mobile", "ms") && Math.abs(mah - value("mobile", "mah")) < 0.001;
    }
}
