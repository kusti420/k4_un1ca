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
            + "\"modes\":{\"usb:2972:0047/file\":6000000,\"screen\":1200000},"
            + "\"estimate\":{\"first\":{\"t_ms\":1500,\"mode\":\"usb:2972:0047/file\",\"ma\":100.0,\"ma_lo\":80.0,"
            + "\"ma_hi\":125.0,\"hours\":27.0,\"hours_lo\":22.0,\"hours_hi\":34.0,\"basis\":\"sessions\",\"sessions\":4},"
            + "\"last\":{\"t_ms\":7200000,\"mode\":\"idle\",\"ma\":20.0,\"ma_lo\":10.0,\"ma_hi\":40.0,\"hours\":100.0,"
            + "\"hours_lo\":50.0,\"hours_hi\":200.0,\"basis\":\"default\",\"sessions\":0}}}";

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
        // 180 mAh in 2 h = 90 mA measured; estimate 27 h at 100 mA -> real pace 30 h, inside 22-34.
        WelcomeBack.Card c = WelcomeBack.newest("garbage\n" + REC + "\n", null, false);
        check(c != null && !c.crashed && c.levelStart == 64 && c.levelEnd == 60, "last ledger record");
        check(c.paceHours != null && Math.abs(c.paceHours - 30.0) < 0.01, "real pace " + c.paceHours);
        check(Boolean.TRUE.equals(WelcomeBack.inside(c)), "inside the range");
        check("USB DAC".equals(WelcomeBack.modeLabel(en, c.estMode)), "mode label");
        check("3.5 mm radio".equals(WelcomeBack.modeLabel(en, "jack/stream")), "radio label");
        check("nothing playing".equals(WelcomeBack.modeLabel(en, "idle")), "idle label");

        // A torn last line falls back to the one before.
        c = WelcomeBack.newest(REC + "\n{\"version\":1,\"start", null, false);
        check(c != null && c.startMs == 1000, "torn last line");

        // Older records: no estimate -> no comparison.
        c = WelcomeBack.newest("{\"version\":1,\"start_ms\":5,\"duration_ms\":7200000,\"measured_mah\":100}", null, false);
        check(c != null && c.paceHours == null && WelcomeBack.inside(c) == null, "no estimate, no comparison");

        // Too short: 5 min.
        c = WelcomeBack.newest(REC.replace("\"duration_ms\":7200000", "\"duration_ms\":300000"), null, false);
        check(c.paceHours == null && c.noPace == WelcomeBack.NoPace.SHORT, "short session not compared");

        // Mostly not the estimate's mode (only 50 % on the USB DAC): not compared.
        c = WelcomeBack.newest(REC.replace("\"usb:2972:0047/file\":6000000", "\"usb:2972:0047/file\":3600000"), null, false);
        check(c.paceHours == null && c.noPace == WelcomeBack.NoPace.MIXED, "mixed session not compared");
        // The start estimate was for idle (nothing played yet): never compared.
        c = WelcomeBack.newest(REC.replace("\"mode\":\"usb:2972:0047/file\"", "\"mode\":\"idle\""), null, false);
        check(c.paceHours == null && c.noPace == WelcomeBack.NoPace.MIXED, "idle estimate not compared");
        // No modes field (older records): not compared.
        c = WelcomeBack.newest(REC.replace("\"modes\":", "\"x_modes\":"), null, false);
        check(c.paceHours == null && c.noPace == WelcomeBack.NoPace.MIXED, "no modes, not compared");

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

        // Music only next time (safe.rs).
        check(WelcomeBack.musicOnlyNext("{\"v\":1,\"running\":true,\"crashes\":1,\"music_only\":false}", false), "1 + this crash = music only");
        check(!WelcomeBack.musicOnlyNext("{\"v\":1,\"running\":true,\"crashes\":0}", false), "one crash: not yet");
        check(!WelcomeBack.musicOnlyNext("{\"v\":1,\"running\":false,\"crashes\":0}", false), "clean");
        check(!WelcomeBack.musicOnlyNext("{\"v\":1,\"running\":true,\"crashes\":5}", true), "Abyss running: no verdict");
        check(!WelcomeBack.musicOnlyNext("nope", false), "broken file");

        check("7 h 40 min".equals(WelcomeBack.duration(en, 460 * 60_000L)), "duration h");
        check("35 min".equals(WelcomeBack.duration(en, 35 * 60_000L)), "duration min");
        check("58 h".equals(WelcomeBack.hours(en, 57.6)) && "40 min".equals(WelcomeBack.hours(en, 0.667)), "hours");

        check("under a minute".equals(WelcomeBack.duration(en, 59_999))
                && "1 min".equals(WelcomeBack.duration(en, 60_000))
                && "59 min".equals(WelcomeBack.duration(en, 3_599_999))
                && "1 h 0 min".equals(WelcomeBack.duration(en, 3_600_000)), "elapsed boundaries");
        check("60 min".equals(WelcomeBack.hours(en, .999))
                && "1 h".equals(WelcomeBack.hours(en, 1))
                && "2 h".equals(WelcomeBack.hours(en, 1.5)), "estimate rounding");
        check(WelcomeBack.modeLabel(en, null) == null && WelcomeBack.modeLabel(en, "") == null
                && "other".equals(WelcomeBack.modeLabel(en, "other/file")), "unknown modes");

        // Some Arabic configurations default to Latin digits, others use Arabic-Indic.
        java.util.Locale ar = java.util.Locale.forLanguageTag("ar");
        for (String[] row : new String[][] {
            {"ar", "لا يتم تشغيل أي شيء", "راديو عبر Bluetooth", "أقل من دقيقة",
                    String.format(ar, "%d س و%d د", 1, 1), String.format(ar, "%d د", 40)},
            {"de", "Keine Wiedergabe", "Radio über Bluetooth", "weniger als eine Minute", "1 Std. 1 Min.", "40 Min."},
            {"es", "Nada en reproducción", "Radio por Bluetooth", "menos de un minuto", "1 h 1 min", "40 min"},
            {"ja", "再生していません", "ラジオ（Bluetooth）", "1分未満", "1時間1分", "40分"},
            {"ru", "Нет воспроизведения", "Радио через Bluetooth", "меньше минуты", "1 ч 1 мин", "40 мин"},
            {"tr", "Çalan bir şey yok", "Bluetooth üzerinden radyo", "bir dakikadan az", "1 sa 1 dk", "40 dk"}
        }) {
            android.content.Context ctx = new android.content.Context(row[0]);
            check(row[1].equals(WelcomeBack.modeLabel(ctx, "idle"))
                    && row[2].equals(WelcomeBack.modeLabel(ctx, "bt/stream"))
                    && row[3].equals(WelcomeBack.duration(ctx, 59_999))
                    && row[4].equals(WelcomeBack.duration(ctx, 3_660_000))
                    && row[5].equals(WelcomeBack.hours(ctx, .667)), "return labels " + row[0]);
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
