#!/usr/bin/env python3
"""Passing display values must not cause a settings file write; every other setting must.
passing.py [DECODED_SETTINGSPROVIDER_DIR]   (no argument: the methods saved beside this file)
Runs the real decoded insertSettingLocked and isTransient in a small smali interpreter. UNPATCHED=1 skips the patch
and must fail."""
import os, re, shutil, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
REL = "com/android/providers/settings"
SRC = os.path.join(sys.argv[1], "smali", REL) if len(sys.argv) > 1 else HERE
FILES = ("SettingsState.smali", "SettingsState$Setting.smali")
SYSTEM, GLOBAL, SECURE = 1, 0, 2

class State:
    def __init__(s, kind): s.kind, s.map, s.writes, s.history = kind, {}, 0, 0
class Setting:
    def __init__(s, st, name, value, pkg): s.st, s.name, s.value, s.pkg = st, name, value, pkg

def method(text, sig):
    m = re.findall(r"^\.method (?:\w+ )*" + re.escape(sig) + r"\n.*?^\.end method$", text, re.M | re.S)
    assert len(m) == 1, "%s: %d" % (sig, len(m))
    return [l.strip() for l in m[0].split("\n")[1:-1] if l.strip() and not l.strip().startswith((".line", ".locals"))]

def run(code, regs, src):
    r, res, pc = dict(regs), None, 0
    label = {l: i for i, l in enumerate(code) if l.startswith(":")}
    for _ in range(5000):
        line = code[pc]; pc += 1
        if line.startswith(":"): continue
        op, _, rest = line.partition(" ")
        if op.startswith("invoke"):
            regs_, tgt = re.match(r"\{(.*?)\}, (.*)$", rest).groups()
            if ".." in regs_:
                a, b = regs_.split(" .. ")
                names = [a[0] + str(i) for i in range(int(a[1:]), int(b[1:]) + 1)]
            else: names = [n for n in regs_.split(", ") if n]
            x = [r.get(n) for n in names]; name = tgt.split("->", 1)[1].split("(")[0]
            if name == "isEmpty": res = int(not x[0])
            elif name == "length": res = len(x[0])
            elif name == "get": res = x[0].get(x[1])
            elif name == "put": x[0][x[1]] = x[2]
            elif name == "equals": res = int(x[0] == x[1])
            elif name.endswith("getpackageName"): res = x[0].pkg
            elif name.endswith("getvalue"): res = x[0].value
            elif name.endswith("getdefaultValue"): res = None
            elif name == "getName": res = x[0].name
            elif name == "getTypeFromKey": res = x[0].kind
            elif name == "contains": res = int(x[1] in x[0])
            elif name == "<init>": x[0].__init__(x[1], x[2], x[3], x[5])
            elif name == "update":
                res = int((x[0].value, x[0].pkg) != (x[1], x[3])); x[0].value, x[0].pkg = x[1], x[3]
            elif name == "updateStateHistoryLocked": x[0].history += 1
            elif name == "scheduleWriteIfNeededLocked": x[0].writes += 1
            elif name == "isPassingValue": res = call_passing(src, x[0], x[1])
            elif name in ("getNewMemoryUsagePerPackageLocked", "getUserIdFromKey"): res = 0
            elif name in ("checkNewMemoryUsagePerPackageLocked", "write", "addHistoricalOperationLocked",
                          "updateMemoryUsagePerPackageLocked"): pass
            else: raise AssertionError("not modelled: " + line)
            continue
        a = rest.split(", ")
        if op.startswith("move-result"): r[a[0]] = res
        elif op.startswith("move"): r[a[0]] = r.get(a[1])
        elif op.startswith("const-string"): r[a[0]] = rest.split('"')[1]
        elif op.startswith("const"): r[a[0]] = int(a[1], 16)
        elif op == "new-instance": r[a[0]] = Setting(None, None, None, None)
        elif op == "check-cast": pass
        elif op.startswith("iget"):
            f = a[2].split("->")[1].split(":")[0]; o = r[a[1]]
            r[a[0]] = {"mSettings": lambda: o.map, "mKey": lambda: o, "mStateHistoryHelper": lambda: o, "this$0": lambda: o.st}[f]()
        elif op == "sget-object": r[a[0]] = ["clockwork_home_ready"]; assert "TRANSIENT_SETTINGS" in rest
        elif op == "neg-int": r[a[0]] = -r[a[1]]
        elif op == "if-eqz": pc = label[a[1]] if r[a[0]] in (None, 0) else pc
        elif op == "if-nez": pc = label[a[1]] if r[a[0]] not in (None, 0) else pc
        elif op == "if-le": pc = label[a[2]] if r[a[0]] <= r[a[1]] else pc
        elif op == "if-ne": pc = label[a[2]] if r[a[0]] != r[a[1]] else pc
        elif op.startswith("goto"): pc = label[a[0]]
        elif op.startswith("return"): return r[a[0]] if a[0] else None
        else: raise AssertionError("not modelled: " + line)
    raise AssertionError("no end")

