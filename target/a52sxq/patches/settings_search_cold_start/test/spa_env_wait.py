"""Run customize.sh on copies of the decoded classes, then run the shipped SpaEnvWait (jadx, javac) against stubs.

Usage: spa_env_wait.py <decoded SecSettings.apk dir> <decoded SecSettingsIntelligence.apk dir>
"""
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

PATCH = Path(__file__).resolve().parent.parent / "customize.sh"
SS, SSI = Path(sys.argv[1]), Path(sys.argv[2])
SETTER = "com/android/settings/SettingsApplication$$ExternalSyntheticLambda1.smali"
WAIT = "Lcom/samsung/android/settings/search/SpaEnvWait;"
FIELD = "Lcom/android/settingslib/spa/framework/common/SpaEnvironmentFactory;->spaEnvironment:"
INDEX = "com/android/settings/intelligence/search/indexing/"

STUBS = {
    "android/os/Looper": "package android.os; public class Looper { static final Looper MAIN = new Looper();"
        " public static final ThreadLocal<Boolean> main = new ThreadLocal<>();"
        " public static Looper myLooper() { return main.get() != null ? MAIN : null; }"
        " public static Looper getMainLooper() { return MAIN; } }",
    "android/util/Log": "package android.util; public class Log {"
        " public static final java.util.List<String> lines = new java.util.concurrent.CopyOnWriteArrayList<>();"
        " public static int i(String t, String m) { lines.add(m); return 0; }"
        " public static int w(String t, String m) { lines.add(m); return 0; } }",
    "com/android/settings/spa/SettingsSpaEnvironment":
        "package com.android.settings.spa; public class SettingsSpaEnvironment {}",
    "com/android/settingslib/spa/framework/common/SpaEnvironmentFactory":
        "package com.android.settingslib.spa.framework.common; public class SpaEnvironmentFactory {"
        " public static com.android.settings.spa.SettingsSpaEnvironment spaEnvironment; }",
    "Main": """
import com.android.settingslib.spa.framework.common.SpaEnvironmentFactory;
import com.samsung.android.settings.search.SpaEnvWait;
public class Main {
    static long timed(Runnable r) { long t = System.nanoTime(); r.run(); return (System.nanoTime() - t) / 1000000; }
    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); }
    public static void main(String[] a) throws Exception {
        // the main thread never waits
        android.os.Looper.main.set(true);
        check(timed(SpaEnvWait::await) < 500, "main thread waited");
        android.os.Looper.main.remove();
        if (a[0].equals("never")) {
            long ms = timed(SpaEnvWait::await);
            check(ms >= 2900 && ms < 6000, "bound: " + ms);
            check(android.util.Log.lines.size() == 1, "timeout not logged");
            Thread.currentThread().interrupt();
            check(timed(SpaEnvWait::await) < 500 && Thread.interrupted(), "interrupt lost");
            return;
        }
        // four callers are parked, none of them wakes up before the environment is there
        Thread[] callers = new Thread[4];
        boolean[] saw = new boolean[4];
        for (int i = 0; i < 4; i++) {
            final int n = i;
            callers[i] = new Thread(() -> { SpaEnvWait.await(); saw[n] = SpaEnvironmentFactory.spaEnvironment != null; });
            callers[i].start();
        }
        long end = System.nanoTime() + 5000000000L;
        for (Thread t : callers) while (t.getState() != Thread.State.TIMED_WAITING && System.nanoTime() < end) Thread.onSpinWait();
        for (Thread t : callers) for (StackTraceElement e : t.getStackTrace())
            check(!e.getMethodName().startsWith("sleep"), "the caller polls: " + e);
        SpaEnvironmentFactory.spaEnvironment = new com.android.settings.spa.SettingsSpaEnvironment();
        SpaEnvWait.ready();
        for (Thread t : callers) t.join(2000);
        for (boolean b : saw) check(b, "a caller went on without the environment");
        check(timed(SpaEnvWait::await) < 500, "later call waited");
    }
}
""",
}

with tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    apk = {SS: tmp / "apktool/system/priv-app/SecSettings/SecSettings.apk",
           SSI: tmp / "apktool/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"}
    for root, names in ((SS, (SETTER, "com/android/settingslib/spa/search/SpaSearchRepository.smali",
                              "com/android/settingslib/spa/framework/common/SpaEnvironmentFactory.smali")),
                        (SSI, tuple(INDEX + n + ".smali" for n in ("PreIndexDataCollector", "PreIndexData",
                                                                   "DatabaseIndexingManager")))):
        for name in names:
            source, = root.glob("smali*/" + name)
            target = apk[root] / source.relative_to(root)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
    run = 'DECODE_APK() { :; }; LOG() { :; }; ABORT() { echo "ABORT: $1"; exit 1; }; . "$1"'
    first = None
    for _ in range(2):      # the second run must change nothing
        subprocess.run(["bash", "-c", run, "bash", str(PATCH)], check=True, stdout=subprocess.DEVNULL,
                       env={"PATH": "/usr/bin:/bin", "APKTOOL_DIR": str(tmp / "apktool")})
        state = {p: p.read_bytes() for p in sorted((tmp / "apktool").rglob("*.smali"))}
        assert first is None or state == first, "not idempotent"
        first = state

    setter = next(apk[SS].glob("smali*/" + SETTER)).read_text()
    code = [line.strip() for line in setter.splitlines() if line.strip()]
    puts = [i for i, line in enumerate(code) if line.startswith("sput-object") and FIELD in line]
    assert len(puts) == 1 and code[puts[0] + 1] == "invoke-static {}, " + WAIT + "->ready()V", \
        "the thread that sets the Spa environment does not wake the waiting search provider"

    helper = next(apk[SS].glob("smali*/com/samsung/android/settings/search/SpaEnvWait.smali"))
    subprocess.run(["jadx", "--no-res", "-ds", str(tmp / "java"), str(helper)], check=True, stdout=subprocess.DEVNULL)
    for name, text in STUBS.items():
        out = tmp / "java" / (name + ".java")
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(text)
    subprocess.run(["javac", "-nowarn", "-d", str(tmp / "cls")] + [str(p) for p in (tmp / "java").rglob("*.java")], check=True)
    for case in ("set", "never"):
        subprocess.run(["java", "-cp", str(tmp / "cls"), "Main", case], check=True)
print("SpaEnvWait: woken by the setter, no polling, main thread never waits, bound and interrupt kept, patch idempotent")
