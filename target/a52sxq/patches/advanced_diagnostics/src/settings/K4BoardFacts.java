package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SemSystemProperties;
import java.util.Map;

/** Boot and export snapshots. Never use subscriber or network identity as a fallback. */
final class K4BoardFacts {
    private static final String UNKNOWN = "unknown";
    private static final String FW = "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z]";
    private static final String CODE = "[A-Z][A-Z0-9]{2}";

    private K4BoardFacts() {}

    private static String property(String name, String allowed) {
        try {
            String value = SemSystemProperties.get(name);
            if (value != null && value.matches(allowed)) return value;
        } catch (RuntimeException | LinkageError ignored) {}
        return UNKNOWN;
    }

    static void collect(Context c, Map<String,String> m) {
        String revision = property("ro.boot.revision", "(?:0[xX]0{0,6}[0-9a-fA-F]{1,2}|0{0,6}[0-9]{1,2})");
        if (!UNKNOWN.equals(revision)) {
            boolean hex = revision.startsWith("0x") || revision.startsWith("0X");
            int n = Integer.parseInt(hex ? revision.substring(2) : revision, hex ? 16 : 10);
            revision = n > 99 ? UNKNOWN : (n < 10 ? "0" : "") + n;
        }
        m.put("board_revision", revision);
        m.put("model", property("ro.boot.em.model", "SM-A528[BN]"));
        String loader = property("ro.boot.bootloader", FW);
        if (UNKNOWN.equals(loader)) loader = property("ro.bootloader", FW);
        m.put("bootloader", loader);
        m.put("bit", UNKNOWN.equals(loader) ? UNKNOWN : loader.substring(8, 9));
        m.put("firmware_family", UNKNOWN.equals(loader) ? UNKNOWN : loader.substring(4, 7));

        // The CP release can differ from the AP and bootloader even on a stock pair.
        m.put("baseband", property("gsm.version.baseband", FW + "(?:," + FW + ")?"));
        m.put("baseband_expected", property("ro.build.expect.baseband", FW));
        m.put("csc", property("ro.csc.sales_code", CODE));
        m.put("omc", property("ro.omc.multi_csc", CODE));
        m.put("country", property("ro.csc.countryiso_code", "[A-Z]{2}"));
        m.put("carrier_id", property("ro.boot.carrierid", CODE));

        // Read both slot properties independently so a disagreement survives export.
        m.put("sim_mode", property("persist.radio.multisim.config", "ss|dsds|dsda"));
        m.put("modem_slots", property("ro.vendor.multisim.simslotcount", "[12]"));
        m.put("framework_slots", property("ro.multisim.simslotcount", "[12]"));
        m.put("sim_model_gate", property("ro.vendor.multisim.a52s_ss", "1"));
    }
}
