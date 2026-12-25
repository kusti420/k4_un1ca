#!/usr/bin/env python3
"""Auto Blocker's own support check, run from its smali through the property hook.

Usage: auto_blocker.py [KnoxPatchHooks.smali [decoded system directory of a ROM]]
Without a ROM the methods next to this file are used: Rampart.apk 14.0.1 and framework.jar as shipped in 9.3.247
(unmodified; the property getters already carry this module's two edits).
"""
import itertools
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / "../../hma/src/test"))
from smali_vm import VM, Obj, methods  # noqa: E402

HOOKS = "Lcom/samsung/android/core/compat/KnoxPatchHooks;"
RAMPART = "com.samsung.android.rampart"
SHARED = ["com.samsung.android.scpm", "com.samsung.knox.securefolder", "com.samsung.android.fast",
          "com.samsung.android.oneconnect"]
OTHERS = SHARED + ["android", "com.android.settings", "com.google.android.gms", "com.sec.android.app.shealth",
                   "com.samsung.android.rampart2", None]
STATE = "ro.boot.verifiedbootstate"
GET = "->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;"

hook = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "../framework.jar/KnoxPatchHooks.smali"
rom = Path(sys.argv[2]) if len(sys.argv) > 2 else None


def source(name, path):
    if rom is None:
        return (HERE / name).read_text()
    found = list(rom.glob(path))
    assert len(found) == 1, (path, found)
    return found[0].read_text()


APP = "app/Rampart/Rampart.apk/smali*/"
FW = "framework/framework.jar/smali*/android/os/"
code = {}
for cls, name, path, wanted in [
        ("Lg5/b;", "Rampart_g5_b.smali", APP + "g5/b.smali", ("->i(Lf5/e;)Z", "->j(Lf5/e;)Z", "->m(Lf5/e;)Z")),
        ("Lm5/c;", "Rampart_m5_c.smali", APP + "m5/c.smali", ("->a(",)),
        ("Laa/j;", "Rampart_aa_j.smali", APP + "aa/j.smali", ("->h0(",)),
        ("Landroid/os/SemSystemProperties;", "SemSystemProperties.smali", FW + "SemSystemProperties.smali", (GET,)),
        ("Landroid/os/SystemProperties;", "SystemProperties.smali", FW + "SystemProperties.smali", (GET,))]:
    all_methods = methods(source(name, path), cls)
    for part in wanted:
        found = {k: v for k, v in all_methods.items() if part in k}
        assert len(found) == 1, (cls, part, list(found))
        code.update(found)
code.update(methods(hook.read_text(), HOOKS))


def process(package, props, ldu=False, maintenance=False, second_user=False, managed=False, misc=True):
    """A process of this package after Application creation: the VM and its log."""
    log = []
    mocks = {
        "Landroid/content/Context;->getPackageName": lambda c: package,
        "Landroid/content/Context;->getApplicationInfo": lambda c: Obj("ApplicationInfo", flags=1),
        "Ljava/lang/String;->equals": lambda s, o: s == o,
        "Ljava/lang/String;->contains": lambda s, o: o in s,
        "Ljava/lang/StringBuilder;-><init>": lambda b, s: b.append(s),
        "Ljava/lang/StringBuilder;->append": lambda b, v: b.append(str(v)) or b,
        "Ljava/lang/StringBuilder;->toString": "".join,
        "Landroid/os/SystemProperties;->native_get": lambda k, d: props.get(k) or d,
        "Landroid/util/Log;->println": lambda level, tag, text: log.append(text),
        "Lk7/j;->f": lambda value, name: None,
        "Laa/j;->l0": lambda text, part, start, flags: text.find(part, start),
        "Lf5/e;->getContext": lambda e: "context",
        "Lg5/b;->f": lambda e: ldu,
        "Lg5/b;->g": lambda e: maintenance,
        "Lg5/b;->h": lambda e: second_user,
        "Lg5/b;->d": lambda e: managed,
    }
    statics = {HOOKS + "->" + n + ":Z": False for n in
               ("sSpoofBootState", "sSpoofBuildType", "sDisableKnoxSdk", "sDisableSak", "sHideRoot", "sUserApp")}
    statics[HOOKS + "->sPackageName:Ljava/lang/String;"] = None
    statics.update({"Ly5/c;->g:Z": True, "Ly5/c;->h:Z": misc})
    vm = VM(code, mocks, statics)
    vm.call(HOOKS + "->init(Landroid/content/Context;)V", Obj("Context"))
    return vm, log


def refused(props, **kw):
    vm, log = process(RAMPART, props, **kw)
    return bool(vm.call("Lg5/b;->i(Lf5/e;)Z", "app")), log


failures = []


def check(name, got, want):
    print("ok  " if got == want else "FAIL", name, "" if got == want else "got %r, want %r" % (got, want))
    if got != want:
        failures.append(name)


A52S = {"ro.security.keystore.keytype": "sakv2,gak,", "ro.boot.warranty_bit": "1"}
for state in ("orange", "green", "yellow", None):
    props = dict(A52S, **({STATE: state} if state else {}))
    check("Auto Blocker is supported, boot state %s" % state, refused(props)[0], False)
unlocked = dict(A52S, **{STATE: "orange"})
for gate in ("ldu", "maintenance", "second_user", "managed"):
    check("still refuses: " + gate, refused(unlocked, **{gate: True})[0], True)
check("still refuses: settings storage not ready", refused(unlocked, misc=False)[0], True)
check("still refuses: no SAK key", refused({STATE: "orange", "ro.security.keystore.keytype": "gak,"})[0], True)
for package, state in itertools.product(OTHERS, ("orange", "green", None)):
    vm, _ = process(package, {STATE: state} if state else {})
    check("%s reads the real state (%s)" % (package, state),
          vm.call("Landroid/os/SemSystemProperties;" + GET, STATE, "none"), state or "none")
vm, _ = process(RAMPART, dict(unlocked, **{"ro.boot.flash.locked": "0", "ro.boot.vbmeta.device_state": "unlocked"}))
for key, want in [("ro.boot.flash.locked", "0"), ("ro.boot.vbmeta.device_state", "unlocked"),
                  ("ro.boot.warranty_bit", "0"), ("ro.config.iccc_version", "none")]:
    check("Auto Blocker reads %s as before" % key,
          vm.call("Landroid/os/SemSystemProperties;" + GET, key, "none"), want)
sys.exit("%d failed" % len(failures) if failures else 0)
