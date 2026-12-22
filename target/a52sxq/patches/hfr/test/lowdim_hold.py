"""Low-brightness 60 <-> 120 Hz hold (hfr): run the real hfr services.jar steps over stock smali, then execute the
generated SecAdaptiveTouchVote and the patched RefreshRateController methods in a tiny smali interpreter with the
framework stubbed. Scenario = the owner's case: Adaptive, auto brightness at the slider minimum (panel brightness 3,
below Samsung's low threshold 89), Samsung's mPassive false, and a game whose app request (priority 10, base mode
60 Hz) outranks slot 8. Expected: the panel has ONE physical rate (120) idle and touched; above the threshold
Adaptive is stock (60 idle, 120 touched); brightness unknown (-1) or no threshold (-1) keeps stock.
Arbitration, the votes, VotesStorage and the cap writers are the real smali (smali_vm.py). Caps win: a physical cap
gives a constant 60 while dim, one change per cap event. Models: SurfaceFlinger (fastest/slowest mode inside the
physical range), the framework calls in S.ext, and the values of the CoreRune flags.
Usage: lowdim_hold.py [TREE]   stock jar: $HFR_STOCK_SERVICES or the donor in the main checkout's out/fw."""
import math, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from smali_vm import VM, Obj, f32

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
    dmd = mode / "DisplayModeDirector.smali"
    # every patched or generated class must assemble
    asm = tmp / "asm"; asm.mkdir()
    for f in (k4, mode / "RefreshRateController.smali", dmd):
        shutil.copy(f, asm)
    subprocess.run(["java", "-cp", str(apktool), "com.android.tools.smali.smali.Main", "a", "-o", str(tmp / "o.dex"),
                    str(asm)], check=True, stdout=subprocess.DEVNULL)
    sources = [p.read_text() for p in list(mode.glob("*.smali")) + [k4]]
finally:
    shutil.rmtree(tmp)

D = "Lcom/android/server/display/mode/"
RRC, K4, DMD = D + "RefreshRateController;", D + "SecAdaptiveTouchVote;", D + "DisplayModeDirector;"
MM, LSN = D + "RefreshRateModeManager;", D + "RefreshRateModeManager$1;"
MAXT, LOWT = D + "RefreshRateController$RefreshRateMaxLimitToken;", D + "RefreshRateController$LowRefreshRateToken;"
SETTINGS, THERMAL = D + "DisplayModeDirector$SettingsObserver;", D + "SkinThermalStatusObserver;"
STORAGE, VOTE = D + "VotesStorage;", D + "Vote;"
# Of the two big Samsung classes only these methods run (its brightness/state listeners down to the hook in
# updatePassiveLocked(), and the max-rate token's writer); every other call into them is a stubbed framework call.
# Everything else in com.android.server.display.mode that is reached runs as smali: votes, VotesStorage, VoteSummary,
# DisplayModeDirector.getDesiredDisplayModeSpecs() and the cap writers.
REAL = {MM + "->onChanged(IF)V", LSN + "->onFinish(III)V", RRC + "->getBrightnessZone(I)I",
        RRC + "->updateFlickerRefreshRateVotes()V", RRC + "->updateFlickerRefreshRateVotes(Z)V",
        RRC + "->updatePassiveLocked()V", RRC + "->updateRefreshRateMaxLimitTokenLocked()V"}
SKIP = (RRC, MM)


def arr(*v): return Obj("Ljava/util/ArrayList;", l=list(v))


def sparse(d): return Obj("Landroid/util/SparseArray;", d=dict(d))


def panel_mode(i, rate):
    return Obj("Landroid/view/Display$Mode;", getModeId=i, getSfModeId=i, getParentModeId=-1, getRefreshRate=rate,
               getVsyncRate=rate, getPhysicalWidth=1080, getPhysicalHeight=2400, getSupportedHdrTypes=[])


class Box:  # AtomicInteger / AtomicBoolean
    def __init__(self, v): self.v = v


