#!/usr/bin/env python3
"""Runs the updateFodLayer that customize.sh generates and counts open HardwareBuffers.
usage: fod_buffer.py [customize.sh] [file to write the generated class to]"""
import importlib.util, pathlib, re, subprocess, sys, tempfile

sys.dont_write_bytecode = True

HERE = pathlib.Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
SCRIPT = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "customize.sh"
D = "com/samsung/android/biometrics/app/setting/"
C = "L" + D + "fingerprint/UdfpsMaskWindow;"
FIXTURE = f""".class public final {C}
.super L{D}SysUiWindow;

# direct methods

.method public final removeView()V
    .locals 0

    invoke-super {{p0}}, L{D}SysUiWindow;->removeView()V

    return-void
.end method

.method public final setVisibility(I)V
    .locals 2

    invoke-super {{p0, p1}}, L{D}SysUiWindow;->setVisibility(I)V

    return-void
.end method

.method public final turnOnHBM()V
    .locals 1

    return-void
.end method
"""

patch, = re.findall(r"<< 'PYEOF' \|\| ABORT \"Failed to patch UdfpsMaskWindow\"\n(.*?)\nPYEOF\n", SCRIPT.read_text(), re.S)
with tempfile.TemporaryDirectory() as t:
    f = pathlib.Path(t) / "smali" / D / "fingerprint/UdfpsMaskWindow.smali"
    f.parent.mkdir(parents=True)
    f.write_text(FIXTURE)
    subprocess.run([sys.executable, "-", t], input=patch, text=True, check=True)
    TEXT = f.read_text()
if len(sys.argv) > 2:
    pathlib.Path(sys.argv[2]).write_text(TEXT)
METHOD = C + "->updateFodLayer(Landroid/view/View;Z)V"
FIELD = C + "->sFodSurface:Landroid/view/SurfaceControl;"
assert ".catch Ljava/lang/Throwable; {:try_start_fod .. :try_end_fod} :catch_fod" in TEXT


class Thrown(Exception):
    pass


class TryVM(vm.VM):
    """smali_vm does not model exceptions: enter this method's one handler with the registers as they were."""
    def loop(self, full, code, switches, labels, reg):
        try:
            return super().loop(full, code, switches, labels, reg)
        except Thrown as e:
            lo, hi = labels[":try_start_fod"], labels[":try_end_fod"]
            at = [i for i, l in enumerate(code) if "->%s(" % e.args[0] in l and not i > labels[":catch_fod"]]
            assert at and all(lo < i < hi for i in at), "%s is outside the try block" % e.args[0]
            i = labels[":catch_fod"]
            assert code[i + 1].startswith("move-exception ")
            reg[code[i + 1].split()[1]] = Obj("Ljava/lang/Throwable;")
            rest = code[i + 2:]
            return super().loop(full, rest, switches, {l: n for n, l in enumerate(rest) if l.startswith(":")}, reg)


def play(steps, null_transaction=False, fail=None):
    """-> calls in order, number of open buffers, the kept surface; the call named `fail` throws"""
    calls, buffers = [], []

    def ext(cls, name, proto, a):
        c = cls.split("/")[-1].rstrip(";")
        if name == "<sget>":
            return None
        calls.append(name)
        if name == fail:
            raise Thrown(name)
        if name == "create":
            buffers.append(Obj(cls, open=True))
            return buffers[-1]
        if name == "close":
            assert a[0] in buffers, "close() on something else"
            a[0].open = False
        elif name == "setBuffer":
            assert a[2].open, "setBuffer with a closed buffer"
            a[0].buffer = a[2]
        elif name == "apply" and hasattr(a[0], "buffer"):
            assert a[0].buffer.open, "buffer closed before apply()"
        elif name == "buildReparentTransaction":
            return None if null_transaction else Obj("Landroid/view/SurfaceControl$Transaction;")
        elif name == "toString":
            return "x"
        elif name == "build":
            return Obj("Landroid/view/SurfaceControl;")
        elif name in ("getRootSurfaceControl", "setName"):
            return Obj(proto.split(")")[1])
        else:
            assert name in ("<init>", "reparent", "apply", "release", "setAlpha", "setLayer", "setVisibility", "i", "w"), \
                (c, name)
        return None

    m = TryVM(ext)
    m.load(TEXT)
    for show in steps:
        m.call(METHOD, [Obj("Landroid/view/View;"), show])
    return calls, sum(b.open for b in buffers), m.static.get(FIELD)


bad = []


def check(what, ok, got):
    print("%-4s %s: %s" % ("ok" if ok else "FAIL", what, got))
    if not ok:
        bad.append(what)


calls, left, surface = play([1])
order = [c for c in calls if c in ("setBuffer", "apply", "close")]
check("shown: nothing open, surface kept", left == 0 and surface is not None, "%d open" % left)
check("shown: order", order == ["setBuffer", "apply", "close"], order)
LIGHT = [c for c in calls if c != "close"]
check("shown: light calls", LIGHT == ["getRootSurfaceControl", "create", "<init>", "setName", "build",
      "buildReparentTransaction", "setBuffer", "setAlpha", "setLayer", "setVisibility", "apply", "i"], LIGHT)
calls, left, surface = play([1, 1, 0, 0, 1])
check("press, off, press: one layer each", calls.count("create") == 2 and left == 0 and surface is not None,
      "%d made, %d open" % (calls.count("create"), left))
calls, left, surface = play([1], null_transaction=True)
check("no transaction", left == 0 and surface is None and "release" in calls, "%d open" % left)
for call in LIGHT:
    calls, left, surface = play([1], fail=call)
    check("%s throws" % call, left == 0 and "w" in calls and (surface is not None) == (call == "i"), "%d open" % left)
calls, left, surface = play([1, 0], fail="reparent")
check("off throws", left == 0 and "w" in calls, "%d open" % left)
sys.exit("failed: " + ", ".join(bad) if bad else 0)
