package org.ichthys.abyss;

import java.util.List;

public final class BatteryPeriodTest {
    static BatterySession sample(long t) {
        return BatterySession.parse("{\"version\":1,\"start_ms\":"+t+",\"duration_ms\":1000,\"measured_mah\":4,"
                + "\"parts\":{\"mobile\":{\"mah\":3,\"ms\":500,\"lte_ms\":200,\"nr_ms\":300,\"other_ms\":0,"
                + "\"lte_mah\":1,\"nr_mah\":2,\"other_mah\":0},\"screen\":{\"mah\":1,\"ms\":200}}}");
    }
    static BatterySession reading(long start, String source, long end) {
        int amount = source.equals("unavailable") ? 0 : 2;
        return BatterySession.parse("{\"version\":1,\"start_ms\":" + start + ",\"duration_ms\":1000,"
                + "\"end_ms\":" + end + ",\"measured_source\":\"" + source + "\",\"measured_mah\":"
                + amount + ",\"parts\":{\"screen\":{\"mah\":0}}}");
    }
    public static void main(String[] args) {
        List<BatterySession> sessions = List.of(sample(3000), sample(2000), sample(1000));
        BatteryPeriod p = BatteryPeriod.of(sessions, 1500, 3000);
        assert p.duration == 1500 && p.total == 6 && p.entries.size() == 2 && p.clipped;
        assert p.mah[0] == 1.5 && p.mah[3] == 1.5 && p.mah[4] == 3 && p.mah[5] == 0;
        assert BatteryPeriod.of(sessions, 1, 1000).total == 0;
        assert BatteryPeriod.of(sessions, 4000, 5000).total == 0;
        assert BatteryPeriod.of(sessions, 1000, 4000).total == 12;
        BatterySession counter = reading(2000, "charge_counter", 3000);
        BatterySession missing = reading(1000, "unavailable", 2000);
        BatterySession lost = reading(3000, "unavailable", 4000);
        BatteryPeriod none = BatteryPeriod.of(List.of(lost, missing), 0, 4000);
        assert none.unavailable && !none.partial;
        for (List<BatterySession> pair : List.of(List.of(lost, counter), List.of(counter, missing))) {
            BatteryPeriod partial = BatteryPeriod.of(pair, 0, 4000);
            assert partial.partial && !partial.unavailable && partial.mah[10] == 2;
        }
        assert BatteryPeriod.of(List.of(counter, sample(1000)), 0, 4000).mixed;
        assert BatteryPeriod.of(List.of(reading(1000,"mixed",2000)), 0, 4000).mixed;
        assert BatteryPeriod.of(List.of(reading(1000,"partial",2000)), 0, 4000).partial;
        BatteryPeriod overlap = BatteryPeriod.of(List.of(counter, sample(1500)), 0, 4000);
        assert overlap.invalid && overlap.clipped && overlap.duration == 1500 && overlap.total == 4;
        BatteryPeriod shifted = BatteryPeriod.of(List.of(reading(1000,"charge_counter",4001)), 0, 5000);
        assert shifted.invalid && shifted.entries.isEmpty();
        for (int i=1; i<=1000; i++) {
            double scale = i / 1000.0;
            int[] parts = p.tenths(scale);
            assert java.util.Arrays.stream(parts).sum() == Math.round(p.total * scale * 10);
            for (int j=0; j<parts.length; j++) assert parts[j]>=0 && (p.mah[j]>0 || parts[j]==0);
        }
    }
}