class S:  # one system_server
    def __init__(s, brightness, low=89, high=91, passive=False, game60=True):
        s.vm = VM(s.ext, lambda cls, sig: sig.startswith(("notifyDesiredDisplayModeSpecsChangedLocked(", "onLowPowerModeEnabledLocked(",
                                                          "onRefreshRateSettingChangedLocked(")) or cls in SKIP and cls + "->" + sig not in REAL)
        for t in sources:
            s.vm.load(t)
        s.low, s.high, s.game60 = low, high, game60
        s.queue, s.trace, s.spec = [], [], None  # queue of (delay_ms, runnable); every arbitration result
        s.low_power = s.motion_limit = 0
        s.modes = [panel_mode(1, 60.000004), panel_mode(2, 120.00001)]
        s.rrc = Obj(RRC, mIsExtraBuiltinScreen=0, mPassive=Box(passive), mRefreshRateMode=Box(1), mConfig="CFG",
                    mDisplayType=1)
        s.mm = Obj(MM, mHandler="H", mLock="L")
        s.listener = Obj(LSN, **{"this$0": s.mm})
        s.vs = Obj(STORAGE, mStorageLock="L", mVotesByDisplay=sparse({}), mLoggingEnabled=0, mVotesStatsReporter=None,
                   mListener=Obj("LISTENER"))
        s.thermal = None
        s.dmd = Obj(DMD, mLock="L", mVotesStorage=s.vs, mSupportedModesByDisplay=sparse({0: s.modes}),
                    mDefaultModeByDisplay=sparse({0: s.modes[1]}), mLoggingEnabled=0, mSupportsFrameRateOverride=1,
                    mInjector=Obj(D + "DisplayModeDirector$RealInjector;", mIsHdrModeSplittingEnabled=0),
                    mAlwaysRespectAppRequest=0, mVotesStatsReporter=None, mModeSwitchingType=1,
                    mBrightnessObserver=Obj("BO", mIdleScreenRefreshRateConfig=None), mHasArrSupportFlagEnabled=0, mRefreshRateModeManager=s.mm,
                    mDisplayDeviceConfigByDisplay=sparse({0: Obj("DDC", mVrrSupportEnabled=0, mRefreshRateData=Obj("RRD", lowPowerSupportedModes=arr(), lowPowerWorkDurations=None,
                                                           defaultWorkDurations=None))}))
        s.vs.mListener.__dict__["f$0"] = s.dmd
        s.power = sparse({})  # mIsDisplayPowerModeOnByDisplayType, empty until the first state report
        s.tokens = arr()
        s.vm.static.update({
            RRC + "->mBrightness:Ljava/util/concurrent/atomic/AtomicInteger;": Box(brightness),
            RRC + "->mVotesStorage:" + STORAGE: s.vs, RRC + "->mDm:" + DMD: s.dmd,
            RRC + "->mHandler:Lcom/android/server/display/DisplayManagerService$DisplayManagerHandler;": "H",
            RRC + "->mIsDisplayPowerModeOnByDisplayType:Landroid/util/SparseArray;": s.power,
            RRC + "->mRefreshRateTokenController:" + D + "RefreshRateTokenController;":
                Obj("TC", mRefreshRateTokens=s.tokens)})
        s.observer = Obj(SETTINGS, this_0=s.dmd, mContext=Obj("CTX"), mDefaultPeakRefreshRate=120.0,
                         mDefaultRefreshRate=120.0)
        s.observer.__dict__["this$0"] = s.dmd
        s.dmd.mExternalDisplaysConnected = Obj("Ljava/util/HashSet;", l=[])
        s.thermal = Obj(THERMAL, mVotesStorage=s.vs, mLoggingEnabled=0)
        s.vm.call(K4 + "-><clinit>()V", [])

    # ---- everything outside the interpreted classes ----
    def ext(s, cls, name, proto, args):
        vm = s.vm
        if name == "<sget>":
            field = name and proto.split(":")[0]
            if cls.endswith("CoreRune;"):  # a 60/120 Hz seamless phone, not LTPO, one display, not a foldable
                return int(field in ("FW_VRR_SEAMLESS", "FW_VRR_REFRESH_RATE_TOKEN", "FW_VRR_REFRESH_RATE_MODE",
                                     "FW_VRR_POLICY"))
            if cls in vm.supers:  # never written: Java's default
                return None if proto.split(":")[1].startswith(("L", "[")) else 0
            raise KeyError("static %s->%s" % (cls, proto))
        if cls in ("Landroid/util/Slog;", "Ljava/lang/StringBuilder;", "Ljava/lang/invoke/VarHandle;",
                   "Lcom/android/internal/util/FrameworkStatsLog;") or (name == "<init>" and cls in (
                   "Ljava/lang/Object;", "Lcom/samsung/android/hardware/display/IRefreshRateToken$Stub;")):
            return None
        if cls.startswith("Ljava/util/concurrent/atomic/"):
            if name == "getAndSet":
                old, args[0].v = args[0].v, args[1]
                return old
            return args[0].v
        if cls in ("Ljava/util/ArrayList;", "Ljava/util/List;", "Ljava/util/HashSet;", "Ljava/util/Set;",
                   "Ljava/util/Iterator;", "Ljava/util/stream/Stream;", "Ljava/util/Optional;", "Ljava/util/Arrays;"):
            if name == "<init>":
                args[0].l = list(args[1].l) if len(args) > 1 and isinstance(args[1], Obj) else []
                return None
            if name in ("of", "asList"):
                items = args[0] if name == "asList" or (len(args) == 1 and isinstance(args[0], list)) else args
                return arr(*items)
            o = args[0]
            test = lambda f, x: vm.invoke("interface", "Ljava/util/function/X;->%s" % f, x)
            if name == "clear":
                o.l = []; return None
            if name == "add":
                o.l.append(args[-1]); return 1
            if name in ("iterator", "stream"):
                return Obj(o.cls if name == "stream" else "Ljava/util/Iterator;", l=list(o.l))
            if name == "hasNext":
                return int(bool(o.l))
            if name == "next":
                return o.l.pop(0)
            if name == "size":
                return len(o.l)
            if name == "getFirst":
                return o.l[0]
            if name == "isEmpty":
                return int(not o.l)
            if name == "get":
                return o.l[args[1]]
            if name == "contains":
                return int(args[1] in o.l)
            if name == "forEach":
                for x in o.l:
                    vm.invoke("interface", "Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V", [args[1], x])
                return None
            if name in ("filter", "map", "anyMatch"):
                sig = "(Ljava/lang/Object;)" + ("Ljava/lang/Object;" if name == "map" else "Z")
                fn = "Ljava/util/function/X;->%s%s" % ("apply" if name == "map" else "test", sig)
                res = [(x, vm.invoke("interface", fn, [args[1], x])) for x in o.l]
                if name == "anyMatch":
                    return int(any(r for _, r in res))
                return Obj(o.cls, l=[r for _, r in res] if name == "map" else [x for x, r in res if r])
            if name in ("findFirst", "min"):
                return Obj("Ljava/util/Optional;", l=sorted(o.l)[:1] if name == "min" else o.l[:1])
            if name == "orElse":
                return o.l[0] if o.l else args[1]
        if cls == "Landroid/util/IntArray;":
            if name == "size":
                return len(args[0].l)
            if name == "get":
                return args[0].l[args[1]]
            if name == "add":
                args[0].l.append(args[1]); return None
            if name == "<init>":
                args[0].l = []; return None
        if cls in ("Landroid/util/SparseArray;", "Landroid/util/SparseBooleanArray;"):
            if name == "<init>":
                args[0].d = {}; return None
            d, keys = args[0].d, sorted(args[0].d)
            if name == "get":
                return d.get(args[1], args[2] if len(args) > 2 else (0 if "Boolean" in cls else None))
            if name == "put":
                d[args[1]] = args[2]; return None
            if name in ("remove", "delete"):
                d.pop(args[1], None); return None
            if name == "size":
                return len(d)
            if name == "keyAt":
                return keys[args[1]]
            if name == "valueAt":
                return d[keys[args[1]]]
            if name == "contains":
                return int(args[1] in d)
            if name == "clone":
                return sparse(d)
        if cls == "Ljava/util/Collections;":
            return args[0]
        if name == "getClass":
            return None
        if cls == "Ljava/lang/Math;":
            if name in ("ceil", "floor", "round"):
                return float(getattr(math, name, round)(f32(args[0]))) if name != "round" else round(f32(args[0]))
            if name not in ("abs", "min", "max"):
                raise NotImplementedError("Math.%s%s %s" % (name, proto, args))
            if name == "abs":
                return abs(f32(args[0]))
            v = [x if isinstance(x, int) and proto == "(II)I" else f32(x) for x in args]
            return (max if name == "max" else min)(*v)
        if cls in ("Ljava/lang/Float;", "Ljava/lang/Integer;", "Ljava/lang/Boolean;"):
            if name == "compare":
                x, y = f32(args[0]), f32(args[1])
                return (x > y) - (x < y)
            if name == "isInfinite":
                return int(abs(f32(args[0])) == float("inf"))
            if name in ("valueOf", "floatValue", "intValue", "booleanValue"):
                return args[0]
        if cls == "Ljava/util/Objects;" and name == "equals":
            a, b = args
            if isinstance(a, Obj) and hasattr(a, "l"):
                return int(len(a.l) == len(b.l) and all(s.equals(x, y) for x, y in zip(a.l, b.l)))
            return int(s.equals(a, b))
        if name == "equals" and cls == "Ljava/lang/Object;":
            return int(s.equals(*args))
        if cls == "Landroid/view/Display$Mode;":
            return getattr(args[0], name)
        if cls.startswith("Landroid/view/SurfaceControl$") and name == "<init>":
            args[0].a = args[1:]; return None
        if cls.startswith("Lcom/android/server/display/mode/DisplayModeDirector$DesiredDisplayModeSpecs") and name == "<init>":
            args[0].a = args[1:]; return None
        if name == "notifyDesiredDisplayModeSpecsChangedLocked":  # after VotesStorage changed: recompute the specs
            s.arbitrate(); return None
        if name in ("getIdleScreenRefreshRateConfig", "onLowPowerModeEnabledLocked", "onRefreshRateSettingChangedLocked",
                    "getContentResolver"):
            return None
        if name == "getInt" and cls.startswith("Landroid/provider/Settings"):
            return {"low_power": s.low_power, "pms_settings_refresh_rate_enabled": s.motion_limit}[args[1]]
        if name == "getController":
            return s.rrc
        if name == "getBrightnessThreshold":
            return Obj("BT", mLowBrightnessThreshold=s.low, mHighBrightnessThreshold=s.high)
        if name == "convertBrightnessFloatToInt":  # framework.jar: -1.0 (screen off) -> 0; 0..1 -> 0..255 assumed
            return 0 if args[0] == -1.0 else max(round(255 * args[0]), 0)
        if name in ("getHighSpeedRefreshRates", "getNormalSpeedRefreshRates"):
            return name
        if name in ("max", "min"):
            return {"getHighSpeedRefreshRates": (60, 120), "getNormalSpeedRefreshRates": (60, 60)}[args[0]][name == "max"]
        if name == "removeCallbacks":
            s.queue = [q for q in s.queue if q[1] is not args[1]]; return None
        if name in ("post", "postDelayed"):
            s.queue.append((args[2] if name == "postDelayed" else 0, args[1])); return 1
        if cls == "Landroid/os/SystemProperties;":
            return 2000
        if cls in SKIP or name == "unsupportedNS":  # Samsung calls the old harness stubbed too
            return 0
        raise NotImplementedError("unstubbed %s->%s%s" % (cls, name, proto))

    def equals(s, a, b):
        if a is b:
            return True
        if isinstance(a, Obj) and a.cls in s.vm.supers:
            full = s.vm.resolve(a.cls, "equals(Ljava/lang/Object;)Z")
            return bool(full and s.vm.run(full, [a, b]))
        return a == b

    def run_queue(s, upto=0):
        while any(d <= upto for d, _ in s.queue):
            d, r = min((q for q in s.queue if q[0] <= upto), key=lambda q: q[0])
            s.queue.remove((d, r))
            s.vm.invoke("interface", "Ljava/lang/Runnable;->run()V", [r])

    # ---- arbitration: the real getDesiredDisplayModeSpecs() ----
    def arbitrate(s):
        spec = s.vm.call(DMD + "->getDesiredDisplayModeSpecs(I)" + D + "DisplayModeDirector$DesiredDisplayModeSpecs;",
                         [s.dmd, 0])
        primary, app = spec.primary.a, spec.appRequest.a  # RefreshRateRanges(physical, render)
        s.spec = {"p": tuple(primary[0].a), "r": tuple(primary[1].a), "a": tuple(app[0].a)}
        s.trace.append((s.hz(True), s.hz(False), s.hz(True, "a")))

    def hz(s, top, which="p"):  # model of SurfaceFlinger: the fastest / slowest panel mode inside the physical range
        lo, hi = s.spec[which]
        fit = [round(m.getRefreshRate) for m in s.modes if lo - 0.01 <= m.getRefreshRate <= hi + 0.01]
        return float((max if top else min)(fit))

    def vote(s, priority, v, display=-1):
        s.vm.call(STORAGE + "->updateVote(IILcom/android/server/display/mode/Vote;)V", [s.vs, display, priority, v])

    def make(s, factory, *a):
        full = next(k for k in s.vm.methods if k.startswith(VOTE + "->" + factory + "("))
        return s.vm.call(full, list(a))

    def desc(s, v):  # (kind, min, max) of the physical vote inside v
        for x in getattr(getattr(v, "mVotes", None), "l", []):
            if hasattr(x, "mMinRefreshRate"):
                return ("phys" if "Physical" in x.cls else "other", x.mMinRefreshRate, x.mMaxRefreshRate)

    def slot(s, priority):
        return s.desc(s.vs.mVotesByDisplay.d.get(-1, sparse({})).d.get(priority))

    def panel(s, touched):
        return s.hz(touched)

    def mode_change(s, m=1):  # RefreshRateController.updateRefreshRateModeLocked(Z), as patched
        s.rrc.mRefreshRateMode.v = m
        if s.game60:
            game = Obj(D + "BaseModeRefreshRateVote;", mAppRequestBaseModeRefreshRate=60.0)  # R8 inlined its constructor
            s.vote(10, game, 0)
        s.vm.call(K4 + "->onRefreshRateMode(" + RRC + "I)V", [s.rrc, m])
        stock = s.make("forPolicyRate", 60.0, 60.0 if m == 0 else 120.0)
        write = K4 + "->writeModeVote(" + RRC + "Lcom/android/server/display/mode/Vote;)V"
        body = "\n".join(s.vm.methods[RRC + "->updateRefreshRateModeLocked(Z)V"][1])
        assert "invoke-static {p0, v0}, " + write in body
        s.vm.call(write, [s.rrc, stock])
        s.passive()

    def passive(s):  # updatePassiveLocked(): its K4 call (checked to be in the patched method)
        if any("->onBrightness(" in l for l in s.vm.methods[RRC + "->updatePassiveLocked()V"][1]):
            s.vm.call(K4 + "->onBrightness(" + RRC + ")V", [s.rrc])

    def brightness(s, b):
        s.vm.static[RRC + "->mBrightness:Ljava/util/concurrent/atomic/AtomicInteger;"].v = b
        s.passive()

    def report(s, level):  # DisplayManagerService reports the panel brightness float; None = screen off (-1.0)
        s.vm.call(MM + "->onChanged(IF)V", [s.mm, 0, -1.0 if level is None else level / 255])
        s.run_queue(0)

    def state(s, on):  # DisplayStateListener.onFinish(state, _, display type 1)
        s.vm.call(LSN + "->onFinish(III)V", [s.listener, 2 if on else 1, 0, 1])
        s.run_queue(0)

    def read(s):  # (touched rate, idle rate), game request included when set
        s.vm.call(K4 + "->onUserActivity()V", []); s.run_queue(0); touched = s.panel(True)
        s.run_queue(10000)
        return touched, s.panel(False)

    # ---- the caps, each through the class that writes it on the phone ----
    def token(s, cls, rate):  # an app/system takes (rate) or drops (None) a Samsung refresh rate token
        s.tokens.l[:] = [t for t in s.tokens.l if t.cls != cls]
        t = Obj(cls, mInfo=Obj("TI", mRefreshRate=rate or 0))
        t.__dict__["this$0"] = s.rrc
        if rate:
            s.tokens.l.append(t)
        s.vm.call(cls + "->accept()V", [t])

    def cap(s, kind, rate):  # rate None clears
        if kind == "max-token":
            s.token(MAXT, rate)
        elif kind == "low-token":
            s.token(LOWT, rate)
        elif kind == "peak":
            s.vm.call(SETTINGS + "->updateRefreshRateSettingLocked(FFFI)V", [s.observer, 0.0, float(rate or 120), 120.0, 0])
        elif kind == "power":
            s.low_power = s.motion_limit = int(bool(rate))
            s.vm.call(SETTINGS + "->updateLowPowerModeSettingLocked()V", [s.observer])
        elif kind == "heat":
            if rate:
                s.vm.call(THERMAL + "->reportThrottlingIfNeeded(IILandroid/util/SparseArray;Landroid/util/SparseArray;)V",
                          [s.thermal, 0, 3, sparse({3: Obj("RANGE", min=0.0, max=float(rate))}), None])
            else:
                s.vote(27, None, 0)


