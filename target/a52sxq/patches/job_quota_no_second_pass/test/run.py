#!/usr/bin/env python3
"""Runs the decoded per-uid check for every kind of job and looks where the package goes next. Usage: run.py [decoded services.jar]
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
NAME = "QuotaController$UidConstraintUpdater.smali"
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

U, QC = "L" + D + "QuotaController$UidConstraintUpdater;", "L" + D + "QuotaController;"
state, bad = {}, []


def ext(cls, name, proto, a):
    if name in ("isRequestedExpeditedJob", "isWithinEJQuotaLocked"):
        return int(state["ej" if name.startswith("isR") else "ej_left"])
    if name == "isWithinQuotaLocked":
        return int(state["quota"])
    if name in ("setConstraintSatisfied", "setExpeditedQuotaApproved"):
        state["set"].append((name,) + tuple(a[2:]))
        return 0
    if name in ("of", "valueOf"):
        return a[-1]
    if name == "removeAlarmForKey":
        return state["went"].append("no alarm")
    if name == "add":
        return state["went"].append("schedule")
    raise KeyError((cls, name))


m = vm.VM(ext)
m.load(text)
for ej in (0, 1):
    for ej_left in (0, 1):
        for quota in (0, 1):
            state = dict(ej=ej, ej_left=ej_left, quota=quota, went=[], set=[])
            q = Obj(QC, mInQuotaAlarmQueue=Obj("IQ"))
            u = Obj(U, **{"this$0": q, "changedJobs": Obj("AS"), "mToScheduleStartAlarms": Obj("SM"), "mUpdateTimeElapsed": 5})
            job = Obj("job", sourceUserId=0, sourcePackageName="p", standbyBucket=1)
            m.call(U + "->accept(Ljava/lang/Object;)V", [u, job])
            within = int(ej and ej_left)
            want = "no alarm" if quota and (ej_left or not ej) else "schedule"
            if state["went"] != [want]:
                bad.append("expedited %d, its quota left %d, quota %d: %s, want %s" % (ej, ej_left, quota, state["went"], want))
            if [x[-1] for x in state["set"]] != [within, within] or state["set"][0][-2] != quota:
                bad.append("the job's own answers changed: %s" % state["set"])
print("\n".join(["FAIL " + b for b in bad]) or "ok, 8 cases")
sys.exit(bool(bad))
