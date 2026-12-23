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


def props(root, model, package, app, gphotos):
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


def main(root, older=None):
    packages = ["", "com.user.app", "com.sec.tool", "com.samsung.tool", "com.sec.android.app.camera",
                "com.samsung.android.aremoji", "com.samsung.android.cameraxservice", "com.samsung.android.app.galaxyraw",
                "com.samsung.android.singletake.service", "com.google.android.apps.photos", "com.google.android.gms"]
    # ApplicationInfo.flags, a thrown exception (isolated processes: SecurityException), or a null result
    apps = [0, 0x1, 0x80, 0x81, 0x4, "Ljava/lang/SecurityException;",
            "Landroid/content/pm/PackageManager$NameNotFoundException;", "null"]
    n = 0
    for model, package, app, gphotos in itertools.product(
            ("SM-S901B", "SM-S901U1", "SM-A528B", "SM-G991B"), packages, apps, (False, True)):
        case = (model, package, app, gphotos)
        result, calls, log = props(root, *case)
        n += 1
        s901 = model.startswith("SM-S901")
        user = isinstance(app, int) and not app & 0x81
        if package == "com.user.app":
            want = [("MODEL", "prop:ro.product.odm.model")] if s901 and user else []
            if result[0] != want:
                failures.append("init %s: %s, want %s" % (case, result[0], want))
        asks = s901 and package != "" and not package.startswith(("com.sec", "com.samsung"))
        if calls > (1 if asks or package == "com.google.android.apps.photos" and s901 else 0):
            costs.append("init %s: %d PackageManager call(s)" % (case, calls))
        if calls and isinstance(app, str) and not any(x.startswith("sIsUserApp = false; ") for x in log):
            failures.append("init %s: no log line for the failed query" % (case,))
        if older:
            old = props(older, *case)
            if old[0] != result:
                failures.append("init %s: %s, older code %s" % (case, result, old[0]))
    print("hooks: init %d cases" % n)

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
