"""Low-brightness 60 <-> 120 Hz hold (hfr): run the real hfr services.jar steps over stock smali, then execute the
generated SecAdaptiveTouchVote and the patched RefreshRateController methods in a tiny smali interpreter with the
framework stubbed. Scenario = the owner's case: Adaptive, auto brightness at the slider minimum (panel brightness 3,
below Samsung's low threshold 89), Samsung's mPassive false, and a game whose app request (priority 10, base mode
60 Hz) outranks slot 8. Expected: the panel has ONE physical rate (120) idle and touched; above the threshold
Adaptive is stock (60 idle, 120 touched); brightness unknown (-1) or no threshold (-1) keeps stock.
Usage: lowdim_hold.py [TREE]   stock jar: $HFR_STOCK_SERVICES or the donor in the main checkout's out/fw."""
import os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

tree = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[5]
main = Path.home() / "agents/claude-handoff/oneui9-205-private"
jar = Path(os.environ.get("HFR_STOCK_SERVICES", main / "out/fw/SM-S948B_EUX/system/system/framework/services.jar"))
apktool = main / "out/tools/bin/apktool.jar"
if not jar.is_file() or not apktool.is_file():
    print("INCOMPLETE: stock services.jar or apktool.jar missing:", jar, apktool); sys.exit(2)
script = (tree / "target/a52sxq/patches/hfr/customize.sh").read_text()
blocks = re.findall(r"<< 'PYEOF' \|\| ABORT \"([^\"]+)\"\n(.*?)\nPYEOF", script, re.S)
code = {name: body for name, body in blocks}
RRC_ALWAYS, TOUCH = code["Failed to patch RefreshRateController"], code["Failed to add the Adaptive touch vote"]