fails = []
def check(name, cond):
    print(("ok   " if cond else "FAIL ") + name)
    if not cond:
        fails.append(name)

def rates(**kw):
    s = S(**kw)
    s.mode_change(); s.run_queue(0)
    t = s.panel(True)
    s.vm.call(K4 + "->onUserActivity()V", []); s.run_queue(0); touched = s.panel(True)
    s.run_queue(10000); idle = s.panel(False)
    return s, touched, idle

s, t, i = rates(brightness=3)
check("auto brightness minimum + game, passive off: one rate (touched %s, idle %s)" % (t, i), t == i == 120.0)
s, t, i = rates(brightness=3, game60=False)
check("auto brightness minimum, no game: one rate (touched %s, idle %s)" % (t, i), t == i == 120.0)
# The arbitration above hides a losing vote; DisplayModeDirector does not: a slot that casts another physical rate
# than the held one conflicts with the mode vote. Held means setIdle() must not cast the idle vote at all.
clash = {p: v for p in s.vs.mVotesByDisplay.d[-1].d for v in [s.slot(p)] if v and v[0] == "phys" and not v[1] <= 120.0 <= v[2]}
check("held and idle: no vote contradicts the held rate (%s)" % clash, not clash)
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
# holdFor() is Adaptive on the main display only
HOLD = K4 + "->holdFor(" + RRC + "I)Z"
s = S(brightness=3, game60=False)
for mode in (0, 2):
    check("low brightness, mode %d: no hold" % mode, not s.vm.call(HOLD, [s.rrc, mode]))
