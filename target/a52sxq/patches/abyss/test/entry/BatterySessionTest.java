package org.ichthys.abyss;

public class BatterySessionTest {
    public static void main(String[] args) throws Exception {
        String old = "{\"version\":1,\"start_ms\":1000,\"duration_ms\":8000,\"measured_mah\":4,"
                + "\"parts\":{\"mobile\":{\"mah\":3,\"model_mah\":9,\"ms\":5000},"
                + "\"screen\":{\"mah\":1,\"ms\":2000}}}";
        String rat = old.replace("\"ms\":5000", "\"ms\":5000,\"lte_ms\":2000,\"nr_ms\":3000,"
                + "\"other_ms\":0,\"lte_mah\":1,\"nr_mah\":2,\"other_mah\":0");
        BatterySession a = BatterySession.parse(old);
        assert a.total == 4 && a.value("mobile","mah") == 3 && !a.split();
        assert a.value("screen","ms") == 2000 && Double.isNaN(a.value("wifi","mah"));
        assert BatterySession.parse(rat).split();
        assert !BatterySession.parse(rat.replace("nr_mah","missing")).split();
        assert !BatterySession.parse(rat.replace("nr_mah\":2","nr_mah\":7")).split();
        assert BatterySession.parse(old.replace("mah\":4","mah\":0")) == null;
        assert BatterySession.parse(old.replaceAll("mah\":[0-9]", "mah\":0")).total == 0;
        assert BatterySession.parse(old.replace("mah\":4","mah\":-1")) == null;
        assert BatterySession.parse(old.replace("version\":1","version\":2")) == null;
        assert BatterySession.parse("{") == null;
        for (String invalid : new String[]{"-1", "null", "true", "1.5", "8001", "\"100\""}) {
            assert BatterySession.parse(old.replace("\"parts\"", "\"charging_ms\":" + invalid + ",\"parts\"")) == null;
        }
        assert BatterySession.parse(old.replace("\"parts\"", "\"charging_ms\":8000,\"parts\"")).charging == 8000;
        assert BatterySession.parse(old.replace("screen","x").replace("mobile","y")) == null;
        for (String invalid : new String[]{"0", "0.5", "8000.5", "1e25"}) {
            assert BatterySession.parse(old.replace("8000", invalid)) == null : invalid;
        }
        assert BatterySession.parse(old.replace("1000", "1000.5")) == null;
        String full = old.replace("\"parts\":{", "\"parts\":{\"cpu\":{\"mah\":0},\"audio\":{\"mah\":0},"
                + "\"standby\":{\"mah\":0},\"bluetooth\":{\"mah\":0},\"wifi\":{\"mah\":0},");
        assert BatterySession.parse(full) != null;
        assert BatterySession.parse(full.replace("mah\":4","mah\":5")) == null;
        assert BatterySession.parse(full.replace("mah\":4","mah\":3")) == null;
        java.nio.file.Path dir = java.nio.file.Files.createTempDirectory("energy");
        java.nio.file.Path ledger = dir.resolve("energy.jsonl"), live = dir.resolve("energy_live.json");
        try {
            java.util.List<BatterySession> rows = new java.util.ArrayList<>();
            String newer = old.replace("1000", "2000");
            java.nio.file.Files.writeString(live, newer);
            assert !BatterySession.read(dir.toFile(), "off", rows);
            assert rows.size() == 1 && rows.get(0).crashed;
            java.nio.file.Files.writeString(ledger, old + "\n" + rat + "\n");
            for (String state : new String[]{"active", "entering", "leaving", "unknown", "off", ""}) {
                rows.clear();
                assert !BatterySession.read(dir.toFile(), state, rows);
                boolean idle = state.equals("off") || state.isEmpty();
                assert rows.size() == (idle ? 2 : 1);
                assert rows.get(0).crashed == idle;
                assert rows.get(rows.size()-1).split();
            }
            java.nio.file.Files.writeString(ledger, newer + "\n" + old + "\n");
            for (String snapshot : new String[]{newer, old, old.replace("1000","900"), "{"}) {
                rows.clear();
                java.nio.file.Files.writeString(live, snapshot);
                assert BatterySession.read(dir.toFile(), "off", rows) == snapshot.equals("{");
                assert rows.size() == 2 && rows.get(0).start == 2000 && !rows.get(0).crashed;
            }
            java.nio.file.Files.deleteIfExists(live);
            StringBuilder over = new StringBuilder();
            for (int i=0; i<=200; i++) over.append(old.replace("1000", Integer.toString(1000+i))).append('\n');
            java.nio.file.Files.writeString(ledger, over);
            rows.clear();
            assert BatterySession.read(dir.toFile(), "off", rows);
            assert rows.size() == 200 && rows.get(0).start == 1200 && rows.get(199).start == 1001;
        } finally {
            java.nio.file.Files.deleteIfExists(ledger);
            java.nio.file.Files.deleteIfExists(live);
            java.nio.file.Files.delete(dir);
        }
        System.out.println("Abyss session energy controls passed");
    }
}
