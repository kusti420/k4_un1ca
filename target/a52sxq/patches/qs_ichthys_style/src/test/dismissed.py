"""A dismissed media session is remembered until it plays or ends, not longer. dismissed.py [ShoalMediaDock.java]
MUTANT=1 ignores the end of a session (must fail)."""
import os, pathlib, re, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
src = (pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "com/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock.java").read_text()
def part(start, end="\n    }\n"):
    i = src.index(start); return src[i:src.index(end, i) + len(end)]
old = "HashSet<MediaSession.Token> dismissed" in src
code = part("    private boolean isDismissed(") + (part("    private final HashSet<MediaSession.Token> dismissed", ";\n") if old else
    part("    private final HashMap<MediaSession.Token, Ended> dismissed", ";\n") + part("    private final class Ended ") + part("    private void followDismissed(")
    + part("    private void unfollowDismissed(") + part("    private void forget("))
if os.environ.get("MUTANT"): code = code.replace("guarded(() -> forget(token));", "")
add = re.search(r"\n( +dismissed\.(?:add|putIfAbsent)\(target.*?\n)( +followDismissed\(\);\n)?", src); add = add.group(0)
if not old:
    assert "followDismissed();" in part("    private void watch(List"), "open"; assert "unfollowDismissed();" in part("    private void clearMedia("), "close"
test = """
import java.util.*;
class MediaSession { static class Token { Rec r; Token(Rec r) { this.r = r; } public int hashCode() { return r.id; } public boolean equals(Object o) { return o instanceof Token && ((Token) o).r == r; } } }
class Rec { static int n; int id = n++; int state = 2; boolean gone; List<MediaController> holders = new ArrayList<>();
    void end() { gone = true; for (MediaController c : new ArrayList<>(holders)) c.post(); holders.clear(); } }
class MediaController { static class Callback { public void onSessionDestroyed() {} }
    static List<Runnable> queue = new ArrayList<>(); static void run() { while (!queue.isEmpty()) queue.remove(0).run(); }
    Rec r; Callback cb; MediaController(Object ctx, MediaSession.Token t) { r = t.r; }
    MediaSession.Token getSessionToken() { return new MediaSession.Token(r); }
    void post() { Callback c = cb; queue.add(() -> { if (cb == c && c != null) c.onSessionDestroyed(); }); }
    void registerCallback(Callback c, Object h) { cb = c; if (r.gone) post(); else r.holders.add(this); }
    void unregisterCallback(Callback c) { cb = null; r.holders.remove(this); } }
class Log { static void w(String a, String b, Throwable t) { throw new AssertionError(t); } }
class ShoalQs { static String TAG = ""; }
public class Dismissed {
    Object main; Object getContext() { return null; }
    static void guarded(Runnable r) { r.run(); }
    static int stateOf(MediaController c) { return c.r.state; }
    static boolean isPlaying(int s) { return s == 3; }
""" + code + """
    void dismiss(MediaController target) { """ + add + """ }
    static void is(boolean ok, String what) { if (!ok) throw new AssertionError(what); }
    static MediaController of(Rec r) { return new MediaController(null, new MediaSession.Token(r)); }
    void open() { """ + ("" if old else "followDismissed();") + """ MediaController.run(); }
    void close() { """ + ("" if old else "unfollowDismissed();") + """ }
    public static void main(String[] a) {
        Dismissed d = new Dismissed(); Rec idle = new Rec(), plays = new Rec();
        d.open(); d.dismiss(of(idle)); d.dismiss(of(plays)); d.dismiss(of(idle));
        is(d.isDismissed(of(idle)) && d.dismissed.size() == 2, "dismissed");
        d.close(); is(idle.holders.isEmpty(), "a callback stayed after the panel closed"); d.open(); d.open();
        is(d.isDismissed(of(idle)), "a paused session came back without playing"); is(idle.holders.size() <= 1, "registered twice");
        plays.state = 3; is(!d.isDismissed(of(plays)), "playing session stays away"); is(plays.holders.isEmpty(), "callback of a session that plays again");
        for (int i = 0; i < 500; i++) { Rec r = new Rec(); d.dismiss(of(r)); if (i % 2 == 0) { r.end(); MediaController.run(); } else { d.close(); r.end(); d.open(); } }
        is(d.dismissed.size() == 1 && d.isDismissed(of(idle)), d.dismissed.size() + " tokens kept, 1 session left");
        System.out.println("Media dock: 500 ended sessions forgotten, a paused one stays dismissed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    f = pathlib.Path(tmp) / "Dismissed.java"; f.write_text(test)
    subprocess.run(["javac", "-nowarn", "-d", tmp, str(f)], check=True); sys.exit(subprocess.run(["java", "-cp", tmp, "Dismissed"]).returncode)
