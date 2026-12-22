package org.ichthys.abyss;

import java.util.ArrayList;
import java.util.List;

/** A half-open window over the same ledger for the app list and detail view.
 * There are no per-minute gauge deltas. A boundary session is prorated and labelled. */
final class BatteryPeriod {
    static final String[] KEYS = {"screen","audio","bluetooth","lte","nr","other","mobile","wifi","cpu","standby","unassigned"};
    final double[] mah = new double[KEYS.length], ms = new double[KEYS.length];
    final List<BatteryPeriod> entries = new ArrayList<>();
    long start, duration, charging;
    double total;
    boolean coarse, crashed, clipped, invalid, mixed, partial, unavailable, hasCounter;

    static BatteryPeriod of(List<BatterySession> records, long from, long until) {
        BatteryPeriod sum = new BatteryPeriod();
        sum.start = from;
        if (from < 0 || until <= from) return sum;
        // Ledger order is newest first. Never count the same interval twice.
        long limit = until;
        for (BatterySession s : records) {
            if (s.clockShift || s.duration > Long.MAX_VALUE - s.start || s.total > 1e6) {
                sum.invalid = true;
                continue;
            }
            long start = Math.max(s.start, from);
            long end = Math.min(s.start + s.duration, until);
            if (end <= start) continue;
            if (end > limit) {
                sum.invalid = true;
                end = limit;
                if (end <= start) continue;
            }
            limit = start;
            BatteryPeriod p = new BatteryPeriod();
            p.start = start;
            p.duration = end - start;
            double fraction = (double) p.duration / s.duration;
            p.total = s.total * fraction;
            p.charging = Math.round(s.charging * fraction);
            p.coarse = s.coarse;
            p.mixed = s.mixed;
            p.partial = s.partial;
            p.unavailable = s.unavailable;
            p.hasCounter = !s.mixed && !s.partial && !s.unavailable && !s.coarse;
            p.crashed = s.crashed;
            p.clipped = p.duration != s.duration;
            boolean split = s.split();
            double left = p.total;
            for (int i=0; i<KEYS.length; i++) {
                String key = KEYS[i];
                boolean radio = i>=3 && i<=5;
                if ((radio && !split) || (key.equals("mobile") && split)) continue;
                String part = radio ? "mobile" : key;
                String prefix = radio ? key + "_" : "";
                double amount = s.value(part, prefix + "mah");
                double time = s.value(part, prefix + "ms");
                if (key.equals("unassigned")) p.mah[i] = left > 1e-8 ? left : 0;
                else if (Double.isFinite(amount)) p.mah[i] = Math.min(left, amount * fraction);
                left -= p.mah[i];
                if (Double.isFinite(time)) p.ms[i] = time * fraction;
                sum.mah[i] += p.mah[i];
                sum.ms[i] += p.ms[i];
            }
            if (sum.entries.isEmpty()) sum.unavailable = p.unavailable;
            sum.partial |= p.partial || sum.unavailable != p.unavailable;
            sum.unavailable &= p.unavailable;
            sum.entries.add(p);
            sum.duration += p.duration;
            sum.charging += p.charging;
            sum.total += p.total;
            sum.coarse |= p.coarse;
            sum.hasCounter |= p.hasCounter;
            sum.mixed |= p.mixed || (sum.coarse && sum.hasCounter);
            sum.crashed |= p.crashed;
            sum.clipped |= p.clipped;
        }
        return sum;
    }

    /** Largest remainder allocation keeps displayed component tenths equal to the displayed total. */
    int[] tenths(double scale) {
        int[] values = new int[mah.length];
        double[] remainder = new double[mah.length];
        int left = (int) Math.round(total * scale * 10);
        for (int i=0; i<values.length; i++) {
            double exact = mah[i] * scale * 10;
            values[i] = (int) exact;
            remainder[i] = exact - values[i];
            left -= values[i];
        }
        while (left-- > 0) {
            int best = 0;
            for (int i=1; i<values.length; i++) if (remainder[i] > remainder[best]) best = i;
            values[best]++;
            remainder[best] = -1;
        }
        return values;
    }
}
