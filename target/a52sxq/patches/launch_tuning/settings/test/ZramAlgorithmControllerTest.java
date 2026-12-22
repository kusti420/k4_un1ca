package com.samsung.android.settings.extended.ui;

/** Host test for ZramAlgorithmController's logic (test/run.sh). */
public class ZramAlgorithmControllerTest {
    static int fails;

    static void eq(String what, Object got, Object want) {
        if (got == null ? want != null : !got.equals(want)) {
            fails++;
            System.out.println("FAIL " + what + ": got '" + got + "' want '" + want + "'");
        }
    }

    public static void main(String[] a) {
        final String K612 = "lzo-rle lzo [lz4] zstd";            // 6.12, lz4 chosen at boot
        final String K54 = "lzo lzo-rle [lz4] lz4kd zstd";        // bone-machine 5.4 (zcomp.c order)
        final String ON = "lzo-rle lzo lz4 [zstd]";
        final String NONE = "lzo [lzo-rle] lz4";                  // a kernel without CONFIG_CRYPTO_ZSTD
        final String S = ZramAlgorithmController.SUMMARY, N = ZramAlgorithmController.NO_ZSTD;

        eq("supported 6.12", ZramAlgorithmController.supported(K612), true);
        eq("supported 5.4", ZramAlgorithmController.supported(K54), true);
        eq("supported active", ZramAlgorithmController.supported(ON), true);
        eq("supported none", ZramAlgorithmController.supported(NONE), false);
        eq("supported unreadable", ZramAlgorithmController.supported(null), true);
        eq("supported empty", ZramAlgorithmController.supported("  "), true);
        eq("supported prefix only", ZramAlgorithmController.supported("lzo [lz4] zstdx"), false);

        eq("active lz4", ZramAlgorithmController.active(K612), "lz4");
        eq("active zstd", ZramAlgorithmController.active(ON), "zstd");
        eq("active lzo-rle", ZramAlgorithmController.active(NONE), "lzo-rle");
        eq("active unreadable", ZramAlgorithmController.active(null), null);
        eq("active none marked", ZramAlgorithmController.active("lzo lz4"), null);
        eq("active trailing newline", ZramAlgorithmController.active("lzo [lz4] zstd\n"), "lz4");

        eq("checked off", ZramAlgorithmController.checked("", K612), false);
        eq("checked on, pending restart", ZramAlgorithmController.checked("zstd", K612), true);
        eq("checked on", ZramAlgorithmController.checked("zstd", ON), true);
        eq("checked on, unreadable", ZramAlgorithmController.checked("zstd", null), true);
        eq("checked on, no zstd", ZramAlgorithmController.checked("zstd", NONE), false);
        eq("checked other value", ZramAlgorithmController.checked("lz4", K612), false);
        eq("checked null prop", ZramAlgorithmController.checked(null, K612), false);

        // the switch itself (property store: test/stubs SemSystemProperties; the host has no zram node, so
        // readNode() is null and zstd counts as supported)
        java.util.Map<String, String> p = android.os.SemSystemProperties.STORE;
        String prop = ZramAlgorithmController.PROP;
        ZramAlgorithmController c = new ZramAlgorithmController(null, "sec_ext_zram_zstd");
        eq("unset is off", c.isChecked(), false);
        eq("on accepted", c.setChecked(true), true);
        eq("on writes zstd", p.get(prop), "zstd");
        eq("on reads on", c.isChecked(), true);
        // an empty value may not replace the stored one in /data/property: off must be a real value
        eq("off accepted", c.setChecked(false), true);
        eq("off writes the explicit lz4", p.get(prop), "lz4");
        eq("off reads off", c.isChecked(), false);
        for (String v : new String[] {"lz4", "", "off", "0", "Zstd", " zstd", "zstd ", "lzo-rle"}) {
            p.put(prop, v);
            eq("'" + v + "' is off", c.isChecked(), false);
        }
        p.remove(prop);
        eq("unset again is off", c.isChecked(), false);

        eq("summary lz4", ZramAlgorithmController.summary(K612), S + " In use now: lz4");
        eq("summary zstd", ZramAlgorithmController.summary(ON), S + " In use now: zstd");
        eq("summary unreadable", ZramAlgorithmController.summary(null), S);
        eq("summary no zstd", ZramAlgorithmController.summary(NONE), N + " In use now: lzo-rle");
        eq("summary text", S, "Fits more apps in memory but uses more CPU. Takes effect after a restart.");

        System.out.println(fails == 0 ? "ZramAlgorithmControllerTest: all passed"
                : "ZramAlgorithmControllerTest: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
    }
}
