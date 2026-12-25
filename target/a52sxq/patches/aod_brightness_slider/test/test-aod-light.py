"""Display state for every doze state and the way of the hub's light index, on the real decoded SystemUI and framework.jar.
usage: test-aod-light.py [TREE]      (exit 1 = the light jumps after the fade, or Automatic ignores the hub; 2 = no build to read)"""
import re, shutil, subprocess, sys, tempfile
from pathlib import Path
import importlib.util
sys.dont_write_bytecode = True
here = Path(__file__).resolve().parent
tree = Path(sys.argv[1]) if len(sys.argv) > 1 else here.parents[4]     # its own checkout
mod = tree / "target/a52sxq/patches/aod_brightness_slider"
repo = Path.home() / "agents/claude-handoff/oneui9-205-private"
top = repo / "out/target/a52sxq/apktool"
jar = repo / "out/tools/bin/apktool.jar"
for need in (top / "system_ext/priv-app/SystemUI/SystemUI.apk", top / "system/framework/framework.jar", jar):
    if not need.exists():
        print("NOT TESTED: no", need)
        sys.exit(2)
spec = importlib.util.spec_from_file_location("steady", here.parent / "steady_light.py"); lib = importlib.util.module_from_spec(spec); spec.loader.exec_module(lib)
HEAD = ".method public final transitionTo(Lcom/android/systemui/doze/DozeMachine$State;Lcom/android/systemui/doze/DozeMachine$State;)V"
NAME = {1: "OFF", 2: "ON", 3: "DOZE", 4: "DOZE_SUSPEND"}
fail = []
def copy(root, src, rels):
    for rel in rels:
        f, = src.glob("smali*/" + rel.replace("[", "[[]"))
        d = root / f.relative_to(src); d.parent.mkdir(parents=True, exist_ok=True); shutil.copy(f, d)
def screen(root):
    """{doze state: display state}, following the real bytecode; screen-off animation on, no blanking."""
    text = Path(lib.one(str(root), lib.DOZE + "DozeScreenState.smali")).read_text()
    body = lib.method(text, HEAD); _, rows = lib.switch(body)
    lines = [l.strip() for l in body.split("\n") if l.strip() and not l.strip().startswith(".line")]
    start = next(i for i, l in enumerate(lines) if l.startswith("packed-switch v0"))
    flags = {"AOD_DOZE_AP_SLEEP": 0, "mControlScreenOffAnimation": 1, "getDisplayNeedsBlanking": 0}
    def run(label):
        reg = {}
        for l in lines[:start]:
            k = re.match(r"const/4 (v\d+), (0x\w+)", l)
            if k: reg[k[1]] = int(k[2], 16)
        i = lines.index(label) if label else start + 1
        for _ in range(60):
            l = lines[i]; i += 1
            if "mDozeHost" in l: return reg["v4"]
            k = re.match(r"const/4 (v\d+), (0x\w+)", l)
            if k: reg[k[1]] = int(k[2], 16); continue
            k = re.match(r"move (v\d+), (v\d+)", l)
            if k: reg[k[1]] = reg[k[2]]; continue
            if l.startswith("goto"): i = lines.index(l.split()[1]); continue
            for f, v in flags.items():
                if f in l: reg["v0"] = v
            k = re.match(r"if-(eqz|nez) v0, (:\w+)", l)
            if k and (reg["v0"] == 0) == (k[1] == "eqz"): i = lines.index(k[2])
        raise AssertionError(label)
    return {n: run(rows[i]) for n, i in lib.ordinals(str(root)).items()}
