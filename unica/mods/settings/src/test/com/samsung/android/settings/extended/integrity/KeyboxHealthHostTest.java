package com.samsung.android.settings.extended.integrity;

import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/** Host test (src/test/run.sh) of KeyboxHealth: verdicts, warnings and the PIF switch state. */
public final class KeyboxHealthHostTest {
    private static int passed;
    private static int failed;

    private static void check(String what, Object want, Object got) {
        if (want == null ? got == null : want.equals(got)) {
            passed++;
        } else {
            failed++;
            System.out.println("FAIL " + what + ": want " + want + ", got " + got);
        }
    }

    private static KeyboxHealth.Cert cert(String serial, String notAfter, boolean expired) {
        KeyboxHealth.Cert c = new KeyboxHealth.Cert();
        c.serial = serial;
        c.notAfter = notAfter;
        c.expired = expired;
        return c;
    }

    /** A TEESimulator report with one ECDSA chain (leaf, intermediate, root) and one RSA chain. */
    private static KeyboxHealth.Report report() {
        KeyboxHealth.Report r = new KeyboxHealth.Report();
        r.result = "ok";
        r.provider = "teesim";
        r.keyboxPath = "/data/adb/teesim/keybox.xml";
        r.vendingTargeted = true;
        KeyboxHealth.Key ec = new KeyboxHealth.Key();
        ec.algorithm = "ecdsa";
        ec.rootKind = "google_hw_ca";
        ec.certs.add(cert("88749805f810aa", "2027-03-01", false));
        ec.certs.add(cert("00ab12", "2030-01-01", false));
        ec.certs.add(cert("c0ffee", "2042-01-01", false));
        KeyboxHealth.Key rsa = new KeyboxHealth.Key();
        rsa.algorithm = "rsa";
        rsa.rootKind = "google_hw_ca";
        rsa.certs.add(cert("1001", "2026-12-24", false));
        rsa.certs.add(cert("2002", "2042-01-01", false));
        r.keys.add(ec);
        r.keys.add(rsa);
        return r;
    }

    private static Map<String, String[]> list(String... serialStatusReason) {
        Map<String, String[]> m = new HashMap<>();
        for (int i = 0; i + 2 < serialStatusReason.length; i += 3) {
            m.put(serialStatusReason[i], new String[] {serialStatusReason[i + 1], serialStatusReason[i + 2]});
        }
        return m;
    }

