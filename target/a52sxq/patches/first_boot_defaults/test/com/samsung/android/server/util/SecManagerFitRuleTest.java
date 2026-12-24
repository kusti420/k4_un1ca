package com.samsung.android.server.util;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.util.zip.ZipFile;

/** Host test: when the ROM puts its own KernelSU manager back over one that does not fit the kernel. */
public final class SecManagerFitRuleTest {
    private static int failures;

    private static void check(String what, int expected, int actual) {
        if (expected != actual) {
            failures++;
            System.out.println("FAIL " + what + ": expected " + expected + ", got " + actual);
        }
    }

    private static int uapi(String s) throws Exception {
        return SecManagerFitRule.uapiOf(new ByteArrayInputStream(s.getBytes("ISO-8859-1")));
    }

    public static void main(String[] args) throws Exception {
        final int leave = SecManagerFitRule.LEAVE, restore = SecManagerFitRule.RESTORE, tell = SecManagerFitRule.TELL;
        check("the report: BakaSU 1.0.0 on our UAPI 5 kernel", restore, SecManagerFitRule.decide(5, 7, 5, false));
        check("same version installed again by the user", tell, SecManagerFitRule.decide(5, 7, 5, true));
        check("ROM manager on its kernel", leave, SecManagerFitRule.decide(5, 5, 5, false));
        check("UAPI 7 kernel, BakaSU 1.0.0", leave, SecManagerFitRule.decide(7, 7, 7, false));
        check("UAPI 7 kernel, old manager left over", restore, SecManagerFitRule.decide(7, 5, 7, false));
        check("own UAPI 7 kernel on this ROM, fitting manager", leave, SecManagerFitRule.decide(7, 7, 5, false));
        check("own UAPI 7 kernel, ROM has none that fits", tell, SecManagerFitRule.decide(7, 5, 5, false));
        check("no KernelSU in the kernel", leave, SecManagerFitRule.decide(0, 7, 5, false));
        check("manager without a UAPI mark", leave, SecManagerFitRule.decide(5, 0, 5, false));
        check("ROM manager missing", tell, SecManagerFitRule.decide(5, 7, 0, false));

        check("mark", 7, uapi("\0v1.0.0 (uapi: 7)\0"));
        check("two digits", 12, uapi("(uapi: 12)"));
        check("format string is not a number", 5, uapi("(uapi: {}) (uapi: ) ((uapi: 5)"));
        check("no mark", 0, uapi("uapi_version: 7"));
        check("cut off", 0, uapi("(uapi: 7"));
        StringBuilder far = new StringBuilder();
        while (far.length() < 65533) far.append('x');
        check("across two reads", 7, uapi(far + "(uapi: 7)"));
        try (ZipFile zip = new ZipFile(args[0]);
                InputStream in = zip.getInputStream(zip.getEntry("lib/arm64-v8a/libksud.so"))) {
            check("the shipped ReSukiSU 35222", 5, SecManagerFitRule.uapiOf(in));
        }
        if (failures > 0) System.exit(1);
        System.out.println("SecManagerFitRule: ok");
    }
}
