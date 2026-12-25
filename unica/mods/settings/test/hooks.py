"""SamsungPropsHooks.init and shouldHideDevStatus, run from the smali in their patches: answers and cost.

Usage: hooks.py <unica/mods/settings> [older unica/mods/settings, to compare every answer with]
"""
import collections
import itertools
import sys
from pathlib import Path

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent / "../../hma/src/test"))
from smali_vm import VM, JavaError, Obj, methods, patch_text  # noqa: E402

PROPS = "Lcom/samsung/android/core/compat/SamsungPropsHooks;"
DEV = "Lcom/samsung/android/core/compat/HideDeveloperStatusUtils;"
TRACKED = ("adb_enabled", "adb_wifi_enabled", "development_settings_enabled")
failures, costs = [], []


def load(root, patch, cls):
    fw = Path(root) / "smali/system/framework/framework.jar"
    text = (fw / patch).read_text()
    return methods(patch_text(text, "smali_classes7/com/samsung/android/core/compat/%s.smali" % cls[:-1].split("/")[-1]),
                   cls)


def props(root, model, package, app, gphotos, isolated):
    """(effects on the process, PackageManager calls, debug log) of one init."""
    effects, log, count = [], [], collections.Counter()

    def info(pm, name, flags):
        count["pm"] += 1
        if isinstance(app, str) and app != "null":
            raise JavaError(app)
        return None if app == "null" else Obj("ApplicationInfo", flags=app)

    code = {k: v for k, v in load(root, "0002-Introduce-SamsungPropsHooks.patch", PROPS).items() if "->init(" in k}
    mocks = {
        "Landroid/content/Context;->getPackageName": lambda c: package,
        "Landroid/content/Context;->getPackageManager": lambda c: "pm",
        "Landroid/content/pm/PackageManager;->getApplicationInfo": info,
        "Landroid/os/Process;->isIsolated": lambda: isolated,
        "Landroid/content/Context;->getApplicationInfo": lambda c: Obj("ApplicationInfo", flags=app),
        "Landroid/text/TextUtils;->isEmpty": lambda s: not s,
        "Ljava/lang/String;->equals": lambda s, o: s == o,
        "Ljava/lang/String;->startsWith": lambda s, o: s.startswith(o),
        "Ljava/lang/StringBuilder;-><init>": lambda b, s: b.append(s),
        "Ljava/lang/StringBuilder;->append": lambda b, s: b.append(s) or b,
        "Ljava/lang/StringBuilder;->toString": "".join,
        "Ljava/lang/Object;->getClass": lambda e: e.args[0],
        "Ljava/lang/Class;->getName": lambda c: c,
        "Ljava/lang/Integer;->valueOf": lambda i: i,
        "Landroid/os/SemSystemProperties;->get": lambda k, d=None: d or "prop:" + k,
        PROPS + "->dlog": log.append,
        PROPS + "->isGphotosSpoofOn": lambda: gphotos,
        PROPS + "->setBuildField": lambda k, v: effects.append((k, v)),
        PROPS + "->setVersionField": lambda k, v: effects.append((k, v)),
    }
    vm = VM(code, mocks, {"Landroid/os/Build;->MODEL:Ljava/lang/String;": model})
    context = Obj("Context")
    vm.call(PROPS + "->init(Landroid/content/Context;)V", context)
    statics = {k.split("->")[1].split(":")[0]: v for k, v in vm.statics.items()}
    # everything init leaves behind that another method reads
    left = (statics.get("sPackageName"), statics.get("sContext") is context, statics.get("sSpoofModelProp"))
    return (effects, left), count["pm"], log


KNOX = "Lcom/samsung/android/core/compat/KnoxPatchHooks;"