with tempfile.TemporaryDirectory() as t:
    t = Path(t); ui, fw = t / "ui", t / "fw"
    copy(ui, top / "system_ext/priv-app/SystemUI/SystemUI.apk", [lib.DOZE + n + ".smali" for n in ("DozeScreenState", "DozeMachine$State", "AODScreenBrightness")])
    copy(fw, top / "system/framework/framework.jar", ["com/samsung/android/hardware/context/SemContextManager$ListenerDelegate$1.smali"])
    # The staged files may already carry the change: take it out, then let TREE put in what it has.
    f = Path(lib.one(str(ui), lib.DOZE + "DozeScreenState.smali")); s = f.read_text(); m, rows = lib.switch(lib.method(s, HEAD)); o = lib.ordinals(str(ui))
    rows[o["DOZE_TRANSITION_ENDED"]] = rows[o["DOZE_DISPLAY_STATE_ON"]]; body = lib.method(s, HEAD)
    f.write_text(s.replace(body, body[:m.start(1)] + "".join("        %s\n" % r for r in rows) + body[m.end(1):]))
    f = Path(lib.one(str(ui), lib.DOZE + "AODScreenBrightness.smali")); f.write_text(f.read_text().replace(lib.STATE_HOOK, ""))
    f = Path(lib.one(str(fw), "com/samsung/android/hardware/context/SemContextManager$ListenerDelegate$1.smali")); f.write_text(f.read_text().replace(lib.EVENT_HOOK, ""))
    stock = screen(ui)
    used = (mod / "steady_light.py").exists() and "steady_light.py" in (mod / "customize.sh").read_text()
    if used:
        for _ in range(2):
            subprocess.run([sys.executable, mod / "steady_light.py", "sysui", ui], check=True, stdout=subprocess.DEVNULL)
            subprocess.run([sys.executable, mod / "steady_light.py", "framework", fw, mod / "K4AodIndex.smali"], check=True, stdout=subprocess.DEVNULL)
        shutil.copy(mod / "AODBrightnessSlider.smali", next(ui.glob("smali*")) / lib.DOZE)
    for d in (ui, fw):
        subprocess.run(["java", "-cp", jar, "com.android.tools.smali.smali.Main", "a", "-a", "34", "-o", t / (d.name + ".dex"), d], check=True)
        assert (t / (d.name + ".dex")).stat().st_size > 1000, "smali refused " + d.name
    now = screen(ui)
    for n in now:
        if now[n] != stock[n]: print("%-22s %s, stock %s" % (n, NAME[now[n]], NAME[stock[n]]))
    # Events and times of evidence run watch-1239 (seconds after the key).
    seen = [(at, NAME[now[st]]) for at, st in ((0.08, "INITIALIZED"), (0.82, "DOZE_TRANSITION_ENDED"), (4.15, "DOZE_AOD"))]
    print("display after the key:", "  ".join("+%.2f s %s" % x for x in seen))
    if seen[1][1] != seen[2][1]: fail.append("the panel changes mode %.1f s after the end of the fade" % (seen[2][0] - seen[1][0]))
    if {n for n in now if now[n] != stock[n]} - {"DOZE_TRANSITION_ENDED"}: fail.append("another state changed")
    # Automatic: the real Java of helper and dispatcher hook with stand-ins for Android; the hook must be in the bytecode.
    hooked = lib.EVENT_HOOK in f.read_text()
    src = (mod / "src/com/android/systemui/doze/AODBrightnessSlider.java").read_text()
    j = t / "j"; j.mkdir()
    def put(name, text):
        p = j / name; p.parent.mkdir(parents=True, exist_ok=True); p.write_text(text)
    if hooked:
        cut = src.index("    /** LockStar's"), src.index("    /** AODScreenBrightness.transitionTo")
        put("com/android/systemui/doze/AODBrightnessSlider.java", src[:cut[0]].replace("import android.content.ContentResolver;", "").replace("import android.content.Context;", "").replace("import android.net.Uri;", "").replace("import android.os.Bundle;", "").replace("private static final Uri LOCKSTAR =\n            Uri.parse(", "private static final String LOCKSTAR = (") + "    static int manual = -1;\n    private static int lockStarManualLevel() { return manual; }\n\n" + src[cut[1]:])
        put("com/samsung/android/hardware/context/K4AodIndex.java", (mod / "src/com/samsung/android/hardware/context/K4AodIndex.java").read_text())
        put("android/util/Log.java", "package android.util; public class Log { public static int i(String a, String b) { return 0; } public static int w(String a, String b, Throwable c) { throw new AssertionError(c); } }")
        put("android/os/SystemProperties.java", "package android.os; public class SystemProperties { public static int mode; public static int getInt(String k, int d) { return mode; } }")
        put("com/samsung/android/hardware/context/SemContext.java", "package com.samsung.android.hardware.context; public class SemContext { public int type = 51, status, reason; public int getType() { return type; } }")
        put("com/samsung/android/hardware/context/SemContextCarryingDetection.java", "package com.samsung.android.hardware.context; public class SemContextCarryingDetection extends SemContext { public int getCarryingStatus() { return status; } public int getCarryingReason() { return reason; } }")
        put("com/samsung/android/hardware/context/SemContextEvent.java", "package com.samsung.android.hardware.context; public class SemContextEvent { public SemContext semContext; public SemContextEvent(int t, int s, int r) { semContext = new SemContextCarryingDetection(); semContext.type = t; semContext.status = s; semContext.reason = r; } public SemContextCarryingDetection getCarryingDetectionContext() { return (SemContextCarryingDetection) semContext; } }")
        put("com/android/systemui/doze/DozeMachine.java", "package com.android.systemui.doze; public class DozeMachine { public enum State { INITIALIZED, DOZE_AOD, FINISH } }")
        put("com/android/systemui/doze/AODScreenBrightness.java", "package com.android.systemui.doze; public class AODScreenBrightness { public int dozeMode = 65538, sent = -9; static int[] values = {0, 12, 32, 55}; public final void updateDozeBrightness(int m, int i, int l) { if (l == -1 && i >= 0 && i < values.length) l = values[i]; dozeMode = m; sent = AODBrightnessSlider.apply(l); } }")
        put("com/android/systemui/doze/Main.java", """package com.android.systemui.doze;
import android.os.SystemProperties; import com.samsung.android.hardware.context.*;
public class Main {
  static AODScreenBrightness h;
  static void to(DozeMachine.State s) { AODBrightnessSlider.state(h, s); if (s != DozeMachine.State.DOZE_AOD) AODBrightnessSlider.reset(); }
  static int ev(int type, int status, int reason) { K4AodIndex.event(new SemContextEvent(type, status, reason)); return h.sent; }
  static void is(String what, int got, int want) { System.out.println((got == want ? "ok    " : "WRONG ") + what + ": " + got + (got == want ? "" : ", want " + want)); }
  static void start(int mode) { SystemProperties.mode = mode; h = new AODScreenBrightness(); to(DozeMachine.State.INITIALIZED); h.updateDozeBrightness(65538, -1, -1); }
  public static void main(String[] a) {
    is("no session, no sink", K4AodIndex.sink == null ? 0 : 1, 0);
    int[][] want = {{0, 0, 12, 32, 55}, {5, 12, 32, 55, 55}, {1, 0, 0, 0, 0}, {2, 12, 12, 12, 12}, {3, 32, 32, 32, 32}};
    for (int[] w : want) { start(w[0]); for (int i = 3; i >= 0; i--) { is("choice " + w[0] + " hub " + (101 + i), ev(51, 101 + i, 12), w[i + 1]); h.updateDozeBrightness(65538, -1, -1); is("  kept when AODService sends -1", h.sent, w[i + 1]); } }
    start(0); ev(51, 103, 12); is("other reason", ev(51, 101, 8), 32); is("other status", ev(51, 1, 12), 32); is("other service", ev(7, 101, 12), 32); is("105", ev(51, 105, 12), 32);
    to(DozeMachine.State.DOZE_AOD); is("still on in DOZE_AOD", ev(51, 104, 12), 55);
    AODBrightnessSlider.manual = 28; h.updateDozeBrightness(65538, -1, -1); is("LockStar manual wins", ev(51, 104, 12), 12); AODBrightnessSlider.manual = -1;
    AODScreenBrightness old = h; to(DozeMachine.State.FINISH); old.sent = -7; is("nothing after FINISH", ev(51, 101, 12), -7);
    start(0); is("a new session starts at the default", h.sent, 12); is("old session untouched", old.sent, -7);
  }
}""")
        (j / "cls").mkdir()
        subprocess.run(["javac", "-nowarn", "-d", j / "cls", *map(str, j.rglob("*.java"))], check=True)
        out = subprocess.run(["java", "-cp", j / "cls", "com.android.systemui.doze.Main"], check=True, capture_output=True, text=True).stdout
        print(out, end="")
        if "WRONG" in out or out.count("ok ") < 45: fail.append("Automatic does not follow the hub")
    else: fail.append("a hub light event (101-104, reason 12) reaches nobody in SystemUI")
for x in fail: print("FAIL:", x)
sys.exit(1 if fail else 0)
