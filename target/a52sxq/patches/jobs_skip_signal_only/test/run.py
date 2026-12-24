#!/usr/bin/env python3
"""Runs the real decoded onCapabilitiesChanged and counts walks over the jobs. usage: run.py [decoded services.jar]
UNPATCHED=1 runs the jar without our patch (must fail)."""
import importlib.util, os, pathlib, shutil, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.home() / \
    "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/services.jar"
D = "com/android/server/job/controllers/"
CC, CB = "L" + D + "ConnectivityController;", "L" + D + "ConnectivityController$2;"
NONE = -0x80000000


def caps(sig=-50, info="rssi -50", have=(11, 12, 16, 20), transport=1, down=100411, owner=1000):
    return Obj("NC", sig=sig, info=info, have=frozenset(have), transport=transport, down=down, owner=owner)


def key(c):
    return (c.sig, c.info, c.have, c.transport, c.down, c.owner)


with tempfile.TemporaryDirectory() as t:
    for name in ("ConnectivityController.smali", "ConnectivityController$2.smali"):
        src = list(JAR.glob("smali*/" + D + name))
        assert len(src) == 1, name
        to = pathlib.Path(t) / "smali" / D / name
        to.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(src[0], to)
    if not os.environ.get("UNPATCHED"):
        for want in ("no longer walk", "already patched"):
            out = subprocess.run([sys.executable, HERE / "patch.py", t], capture_output=True, text=True)
            assert out.returncode == 0 and want in out.stdout, out.stdout + out.stderr
    texts = [p.read_text() for p in (pathlib.Path(t) / "smali" / D).iterdir()]


def run(old, new, jobs=(NONE, NONE)):
    """-> (walks over all jobs, adjust callbacks, stored capabilities)"""
    walks, adjusts, nets = [], [], {}

    def ext(cls, name, proto, a):
        c = cls.split("/")[-1].rstrip(";")
        if name == "<sget>":
            return 0 if proto.startswith("DEBUG") else Obj("clock")
        if c == "NetworkCapabilities$Builder":
            if name == "<init>":
                a[0].nc = Obj("NC", **{k: v for k, v in a[1].__dict__.items() if k != "cls"})
            elif name == "build":
                return a[0].nc
            else:
                setattr(a[0].nc, {"setSignalStrength": "sig", "setTransportInfo": "info", "setOwnerUid": "owner"}[name], a[1] or 0)
            return a[0]
        if c == "NetworkCapabilities":
            if name == "equals":
                return int(key(a[0]) == key(a[1]))
            return {"hasCapability": lambda: int(a[1] in a[0].have), "getSignalStrength": lambda: a[0].sig,
                    "hasTransport": lambda: int(a[0].transport == a[1])}[name]()
        if c == "ArrayMap":
            return nets.get(a[1]) if name == "get" else nets.__setitem__(a[1], a[2])
        if c in ("SparseArray", "ArraySet"):
            return len(a[0].v) if name == "size" else a[0].v[a[1]]
        if c == "JobInfo":
            return a[0].request
        if name == "updateTrackedJobsLocked":
            return walks.append(1)
        if name == "postAdjustCallbacks":
            return adjusts.append(1)
        if name in ("updateTransportAffinitySatisfaction", "elapsedRealtime"):
            return 0
        if name in ("<init>", "getClass", "maybeUnregisterSignalStrengthCallbackLocked", "maybeRegisterSignalStrengthCallbackLocked"):
            return None
        raise KeyError((cls, name))

    m = vm.VM(ext, skip=lambda cls, sig: "onCapabilitiesChanged" not in sig and "k4Only" not in sig)
    for x in texts:
        m.load(x)
    req = lambda s: Obj("NR", networkCapabilities=caps(sig=s))
    tracked = Obj("SA", v=[Obj("AS", v=[Obj("J", job=Obj("JI", request=req(s)))]) for s in jobs]
                  + [Obj("AS", v=[Obj("J", job=Obj("JI", request=None))])])
    ctl = Obj(CC, mLock=Obj("lock"), mAvailableNetworks=Obj("AM"), mTrackedJobs=tracked)
    cb = Obj(CB, **{"this$0": ctl, "$r8$classId": 0})
    net = Obj("net")
    if old:
        nets[net] = Obj("md", networkCapabilities=old)
    m.call(CB + "->onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V", [cb, net, new])
    assert nets[net].networkCapabilities is new, "new capabilities not stored"
    return len(walks), len(adjusts)


WALK, SKIP = (1, 1), (0, 1)
metered, congested = (12, 16, 20), (11, 12, 16)
cases = [
    ("only signal and WifiInfo changed", SKIP, caps(), caps(-61, "rssi -61")),
    ("nothing changed", SKIP, caps(), caps()),
    ("first capabilities of a network", WALK, None, caps()),
    ("bandwidth changed", WALK, caps(), caps(down=2000)),
    ("validated lost", WALK, caps(), caps(have=(11, 12, 20))),
    ("became metered", WALK, caps(), caps(have=metered)),
    ("became unmetered", WALK, caps(have=metered), caps()),
    ("metered Wi-Fi, signal only", WALK, caps(have=metered), caps(-61, have=metered)),
    ("congested Wi-Fi, signal only", WALK, caps(have=congested), caps(-61, have=congested)),
    ("mobile data, signal only", WALK, caps(transport=0), caps(-61, transport=0)),
]
bad = ["%s: %s, want %s" % (n, run(o, c), w) for n, w, o, c in cases if run(o, c) != w]
if run(caps(), caps(-61), jobs=(NONE, -70)) != WALK:
    bad.append("a job that asks for a signal strength must still be checked")
print("\n".join(["FAIL " + b for b in bad]) or "ok, %d cases" % (len(cases) + 1))
sys.exit(bool(bad))
