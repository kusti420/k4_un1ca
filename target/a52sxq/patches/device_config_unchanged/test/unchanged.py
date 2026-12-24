#!/usr/bin/env python3
"""A Google flag sync must only report, log and persist flags that really changed.

unchanged.py [DECODED_SETTINGSPROVIDER_DIR [APKTOOL_JAR]]   (no argument: the method saved in setSettingsLocked.smali)
Runs the real decoded SettingsState.setSettingsLocked in a small smali interpreter, before and after the patch.
Strings are objects with an identity, as in ART. With UNPATCHED=1 the checks run on the old code and fail.
"""
import os, random, re, shutil, subprocess, sys, tempfile

PATCH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "customize.sh")
REL = "com/android/providers/settings/SettingsState.smali"


class Str:
    def __init__(self, s): self.s = s
    def __eq__(self, o): return isinstance(o, Str) and self.s == o.s
    def __hash__(self): return hash(self.s)
    def __repr__(self): return repr(self.s)


class Setting:
    """value, package, tag and the id, as Setting.update()/init() keep them; update() returns false if nothing differs."""
    n = 0
    def __init__(self, name, value, package, tag=None):
        self.name, self.value, self.package, self.tag = name, value, package, tag
        Setting.n += 1; self.id = Setting.n
    def update(self, value, package, tag):
        if (value, package, tag) == (self.value, self.package, self.tag): return 0
        self.value, self.package, self.tag = value, package, tag
        Setting.n += 1; self.id = Setting.n
        return 1
    def state(self): return (self.name, self.value, self.package, self.tag)


def method(root):
    text = open([os.path.join(root, d, REL) for d in os.listdir(root) if os.path.exists(os.path.join(root, d, REL))][0]).read()
    return re.search(r"^\.method public setSettingsLocked\(.*?^\.end method", text, re.M | re.S)[0]


def run(code, prefix, settings, new, package, defaults=None):
    """Returns (changed keys, history, writes)."""
    ops = [l.strip() for l in code.splitlines()[1:-1] if l.strip() and not l.strip().startswith((".line", ".locals"))]
    label = {o: i for i, o in enumerate(ops) if o.startswith(":")}
    n = int(re.search(r"\.locals (\d+)", code)[1])
    r = {"p0": "this", "p1": prefix, "p2": new, "p3": package}
    history, writes, res, pc, steps = [], [], None, 0, 0
    def regs(a):
        m = re.match(r"\{(\w)(\d+) \.\. \w(\d+)\}", a)
        return ["%s%d" % (m[1], i) for i in range(int(m[2]), int(m[3]) + 1)] if m else re.findall(r"[vp]\d+", a)
    while True:
        steps += 1; assert steps < 10**6
        o = ops[pc]; pc += 1
        if o.startswith(":"): continue
        op, _, rest = o.partition(" ")
        a = [x.strip() for x in rest.split(",")]
        if op.startswith("invoke"):
            v = regs(rest[:rest.index("}") + 1]); sig = rest[rest.index("}") + 3:]
            x = [r.get(k) for k in v]
            name = sig.split("->", 1)[1].split("(")[0]; cls = sig.split("->")[0]
            if name == "<init>" and "ArrayList" in cls: r[v[0]] = []
            elif name == "<init>":
                r[v[0]] = Setting(x[2], x[3], x[5], x[6] or None)  # const 0 is null
            elif name == "entrySet": res = ("live", x[0])
            elif name == "keySet": res = list(x[0])
            elif name == "iterator":
                live = isinstance(x[0], tuple)
                res = {"i": -1, "l": list(x[0][1].items()) if live else x[0], "m": x[0][1] if live else None}
            elif name == "hasNext": res = int(x[0]["i"] + 1 < len(x[0]["l"]))
            elif name == "next": x[0]["i"] += 1; res = x[0]["l"][x[0]["i"]]
            elif name == "remove": del x[0]["m"][x[0]["l"][x[0]["i"]][0]]
            elif name == "getKey": res = x[0][0]
            elif name == "getValue": res = x[0][1]
            elif name == "lastIndexOf": res = x[0].s.rfind(chr(x[1]))
            elif name == "substring": res = Str(x[0].s[x[1]:x[2]])
            elif name == "startsWith": res = int(x[0].s.startswith(x[1].s))
            elif name == "containsKey": res = int(x[1] in x[0])
            elif name == "get": res = x[0].get(x[1])
            elif name == "put": x[0][x[1]] = x[2]
            elif name == "add": x[0].append(x[1])
            elif name == "isEmpty": res = int(not x[0])
            elif name == "-$$Nest$fgetvalue": res = x[0].value
            elif name == "update": res = x[0].update(x[1], x[3], x[4] or None)
            elif name == "updateStateHistoryLocked": history.append((x[1], x[2], x[3], x[4], x[5]))
            elif name == "scheduleWriteIfNeededLocked": writes.append(1)
            elif name in ("write", "getUserIdFromKey", "addHistoricalOperationLocked"): res = 0
            else: raise AssertionError("not modelled: " + o)
        elif op.startswith("move-result"): r[a[0]] = res
        elif op.startswith("move"): r[a[0]] = r[a[1]]
        elif op.startswith("const-string"): r[a[0]] = Str(rest.split('"')[1])
        elif op.startswith("const"): r[a[0]] = None if (a[1] == "0x0" and a[0] == "v9") else int(a[1], 16)
        elif op == "new-instance": r[a[0]] = object()
        elif op.startswith("iget"):
            f = rest.split("->")[1].split(":")[0]
            r[a[0]] = {"mSettings": settings, "mNamespaceDefaults": defaults, "mKey": 0, "mStateHistoryHelper": "helper"}[f]
        elif op == "check-cast": pass
        elif op == "if-eqz": pc = label[a[1]] if not r[a[0]] and r[a[0]] not in ({}, []) else pc
        elif op == "if-nez": pc = label[a[1]] if (r[a[0]] or r[a[0]] in ({}, [])) and r[a[0]] != 0 else pc
        elif op == "if-gez": pc = label[a[1]] if r[a[0]] >= 0 else pc
        elif op == "if-eq": pc = label[a[2]] if r[a[0]] is r[a[1]] else pc
        elif op.startswith("goto"): pc = label[a[0]]
        elif op == "return-object": return r[a[0]], history, len(writes)
        else: raise AssertionError("not modelled: " + o)


