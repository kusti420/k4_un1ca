"""The dialog's scope ends with its window, also when the port failed. scope.py [PACKAGE_DIR] tests other sources."""
import pathlib, re, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
SRC = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "com/android/systemui/volume/oneui"
dialog, one, plug = ((SRC / (n + ".java")).read_text() for n in ("VolumeDialog", "OneUiVolume", "VolumeDialogPluginViewModel"))
listener = dialog[dialog.index("root.addOnAttachStateChangeListener("):dialog.index("        });\n    }\n") + 12]
end = re.search(r"    private void endScope\(\) \{.*?\n    \}\n", dialog, re.S)
safe = one[one.index("    static void safe("):one.index("    static void logError(")]
now = plug[plug.index("    void dismissNow("):plug.rindex("}")]
code = """
import java.util.*;
class View { interface OnAttachStateChangeListener { void onViewAttachedToWindow(View v); void onViewDetachedFromWindow(View v); }
    OnAttachStateChangeListener l; void addOnAttachStateChangeListener(OnAttachStateChangeListener x) { l = x; } }
class Log { static void e(String a, String b, Throwable t) {} static void w(String a, String b, Throwable t) {} }
class Controller { void notifyVisible(boolean v) {} }
class OneUiVolume { static String TAG = ""; static boolean sFailed; static Plug sPlugin; static Controller sController;
    static void logError(String s, Throwable t) {}
""" + safe + """}
class VolumeDialogViewBinder { static int live; static boolean fail;
    VolumeDialogViewBinder(DialogScope s, Object d, Object r, Object v) { live++; s.add(() -> live--); } void bind() { if (fail) throw new IllegalStateException(); } }
class VolumeDialog { View root = new View(); DialogScope scope; Object visibilityInteractor; boolean shown;
    VolumeDialog() { """ + listener + """ }
""" + (end.group(0) if end else "") + """
    void show() { shown = true; root.l.onViewAttachedToWindow(root); }
    void dismiss() { if (shown) { shown = false; root.l.onViewDetachedFromWindow(root); } } }
class Plug { VolumeDialog showing;
""" + now + """}
public class Scope {
    static void is(boolean ok, String what) { if (!ok) throw new AssertionError(what); }
    static VolumeDialog open() { VolumeDialog d = new VolumeDialog(); OneUiVolume.sPlugin = new Plug(); OneUiVolume.sPlugin.showing = d; OneUiVolume.sFailed = false; return d; }
    static void failed(VolumeDialog d, String when) {
        is(!d.shown && d.scope == null && VolumeDialogViewBinder.live == 0, when + ": the dialog's scope is still running");
        is(OneUiVolume.sPlugin.showing == null, when + ": the dialog is still held");
    }
    public static void main(String[] a) {
        VolumeDialog d = open(); d.show(); is(VolumeDialogViewBinder.live == 1, "bind"); d.dismiss(); is(d.scope == null && VolumeDialogViewBinder.live == 0, "normal close");
        d = open(); d.show(); d.root.l.onViewAttachedToWindow(d.root); is(VolumeDialogViewBinder.live == 1, "attached again"); d.dismiss(); is(VolumeDialogViewBinder.live == 0, "close");
        d = open(); d.show(); OneUiVolume.safe(() -> { throw new IllegalStateException(); }); failed(d, "failure while showing");
        d = open(); VolumeDialogViewBinder.fail = true; d.show(); d.dismiss(); failed(d, "failure while binding");
        System.out.println("Volume dialog scope: 4 endings passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp); (t / "Scope.java").write_text(code)
    (t / "DialogScope.java").write_text((SRC / "DialogScope.java").read_text().replace("package com.android.systemui.volume.oneui;", ""))
    subprocess.run(["javac", "-nowarn", "-d", tmp, str(t / "Scope.java"), str(t / "DialogScope.java")], check=True)
    sys.exit(subprocess.run(["java", "-cp", tmp, "Scope"]).returncode)
