import android.content.Context;
import android.content.pm.*;
import android.os.*;
import com.samsung.android.settings.applications.cachedb.K4AppLabels;
import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Runs the memo as the patched AppListCacheIndexingManager does; every run must give the names a full read gives. */
public class T {
    static final Context C = new Context();
    static final List<ApplicationInfo> apps = new ArrayList<>();
    static int bad;

    static ApplicationInfo app(int i) throws IOException {
        ApplicationInfo a = new ApplicationInfo();
        a.packageName = "com.app" + i; a.real = "App " + i; a.labelRes = 0x7f000000 + i; a.longVersionCode = 1;
        File f = new File(C.dir, "apk" + i); Files.write(f.toPath(), new byte[10]); f.setLastModified(1230768000000L);
        a.sourceDir = f.getPath();
        return a;
    }

    static void run(String what, int reads) {
        PackageManager pm = new PackageManager();
        List<String> got = new ArrayList<>(), want = new ArrayList<>();
        K4AppLabels.begin(C);
        for (ApplicationInfo a : apps) { got.add(K4AppLabels.label(a, pm).toString()); want.add(a.real); }
        K4AppLabels.end();
        boolean ok = got.equals(want) && pm.reads == reads;
        if (!ok) bad++;
        System.out.println((ok ? "ok   " : "FAIL ") + what + ": " + pm.reads + " read, want " + reads + (got.equals(want) ? "" : ", WRONG NAMES"));
    }

    public static void main(String[] z) throws Exception {
        C.dir = new File(z[0]);
        int n = 453;
        for (int i = 0; i < n; i++) apps.add(app(i));
        ApplicationInfo a = apps.get(5);
        run("first boot", n); run("next boot", 0);
        a.real = "New"; a.longVersionCode = 2; run("app updated", 1); run("next boot", 0);
        a.real = "Newer"; new File(a.sourceDir).setLastModified(1700000000000L); run("file time changed", 1);
        a.real = "Newest"; Files.write(Paths.get(a.sourceDir), new byte[11]); new File(a.sourceDir).setLastModified(1700000000000L); run("file size changed", 1);
        a.real = "Split"; a.splitSourceDirs = new String[] {apps.get(6).sourceDir}; run("split added", 1);
        a.real = "Overlay"; a.overlayPaths = new String[] {"/o"}; run("overlay on", 1);
        a.real = "Overlay2"; a.resourceDirs = new String[] {"/r"}; run("old style overlay on", 1);
        a.real = "Res"; a.labelRes++; run("label resource changed", 1);
        apps.remove(9); run("app removed", 0); run("next boot", 0);
        apps.add(app(900)); run("app added", 1); run("next boot", 0);
        n = apps.size();
        for (ApplicationInfo x : apps) x.real += " et"; LocaleList.tags = "et-EE,en-US"; run("language changed", n);
        for (ApplicationInfo x : apps) x.real += " b2"; Build.DISPLAY = "b2"; run("new ROM build", n); run("next boot", 0);
        SystemProperties.knox = true; a.real = "Renamed by policy"; run("Knox rename", n); run("Knox rename, next boot", n);
        SystemProperties.knox = false; a.real = "Res et b2"; run("policy gone", 0);
        a.real = a.packageName; a.longVersionCode = 3; run("name could not be read", 1);
        a.real = "Read"; run("readable again", 1); run("next boot", 0);
        a.nonLocalizedLabel = a.real = "Fixed"; run("fixed name in the manifest", 1); a.nonLocalizedLabel = null; a.longVersionCode = 4; run("label resource again", 1);
        File f = new File(C.dir, "k4_app_labels"); byte[] b = Files.readAllBytes(f.toPath());
        Files.write(f.toPath(), Arrays.copyOf(b, b.length / 2)); run("file cut short", n); run("next boot", 0);
        Files.write(f.toPath(), Arrays.copyOf(b, b.length - 4)); run("end mark missing", n);
        Files.write(f.toPath(), new byte[] {1, 2, 3}); run("file damaged", n); run("next boot", 0);
        K4AppLabels.begin(C); K4AppLabels.label(a, new PackageManager()); run("run after a cancelled one", 0);
        System.out.println("file " + f.length() / 1024 + " KB");
        long t = System.nanoTime(); run("timed", 0); System.out.println("host ms for one run with nothing changed: " + (System.nanoTime() - t) / 1000000);
        if (bad > 0) System.exit(1);
    }
}
