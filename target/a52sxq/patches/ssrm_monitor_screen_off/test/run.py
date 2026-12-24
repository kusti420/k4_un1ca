#!/usr/bin/env python3
"""Runs the real decoded start/stop events of Samsung's load monitor. usage: run.py [decoded ssrm.jar]
UNPATCHED=1 runs the jar without our patch (must fail)."""
import importlib.util, os, pathlib, shutil, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.home() / \
    "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/ssrm.jar"
D = "com/android/server/ssrm/"
C, T = "L" + D + "DynamicLoadDetector;", "L" + D + "DynamicLoadDetector$3;"
RUN = ("onScreenOff()", "onScreenOn()", "onFgAppChanged()", "updateMonitoringState()", "startNativeMonitoring()",
       "stopNativeMonitoring()", "isPreloadApp()", "run()")

with tempfile.TemporaryDirectory() as t:
    for name in ("DynamicLoadDetector.smali", "DynamicLoadDetector$3.smali"):
        src = list(JAR.glob("smali*/" + D + name))
        assert len(src) == 1, name
        to = pathlib.Path(t) / "smali" / D / name
        to.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(src[0], to)
    if not os.environ.get("UNPATCHED"):
        for want in ("only with the screen on", "already patched"):
            out = subprocess.run([sys.executable, HERE / "patch.py", t], capture_output=True, text=True)
            assert out.returncode == 0 and want in out.stdout, out.stdout + out.stderr
    texts = [p.read_text() for p in (pathlib.Path(t) / "smali" / D).iterdir()]


def play(events):
    """-> is the 200 ms loop running after each event; every start or stop must match the detector's own flag"""
    s = dict(loop=False, temp=300, posts=0)

    def ext(cls, name, proto, a):
        c = cls.split("/")[-1].rstrip(";")
        if name == "<sget>":
            return Obj("static")
        if c == "LoadDetectMonitor":
            s["loop"] = {"startLoadMonitor": True, "stopLoadMonitor": False}[name]
            return None
        if c == "SortingMachine":
            return Obj(cls) if name == "getInstance" else int(a[1] == "preload")
        if name == "getThermistor":
            return Obj("thermistor")
        if name == "getTemperature":
            return s["temp"]
        if name == "postDelayed":
            s["posts"] += 1
            return 1
        if c == "StringBuilder":
            return "" if name == "toString" else a[0]
        if name in ("<init>", "logOnDebug", "updateDetectingState", "releaseHeavyMode"):
            return None
        raise KeyError((cls, name))

    m = vm.VM(ext, skip=lambda cls, sig: not any(r in sig for r in RUN))
    for x in texts:
        m.load(x)
    d = Obj(C, isScreenOn=1, mIsTempSatisfied=1, mNativeMonitoringOn=0, mForegroundPackageName="preload",
            mContext=Obj("ctx"), mMonitor=Obj("mon"), mTemperatureCheckRunnable=Obj("r"))
    check, seen = Obj(T, **{"this$0": d}), []
    for e in events:
        if e in ("off", "on"):
            m.call(C + ("->onScreenOff()V" if e == "off" else "->onScreenOn()V"), [d])
        elif isinstance(e, int):
            s["temp"], before = e, s["posts"]
            m.call(T + "->run()V", [check])
            assert s["posts"] == before + 1, "the temperature check must keep running"
            assert bool(d.mIsTempSatisfied) == (e <= 340), "temperature state not stored"
        else:
            d.mForegroundPackageName = e
            m.call(C + "->onFgAppChanged()V", [d])
        assert bool(d.mNativeMonitoringOn) == s["loop"], "flag and loop differ after %r" % (e,)
        seen.append(s["loop"])
    return seen


Y, X = True, False
cases = [
    ("screen off, phone gets warm", ["game", "off", 350], [Y, X, X]),
    ("screen off, app change", ["preload", "off", "game"], [X, X, X]),
    ("warm while off, screen on starts it at once", ["preload", "off", 350, "on"], [X, X, X, Y]),
    ("app change while off, screen on starts it at once", ["preload", "off", "game", "on"], [X, X, X, Y]),
    ("cooled down while off, preload app", [350, "off", 300, "on"], [Y, X, X, X]),
    ("screen on: warm starts, cool stops", ["preload", 350, 330], [X, Y, X]),
    ("screen on: app changes", ["game", "preload", "game"], [Y, X, Y]),
    ("off and on in a game", ["game", "off", "on"], [Y, X, Y]),
]
bad = ["%s: %s, want %s" % (n, play(e), w) for n, e, w in cases if play(e) != w]
print("\n".join("FAIL " + b for b in bad) or "ok, %d cases" % len(cases))
sys.exit(bool(bad))
