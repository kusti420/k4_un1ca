#!/usr/bin/env python3
"""A failed check for updates: the log has the cause and the screen blames the network only when it was the network.
The real Ota.checkFailure, MainActivity.check and MainActivity.renderInfo on the host."""
from pathlib import Path
import subprocess
import sys
import tempfile

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
java = {n: (module / f"src/com/android/systemupdater/{n}.java").read_text() for n in ("Ota", "MainActivity", "CheckJobService")}


def method(name, signature):
    src = java[name]
    at = src.find(signature)
    if at < 0:
        return ""
    depth = 0
    for i in range(src.index("{", at), len(src)):
        depth += {"{": 1, "}": -1}.get(src[i], 0)
        if depth == 0:
            return src[at:i + 1]
    raise AssertionError("unbalanced " + signature)


fixture = r"""
import java.io.IOException;

public class Check {
    static class Log { static String last; static int w(String t, String m, Throwable e) { last = m + ": " + e; return 0; } }
    static class Transfer {}
    static class View { static final int GONE = 8; void setVisibility(int v) {} void setText(Object t) { shown = t.toString(); } }
    static class Prefs { long getLong(String k, long d) { return d; } String getString(String k, String d) { return d; } }
    static String shown;
    static class Ota {
        static class Transfer {}
        static class Meta { void publish(Object c) {} }
        static class Reason {
            static final Reason NETWORK = new Reason("network"), OTHER = new Reason("other");
            final String key; Reason(String k) { key = k; }
            String text(Object c) { return key; }
        }
        static class Failure extends IOException { final Reason reason; Failure(String d, Reason r) { super(d); reason = r; } }
        static Exception next;
        static Meta query(Transfer t) throws Exception { if (next != null) throw next; return new Meta(); }
        static Prefs prefs(Object c) { return new Prefs(); }
        static String currentVersion() { return "1"; }
        CHECKFAILURE
    }
    static class DownloadService {
        static class State { boolean running; Ota.Meta offer; }
        static State state = new State();
        static void catchUp(Object c) {}
        static void dropOutdatedPart(Object c) {}
        static String failureText(Object c, String v) { return v; }
    }
    static class Thread { final Runnable r; Thread(Runnable r, String n) { this.r = r; } void start() { r.run(); } }
    enum Info { CHECKING, LATEST, ERROR }
    boolean checking, infoAnimated = true;
    Info lastInfo;
    Ota.Meta meta, confirmed;
    Ota.Reason checkFailed;
    View progressContainer = new View(), infoBody = new View();
    static class Detail { void setText(Object t) {} }
    Detail infoDetail = new Detail();
    void runOnUiThread(Runnable r) { r.run(); }
    void showInfoMode(boolean b) {}
    void resetSpeed() {}
    void startAnimations() {}
    void startResultAnimation() {}
    void buttons(Object... a) {}
    void buttons(String a, Runnable b, String c, Runnable d, boolean e, boolean f) {}
    String formatDate(long t) { return ""; }
    String str(String n, Object... a) { return n.equals("STR_DM_CONNECT_FAIL") ? "network" : n; }
    void render() { renderInfo(checking ? Info.CHECKING : meta != null ? Info.LATEST : Info.ERROR); }
    CHECK
    RENDER
    static void run(Exception e, String want, String cause) {
        Ota.next = e; Log.last = null;
        new Check().check();
        if (!shown.equals(want) || !(cause == null ? Log.last == null : Log.last != null && Log.last.contains(cause)))
            throw new AssertionError(e + ": screen \"" + shown + "\", log " + Log.last);
    }
    public static void main(String[] a) {
        run(null, "STR_FOTA_LATEST_VERSION", null);
        run(new java.net.SocketTimeoutException("slow"), "network", "SocketTimeoutException: slow");
        run(new Ota.Failure("server answered 404", Ota.Reason.NETWORK), "network", "server answered 404");
        run(new Ota.Failure("variant", Ota.Reason.OTHER), "other", "variant");
        run(new IllegalArgumentException("bad ota.json"), "other", "bad ota.json");
        System.out.println("PASS failed check: network, server, unreadable answer and unreadable variant each named");
    }
}
"""
body = (fixture.replace("CHECKFAILURE", method("Ota", "static Reason checkFailure(")).replace("RENDER", method("MainActivity", "private void renderInfo("))
        .replace("CHECK\n", method("MainActivity", "private void check()") + "\n").replace("android.util.Log.", "Log."))
job = method("CheckJobService", "public boolean onStartJob(")
done = method("CheckJobService", "private void complete(")
assert "Ota.checkFailure(e);" in job and "Log.w(" in done[done.rindex("catch"):], "the daily check drops why it failed"
query = method("Ota", "static Meta query(")
assert query.index("VARIANT == null") < query.index("transfer.open("), "an unreadable build variant looks like no update"
with tempfile.TemporaryDirectory() as d:
    source = Path(d) / "Check.java"
    source.write_text(body)
    sys.exit(subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m", str(source)], timeout=60).returncode)