s.rrc.mIsExtraBuiltinScreen = 1
check("low brightness, second display: no hold", not s.vm.call(HOLD, [s.rrc, 1]))
# a brightness update before any mode is known writes no mode vote
s = S(brightness=3, game60=False)
s.passive()
check("before the first mode: no mode vote (%s)" % (s.slot(14),), s.slot(14) is None)
# a brightness change inside the same zone is not user activity
s, t, i = rates(brightness=150, game60=False)
s.brightness(151)
check("same zone: no idle timer restart (%d queued)" % len(s.queue), not s.queue)

HELD, STOCK = (120.0, 120.0), (120.0, 60.0)
# The same through Samsung's listener path (auto and manual brightness both arrive here as the panel float)
s, t, i = rates(brightness=150, game60=False)
s.state(True)
for level, want in ((3, HELD), (88, HELD), (89, STOCK), (88, HELD), (91, STOCK), (92, STOCK), (89, STOCK), (3, HELD)):
    s.report(level)
    got = s.read()
    check("listener path: brightness %d -> %s" % (level, got), got == want)
# screen off reports -1.0; the panel must come back at the right rate whichever of state and brightness comes first
for first, before, after, want in (("state", 150, 3, HELD), ("brightness", 150, 3, HELD),
                                   ("state", 3, 150, STOCK), ("brightness", 3, 150, STOCK), ("state", 3, 3, HELD)):
    s, t, i = rates(brightness=before, game60=False)
    s.state(True); s.report(None); s.state(False)
    if first == "state":
        s.state(True); woke = s.panel(False); s.report(after)
    else:
        s.report(after); s.state(True); woke = None
    got = s.read()
    check("screen off at %d, on at %d, %s first -> %s" % (before, after, first, got), got == want)
    if first == "state":  # nothing reported yet after wake: the screen-off value holds, never 60
        check("  first frame before any brightness report is 120 (%s)" % woke, woke == 120.0)
