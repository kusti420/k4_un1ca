package com.samsung.android.server.util;

/** Host test (../../../../../../run.sh) of the rule that decides whether the KernelSU manager is installed again. */
public final class SecManagerPathRuleTest {
    private static final String PKG = "com.resukisu.resukisu";
    private static int failures;

    private static void check(String what, Object expected, Object actual) {
        boolean ok = expected == null ? actual == null : expected.equals(actual);
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what + ": expected " + expected + ", got " + actual);
        }
    }

    private static String repeat(char c, int n) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < n; i++) b.append(c);
        return b.toString();
    }

    public static void main(String[] args) {
        // The two layouts measured on the phone (clean flash of 9.3.157, then adb install -r of the same APK)
        String preload = "/data/app/ReSukiSU/base.apk";
        String standard = "/data/app/~~Zk3bq0lS1Yy0Xo3p8mB1bA==/com.resukisu.resukisu-9Qw3mT0aYc2h3r5Jt6kLxw==/base.apk";
        check("preload name", null, SecManagerPathRule.kernelPackageOf(preload));
        check("preload crowned", false, SecManagerPathRule.kernelCrowns(preload, PKG));
        check("preload reinstall", true, SecManagerPathRule.needsReinstall(preload, PKG));
        check("standard name", PKG, SecManagerPathRule.kernelPackageOf(standard));
        check("standard crowned", true, SecManagerPathRule.kernelCrowns(standard, PKG));
        check("standard reinstall", false, SecManagerPathRule.needsReinstall(standard, PKG));

        // The random outer directory may itself hold '-' (URL-safe base64): only the inner directory names the package
        String dashed = "/data/app/~~a-b_c-d==/com.resukisu.resukisu-e-f==/base.apk";
        check("dashed name", PKG, SecManagerPathRule.kernelPackageOf(dashed));
        check("dashed reinstall", false, SecManagerPathRule.needsReinstall(dashed, PKG));

        // Pre-Android 11 layout, one level deep
        check("one level", false, SecManagerPathRule.needsReinstall("/data/app/com.resukisu.resukisu-1/base.apk", PKG));

        // The directory names another package, or a longer one sharing the prefix
        check("other package", true, SecManagerPathRule.needsReinstall("/data/app/~~x/com.other-1/base.apk", PKG));
        check("prefix only", true,
                SecManagerPathRule.needsReinstall("/data/app/~~x/com.resukisu.resukisu.beta-1/base.apk", PKG));
        check("empty name", true, SecManagerPathRule.needsReinstall("/data/app/~~x/-1/base.apk", PKG));
        check("hyphen in file name only", null, SecManagerPathRule.kernelPackageOf("/data/app/ReSukiSU/base-1.apk"));

        // Only a file named exactly base.apk is looked at, at most two directories below /data/app
        check("other file name", true,
                SecManagerPathRule.needsReinstall("/data/app/com.resukisu.resukisu-1/ReSukiSU.apk", PKG));
        check("too deep", true,
                SecManagerPathRule.needsReinstall("/data/app/a/b/com.resukisu.resukisu-1/base.apk", PKG));
        check("directly in /data/app", true, SecManagerPathRule.needsReinstall("/data/app/base.apk", PKG));
        check("staging dir", false,
                SecManagerPathRule.kernelCrowns("/data/app/vmdl123.tmp/com.resukisu.resukisu-1/base.apk", PKG));

        // Kernel length limits: the whole path under 256 bytes
        String longOuter = "/data/app/~~" + repeat('a', 230) + "/com.resukisu.resukisu-1/base.apk";
        check("long path", false, SecManagerPathRule.kernelCrowns(longOuter, PKG));
        check("long path reinstall", true, SecManagerPathRule.needsReinstall(longOuter, PKG));

        // Not a /data/app install: a reinstall is not known to help, leave it alone
        check("system copy", false, SecManagerPathRule.needsReinstall("/system/app/ReSukiSU/base.apk", PKG));
        check("preload source", false, SecManagerPathRule.needsReinstall("/system/preload/ReSukiSU/base.apk", PKG));
        check("adopted storage", false,
                SecManagerPathRule.needsReinstall("/mnt/expand/1234/app/~~x/com.resukisu.resukisu-1/base.apk", PKG));
        check("look-alike root", false, SecManagerPathRule.needsReinstall("/data/app-staging/x/base.apk", PKG));
        check("null path", false, SecManagerPathRule.needsReinstall(null, PKG));
        check("null package", false, SecManagerPathRule.needsReinstall(preload, null));
        check("empty package", false, SecManagerPathRule.needsReinstall(preload, ""));

        if (failures > 0) {
            System.out.println(failures + " check(s) failed");
            System.exit(1);
        }
        System.out.println("SecManagerPathRuleTest: OK");
    }
}
