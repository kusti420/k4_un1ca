import android.content.pm.PackagePartitions.SystemPartition;
import android.content.pm.Signature;
import android.content.pm.SigningDetails;
import com.android.internal.pm.parsing.pkg.ParsedPackage;
import com.android.internal.pm.pkg.parsing.ParsingPackageUtils;
import com.android.server.pm.PackageManagerException;
import com.android.server.pm.PackageManagerService;
import com.android.server.pm.PackageSetting;
import com.android.server.pm.ScanPackageUtils;
import com.android.server.pm.pkg.AndroidPackage;
import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Runs the patched methods in the order scanPackageNew uses them. Args: certificate, scratch root, [list of paths]. */
public class HostTest {
    // PackageManagerService scan flags
    static final int SYSTEM = 0x10000, PRIVILEGED = 0x20000, IN_APEX = 0x800000, FACTORY = 0x2000000;
    static final int APEX = SYSTEM | IN_APEX | FACTORY;
    static final String[] PARTITIONS = {"/system", "/vendor", "/odm", "/oem", "/product", "/system/system_ext", "/prism",
            "/system/carrier"};

    static SigningDetails ours;
    static final SigningDetails SAMSUNG = new SigningDetails(new Signature[] {new Signature("aa01")});
    static final SigningDetails OTHER = new SigningDetails(new Signature[] {new Signature("bb02")});
    static final SigningDetails UNKNOWN = new SigningDetails(null);
    static AndroidPackage platform = pkg("android", "/system/framework/framework-res.apk", SAMSUNG, new HashMap<>());
    static int failed, passed;

    static ParsedPackage pkg(String name, String path, SigningDetails details, Map<String, Object> state) {
        state.put("SigningDetails", details);
        return (ParsedPackage) Proxy.newProxyInstance(HostTest.class.getClassLoader(), new Class<?>[] {ParsedPackage.class},
                (proxy, m, args) -> {
                    if (m.getName().equals("getPackageName")) return name;
                    if (m.getName().equals("getPath")) return path;
                    if (m.getName().equals("isDirectBootAware")) return false;
                    if (m.getName().startsWith("get")) return state.get(m.getName().substring(3));
                    if (m.getName().startsWith("set")) state.put(m.getName().substring(3), args[0]);
                    return proxy;
                });
    }

    static Method find(String name) {
        for (Method m : ScanPackageUtils.class.getMethods()) if (m.getName().equals(name)) return m;
        return null;
    }

    /** "platform": platform details and flag, "own": neither, "refused": the scan fails, "mixed": inconsistent. */
    static String scan(String name, String path, int flags, SigningDetails parsed, PackageSetting ps) throws Exception {
        Map<String, Object> state = new HashMap<>();
        ParsedPackage p = pkg(name, path, parsed, state);
        try {
            Method restore = find("restoreOwnSignature");
            if (restore != null) restore.invoke(null, p, flags, platform, ps);
            find("applyPolicy").invoke(null, p, flags, platform, false);
        } catch (InvocationTargetException e) {
            if (!(e.getCause() instanceof PackageManagerException)) throw e;
            return ((PackageManagerException) e.getCause()).error == -7 ? "refused" : "wrong error";
        }
        boolean details = state.get("SigningDetails") == SAMSUNG, flag = (Boolean) state.get("SignedWithPlatformKey");
        return details && flag ? "platform" : !details && !flag ? "own" : "mixed";
    }

    static void check(String what, Object expected, Object got) {
        boolean ok = expected.equals(got);
        if (ok) passed++; else failed++;
        System.out.println((ok ? "ok   " : "FAIL ") + what + ": " + got + (ok ? "" : ", expected " + expected));
    }

    static void fresh(String expected, String what, String path, int flags) throws Exception {
        check(what, expected, scan("com.example.app", path, flags, ours, null));
    }

    static PackageSetting stored(SigningDetails details) {
        PackageSetting ps = new PackageSetting();
        ps.signatures.mSigningDetails = details;
        return ps;
    }

    static void partitions(String root) {
        for (String p : PARTITIONS) PackageManagerService.SYSTEM_PARTITIONS.add(new SystemPartition(new File(root + p)));
    }