# Standard (0) is Samsung's fixed [60, 60] whatever the brightness does
s = S(brightness=150, game60=False)
s.mode_change(0); s.run_queue(0); s.state(True)
normal = s.slot(14)
for level in (3, 150, 3):
    s.report(level)
    check("Standard at %d: mode vote is Samsung's, panel 60" % level,
          s.slot(14) == normal == ("phys", 60.0, 60.0) and s.read() == (60.0, 60.0))
# Adaptive -> Standard -> Adaptive while dim (also what a user switch does: updateRefreshRateModeLocked again)
s, t, i = rates(brightness=3, game60=False)
for mode, want in ((0, (60.0, 60.0)), (1, HELD)):
    s.mode_change(mode); s.run_queue(0)
    got = s.read()
    check("dim, mode changed to %d -> %s" % (mode, got), got == want)

# ---- caps win: while dim, a physical cap means a constant 60 Hz; each cap event changes the panel once ----
CAPS = (("max-token", 60), ("low-token", 60), ("peak", 60), ("power", 60))


def dim(**kw):
    s = S(brightness=kw.pop("brightness", 3), **kw)
    s.cap("peak", None)  # boot: SettingsObserver has written the user setting
    s.mode_change(); s.run_queue(0); s.read()
    return s


def steps(s, event):  # the physical rates seen from the state before the event, over every recalculation
    start = len(s.trace)
    before = s.trace[-1]
    event()
    s.run_queue(0)
    seq = [before]
    for t in s.trace[start:]:
        if t != seq[-1]:
            seq.append(t)
    return seq


