package org.ichthys.abyss;

/** Host test of the welcome-back card's numbers and the going-dark hand-over text. */
public final class WelcomeBackTest {
    private static int sFailed;

    private static void check(boolean ok, String what) {
        System.out.println((ok ? "ok   " : "FAIL ") + what);
        if (!ok) {
            sFailed++;
        }
    }

    private static final String REC = "{\"version\":1,\"start_ms\":1000,\"end_ms\":7201000,\"end_reason\":\"user\","
            + "\"duration_ms\":7200000,\"charging_ms\":0,\"level_start\":64,\"level_end\":60,\"measured_mah\":180.0,"
            + "\"modes\":{\"usb:2972:0047/file\":6000000,\"screen\":1200000}}";

    private static void ledger(java.nio.file.Path dir, String name, boolean missing, boolean invalid) {
        String path = dir.resolve("energy.jsonl").toString();
        WelcomeBack.Card card = WelcomeGate.read(path, dir.resolve("energy_live.json").toString(), false);
        java.util.List<BatterySession> rows = new java.util.ArrayList<>();
        boolean partial = BatterySession.read(dir.toFile(), "off", rows);
        check(invalid ? card == null : card != null && card.crashed == missing, name + " card");
        check(invalid ? partial && rows.isEmpty()
                : !partial && rows.size() == 1 && rows.get(0).crashed == missing, name + " history");
    }

    private static void ledgerFiles() throws Exception {
        var dir = java.nio.file.Files.createTempDirectory("energy");
        var ledger = dir.resolve("energy.jsonl");
        var live = dir.resolve("energy_live.json");
        String record = REC.replace("\"modes\":", "\"parts\":{\"mobile\":{\"mah\":180}},\"modes\":");
        try {
            java.nio.file.Files.writeString(live, record);
            ledger(dir, "absent", true, false);
            java.nio.file.Files.createDirectory(ledger);
            ledger(dir, "directory", false, true);
            java.nio.file.Files.delete(ledger);
            java.nio.file.Files.createSymbolicLink(ledger, ledger.getFileName());
            ledger(dir, "loop", false, true);
            java.nio.file.Files.delete(ledger);
            java.nio.file.Files.writeString(ledger, record);
            ledger(dir, "normal", false, false);
            java.nio.file.Files.write(ledger, new byte[]{(byte) 0xff});
            ledger(dir, "unreadable UTF-8", false, true);
            java.nio.file.Files.writeString(ledger, record + " ".repeat(2 * 1024 * 1024));
            ledger(dir, "above 2 MiB", false, false);
            java.nio.file.Files.writeString(ledger, record + " ".repeat(4 * 1024 * 1024));
            ledger(dir, "above 4 MiB", false, true);
        } finally {
            java.nio.file.Files.deleteIfExists(ledger);
            java.nio.file.Files.deleteIfExists(live);
            java.nio.file.Files.delete(dir);
        }
    }