def knox(root, package, app, isolated):
    """(what KnoxPatchHooks.init leaves behind, PackageManager calls)."""
    count = collections.Counter()

    def info(pm, name, flags):
        count["pm"] += 1
        if isinstance(app, str):
            raise JavaError(app)
        return Obj("ApplicationInfo", flags=app)

    patch = next((Path(root).resolve().parent / "knoxpatch/framework.jar").glob("*.patch")).read_text()
    file = next(line.split("/", 1)[1] for line in patch.split("\n")
                if line.startswith("+++ ") and line.endswith("KnoxPatchHooks.smali"))
    code = {k: v for k, v in methods(patch_text(patch, file), KNOX).items() if "->init(" in k}
    mocks = {
        "Landroid/content/Context;->getPackageName": lambda c: package,
        "Landroid/content/Context;->getPackageManager": lambda c: "pm",
        "Landroid/content/pm/PackageManager;->getApplicationInfo": info,
        "Landroid/os/Process;->isIsolated": lambda: isolated,
        "Landroid/content/Context;->getApplicationInfo": lambda c: Obj("ApplicationInfo", flags=app),
        "Landroid/text/TextUtils;->isEmpty": lambda s: not s,
        "Ljava/lang/String;->equals": lambda s, o: s == o,
        "Ljava/lang/StringBuilder;-><init>": lambda b, s: b.append(s),
        "Ljava/lang/StringBuilder;->append": lambda b, s: b.append(s) or b,
        "Ljava/lang/StringBuilder;->toString": "".join,
        "Ljava/lang/Object;->getClass": lambda e: e.args[0],
        "Ljava/lang/Class;->getName": lambda c: c,
        KNOX + "->dlog": lambda m: None,
    }
    vm = VM(code, mocks, {})
    vm.call(KNOX + "->init(Landroid/content/Context;)V", Obj("Context"))
    statics = {k.split("->")[1].split(":")[0]: v for k, v in vm.statics.items()}
    return statics, count["pm"]


def dev(root, package, name, switch, boot, apps):
    count = collections.Counter()

    def counted(what, value):
        count[what] += 1
        return value

    code = {k: v for k, v in load(root, "0004-Introduce-HideDeveloperStatusUtils.patch", DEV).items()
            if "->shouldHideDevStatus(" in k}
    mocks = {
        DEV + "->isBootCompleted": lambda: counted("boot", boot),
        DEV + "->getApps": lambda r: counted("apps", apps),
        "Landroid/provider/Settings$System;->getInt": lambda r, k, d: counted("switch", switch),
        "Ljava/util/Set;->contains": lambda s, x: x in s,
        "Ljava/util/Set;->isEmpty": lambda s: not s,
    }
    vm = VM(code, mocks, {DEV + "->settingsToHide:Ljava/util/Set;": frozenset(TRACKED)})
    got = vm.call(next(iter(code)), "resolver", package, name)
    return bool(got), count


BIXBY = ("com.samsung.android.bixby.agent", "com.samsung.android.app.interpreter",
         "com.samsung.android.visionintelligence")
# must keep the real model: the wake-word app (its model name chooses wake-word files), and names that only look alike
NOT_BIXBY = ("com.samsung.android.bixby.wakeup", "com.samsung.android.bixby.agent2", "com.samsung.android.bixby",
             "com.samsung.android.bixby.agent.dummy", "com.samsung.android.visionintelligence.x",
             "com.samsung.android.app.interpreter2", "com.sec.android.app.samsungapps", "com.osp.app.signin",
             "com.android.settings", "com.sec.android.app.camera", "com.samsung.android.oneconnect",
             "com.samsung.android.app.routines", "com.google.android.gms", "com.random.app", "")


def bixby(root):
    """Only the three Bixby apps see the S26 Ultra, only on an SM-A528B, and only Build.MODEL changes."""
    n = 0
    for model, package, isolated in itertools.product(
            ("SM-A528B", "SM-A528N", "Galaxy A52s 5G", "SM-S901B", "SM-S948B"), BIXBY + NOT_BIXBY, (False, True)):
        effects = props(root, model, package, 0x1, False, isolated)[0][0]
        n += 1
        if package in BIXBY:
            want = [("MODEL", "SM-S948B")] if model == "SM-A528B" else []
            if effects != want:
                failures.append("bixby %s on %s: %s, want %s" % (package, model, effects, want))
        elif any(value == "SM-S948B" for _, value in effects):
            failures.append("bixby: %s on %s sees the S26 Ultra" % (package, model))
        elif package != "com.sec.android.app.camera" and effects:
            failures.append("bixby: %s on %s changed: %s" % (package, model, effects))
    return n