def world(rng, n, same_objects=False):
    gms = Str("com.google.android.gms")
    st = {Str("ns/f%d" % i): None for i in range(n)}
    for k in st: st[k] = Setting(k, Str(str(rng.randrange(4))), gms, rng.choice([None, None, Str("t")]))
    st[Str("other/x")] = Setting(Str("other/x"), Str("1"), gms)
    new = {}
    for k in list(st)[:-1]:
        c = rng.random()
        if c < .1: continue                                   # flag dropped by the server
        new[Str(k.s)] = Str(st[k].value.s) if c < .8 else Str(str(rng.randrange(4)))
    for i in range(rng.randrange(3)): new[Str("ns/new%d" % i)] = Str("1")
    return st, new, rng.choice([Str(gms.s), Str(gms.s), Str("com.android.shell")])


def main(src, jar=None):
    d = tempfile.mkdtemp()
    try:
        root = os.path.join(d, "apk")
        if jar: shutil.copytree(src, root)
        else:
            s = [x for x in os.listdir(src) if os.path.exists(os.path.join(src, x, REL))]
            assert len(s) == 1, s
            os.makedirs(os.path.dirname(os.path.join(root, s[0], REL)))
            shutil.copy(os.path.join(src, s[0], REL), os.path.join(root, s[0], REL))
        code = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)\nPYEOF\n", open(PATCH).read(), re.S)[1]
        old = method(root).replace("    move-result v2\n\n    if-eqz v2, :cond_5\n\n", "")
        if os.environ.get("UNPATCHED") != "1":
            for again in (0, 1):
                p = subprocess.run([sys.executable, "-I", "-", root], input=code, text=True, capture_output=True)
                assert p.returncode == 0, p.stderr
        new = method(root)
        # 1. The same 2000 flags sent again: nothing changed, nothing may be reported or written.
        gms = Str("com.google.android.gms")
        st = {Str("ns/f%d" % i): Setting(Str("ns/f%d" % i), Str("true"), gms) for i in range(2000)}
        out, hist, writes = run(new, Str("ns/"), st, {Str(k.s): Str("true") for k in st}, Str(gms.s))
        print("resend of 2000 equal flags: %d changed, %d history entries, %d file writes" % (len(out), len(hist), writes))
        assert (len(out), len(hist), writes) == (0, 0, 0), "equal flags are reported as changed"
        # 2. Random syncs: same final state as the old code; reported = really changed, in the old code's order.
        for seed in range(3000):
            a, b = world(random.Random(seed), seed % 9), world(random.Random(seed), seed % 9)
            before = {k: v.state() for k, v in a[0].items()}
            ro, rn = run(old, Str("ns/"), *a), run(new, Str("ns/"), *b)
            after = {k: v.state() for k, v in b[0].items()}
            assert {k: v.state() for k, v in a[0].items()} == after, "state differs, seed %d" % seed
            want = [k for k in ro[0] if before.get(k) != after.get(k)]
            assert rn[0] == want, (seed, rn[0], want)
            assert rn[1] == [h for h in ro[1] if h[1] in want], "history, seed %d" % seed
            assert rn[2] == (1 if want else 0), "write, seed %d" % seed
        print("3000 random syncs: same stored state, only real changes reported")
        if jar:
            subprocess.run(["java", "-jar", jar, "b", "-o", d + "/o.apk", root], check=True, stdout=subprocess.DEVNULL)
            print("assembled")
    finally:
        shutil.rmtree(d)
    print("PASS")


if __name__ == "__main__":
    if len(sys.argv) > 1: main(*sys.argv[1:])
    else:
        with tempfile.TemporaryDirectory() as t:
            os.makedirs(os.path.dirname(os.path.join(t, "smali", REL)))
            shutil.copy(os.path.join(os.path.dirname(PATCH), "test", "setSettingsLocked.smali"), os.path.join(t, "smali", REL))
            main(t)
