"""Run the real HomeClock.hideLauncher against a fake preview view: hidden only while the clock is on."""
from pathlib import Path
import subprocess
import tempfile

text = (Path(__file__).resolve().parents[1] / "com/samsung/android/app/dressroom/homeclock/HomeClock.java").read_text()
method = text[text.index("static void hideLauncher(p8.a m)"):text.index("static void hide(View v)")]
java = """
public class LauncherReplay {
    static final String TAG = "test";
    static boolean active = true, on;
    static class Log { static void i(String t, String m) {} }
    static class View {
        static final int VISIBLE = 0, INVISIBLE = 4;
        int visibility; float alpha = 1f;
        int getVisibility() { return visibility; }
        void setVisibility(int v) { visibility = v; }
        void setAlpha(float a) { alpha = a; }
        View animate() { return this; }
        void cancel() {}
    }
    static class p8 { static class a { View f = new View(); } }
""" + method + """
    static int failed;
    static void check(String what, boolean ok) { if (!ok) { failed++; System.out.println("FAIL " + what); } }
    public static void main(String[] args) {
        p8.a m = new p8.a();
        on = false; hideLauncher(m);
        check("clock off: icons stay in the preview", m.f.visibility == View.VISIBLE);
        on = true; hideLauncher(m);
        check("clock on: icons hidden", m.f.visibility == View.INVISIBLE);
        on = false; hideLauncher(m);
        check("switched off again: icons back", m.f.visibility == View.VISIBLE);
        m.f.visibility = View.INVISIBLE; hideLauncher(m);
        check("clock off: Samsung's own hiding is left alone", m.f.visibility == View.INVISIBLE);
        System.out.println("launcher preview: " + (4 - failed) + " passed, " + failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    Path(tmp, "LauncherReplay.java").write_text(java)
    subprocess.run(["javac", "-nowarn", "-d", tmp, str(Path(tmp, "LauncherReplay.java"))], check=True)
    raise SystemExit(subprocess.run(["java", "-cp", tmp, "LauncherReplay"]).returncode)