tmp = Path(tempfile.mkdtemp(prefix="hfr-lowdim-"))
try:
    subprocess.run(["java", "-jar", str(apktool), "d", "-r", "-f", "-o", str(tmp / "svc"), str(jar)], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    root = tmp / "svc"
    subprocess.run([sys.executable, "-c", RRC_ALWAYS, str(root)], check=True, stdout=subprocess.DEVNULL)
    subprocess.run([sys.executable, "-c", TOUCH, str(root), "persist.sys.adaptive_idle_ms", "1000", "2000", "3000"],
                   check=True, stdout=subprocess.DEVNULL)
    mode = next(root.glob("smali*/com/android/server/display/mode/RefreshRateController.smali")).parent
    k4 = next(root.glob("smali*/com/android/server/display/mode/SecAdaptiveTouchVote.smali"))
    # the generated class and the patched controller must assemble
    asm = tmp / "asm"; asm.mkdir()
    for f in (k4, mode / "RefreshRateController.smali"):
        shutil.copy(f, asm)
    subprocess.run(["java", "-cp", str(apktool), "com.android.tools.smali.smali.Main", "a", "-o", str(tmp / "o.dex"),
                    str(asm)], check=True, stdout=subprocess.DEVNULL)
    src = k4.read_text() + mode.joinpath("RefreshRateController.smali").read_text()
finally:
    shutil.rmtree(tmp)

RRC = "Lcom/android/server/display/mode/RefreshRateController;"
K4 = "Lcom/android/server/display/mode/SecAdaptiveTouchVote;"
methods = {}
for cls, body in re.findall(r"^\.class [^\n]*?(L[^;\s]+;)\n(.*?)(?=^\.class |\Z)", src, re.M | re.S):
    for sig, m in re.findall(r"^\.method [^\n]*?(\S+\([^)]*\)\S+)\n(.*?)^\.end method", body, re.M | re.S):
        methods[cls + "->" + sig] = [l.strip() for l in m.splitlines() if l.strip() and not l.strip().startswith(("#", ".locals", ".line", ".param", ".end param", ".catchall", ".packed-switch", ".end packed"))]


class Obj:
    def __init__(self, **kw): self.__dict__.update(kw)


class S:  # one system_server
    def __init__(s, brightness, low=89, high=91, passive=False, game60=True):
        s.static = {RRC + "->mBrightness": brightness, RRC + "->mVotesStorage": "VS", RRC + "->mHandler": "H"}
        s.low, s.high, s.game60 = low, high, game60
        s.votes = {}
        s.queue = []  # (delay_ms, runnable)
        s.rrc = Obj(mIsExtraBuiltinScreen=0, mPassive=passive, mRefreshRateMode=1, mConfig="CFG")

    def ext(s, sig, args):
        name = sig.split("->")[1].split("(")[0]
        if name == "get" and "Atomic" in sig:
            return args[0]
        if name == "getBrightnessZone":
            b = args[1]
            return 1 if s.low > b else (3 if s.high < b else 2)
        if name in ("getHighSpeedRefreshRates", "getNormalSpeedRefreshRates"):
            return name
        if name in ("max", "min"):
            return {"getHighSpeedRefreshRates": (60, 120), "getNormalSpeedRefreshRates": (60, 60)}[args[0]][name == "max"]
        if name in ("forPolicyRate", "forPhysicalRefreshRates"):
            return ("phys", args[0], args[1])
        if name == "updateVote":
            s.votes[args[2]] = args[3]; return None
        if name == "removeCallbacks":
            s.queue = [q for q in s.queue if q[1] is not args[1]]; return None
        if name in ("post", "postDelayed"):
            s.queue.append((args[2] if name == "postDelayed" else 0, args[1])); return 1
        if name == "getInt":
            return 2000
        return 0

    def field(s, ref):
        return ref.split(":")[0]

    def call(s, sig, args):
        if sig not in methods or not sig.startswith(K4):
            return s.ext(sig, args)
        code = methods[sig]
        labels = {l[1:]: i for i, l in enumerate(code) if l.startswith(":")}
        n = len(re.findall(r"\[?(?:L[^;]+;|[ZBSCIJFD])", sig.split("(")[1].split(")")[0])) + ("static" not in "")
        reg, res, pc = {}, None, 0
        static = sig.split("(")[0].split("->")[1] in ("onUserActivity", "idleDelayMs", "onRefreshRateMode", "setIdle",
                                                       "holdFor", "onBrightness", "writeModeVote", "<clinit>")
        for i, a in enumerate(args if static else args):
            reg["p%d" % i] = a
        while pc < len(code):
            l = code[pc]; pc += 1
            if l.startswith(":") or l.startswith(".") and not l.startswith(".end"):
                continue
            op, _, rest = l.partition(" ")
            ops = [x.strip() for x in re.split(r",\s*(?![^{]*})", rest)] if rest else []
            if op.startswith("const"):
                reg[ops[0]] = ops[1].strip('"') if op.startswith("const-string") else int(ops[1], 0)
            elif op in ("move-object", "move"):
                reg[ops[0]] = reg[ops[1]]
            elif op.startswith("move-result"):
                reg[ops[0]] = res
            elif op == "int-to-float":
                reg[ops[0]] = float(reg[ops[1]])
            elif op.startswith("sget"):
                reg[ops[0]] = s.static.get(s.field(ops[1]), K4 + "#" + ops[1] if "IDLE:" in ops[1] or "TOUCH:" in ops[1] else (0 if op == "sget-boolean" else None))
                if "->IDLE:" in ops[1] or "->TOUCH:" in ops[1]:
                    reg[ops[0]] = ops[1].split("->")[1].split(":")[0]
            elif op.startswith("sput"):
                s.static[s.field(ops[1])] = reg[ops[0]]
            elif op.startswith("iget"):
                o = reg[ops[1]]; f = ops[2].split("->")[1].split(":")[0]
                reg[ops[0]] = getattr(o, f) if isinstance(o, Obj) else 0
            elif op.startswith("if-"):
                c = op[3:]
                a = reg[ops[0]]; b = 0 if c.endswith("z") else reg[ops[1]]
                a = 0 if a is None else a; b = 0 if b is None else b
                k = c[:-1] if c.endswith("z") else c
                if not isinstance(a, (int, float)):
                    a = 1  # a non-null object
                if not isinstance(b, (int, float)):
                    b = 1
                t = {"eq": a == b, "ne": a != b, "lt": a < b, "ge": a >= b, "gt": a > b, "le": a <= b}[k]
                if t:
                    pc = labels[ops[-1][1:]]
            elif op.startswith("goto"):
                pc = labels[ops[0][1:]]
            elif op.startswith("invoke"):
                rs = re.findall(r"[vp]\d+", ops[0]); target = ops[1]
                res = s.call(target, [reg.get(r) for r in rs])
            elif op.startswith("return"):
                return reg.get(ops[0]) if ops else None
            elif op in ("new-instance", "check-cast", "monitor-enter", "monitor-exit", "nop"):
                if op == "new-instance":
                    reg[ops[0]] = Obj()
            else:
                pass
        return None

    def run_queue(s, upto_ms):
        while True:
            due = [q for q in s.queue if q[0] <= upto_ms]
            if not due:
                return
            q = min(due, key=lambda q: q[0]); s.queue.remove(q)
            s.call(K4 + "->setIdle(Z)V", [1 if q[1] == "IDLE" else 0])

    # The panel's physical rate SurfaceFlinger can pick: votes summed from the top priority down, a vote that
    # conflicts is dropped (VoteSummary); the game's app request is a priority-10 base-mode vote of 60 Hz.
    def panel(s, touched):
        lo, hi = 60.0, 120.0
        votes = dict(s.votes)
        if s.game60:
            votes[10] = ("base", 60.0, 60.0)
        for p in sorted(votes, reverse=True):
            v = votes[p]
            if not v:
                continue
            a, b = max(lo, v[1]), min(hi, v[2])
            if a <= b:
                lo, hi = a, b
        return hi if touched else lo

    def mode_change(s):  # RefreshRateController.updateRefreshRateModeLocked(Z), mode 1, as patched
        s.call(K4 + "->onRefreshRateMode(" + RRC + "I)V", [s.rrc, 1])
        stock = ("phys", 60.0, 120.0)
        if K4 + "->writeModeVote(" + RRC + "Lcom/android/server/display/mode/Vote;)V" in methods:
            assert "invoke-static {p0, v0}, " + K4 + "->writeModeVote(" + RRC + "Lcom/android/server/display/mode/Vote;)V" in \
                "\n".join(methods[RRC + "->updateRefreshRateModeLocked(Z)V"])
            s.call(K4 + "->writeModeVote(" + RRC + "Lcom/android/server/display/mode/Vote;)V", [s.rrc, stock])
        else:
            s.votes[14] = stock
        s.passive()

    def passive(s):  # updatePassiveLocked(): its K4 calls in order (entry hook, and the passive-change hook)
        body = methods[RRC + "->updatePassiveLocked()V"]
        if any("->onBrightness(" in l for l in body):
            s.call(K4 + "->onBrightness(" + RRC + ")V", [s.rrc])

    def brightness(s, b):
        s.static[RRC + "->mBrightness"] = b
        s.passive()


fails = []
def check(name, cond):
    print(("ok   " if cond else "FAIL ") + name)
    if not cond:
        fails.append(name)

def rates(**kw):
    s = S(**kw)
    s.mode_change(); s.run_queue(0)
    t = s.panel(True)
    s.call(K4 + "->onUserActivity()V", []); s.run_queue(0); touched = s.panel(True)
    s.run_queue(10000); idle = s.panel(False)
    return s, touched, idle

s, t, i = rates(brightness=3)
check("auto brightness minimum + game, passive off: one rate (touched %s, idle %s)" % (t, i), t == i == 120.0)
s, t, i = rates(brightness=3, game60=False)
check("auto brightness minimum, no game: one rate (touched %s, idle %s)" % (t, i), t == i == 120.0)
s, t, i = rates(brightness=150, game60=False)
check("bright: stock Adaptive (touched %s, idle %s)" % (t, i), (t, i) == (120.0, 60.0))
s, t, i = rates(brightness=-1, game60=False)
check("brightness unknown: stock Adaptive (touched %s, idle %s)" % (t, i), (t, i) == (120.0, 60.0))
s, t, i = rates(brightness=3, low=-1, high=-1, game60=False)
check("no threshold: stock Adaptive (touched %s, idle %s)" % (t, i), (t, i) == (120.0, 60.0))
# zone change at runtime, both ways, without a touch or mode change
s, t, i = rates(brightness=150, game60=False)
s.brightness(3); s.run_queue(10000)
check("dimmed at runtime: idle 120 (%s)" % s.panel(False), s.panel(False) == 120.0)
s.brightness(150); s.run_queue(10000)
check("brightened at runtime: idle back to 60 (%s)" % s.panel(False), s.panel(False) == 60.0)
print("FAIL %d" % len(fails) if fails else "PASS")
sys.exit(1 if fails else 0)
