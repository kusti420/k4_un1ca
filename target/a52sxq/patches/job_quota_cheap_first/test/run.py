#!/usr/bin/env python3
"""Runs the two decoded questions for every combination and counts what they ask PlatformCompat. Usage: run.py [decoded services.jar]
UNPATCHED=1 runs the jar without our patch (must fail)."""
import importlib.util, os, pathlib, shutil, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parents[3] / \
    "out/target/a52sxq/apktool/system/framework/services.jar"  # this checkout's own build, never another one's
if not JAR.is_dir():
    print("NOT TESTED: no decoded services.jar at %s" % JAR)
    sys.exit(77)
D = "com/android/server/job/controllers/"
NAME = "QuotaController.smali"
with tempfile.TemporaryDirectory() as t:
    src = list(JAR.glob("smali*/" + D + NAME))
    assert len(src) == 1, NAME
    to = pathlib.Path(t) / "smali" / D / NAME
    to.parent.mkdir(parents=True)
    shutil.copy(src[0], to)
    if not os.environ.get("UNPATCHED"):
        for want in ("job quota:", "already patched"):
            out = subprocess.run([sys.executable, HERE / "patch.py", t], capture_output=True, text=True)
            assert out.returncode == 0 and want in out.stdout or "already patched" in out.stdout, out.stdout + out.stderr
    text = to.read_text()

Q = "L" + D + "QuotaController;"
asked = []


def ext(cls, name, proto, a):
    if name in ("isChangeEnabledByUid", "isChangeEnabledByPackageName"):
        asked.append(name)
        return int(state["compat"])
    if name == "contains":
        return int(a[-1] in a[0].v)
    raise KeyError((cls, name))


m = vm.VM(ext)
m.load(text)
state, bad = {}, []


def check(what, got, want, questions):
    if got != want or len(asked) != questions:
        bad.append("%s: result %s (want %s), %d questions (want %d)" % (what, got, want, len(asked), questions))
    asked.clear()


job = Obj("job", sourceUid=1000)
for compat in (0, 1):
    state["compat"] = compat
    for listed in (0, 1):
        q = Obj(Q, mPlatformCompat=Obj("PC"), mTopStartedJobs=Obj("AS", v=[job] if listed else []))
        got = m.call(Q + "->isTopStartedJobLocked(L" + D + "JobStatus;)Z", [q, job])
        check("top started, compat %d, listed %d" % (compat, listed), int(got), int(compat and listed), listed)
    for bucket in range(7):
        for installer in (0, 1):
            q = Obj(Q, mPlatformCompat=Obj("PC"), mAllowedTimePerPeriodMs=[100 * (i + 1) for i in range(7)],
                    mSystemInstallers=Obj("SS", v=["store"] if installer else []), mAllowedTimePeriodAdditionaInstallerMs=7)
            got = m.call(Q + "->getAllowedTimePerPeriodMsLocked(IILjava/lang/String;)J", [q, 0, bucket, "store"])
            want = 100 * (bucket + 1) + (7 if not compat and bucket == 6 and installer else 0)
            check("allowed time, compat %d, bucket %d, installer %d" % (compat, bucket, installer), got, want, int(bucket == 6))
print("\n".join(["FAIL " + b for b in bad]) or "ok, 32 cases")
sys.exit(bool(bad))
