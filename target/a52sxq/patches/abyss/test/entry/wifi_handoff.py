"""Replay WifiHandoff with synthetic per-type configurations and unavailable hidden APIs."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "app/src/org/ichthys/abyss"
source = (src / "WifiHandoff.java").read_text()
security = source[source.index("    private static int securityType("):
                  source.index("    private static boolean neverCaptive(")]
enterprise = source[source.index("    private static String field("):
                    source.index("\n    }", source.index("    private static JSONObject eap(")) + 6]
modes = source[source.index('            WifiConfiguration sae = g.byType.get("sae");'):
               source.index('            if (g.byType.containsKey("wep")')]

ordering = source[source.index("        List<Integer> ids ="):
                  source.index("        JSONArray nets =")]

fixture = """
package org.ichthys.abyss;
import java.util.*;

class Replay {
    static class JSONObject extends HashMap<String, Object> {}
    static class JSONException extends Exception {}
    static class Params {
        int type, flags, fault;
        public int getSecurityType() { return type; }
        public Boolean isSaeH2eOnlyMode() {
            if (fault == 1) throw new SecurityException();
            if (fault == 3) return null;
            return (flags & 1) != 0;
        }
        public Boolean isSaePkOnlyMode() {
            if (fault == 2) throw new SecurityException();
            if (fault == 4) return null;
            return (flags & 2) != 0;
        }
    }
    static class WifiConfiguration {
        final BitSet allowedKeyManagement = new BitSet(), allowedProtocols = new BitSet(),
                allowedPairwiseCiphers = new BitSet(), allowedGroupCiphers = new BitSet();
        int networkId;
        boolean allowAutojoin = true;
        static class NetworkSelectionStatus {
            static final int DISABLED_TRANSITION_DISABLE_INDICATION = 5;
            int getNetworkSelectionDisableReason() { return 0; }
        }
        NetworkSelectionStatus getNetworkSelectionStatus() { return new NetworkSelectionStatus(); }
        boolean requirePmf;
        String[] wepKeys;
        final Params p = new Params();
        int denied;
        WifiConfiguration(int type, int flags, int denied) {
            p.type = type;
            p.flags = flags;
            this.denied = denied;
            allowedKeyManagement.set(type == WifiSecurity.SAE ? WifiSecurity.KM_SAE
                    : WifiSecurity.KM_WPA_PSK);
        }
        public Params getDefaultSecurityParams() {
            if (denied > 0) throw new SecurityException();
            return p;
        }
        public Params getSecurityParams(int type) {
            if (denied > 1) throw new SecurityException();
            return type == p.type ? p : null;
        }
    }
    static class WifiEnterpriseConfig {
        boolean denied;
        public String getFieldValue(String key) {
            if (denied) throw new SecurityException();
            return switch (key) {
                case "subject_match" -> getSubjectMatch();
                case "decorated_username_prefix" -> getDecoratedIdentityPrefix();
                default -> "";
            };
        }
        public String getSubjectMatch() { return "CN=example.invalid"; }
        public String getDecoratedIdentityPrefix() { return "example.invalid!"; }
        public String getAnonymousIdentity() { return "anonymous"; }
        public int getEapMethod() { return 0; }
        public int getPhase2Method() { return 3; }
        public String getIdentity() { return null; }
        public String getPassword() { return null; }
        public String[] getCaCertificateAliases() { return null; }
        public String getCaPath() { return "/system/test"; }
        public String getClientCertificateAlias() { return null; }
        public String getDomainSuffixMatch() { return "example.invalid"; }
        public String getAltSubjectMatch() { return "DNS:example.invalid"; }
        public int getOcsp() { return 1; }
        public int getMinimumTlsVersion() { return 2; }
    }
""" + security + enterprise + """
    static List<Integer> candidates(List<WifiConfiguration> configs, int currentId) {
""" + ordering + """
        List<Integer> result = new ArrayList<>();
        for (var group : ordered) result.add(group.first.networkId);
        return result;
    }
    static JSONObject export(WifiSecurity.Merge<WifiConfiguration> g) throws JSONException {
        JSONObject n = new JSONObject();
""" + modes + """
        return n;
    }
    static int checks;
    static List<String> failed = new ArrayList<>();
    static void check(boolean ok, String label) {
        checks++;
        if (!ok) failed.add(label);
    }
    public static void main(String[] args) throws Exception {
        WifiEnterpriseConfig ec = new WifiEnterpriseConfig();
        for (boolean denied : List.of(false, true)) {
            ec.denied = denied;
            JSONObject e = eap(ec);
            check("CN=example.invalid".equals(e.remove("subject_match")), "subject denied=" + denied);
            check("example.invalid!anonymous".equals(e.remove("anonymous_identity")),
                    "prefix denied=" + denied);
            check(e.equals(Map.of("method", "PEAP", "phase2", "MSCHAPV2", "ca_path", "/system/test",
                    "engine", false, "domain_suffix_match", "example.invalid",
                    "altsubject_match", "DNS:example.invalid", "ocsp", 1, "erp", false,
                    "min_tls", 2)), "enterprise control denied=" + denied);
        }
        WifiConfiguration psk = new WifiConfiguration(WifiSecurity.PSK, 0, 2);
        for (int denied = 0; denied <= 1; denied++) {
            for (int flags = 0; flags <= 3; flags++) {
                WifiConfiguration sae = new WifiConfiguration(WifiSecurity.SAE, flags, denied);
                var g = WifiSecurity.merge(List.of(psk, sae), List.of(1, 1),
                        List.of(securityType(psk), securityType(sae)), List.of(true, true)).get(0);
                JSONObject out = export(g);
                String label = " flags=" + flags + " denied=" + denied;
                check(g.on.equals(List.of("psk", "sae")) && g.off.isEmpty(), "merged" + label);
                var expected = Map.of("sae_h2e_only", (flags & 1) != 0, "sae_pk_only", (flags & 2) != 0);
                check(expected.equals(out), "mixed SAE" + label);
                var sole = WifiSecurity.merge(List.of(sae), List.of(1), List.of(securityType(sae)),
                        List.of(true)).get(0);
                check(sole.on.equals(List.of("sae")) && sole.off.isEmpty()
                        && expected.equals(export(sole)), "sole SAE" + label);
                if (denied == 0) {
                    for (int fault = 0; fault <= 4; fault++) {
                        sae.denied = fault == 0 ? 2 : 0;
                        sae.p.fault = fault;
                        check(export(sole) == null && export(g) == null,
                                "unreadable SAE fault=" + fault + label);
                        sae.denied = 0;
                        sae.p.fault = 0;
                        sae.p.flags = flags ^ 3;
                        var updated = Map.of("sae_h2e_only", (flags & 1) == 0,
                                "sae_pk_only", (flags & 2) == 0);
                        check(updated.equals(export(sole)) && updated.equals(export(g)),
                                "recovered SAE fault=" + fault + label);
                        sae.p.flags = flags;
                    }
                }
            }
        }
        WifiConfiguration disabled = new WifiConfiguration(WifiSecurity.SAE, 3, 2);
        var groups = WifiSecurity.merge(List.of(disabled, psk, psk), List.of(1, 1, 2),
                List.of(securityType(disabled), securityType(psk), securityType(psk)),
                List.of(false, true, true));
        check(groups.get(0).off.equals(List.of("sae")) && groups.get(0).on.equals(List.of("psk"))
                && export(groups.get(0)) != null, "transition-disabled SAE");
        check(export(groups.get(1)).isEmpty(), "unrelated WPA2");
        WifiConfiguration sae = new WifiConfiguration(WifiSecurity.SAE, 0, 0);
        WifiConfiguration other = new WifiConfiguration(WifiSecurity.PSK, 0, 0);
        psk.networkId = sae.networkId = 7;
        other.networkId = 9;
        for (int current : List.of(-1, 7, 9)) {
            for (int mask = 0; mask < 8; mask++) {
                psk.allowAutojoin = (mask & 1) != 0;
                sae.allowAutojoin = (mask & 2) != 0;
                other.allowAutojoin = (mask & 4) != 0;
                // The current network is handed over, first, even with Auto reconnect off.
                // Copies of one profile share its id, so either copy makes all of 7 manual-only.
                boolean keep7 = current == 7 || psk.allowAutojoin && sae.allowAutojoin;
                boolean keep9 = current == 9 || other.allowAutojoin;
                for (var pair : List.of(List.of(other, psk, sae), List.of(other, sae, psk),
                        List.of(psk, sae, other))) {
                    List<Integer> expected = new ArrayList<>();
                    if (keep9) expected.add(9);
                    if (keep7) expected.add(pair.get(0) == other ? expected.size() : 0, 7);
                    int now = expected.indexOf(current);
                    if (now > 0) expected.add(0, expected.remove(now));
                    check(candidates(pair, current).equals(expected),
                            "autojoin current=" + current + " mask=" + mask + " got="
                                    + candidates(pair, current) + " want=" + expected);
                }
            }
        }
        if (!failed.isEmpty()) throw new AssertionError(failed.toString());
        System.out.println("Wi-Fi handoff checks passed: " + checks);
    }
}
"""

with tempfile.TemporaryDirectory() as tmp:
    replay = Path(tmp) / "Replay.java"
    replay.write_text(fixture)
    subprocess.run(["javac", "-d", tmp, src / "WifiSecurity.java", replay], check=True)
    subprocess.run(["java", "-cp", tmp, "org.ichthys.abyss.Replay"], check=True)
