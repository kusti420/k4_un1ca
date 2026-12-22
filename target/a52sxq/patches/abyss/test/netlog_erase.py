"""Pause a second lost probe across Delete, Stop or restart. No real network or Android calls."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1] / "app/src/org/ichthys/abyss"
log = (root / "NetLog.java").read_text()
service = (root / "NetLogService.java").read_text()


def section(text, start, end):
    return text[text.index(start):text.index(end, text.index(start))]


# Use the actual storage helpers, including stop, clear and the recording lifecycle.
code = """
import java.io.*;
import java.util.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.text.SimpleDateFormat;
import java.util.concurrent.*;

class Context {
    File getFilesDir() { return new File("files"); }
    File getCacheDir() { return new File("cache"); }
    void stopService(Intent i) {}
    void startForegroundService(Intent i) {}
}
class Intent { Intent(Context c, Class<?> type) {} }
class Build { static String DISPLAY = "test"; }
class SystemClock { static long elapsedRealtime() { return 100; } }
class Log { static void i(String tag, String line) {} }
class Service extends Context {
    public void onDestroy() {}
    <T> T getSystemService(Class<T> type) {
        return type.cast(type == PowerManager.class ? new PowerManager() : new ConnectivityManager());
    }
}
class PowerManager { boolean isInteractive() {return true;} }
class Network {long getNetworkHandle() {return 1;}}
class NetworkCapabilities {
    static int TRANSPORT_VPN, TRANSPORT_WIFI, TRANSPORT_CELLULAR, NET_CAPABILITY_INTERNET;
    boolean hasCapability(int x) {return true;}
    boolean hasTransport(int x) {return false;}
}
class LinkProperties {String getInterfaceName() {return "old";}}
class ConnectivityManager {
    Network[] getAllNetworks() {return new Network[]{new Network()};}
    NetworkCapabilities getNetworkCapabilities(Network n) {return new NetworkCapabilities();}
    LinkProperties getLinkProperties(Network n) {return new LinkProperties();}
}
""" + section(log, "final class NetLog {", "    static boolean isOn(")


def mock(text, replacements):
    for old, new in replacements.items():
        if text.count(old) != 1:
            raise AssertionError("Expected one " + old)
        text = text.replace(old, new)
    return text


code += mock(section(log, "    static void setOn(", "    private static SharedPreferences prefs("),
             {"prefs(c).edit().putBoolean(KEY_ON, on).apply();": ""})
code += section(log, "    static String now(", "    // ---- export") + "}\n"
code += section(service, "public class NetLogService extends", "    @Override")
code += mock(section(service, "    private synchronized void start()", "    @Override\n    public void onDestroy()"), {
    'new ProcessBuilder("logcat",': 'new ProcessBuilder(fake,',
    "radio = logcat(": "radio = disabled(",
    "main = logcat(": "main = disabled(",
    "sampler.start();": "",
    "prober.start();": "",
})
code += section(service, "    @Override\n    public void onDestroy()", "    // ---- 1 Hz")
code += mock(section(service, "    private void probe()", "    /** Milliseconds"),
             {"Thread.sleep(3000);": "Thread.sleep(0);"})
code += section(service, "    private boolean mark(", "    /** Radio, Wi-Fi")
code += """
    private void foreground() {}
    private void sample() {}
    static String fake = new File("fake-logcat").getAbsolutePath();
    private Process disabled(String b, String f, int kb, int n) {return null;}
    private final CountDownLatch parked = new CountDownLatch(1), resume = new CountDownLatch(1);
    private int calls;
    private String connect(Network n) {
        if (++calls == 2) {
            parked.countDown();
            for (;;) {
                try {resume.await(); break;} catch (InterruptedException ignored) {}
            }
        }
        return "LOSS";
    }
    private boolean pauseState;
    private String state() {
        if (pauseState) {
            parked.countDown();
            try {resume.await();} catch (InterruptedException e) {throw new AssertionError(e);}
        }
        return "state";
    }
    private static boolean snapshot() throws Exception {
        NetLogService old = new NetLogService();
        NetLog.clear(old);
        old.start();
        old.pauseState = true;
        Thread mark = new Thread(() -> old.mark("MARK","old"));
        mark.start();
        if (!old.parked.await(3, TimeUnit.SECONDS)) throw new AssertionError("snapshot not parked");
        NetLog.clear(old);
        NetLogService next = new NetLogService();
        next.start();
        next.mark("MARK","new");
        old.resume.countDown();
        mark.join(3000);
        if (mark.isAlive()) throw new AssertionError("blocked");
        old.onDestroy();
        File[] marks = new File(next.dir,"marks").listFiles();
        boolean ok = marks.length == 1 && !Files.readString(marks[0].toPath()).contains(" old");
        next.onDestroy();
        return ok;
    }
    private static boolean rotation() throws Exception {
        NetLogService old = new NetLogService();
        NetLog.clear(old);
        old.start();
        Process child = old.logcat("radio","radio.log",1,1);
        if (child.getInputStream().read() != 'Y' || !new File(old.dir,"radio.log").exists())
            throw new AssertionError("missing first log");
        NetLog.clear(old);
        File d = NetLog.dir(old);
        child.getOutputStream().close();
        if (!child.waitFor(3,TimeUnit.SECONDS)) throw new AssertionError("blocked");
        old.onDestroy();
        return d.list().length == 0;
    }
    private static boolean trial(boolean erase, boolean restart) throws Exception {
        NetLogService old = new NetLogService();
        NetLog.clear(old);
        old.start();
        old.mark("MARK","keep");
        old.prober.start();
        if (!old.parked.await(3, TimeUnit.SECONDS)) throw new AssertionError("probe did not start");
        NetLog.setOn(old, false);
        if (erase) NetLog.clear(old);
        File d = NetLog.dir(old); // Activity refresh re-creates the directory
        NetLogService next = new NetLogService();
        if (restart) {
            NetLog.setOn(next, true);
            next.start();
            next.mark("MARK","new");
        }
        old.onDestroy();
        old.resume.countDown();
        old.prober.join(3000);
        if (old.prober.isAlive()) throw new AssertionError("blocked");
        File f = new File(d, "stalls.log");
        String history = f.exists() ? Files.readString(f.toPath()) : "";
        boolean ok = erase && !restart ? d.list().length == 0 :
            NetLog.lines(f, "=== START") == (erase ? 0 : 1) + (restart ? 1 : 0)
            && NetLog.lines(f, "=== STOP") == (erase ? 0 : 1)
            && history.contains("keep") == !erase && history.contains("new") == restart
            && !history.contains("STALL") && NetLog.lines(new File(d,"probe.log"),"") == (erase ? 0 : 1);
        if (!ok) System.err.println("erase="+erase+" restart="+restart+" files="+Arrays.toString(d.list()));
        if (restart) next.onDestroy();
        return ok;
    }
    private static void shortSessions() throws Exception {
        Context c = new Context();
        for (String name : List.of("net1hz.log", "probe.log", "stalls.log")) {
            NetLog.clear(c);
            File f = new File(NetLog.dir(c), name), backup = new File(f + ".1");
            try (RandomAccessFile seed = new RandomAccessFile(f, "rw")) {
                seed.setLength(NetLog.TEXT_CAP);
            }
            Files.writeString(backup.toPath(), "previous");
            File stale = NetLog.begin(c);
            if (!Files.readString(backup.toPath()).equals("previous")) throw new AssertionError(name);
            for (int i = 0; i < 6; i++) NetLog.append(stale, f, "sample");
            File denied = new File(f.getPath()) {
                @Override public boolean renameTo(File dest) { return false; }
            };
            NetLog.cap(stale, denied);
            if (!Files.readString(backup.toPath()).equals("previous")) throw new AssertionError("lost backup");
            NetLog.finish(stale);
            long full = f.length();
            for (int i = 0; i < 100; i++) {
                File owner = NetLog.begin(c);
                if (backup.length() != full || f.length() > NetLog.TEXT_CAP)
                    throw new AssertionError(name + " active=" + f.length() + " rotated=" + backup.length());
                if (NetLog.append(stale, f, "late") || !NetLog.append(owner, f, "new"))
                    throw new AssertionError("owner");
                NetLog.finish(owner);
            }
            if (NetLog.lines(f, "new") != 100) throw new AssertionError("lost samples");
        }
        NetLog.clear(c);
        System.out.println("Short sessions rotated all three text logs");
    }
    public static void main(String[] args) throws Exception {
        shortSessions();
        for (int i=0; i<20; ++i) run();
        System.out.println("20 rounds of 6 NetLog ownership cases passed");
    }
    static void run() throws Exception {
        int ok = 0;
        for (boolean erase : new boolean[]{true,false})
            for (boolean restart : new boolean[]{true,false})
                if (trial(erase,restart)) ok++;
        boolean a = snapshot(), b = rotation();
        if (!a || !b) System.err.println("snapshot="+a+" rotation="+b);
        if (ok != 4 || !a || !b) throw new AssertionError("stale writer");
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    assert 'new ProcessBuilder(fake,' in code and '"logcat",' not in code
    child = Path(work, "fake-logcat")
    # Emulate a child reopening -f after deletion and directory recreation.
    child.write_text("""#!/bin/sh
set -eu
[ "$5" = -f ]
echo initial > "$6"
printf Y
read unused || true
echo rotated > "$6"
""")
    child.chmod(0o700)
    Path(work, "NetLogService.java").write_text(code)
    subprocess.run(["javac", "NetLogService.java"], cwd=work, check=True)
    subprocess.run(["java", "NetLogService"], cwd=work, check=True, timeout=15)