C60, C120 = (60.0, 60.0, 60.0), (120.0, 120.0, 120.0)  # touched, idle, app-request maximum


def guard(name, fn):
    try:
        fn()
    except Exception as e:  # a crash in one case is a failure, not the end of the run
        check("%s: %s: %s %s" % (name, type(e).__name__, e, getattr(e, "__notes__", "")), False)


def set_clear(kind, rate, game):
    s = dim(game60=game)
    got = steps(s, lambda: s.cap(kind, rate))
    check("%s %d set while dim (game=%d): 120 -> 60 once %s" % (kind, rate, game, got), got == [C120, C60])
    got = steps(s, s.read)
    check("  touch and idle under %s: constant 60 %s" % (kind, got), got == [C60] and s.read() == (60.0, 60.0))
    got = steps(s, lambda: s.cap(kind, None))
    check("  %s cleared: 60 -> 120 once %s" % (kind, got), got == [C60, C120] and s.read() == (120.0, 120.0))


def before_dim(kind, rate):
    s = dim(brightness=150, game60=False)
    s.cap(kind, rate); s.run_queue(0)
    s.brightness(3); s.run_queue(0)
    got = steps(s, s.read)
    check("%s %d set before dimming: constant 60 %s" % (kind, rate, got), got == [C60])
    s.cap(kind, None); s.run_queue(0)
    check("  %s cleared after that: 120" % kind, s.read() == (120.0, 120.0))


