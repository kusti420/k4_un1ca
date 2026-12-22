package com.samsung.android.settings.extended.integrity;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * The verdict of Spoof settings > Keybox health, from the kbhealth helper's report (/data/misc/k4/kbhealth.json,
 * target/a52sxq/patches/k4_kbhealth) and Google's public revocation list (android.googleapis.com/attestation/status).
 * Plain Java (no Android classes) so src/test can run it on the host; KeyboxHealthPreferenceController parses the
 * JSON into these objects and turns the verdict into strings.
 *
 * The helper reports only public certificate fields (serials, dates, root classification) and booleans; nothing here
 * ever sees key material.
 */
final class KeyboxHealth {
    /** Verdicts, most severe first among the ones that have a keybox. */
    static final int UNAVAILABLE = 0;   // helper missing / did not answer / report unreadable
    static final int NO_KEYBOX = 1;     // no keybox module file found
    static final int REVOKED = 2;       // a serial of the chain is on Google's list
    static final int EXPIRED = 3;       // a certificate of the chain is past notAfter
    static final int SOFTWARE = 4;      // AOSP software attestation root: can never reach DEVICE integrity
    static final int UNREADABLE = 5;    // keybox file found but no chain could be parsed
    static final int UNCHECKED = 6;     // looks valid offline, the revocation list could not be fetched
    static final int VALID = 7;

    static final int WARN_VENDING_NOT_TARGETED = 1;
    static final int WARN_DOUBLE_PIF = 2;

    static final class Cert {
        String serial = "";
        String notAfter = "";   // YYYY-MM-DD
        boolean expired;
    }

    static final class Key {
        String algorithm = "";
        String rootKind = "";   // google_hw_ca | hardware_legacy | aosp_software | unknown
        final List<Cert> certs = new ArrayList<>();
    }

    static final class Report {
        String result = "";     // sys.k4.kbhealth.result: ok | nokeybox | error
        long generatedEpoch;
        String provider;        // teesim | trickystore | null
        String keyboxPath;
        final List<Key> keys = new ArrayList<>();
        boolean moduleActive;
        String moduleId;
        boolean vendingTargeted;
    }

    static final class Verdict {
        int kind = UNAVAILABLE;
        /** VALID / UNCHECKED: the earliest notAfter of all chains; EXPIRED: the earliest one in the past. */
        String date = "";
        /** REVOKED: Google's reason, e.g. KEY_COMPROMISE, SOFTWARE_FLAW; or the status if it is not REVOKED. */
        String reason = "";
        String provider;
        final List<Integer> warnings = new ArrayList<>();
    }

    private KeyboxHealth() {
    }

    /** Google's list keys: lowercase hex, no leading zeros (BigInteger.toString(16)). */
    static String normalizeSerial(String s) {
        if (s == null) return "";
        String t = s.trim().toLowerCase(Locale.ROOT);
        if (t.startsWith("0x")) t = t.substring(2);
        t = t.replace(":", "");
        int i = 0;
        while (i < t.length() - 1 && t.charAt(i) == '0') i++;
        return t.substring(i);
    }

    /**
     * @param r         the helper's report, or null when it did not answer
     * @param revoked   serial (normalized) -> {status, reason} of every listed serial, or null when the list could not
     *                  be fetched
     * @param romPifOn  the ROM's Play Integrity Fix switch (persist.sys.gms_certprops), as the user sees it now
     * @param today     today as YYYY-MM-DD (UTC), for the expiry check
     */
    static Verdict evaluate(Report r, Map<String, String[]> revoked, boolean romPifOn, String today) {
        Verdict v = new Verdict();
        if (r == null || "error".equals(r.result)) return v;
        v.provider = r.provider;
        boolean hasKeybox = r.keyboxPath != null && !r.keyboxPath.isEmpty() && !"nokeybox".equals(r.result);
        if (r.moduleActive && romPifOn) v.warnings.add(WARN_DOUBLE_PIF);
        if (!hasKeybox) {
            v.kind = NO_KEYBOX;
            return v;
        }
        if (!r.vendingTargeted) v.warnings.add(0, WARN_VENDING_NOT_TARGETED);

        String earliest = "";
        String earliestExpired = "";
        boolean software = false;
        boolean anyCert = false;
        for (Key k : r.keys) {
            if ("aosp_software".equals(k.rootKind)) software = true;
            for (Cert c : k.certs) {
                anyCert = true;
                String[] hit = revoked == null ? null : revoked.get(normalizeSerial(c.serial));
                if (hit != null && v.kind != REVOKED) {
                    v.kind = REVOKED;
                    v.reason = "REVOKED".equals(hit[0]) ? hit[1] : hit[0];
                }
                if (c.notAfter.isEmpty()) continue;
                if (earliest.isEmpty() || c.notAfter.compareTo(earliest) < 0) earliest = c.notAfter;
                boolean past = c.expired || (!today.isEmpty() && c.notAfter.compareTo(today) < 0);
                if (past && (earliestExpired.isEmpty() || c.notAfter.compareTo(earliestExpired) < 0)) {
                    earliestExpired = c.notAfter;
                }
            }
        }
        if (v.kind == REVOKED) return v;
        if (!earliestExpired.isEmpty()) {
            v.kind = EXPIRED;
            v.date = earliestExpired;
        } else if (software) {
            v.kind = SOFTWARE;
        } else if (!anyCert) {
            v.kind = UNREADABLE;
        } else {
            v.kind = revoked == null ? UNCHECKED : VALID;
            v.date = earliest;
        }
        return v;
    }

    /** What the ROM's Play Integrity Fix switch should look like. */
    static final int PIF_NORMAL = 0;
    static final int PIF_WARN_DOUBLE = 1;      // ON while a PIF module is active: warn, stays toggleable (off)
    static final int PIF_LOCKED_OFF = 2;       // OFF while a PIF module is active: greyed out

    static int pifSwitchState(Report r, boolean romPifOn) {
        if (r == null || !r.moduleActive) return PIF_NORMAL;
        return romPifOn ? PIF_WARN_DOUBLE : PIF_LOCKED_OFF;
    }
}
