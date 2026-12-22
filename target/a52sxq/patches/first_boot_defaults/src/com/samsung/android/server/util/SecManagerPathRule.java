package com.samsung.android.server.util;

/**
 * Which installed-APK paths KernelSU (ReSukiSU 4.2.0 and upstream alike) accepts as its manager. Pure logic, no
 * Android dependencies (host test: ../../../../../../test/run.sh). It mirrors the kernel, kernel/manager/ :
 * <ul>
 * <li>throne_tracker.c search_manager("/data/app", 2): reads /data/app, its sub-directories and their
 * sub-directories (not deeper), skips directories named vmdl*.tmp and only looks at regular files named exactly
 * "base.apk"; paths of 384 bytes or more are dropped.</li>
 * <li>apk_sign.c get_pkg_from_apk_path(): the package name is NOT read from the APK; it is the name of the directory
 * holding base.apk, cut at its first '-'. No '-' in that name = "Failed to get package name from apk path", the
 * manager is never crowned. The whole path must be shorter than 256 bytes.</li>
 * <li>throne_tracker.c crown_manager(): that name must equal a package of /data/system/packages.list.</li>
 * </ul>
 * So /data/app/~~x/com.resukisu.resukisu-y/base.apk is crowned and /data/app/ReSukiSU/base.apk (the layout a clean
 * install of this ROM ended up with for the preloaded manager) never is.
 */
final class SecManagerPathRule {
    static final String DATA_APP = "/data/app";
    private static final int KSU_MAX_PACKAGE_NAME = 256;
    private static final int DATA_PATH_LEN = 384;
    private static final String BASE_APK = "base.apk";

    private SecManagerPathRule() {}

    /** get_pkg_from_apk_path(): the directory name of the APK up to its first '-', or null when the kernel gives up. */
    static String kernelPackageOf(String apkPath) {
        if (apkPath == null) return null;
        int len = apkPath.length();
        if (len < 1 || len >= KSU_MAX_PACKAGE_NAME) return null;
        int lastSlash = apkPath.lastIndexOf('/');
        if (lastSlash <= 0) return null;
        int secondLastSlash = apkPath.lastIndexOf('/', lastSlash - 1);
        if (secondLastSlash < 0) return null;
        int hyphen = apkPath.indexOf('-', secondLastSlash);
        if (hyphen < 0 || hyphen > lastSlash) return null;
        int pkgLen = hyphen - secondLastSlash - 1;
        if (pkgLen <= 0) return null;
        return apkPath.substring(secondLastSlash + 1, hyphen);
    }

    /** True when the kernel's scan reaches this APK and names it {@code pkg}. */
    static boolean kernelCrowns(String apkPath, String pkg) {
        if (apkPath == null || pkg == null || pkg.isEmpty()) return false;
        if (!apkPath.startsWith(DATA_APP + "/")) return false;
        if (apkPath.length() >= DATA_PATH_LEN) return false;
        String[] parts = apkPath.substring(DATA_APP.length() + 1).split("/", -1);
        // <dir>/base.apk or <dir>/<dir>/base.apk; a base.apk directly in /data/app has no usable directory name
        if (parts.length != 2 && parts.length != 3) return false;
        if (!BASE_APK.equals(parts[parts.length - 1])) return false;
        for (int i = 0; i < parts.length - 1; i++) {
            String dir = parts[i];
            if (dir.isEmpty() || dir.equals(".") || dir.equals("..")) return false;
            if (dir.length() >= 8 && dir.startsWith("vmdl") && dir.endsWith(".tmp")) return false;
        }
        return pkg.equals(kernelPackageOf(apkPath));
    }

    /**
     * True when the installed manager must be installed again to become visible to the kernel: its base APK is a
     * user install under /data/app that the kernel does not crown. Anything else (a path elsewhere, e.g. a system
     * image copy or adopted storage) is not something a reinstall is known to fix and is left alone.
     */
    static boolean needsReinstall(String baseApkPath, String pkg) {
        if (baseApkPath == null || pkg == null || pkg.isEmpty()) return false;
        if (!baseApkPath.startsWith(DATA_APP + "/")) return false;
        return !kernelCrowns(baseApkPath, pkg);
    }
}