def two(a, b):
    s = dim(game60=False)
    s.cap(a, 60); s.cap(b, 60)
    for first, second in ((a, b),):
        got = steps(s, lambda: (s.cap(first, None), s.read()))
        check("%s + %s, %s cleared: stays 60 %s" % (a, b, first, got), got == [C60])
        got = steps(s, lambda: (s.cap(second, None), s.read()))
        check("  then %s cleared: 60 -> 120 once %s" % (second, got), got == [C60, C120])


def crossing(kind):
    s = dim(brightness=150, game60=False)
    s.cap(kind, 60); s.run_queue(0); s.read()
    for level in (89, 88, 89, 92, 3, 150):
        s.brightness(level); s.run_queue(0); s.read()
        check("%s held, brightness %d: panel 60 %s" % (kind, level, s.trace[-1][:2]), s.read() == (60.0, 60.0))
    tail = {t[:2] for t in s.trace[-20:]}
    check("  %s: no 120 in any recalculation while crossing %s" % (kind, tail), tail == {(60.0, 60.0)})
    s.brightness(3); s.run_queue(0)
    got = steps(s, lambda: s.cap(kind, None))
    check("  %s cleared while dim after crossing: once %s" % (kind, got), got == [C60, C120])
    s.cap(kind, 60); s.run_queue(0)
    got = steps(s, lambda: (s.brightness(150), s.run_queue(0), s.read(), s.brightness(3), s.run_queue(0), s.read()))
    check("  %s: dim -> bright -> dim never leaves 60 %s" % (kind, got), all(t[:2] == (60.0, 60.0) for t in got))


