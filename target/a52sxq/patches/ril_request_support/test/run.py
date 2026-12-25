#!/usr/bin/env python3
"""Runs the decoded SemRIL request methods and their proxies on a HIDL and on an AIDL radio HAL.
usage: run.py [decoded telephony-common.jar]. UNPATCHED=1 judges the jar as it is (fails without our patch)."""
import importlib.util, os, pathlib, shutil, subprocess, sys, tempfile
sys.dont_write_bytecode = True
HERE = pathlib.Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parents[3] / \
    "out/target/a52sxq/apktool/system/framework/telephony-common.jar"  # this checkout's own build, never another one's
if not JAR.is_dir():
    print("NOT TESTED: no decoded telephony-common.jar at %s" % JAR)
    sys.exit(77)
T = "com/android/internal/telephony/"
PATCH, = (HERE / "smali/system/framework/telephony-common.jar").glob("*.patch")
with tempfile.TemporaryDirectory() as t:
    to = pathlib.Path(t) / "smali" / T
    to.mkdir(parents=True)
    for n in ("SemRIL", "SehRadioServiceProxy", "SehRadioNetworkProxy", "SehRadioDataProxy"):
        src, = JAR.glob("smali*/" + T + n + ".smali")
        shutil.copy(src, to)
    if not os.environ.get("UNPATCHED") and "rejectWithoutAidl" not in (to / "SemRIL.smali").read_text():
        subprocess.run(["git", "apply", PATCH], cwd=t, check=True)
    texts = [p.read_text() for p in sorted(to.iterdir())]

NET, DATA = "SehRadioNetworkProxy", "SehRadioDataProxy"
CASES = {"getCpaiModelVersion": (NET, 10099, ()), "execCpaiModelUpdate": (NET, 10100, (1,)),
         "getCpaiFeatureInfo": (NET, 10101, (1,)), "cfrmCpaiFeatureInfo": (NET, 10102, (1, 2, "bytes")),
         "setCpaiDataGathering": (NET, 10103, (2, 0, 0, 0)), "evtCpaiDataGathering": (NET, 10104, (1, "bytes")),
         "setCpaiDevAppMessage": (NET, 10105, (1, 2, "bytes")), "setThroughputPeriodicTime": (DATA, 10106, (1, 5)),
         "getThroughputState": (DATA, 10107, ()),
         # controls: these exist in the HIDL HAL too and must reach it
         "getDisable2g": (NET, None, ()), "setDisable2g": (NET, None, (1,))}


def run(name, hal, message=True):
    """-> (requests left on the pending list, calls into the HAL, error codes answered)"""
    pending, sent, answers = [], [], []
    proxy = Obj("L" + T + CASES[name][0] + ";", mIsAidl=int(hal == "aidl"), mSehRadioProxy=None, mSehNetworkProxy=None,
                mSehDataProxy=None)
    if hal == "hidl":
        proxy.mSehRadioProxy = Obj("HAL")
    elif hal == "aidl":
        proxy.mSehNetworkProxy = proxy.mSehDataProxy = Obj("HAL")

    def ext(cls, method, proto, a):
        c = cls.split("/")[-1].rstrip(";")
        if method == "<sget>":
            return Obj("static")
        if method == "getSehRadioServiceProxy":
            return proxy
        if method == "obtainRequest":
            pending.append(a[1])
            return Obj("RR", mRequest=a[1], mSerial=7)
        if "/radio/" in cls and c.startswith("ISehRadio"):
            sent.append(method)
            return None
        if method == "fromRilErrno":
            return a[0]
        if method == "forMessage":
            a[0].error = a[2]
            return None
        if method == "sendToTarget":
            answers.append(a[0].error)
            return None
        if c == "StringBuilder":
            return a[0] if method != "toString" else "text"
        if method in ("riljLog", "requestToString", "serialString", "<init>"):
            return "text"
        raise AssertionError("unexpected call " + cls + method)
    m = vm.VM(ext, skip=lambda cls, sig: sig.split("(")[0] in (
        "getSehRadioServiceProxy", "obtainRequest", "riljLog", "requestToString"))
    for x in texts:
        m.load(x)
    full, = [k for k in m.methods if k.startswith("L" + T + "SemRIL;->" + name + "(")]
    ril = Obj("L" + T + "SemRIL;", mRILDefaultWorkSource=None)
    m.run(full, [ril, *CASES[name][2], Obj("Message", error=None) if message else None])
    return pending, sent, answers


bad = []


def want(what, got, ok):
    if not ok:
        bad.append("%s: pending %s, HAL calls %s, answers %s" % (what, *got))


for name, (_, number, _) in CASES.items():
    both = number is None
    r = run(name, "hidl")
    want(name + " on HIDL", r, len(r[0]) == 1 and r[1] == [name] and not r[2] if both else r == ([], [], [6]))
    r = run(name, "aidl")
    want(name + " on AIDL", r, len(r[0]) == 1 and r[1] == [name] and not r[2] and number in (None, r[0][0]))
    r = run(name, "none")
    want(name + " without a radio service", r, r == ([], [], []))
    if not both:
        r = run(name, "hidl", message=False)
        want(name + " on HIDL, nobody waits", r, r == ([], [], []))
print("\n".join(["FAIL " + b for b in bad]) or "ok, %d request methods" % len(CASES))
sys.exit(bool(bad))