    public static void main(String[] args) throws Exception {
        StringBuilder pem = new StringBuilder(), hex = new StringBuilder();
        for (String l : Files.readAllLines(Path.of(args[0]))) if (!l.contains("CERTIFICATE")) pem.append(l.trim());
        for (byte b : Base64.getDecoder().decode(pem.toString())) hex.append(String.format("%02x", b));
        ours = new SigningDetails(new Signature[] {new Signature(hex.toString())});
        if (args.length > 2) sweep(Files.readAllLines(Path.of(args[2]))); else cases(args[1]);
        System.out.println(passed + " passed, " + failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }

    static void sweep(List<String> paths) throws Exception {
        partitions("");
        int bad = 0;
        for (String path : paths) {
            String got = scan("com.example.app", path, path.startsWith("/apex/") ? APEX : SYSTEM, ours, stored(SAMSUNG));
            String first = scan("com.example.app", path, path.startsWith("/apex/") ? APEX : SYSTEM, ours, null);
            if (!got.equals("platform") || !first.equals("platform")) { bad++; System.out.println("LOST " + path); }
        }
        check("sweep: " + paths.size() + " packages of the ROM, lost", 0, bad);
        check("sweep found packages", true, !paths.isEmpty());
    }

    static void cases(String r) throws Exception {
        for (String d : new String[] {"/system/app/Real", "/system/app", "/data/app/evil", "/vendor/app", "/product/app"})
            Files.createDirectories(Path.of(r + d));
        Files.createSymbolicLink(Path.of(r + "/data/app/link"), Path.of(r + "/system/app"));
        Files.createSymbolicLink(Path.of(r + "/system/app/Link"), Path.of(r + "/data/app/evil"));
        partitions(r);

        for (String p : PARTITIONS) fresh("platform", "system app on " + p, r + p + "/priv-app/A", SYSTEM | PRIVILEGED);
        fresh("platform", "framework-side package", r + "/system/framework", SYSTEM | PRIVILEGED);
        fresh("platform", "APK in a factory APEX", "/apex/com.android.bt/app/Bluetooth@1", APEX);

        fresh("own", "new /data app", r + "/data/app/~~a/com.example-b", 0);
        fresh("own", "install session directory", r + "/data/app/vmdl1.tmp", 0);
        fresh("own", "adoptable storage", r + "/mnt/expand/uuid/app/~~a/com.example-b", 0);
        fresh("own", "/data/preload", r + "/data/preload/A", 0);
        fresh("own", "system path without the system scan flag", r + "/system/app/A", 0);
        fresh("refused", "/data update of a system app", r + "/data/app/~~a/com.example-b", SYSTEM);
        fresh("refused", "/data update of a privileged app", r + "/data/app/~~a/com.example-b", SYSTEM | PRIVILEGED);
        fresh("refused", "APK in an updated APEX", "/apex/com.android.bt/app/Bluetooth@1", SYSTEM | IN_APEX);
        fresh("refused", "/apex without the APEX flags", "/apex/com.android.bt/app/Bluetooth@1", SYSTEM);
        fresh("refused", "APEX flags on /data", r + "/data/apex/active/app/A", APEX);
        fresh("refused", "APEX flags on /apex_evil", "/apex_evil/app/A", APEX);

        fresh("refused", "/system_evil", r + "/system_evil/app/A", SYSTEM);
        fresh("refused", "/product2", r + "/product2/app/A", SYSTEM);
        fresh("refused", "/data/system/app", r + "/data" + "/system/app/A", SYSTEM);
        fresh("refused", "/data/app/../../system", r + "/data/app/../../system/app/A", SYSTEM);
        fresh("own", "/data/app/../../system, no flag", r + "/data/app/../../system/app/A", 0);
        fresh("refused", "/system/app/../../data", r + "/system/app/../../data/app/A", SYSTEM);
        fresh("refused", "link on /data to /system", r + "/data/app/link/Real", SYSTEM);
        fresh("refused", "link on /system to /data", r + "/system/app/Link/A", SYSTEM);
        fresh("refused", "relative path", "system/app/A", SYSTEM);

        String sys = r + "/system/app/A", data = r + "/data/app/~~a/com.example-b";
        check("other certificate on /system", "own", scan("a", sys, SYSTEM, OTHER, null));
        check("other certificate on /data", "own", scan("a", data, 0, OTHER, null));
        check("other certificate, /data update", "own", scan("a", data, SYSTEM, OTHER, null));
        check("no certificate yet (first pass of an updated app)", "own", scan("a", sys, SYSTEM, UNKNOWN, null));
        ParsingPackageUtils.inApk = SAMSUNG;
        check("real platform certificate on /system", "platform", scan("a", sys, SYSTEM, SAMSUNG, null));
        check("real platform certificate on /data", "platform", scan("a", data, 0, SAMSUNG, null));
        check("real platform certificate, /data update", "platform", scan("a", data, SYSTEM, SAMSUNG, null));

        // After an update of the ROM: scanPackageForInitLI takes the stored details for an unchanged APK
        ParsingPackageUtils.inApk = ours;
        ParsingPackageUtils.reads = 0;
        PackageSetting ps = stored(SAMSUNG);
        check("dirty: system app, stored platform details", "platform", scan("a", sys, SYSTEM, SAMSUNG, ps));
        check("dirty: system app, certificate collected again", "platform", scan("a", sys, SYSTEM, ours, ps));
        check("dirty: system app setting untouched", true, ps.signatures.mSigningDetails == SAMSUNG && ps.changes == 0);
        check("dirty: system app needs no extra APK read", 0, ParsingPackageUtils.reads);
        check("dirty: /data app that had platform details", "own", scan("a", data, 0, SAMSUNG, ps));
        check("dirty: its stored signature is its own again (no mismatch, so it is kept)", true,
                ps.signatures.mSigningDetails == ours && ps.changes == 1);
        check("dirty: next boot", "own", scan("a", data, 0, ps.signatures.mSigningDetails, ps));
        check("dirty: nothing left to change", 1, ps.changes);
        ps = stored(SAMSUNG);
        check("dirty: /data app, certificate collected again", "own", scan("a", data, 0, ours, ps));
        check("dirty: stored signature is its own again", true, ps.signatures.mSigningDetails == ours);
        ps = stored(SAMSUNG);
        check("dirty: /data update of a system app", "refused", scan("a", data, SYSTEM, SAMSUNG, ps));
        check("dirty: system app setting kept for the system copy", true, ps.signatures.mSigningDetails == SAMSUNG);
        ParsingPackageUtils.inApk = SAMSUNG;
        check("dirty: real platform app on /data", "platform", scan("a", data, 0, SAMSUNG, ps));
        check("dirty: its setting untouched", true, ps.signatures.mSigningDetails == SAMSUNG && ps.changes == 0);
        ps = stored(OTHER);
        check("dirty: other /data app (microG)", "own", scan("a", data, 0, OTHER, ps));
        check("dirty: its setting untouched", true, ps.signatures.mSigningDetails == OTHER && ps.changes == 0);
        platform = null;
        check("before the platform package is known", "own", scan("a", data, SYSTEM, ours, null));
    }
}