def call_passing(src, st, name):
    return run(method(src[0], "isPassingValue(Ljava/lang/String;)Z"), {"p0": st, "p1": name}, src)

def put(src, st, name, value, pkg):
    sig = "insertSettingLocked(" + "Ljava/lang/String;" * 3 + "ZZLjava/lang/String;Z)Z"
    # mDirty is cleared by the write itself, so every call of scheduleWrite here is one possible file write
    return run(method(src[0], sig), {"p0": st, "p1": name, "p2": value, "p3": None, "p4": 0, "p5": 0, "p6": pkg, "p7": 0}, src)

def in_file(src, st, name):
    return not run(method(src[1], "isTransient()Z"), {"p0": st.map[name]}, src)

with tempfile.TemporaryDirectory() as t:
    d = os.path.join(t, "smali", REL); os.makedirs(d)
    for f in FILES: shutil.copy(os.path.join(SRC, f), d)
    if not os.environ.get("UNPATCHED"):
        sh = open(os.path.join(HERE, "..", "customize.sh")).read()
        py = sh.split("<< 'PYEOF'", 1)[1].split("\n", 1)[1].split("\nPYEOF", 1)[0]
        for _ in range(2): subprocess.run([sys.executable, "-", t], input=py, text=True, check=True)
    src = [open(os.path.join(d, f)).read() for f in FILES]

bad = []
def check(what, ok):
    print(("ok   " if ok else "FAIL ") + what)
    if not ok: bad.append(what)

s = State(SYSTEM)
for i in range(3):
    assert put(src, s, "auto_brightness_transition_time", "158", "android") and put(src, s, "auto_brightness_transition_time", "0", "android")
    assert put(src, s, "wallpaper_finish_drawing", str(1000 + i), "wall")
check("9 passing writes: all reported as changed (observers are told), 0 file writes, got %d" % s.writes, s.writes == 0)
check("readers see the newest value", (s.map["auto_brightness_transition_time"].value, s.map["wallpaper_finish_drawing"].value) == ("0", "1002"))
check("history in memory as before", s.history == 9)
check("neither value goes into the file", not in_file(src, s, "auto_brightness_transition_time") and not in_file(src, s, "wallpaper_finish_drawing"))
check("an equal value reports no change", not put(src, s, "auto_brightness_transition_time", "0", "android") and s.writes == 0)
n = s.writes; put(src, s, "screen_brightness", "80", "android")
check("a new ordinary setting is written and stored", s.writes == n + 1 and in_file(src, s, "screen_brightness"))
put(src, s, "screen_brightness", "81", "android")
check("a changed ordinary setting is written", s.writes == n + 2)
put(src, s, "screen_brightness", "81", "systemui")
check("a new owner package is written", s.writes == n + 3)
for kind, label_ in ((GLOBAL, "global"), (SECURE, "secure")):
    o = State(kind); put(src, o, "wallpaper_finish_drawing", "5", "x")
    check("the same name in %s is written and stored" % label_, o.writes == 1 and in_file(src, o, "wallpaper_finish_drawing"))
g = State(GLOBAL); put(src, g, "clockwork_home_ready", "1", "x")
check("Android's own transient setting stays out of the file", not in_file(src, g, "clockwork_home_ready"))
sys.exit("%d failed" % len(bad) if bad else 0)