    public static void main(String[] args) {
        final String today = "2026-11-22";

        check("normalize leading zeros", "ab12", KeyboxHealth.normalizeSerial("00AB12"));
        check("normalize zero", "0", KeyboxHealth.normalizeSerial("000"));
        check("normalize colons", "ab12", KeyboxHealth.normalizeSerial("0x00:ab:12"));

        KeyboxHealth.Verdict v = KeyboxHealth.evaluate(report(), list("dead", "REVOKED", "KEY_COMPROMISE"), false, today);
        check("valid kind", KeyboxHealth.VALID, v.kind);
        check("valid date = earliest notAfter of all chains", "2026-12-24", v.date);
        check("valid no warnings", 0, v.warnings.size());
        check("provider", "teesim", v.provider);

        v = KeyboxHealth.evaluate(report(), null, false, today);
        check("list unavailable -> unchecked", KeyboxHealth.UNCHECKED, v.kind);
        check("unchecked date", "2026-12-24", v.date);

        v = KeyboxHealth.evaluate(report(), list("88749805f810aa", "REVOKED", "KEY_COMPROMISE"), false, today);
        check("revoked leaf", KeyboxHealth.REVOKED, v.kind);
        check("revoked reason", "KEY_COMPROMISE", v.reason);

        v = KeyboxHealth.evaluate(report(), list("ab12", "REVOKED", "SOFTWARE_FLAW"), false, today);
        check("revoked intermediate (leading zero in report)", KeyboxHealth.REVOKED, v.kind);
        check("revoked intermediate reason", "SOFTWARE_FLAW", v.reason);

        v = KeyboxHealth.evaluate(report(), list("2002", "SUSPENDED", ""), false, today);
        check("suspended", KeyboxHealth.REVOKED, v.kind);
        check("suspended reason", "SUSPENDED", v.reason);

        KeyboxHealth.Report r = report();
        r.keys.get(1).certs.get(0).notAfter = "2026-11-21";
        v = KeyboxHealth.evaluate(r, list(), false, today);
        check("expired by date", KeyboxHealth.EXPIRED, v.kind);
        check("expired date", "2026-11-21", v.date);

        r = report();
        r.keys.get(0).certs.get(1).expired = true;
        v = KeyboxHealth.evaluate(r, list(), false, today);
        check("expired by helper flag", KeyboxHealth.EXPIRED, v.kind);
        check("expired flag date", "2030-01-01", v.date);

        r = report();
        r.keys.get(1).certs.get(0).notAfter = "2020-01-01";
        v = KeyboxHealth.evaluate(r, list("1001", "REVOKED", "KEY_COMPROMISE"), false, today);
        check("revoked beats expired", KeyboxHealth.REVOKED, v.kind);

        r = report();
        r.keys.get(0).rootKind = "aosp_software";
        v = KeyboxHealth.evaluate(r, list(), false, today);
        check("software root", KeyboxHealth.SOFTWARE, v.kind);

        r = report();
        r.keys.clear();
        v = KeyboxHealth.evaluate(r, list(), false, today);
        check("no chains parsed", KeyboxHealth.UNREADABLE, v.kind);

        r = report();
        r.keyboxPath = null;
        r.provider = null;
        r.result = "nokeybox";
        r.keys.clear();
        r.vendingTargeted = false;
        v = KeyboxHealth.evaluate(r, null, false, today);
        check("no keybox", KeyboxHealth.NO_KEYBOX, v.kind);
        check("no keybox: no vending warning", 0, v.warnings.size());

        check("no report", KeyboxHealth.UNAVAILABLE, KeyboxHealth.evaluate(null, null, true, today).kind);
        r = report();
        r.result = "error";
        check("helper error", KeyboxHealth.UNAVAILABLE, KeyboxHealth.evaluate(r, list(), false, today).kind);

        r = report();
        r.vendingTargeted = false;
        r.moduleActive = true;
        r.moduleId = "playintegrityfix";
        v = KeyboxHealth.evaluate(r, list(), true, today);
        check("warnings", Arrays.asList(KeyboxHealth.WARN_VENDING_NOT_TARGETED, KeyboxHealth.WARN_DOUBLE_PIF), v.warnings);
        v = KeyboxHealth.evaluate(r, list(), false, today);
        check("rom switch off: no double pif", Arrays.asList(KeyboxHealth.WARN_VENDING_NOT_TARGETED), v.warnings);

        r = report();
        r.keyboxPath = null;
        r.result = "nokeybox";
        r.moduleActive = true;
        v = KeyboxHealth.evaluate(r, null, true, today);
        check("double pif without keybox", Arrays.asList(KeyboxHealth.WARN_DOUBLE_PIF), v.warnings);

        check("pif switch: no report", KeyboxHealth.PIF_NORMAL, KeyboxHealth.pifSwitchState(null, true));
        r = report();
        check("pif switch: no module", KeyboxHealth.PIF_NORMAL, KeyboxHealth.pifSwitchState(r, true));
        r.moduleActive = true;
        check("pif switch: module + on", KeyboxHealth.PIF_WARN_DOUBLE, KeyboxHealth.pifSwitchState(r, true));
        check("pif switch: module + off", KeyboxHealth.PIF_LOCKED_OFF, KeyboxHealth.pifSwitchState(r, false));

        System.out.println(passed + " passed, " + failed + " failed");
        if (failed > 0) System.exit(1);
    }
}