def main(root, older=None):
    packages = ["", "com.user.app", "com.sec.tool", "com.samsung.tool", "com.sec.android.app.camera",
                "com.samsung.android.aremoji", "com.samsung.android.cameraxservice", "com.samsung.android.app.galaxyraw",
                "com.samsung.android.singletake.service", "com.google.android.apps.photos", "com.google.android.gms"]
    # ApplicationInfo.flags, a thrown exception (isolated processes: SecurityException), or a null result
    apps = [0, 0x1, 0x80, 0x81, 0x4, "Ljava/lang/SecurityException;",
            "Landroid/content/pm/PackageManager$NameNotFoundException;", "null"]
    n = 0
    for model, package, app, gphotos, isolated in itertools.product(
            ("SM-S901B", "SM-S901U1", "SM-A528B", "SM-G991B"), packages, apps, (False, True), (False, True)):
        # outside an isolated process the own package's ApplicationInfo is always there
        if not isolated and not isinstance(app, int):
            continue
        case = (model, package, app, gphotos, isolated)
        result, calls, log = props(root, *case)
        n += 1
        s901 = model.startswith("SM-S901")
        user = isinstance(app, int) and not app & 0x81
        if package == "com.user.app":
            want = [("MODEL", "prop:ro.product.odm.model")] if s901 and user else []
            if result[0] != want:
                failures.append("init %s: %s, want %s" % (case, result[0], want))
        asks = s901 and package != "" and not package.startswith(("com.sec", "com.samsung"))
        if calls > (1 if isolated and asks or isolated and package == "com.google.android.apps.photos" and s901 else 0):
            costs.append("init %s: %d PackageManager call(s)" % (case, calls))
        if calls and isinstance(app, str) and not any(x.startswith("sIsUserApp = false; ") for x in log):
            failures.append("init %s: no log line for the failed query" % (case,))
        if older:
            old = props(older, *case)
            if old[0] != result:
                failures.append("init %s: %s, older code %s" % (case, result, old[0]))
    print("hooks: init %d cases" % n)
    n = bixby(root)
    print("hooks: Bixby model %d cases" % n)

    n = 0
    for package, app, isolated in itertools.product(packages + ["com.samsung.android.fmm"], apps[:-1], (False, True)):
        if not isolated and not isinstance(app, int):
            continue
        case = (package, app, isolated)
        statics, calls = knox(root, *case)
        n += 1
        if package:
            want = isinstance(app, int) and not app & 0x81
            if bool(statics.get("sSpoofKnox")) != want:
                failures.append("knox %s: sSpoofKnox %s, want %s" % (case, statics.get("sSpoofKnox"), want))
        if calls and not isolated:
            costs.append("knox %s: %d PackageManager call(s)" % (case, calls))
        if older and knox(older, *case)[0] != statics:
            failures.append("knox differs from older code: %s" % (case,))
    print("hooks: knox init %d cases" % n)

    n = 0
    for package, name, switch, boot, listed in itertools.product(
            ("com.bank", "com.other", None), TRACKED + ("airplane_mode_on", None), (0, 1), (False, True),
            (frozenset(), frozenset({"com.bank"}))):
        got, count = dev(root, package, name, switch, boot, listed)
        n += 1
        want = bool(boot and switch == 1 and name in TRACKED and package in listed)
        if got != want:
            failures.append("dev status %s: %s" % ((package, name, switch, boot, listed), got))
        if name not in TRACKED and count:
            costs.append("dev status, unrelated key %s: %s" % (name, dict(count)))
        if older and dev(older, package, name, switch, boot, listed)[0] != got:
            failures.append("dev status differs from older code: %s %s" % (package, name))
    print("hooks: developer status %d cases" % n)
    print("hooks: %d wrong answers, %d checks with needless lookups" % (len(failures), len(costs)))
    for line in failures[:5] + costs[:1] + costs[-1:]:
        print("  ", line)
    return 1 if failures or costs else 0


sys.exit(main(*sys.argv[1:]))