    public static void main(String[] args) throws Exception {
        ledgerFiles();
        android.content.Context en = new android.content.Context("en");
        WelcomeBack.Card c = WelcomeBack.newest("garbage\n" + REC + "\n", null, false);
        check(c != null && !c.crashed && c.levelStart == 64 && c.levelEnd == 60, "last ledger record");

        // A torn last line falls back to the one before.
        c = WelcomeBack.newest(REC + "\n{\"version\":1,\"start", null, false);
        check(c != null && c.startMs == 1000, "torn last line");

        // A live file while Abyss is off = the session that did not end cleanly (newer than the ledger).
        String live = REC.replace("\"start_ms\":1000", "\"start_ms\":9000000").replace("\"end_reason\":\"user\"", "\"end_reason\":\"crash\"");
        c = WelcomeBack.newest(REC, live, false);
        check(c.crashed && c.startMs == 9000000, "live file = crashed session");
        c = WelcomeBack.newest(REC, live, true);
        check(!c.crashed && c.startMs == 1000, "live file ignored while Abyss runs");

        // A final record wins over its live copy anywhere in the ledger. The last append
        // remains the most recent return even after a backward wall-clock correction.
        String a = "{\"version\":1,\"start_ms\":1000,\"duration_ms\":8000,\"measured_mah\":4,"
                + "\"parts\":{\"mobile\":{\"mah\":4}}}";
        String b = a.replace("1000", "2000");
        check(BatterySession.parse(a) != null && BatterySession.parse(b) != null,
                "both completions recognized by battery reader");
        String corrected = b + "\n" + a + "\n{";
        c = WelcomeBack.newest(corrected, b, false);
        check(c.startMs == 1000 && !c.crashed, "stale live after a backward correction");
        check(WelcomeGate.visible(c, false, 2000), "old dismissal survives correction without hiding new return");
        check(!WelcomeGate.visible(c, false, 1000), "OK dismisses the new return");
        c = WelcomeBack.newest(corrected, null, false);
        check(!WelcomeGate.visible(c, false, 1000), "cleanup and repeat visit do not re-prompt");
        c = WelcomeBack.newest(a + "\n" + b, b, false);
        check(c.startMs == 2000 && !c.crashed, "ordered completion wins");
        check(!WelcomeGate.visible(c, true, 0), "no prompt while active");
        check(!WelcomeGate.visible(null, false, 0), "cancel before any session");
        check(!WelcomeGate.visible(c, false, 2000), "cancel after dismissal keeps prior session hidden");
        c = WelcomeBack.newest(corrected, live, false);
        check(c.startMs == 9000000 && c.crashed, "genuine interruption after correction");
        check(WelcomeGate.visible(c, false, 1000), "unseen interruption visible");
        c = WelcomeBack.newest(corrected + "\n" + live, null, false);
        check(c.crashed && !WelcomeGate.visible(c, false, 9000000), "crash finalization after OK stays dismissed");
        check(!WelcomeBack.newest(corrected, "{", false).crashed, "torn live falls back to ledger");
        check(!WelcomeBack.newest(corrected, b.replace("2000", "1500"), false).crashed,
                "unmatched older snapshot is stale");

        check("7 h 40 min".equals(WelcomeBack.duration(en, 460 * 60_000L)), "duration h");
        check("35 min".equals(WelcomeBack.duration(en, 35 * 60_000L)), "duration min");

        check("under a minute".equals(WelcomeBack.duration(en, 59_999))
                && "1 min".equals(WelcomeBack.duration(en, 60_000))
                && "59 min".equals(WelcomeBack.duration(en, 3_599_999))
                && "1 h 0 min".equals(WelcomeBack.duration(en, 3_600_000)), "elapsed boundaries");

        // Some Arabic configurations default to Latin digits, others use Arabic-Indic.
        java.util.Locale ar = java.util.Locale.forLanguageTag("ar");
        for (String[] row : new String[][] {
            {"ar", "أقل من دقيقة",
                    String.format(ar, "%d س و%d د", 1, 1), String.format(ar, "%d د", 40)},
            {"de", "weniger als eine Minute", "1 Std. 1 Min.", "40 Min."},
            {"es", "menos de un minuto", "1 h 1 min", "40 min"},
            {"ja", "1分未満", "1時間1分", "40分"},
            {"ru", "меньше минуты", "1 ч 1 мин", "40 мин"},
            {"tr", "bir dakikadan az", "1 sa 1 dk", "40 dk"}
        }) {
            android.content.Context ctx = new android.content.Context(row[0]);
            check(row[1].equals(WelcomeBack.duration(ctx, 59_999))
                    && row[2].equals(WelcomeBack.duration(ctx, 3_660_000))
                    && row[3].equals(WelcomeBack.duration(ctx, 40 * 60_000L)), "return labels " + row[0]);
        }

        // Why it ended (last_leave) and the log tail.
        check("guard-hold".equals(WelcomeBack.leaveWhy("guard-hold\n")), "leave why");
        check("".equals(WelcomeBack.leaveWhy("rm -rf /")) && "".equals(WelcomeBack.leaveWhy(null)), "leave why rejects junk");
        check(!WelcomeBack.unexpected("user") && !WelcomeBack.unexpected("guard-hold") && WelcomeBack.unexpected("abyssd-stopped")
                && WelcomeBack.unexpected("panic") && WelcomeBack.unexpected("unknown") && !WelcomeBack.unexpected(""), "unexpected ends");
        check("c\nd".equals(WelcomeBack.tail("a\nb\nc\n\nd\n", 2)), "log tail");

        // The going-dark hand-over (abyssd descent.rs reads it).
        String j = GoDarkHandoff.json(true, true, "off", false);
        Object v = ModJson.parse(j);
        java.util.Map<?, ?> m = (java.util.Map<?, ?>) v;
        check(Long.valueOf(1).equals(m.get("v")) && Boolean.TRUE.equals(m.get("airplane_on"))
                && "off".equals(m.get("bt")) && Boolean.FALSE.equals(m.get("dt2w_off")), "godark json " + j);

        System.out.println(sFailed == 0 ? "welcome-back: all passed" : sFailed + " FAILED");
        System.exit(sFailed == 0 ? 0 : 1);
    }
}