def screen(kind):
    s = dim(game60=False)
    s.cap(kind, 60); s.run_queue(0); s.read()
    got = steps(s, lambda: (s.state(True), s.report(3), s.state(False), s.report(None), s.state(True), s.report(3), s.read()))
    check("%s, screen off and on while dim: constant 60 %s" % (kind, got), got == [C60])


def other(kind, rate, want):
    s = dim(game60=False)
    s.cap(kind, rate); s.run_queue(0)
    got = s.read()
    check("%s %d while dim: a mode this panel has, %d (%s)" % (kind, rate, want, got), got == (float(want),) * 2)


for kind, rate in CAPS:
    for game in (False, True):
        guard(kind, lambda: set_clear(kind, rate, game))
    guard(kind, lambda: before_dim(kind, rate))
    guard(kind, lambda: crossing(kind))
    guard(kind, lambda: screen(kind))
for a, b in (("max-token", "peak"), ("peak", "max-token"), ("peak", "power"), ("power", "max-token")):
    guard(a, lambda: two(a, b))
for kind, rate, want in (("max-token", 96, 60), ("max-token", 90, 60), ("max-token", 80, 60), ("max-token", 120, 120),
                         ("max-token", 48, 120), ("peak", 96, 60), ("peak", 120, 120)):
    guard(kind, lambda: other(kind, rate, want))


def heat():  # skin thermal writes a render-rate range only: the panel stays at 120, so nothing changes colour
    for game in (False, True):
        s = dim(game60=game)
        got = steps(s, lambda: (s.cap("heat", 60), s.read(), s.cap("heat", None), s.read()))
        check("heat 60 (game=%d): panel stays 120 %s" % (game, got), got == [C120])
        s.cap("heat", 60); s.run_queue(0)
        check("  heat: render rate capped at 60 %s" % (s.spec["r"],), s.spec["r"][1] == 60.0)
        s.cap("peak", 60); s.run_queue(0)
        check("  heat + peak 60: panel 60", s.read() == (60.0, 60.0))
        s.cap("peak", None); s.run_queue(0)
        check("  peak cleared, heat stays: panel 120", s.read() == (120.0, 120.0))


guard("heat", heat)


def unchanged():  # not dim, and Standard: caps behave as before, the hold writes nothing of its own
    for level, m in ((150, 1), (3, 0)):
        for kind, rate in CAPS:
            s = dim(brightness=level, game60=False)
            s.mode_change(m); s.run_queue(0)
            s.cap(kind, rate); s.run_queue(0)
            want = s.make("forPolicyRate", 60.0, 60.0 if m == 0 else 120.0)
            got = s.read()
            check("brightness %d mode %d with %s: mode vote is Samsung's, panel %s" % (level, m, kind, got),
                  s.slot(14) == s.desc(want) and got == (60.0, 60.0))


guard("unchanged", unchanged)

print("FAIL %d" % len(fails) if fails else "PASS")
sys.exit(1 if fails else 0)
