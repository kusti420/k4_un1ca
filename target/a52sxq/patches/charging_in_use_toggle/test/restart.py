#!/usr/bin/env python3
"""The charging switch works from the start of Samsung's health service, also when a limit of the previous process still stands.

restart.py DECODED_SDHMS_DIR [...]   apktool output of the original APK, or of the build before (both must work)
Runs customize.sh's own Python on a copy, then the patched limiter in the smali interpreter of audio_permission_memo.
UNPATCHED=1 tests the given folder as it is: it must fail on 9.3.247's. MUTANT=late|unread|noapply plants a bug: must fail.
"""
import os, pathlib, re, shutil, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "audio_permission_memo/test"))
sys.dont_write_bytecode = True
from dvm import VM, Obj, Thrown

H1, KEY, LEVEL = "Lj5/h1;", "k4_full_speed_charging_in_use", "/sys/class/power_supply/battery/siop_level"
bad = 0


def check(what, got, want):
    global bad
    if got != want: bad += 1
    print("%s %s%s" % ("ok  " if got == want else "FAIL", what, "" if got == want else ": %r, expected %r" % (got, want)))


def patched(src, tmp):
    root = tmp / "apk"
    for d in ("j5", "b4", "n5"): shutil.copytree(src / "smali" / d, root / "smali" / d)
    if not os.environ.get("UNPATCHED"):
        parts = re.findall(r"^python3 - .*?<< 'PYEOF'[^\n]*\n(.*?)^PYEOF$", (HERE.parent / "customize.sh").read_text(), re.M | re.S)
        assert len(parts) == 2, "customize.sh layout"
        for again in (0, 1):
            for p in parts: subprocess.run([sys.executable, "-", str(root), KEY], input=p, text=True, check=True, stdout=subprocess.DEVNULL)
            now = {f: f.read_text() for f in root.rglob("*.smali")}
            if again: check("a second run changes nothing", now == before, True)
            before = now
    f = root / "smali/j5/h1.smali"; t = f.read_text(); m = os.environ.get("MUTANT")
    n = {"late": t.replace("    invoke-direct {p0}, Lj5/h1;->k4Start()V\n", ""), "unread": t.replace("    iput v0, p0, Lj5/h1;->k4Req:I\n\n    goto", "    goto"),
         "noapply": re.sub(r"    if-ltz v0, :done\n\n    invoke-virtual \{p0\}, Lj5/h1;->k4Reapply\(\)V\n", "", t)}.get(m, t)
    assert not m or n != t, "mutant " + m
    f.write_text(n)
    return root


class Phone:
    """The setting and the kernel file outlive the process, the listeners and the limiter do not."""
    def __init__(s, root, on=0, level="100"): s.root, s.on, s.file, s.denied, s.writes = root, on, level, False, []; s.start()

    def find(s, c):
        f = s.root / "smali" / (c[1:-1] + ".smali")
        return f.read_text() if c in (H1, "Lj5/n2;", "Lj5/K4FullSpeedChargingObserver;") else None

    def start(s):
        s.listeners, s.vm = [], VM(s.find, s.ext)
        s.h = Obj(H1); s.h.f.update(g=0, h=0, e=0, f=0, k4Req=0, k4Obs=None)
        s.vm.invoke("invoke-direct", H1, "<init>(Lj5/o3;Landroid/content/Context;)V", [s.h, Obj("Lj5/o3;"), Obj("Landroid/content/Context;")])

    def ext(s, vm, cls, name, sig, a):
        if name == "<init>":
            if a[0].cls.endswith("StringBuilder;"): a[0].f["s"] = ""
            return None
        if name == "append": a[0].f["s"] += str(a[1]); return a[0]
        if name == "toString": return a[0].f["s"]
        if name == "getUriFor": return a[0]
        if name in ("getContentResolver", "getMainLooper", "getSimpleName"): return Obj(name)
        if name == "registerContentObserver": assert a[1] == KEY; s.listeners.append(a[3]); return None
        if name == "getInt": assert a[1] == KEY; return s.on
        if name == "f" and "j0;" in cls: assert a[0] == LEVEL; return None if s.denied else s.file
        if name == "l" and "j0;" in cls:
            assert a[0] == LEVEL
            if s.denied: return 0
            s.file = a[1]; s.writes.append(a[1]); return 1
        if name == "trim": return a[0].strip()
        if name == "parseInt":
            if not re.fullmatch(r"[+-]?\d+", a[0]): raise Thrown(Obj("Ljava/lang/NumberFormatException;"))
            return int(a[0])
        raise AssertionError((cls, sig))

    def switch(s, on):
        s.on = on
        for o in s.listeners: s.vm.invoke("invoke-virtual", o.cls, "onChange(Z)V", [o, 0])

    def call(s, sig, *a): return s.vm.invoke("invoke-virtual", H1, sig, [s.h, *a])
    def limit(s, n): s.call("j(I)V", n)


def run(src):
    print("==", src)
    with tempfile.TemporaryDirectory() as t:
        root = patched(pathlib.Path(src), pathlib.Path(t))
        p = Phone(root); check("one listener right after the start", len(p.listeners), 1); check("start alone writes nothing", p.writes, [])
        p.limit(40); p.limit(60); check("still one listener after writes", len(p.listeners), 1)
        p.start(); check("restart with a limit, switch off: file stays", (p.file, p.writes), ("60", ["40", "60"]))
        p.switch(1); check("switch on after the restart", p.file, "100")
        p.switch(0); check("switch off again brings the limit back", p.file, "60")
        p.limit(60); p.limit(30); check("later limits as before", p.file, "30")
        p.on = 1; p.start(); check("switched on while the service was down", p.file, "100")
        p.limit(20); check("limit while on", p.file, "100"); p.switch(0); check("switch off gives the last request", p.file, "20")
        p.limit(-1); check("no limit", p.file, "100")
        p = Phone(root, level="45\n"); p.call("b()Z"); check("pause lifts it", p.file, "100"); p.call("c()Z"); check("resume restores what stood there", p.file, "45")
        for text in ("", "abc", "-1", "250", "100"):
            p = Phone(root, 1, text); check("file %r: nothing written at the start" % text, p.writes, [])
            p.limit(50); check("file %r: limit while on" % text, p.file, "100")
        p = Phone(root, 1, "40"); p.denied = True; p.start(); p.denied = False; p.limit(40); check("unreadable file: next request works", (len(p.listeners), p.file), (1, "100"))


for d in sys.argv[1:] or sys.exit(__doc__): run(d)
print("FAILED %d" % bad if bad else "all ok"); sys.exit(bool(bad))
