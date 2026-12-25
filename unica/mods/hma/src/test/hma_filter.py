"""Package visibility with the real smali of both Hide My Applist patches: the answers, and what each check costs.

The expected answers are the rule the mod had before the list was asked first; the same run passes on that code
(its answers are identical) and fails only the cost checks. Usage: hma_filter.py <unica/mods/hma>
The smali runs in smali_vm.py, a helper without checks of its own.
"""
import collections
import itertools
import os
import subprocess
import sys
import tempfile
import threading
from pathlib import Path

sys.dont_write_bytecode = True
from smali_vm import VM, JavaError, Label, Obj, methods, patch_text, lines_of

mod = Path(sys.argv[1]).resolve()
fw = mod / "smali/system/framework/framework.jar"
services = (mod / "smali/system/framework/services.jar/0001-Introduce-HideAppListUtils.patch").read_text()

# HideAppListUtils as the build leaves it: 0001 then 0002.
UTILS = "smali_classes7/com/samsung/android/core/compat/HideAppListUtils.smali"
with tempfile.TemporaryDirectory() as tmp:
    for name in sorted(fw.glob("000[12]-*.patch")):
        subprocess.run(["git", "apply", "--include=smali_classes7/*", str(name)], cwd=tmp, check=True,
                       env={**os.environ, "GIT_CEILING_DIRECTORIES": os.path.dirname(tmp)})
    utils = (Path(tmp) / UTILS).read_text()

U = "Lcom/samsung/android/core/compat/HideAppListUtils;"
CE = "Lcom/android/server/pm/ComputerEngine;"
AS = "Lcom/android/server/wm/ActivityStarter;"
code = methods(utils, U)
del code[U + "-><clinit>()V"]
code.update(methods(patch_text(services, "com/android/server/pm/ComputerEngine.smali"), CE))
starter = patch_text(services, "com/android/server/wm/ActivityStarter.smali")
code.update(methods(starter, AS))
# SecHmaHome.of, the generated smali that isCallerHome reads (0002). Absent in builds that asked the role service.
HOME = "Lcom/samsung/android/server/util/SecHmaHome;"
follower = mod / "smali/system/framework/services.jar/0002-Follow-the-home-app-outside-the-package-lock.patch"
if follower.is_file():
    code.update({k: v for k, v in methods(patch_text(follower.read_text(), "util/SecHmaHome.smali"), HOME).items()
                 if "->of(I)" in k})
a = starter.index("    move-object/from16 v7, v28")
fragment = lines_of(starter[a:starter.index("    :hma_activity_missing\n", a)] + "    :hma_activity_missing\n")

DEFAULT = "com.default.hidden,com.other.hidden"
world = {}
count = collections.Counter()


def counted(name, value):
    count[name] += 1
    return value


def apps(defaults):
    raw = None if world["pending"] else world["raw"]
    raw = raw or defaults
    return frozenset() if raw == "," else frozenset(raw.split(","))


# Two home apps are installed; each user has one of them, user 11 (a work profile) has none.
homes = {0: "com.app.launcher", 10: "com.app.launcher2"}


def role_holder(user):
    return homes.get(user)


def flags_of(name):
    return {"com.app.system": 1, "com.app.updated": 0x80}.get(name, 0)


def app_info(pm, name, flags):
    if name == "com.app.broken":
        raise JavaError("Ljava/lang/Exception;")
    return Obj("ApplicationInfo", flags=flags_of(name), packageName=name)


L = "Lcom/samsung/android/core/compat/HideAppListStore;"
mocks = {
    "Landroid/os/SystemProperties;->getBoolean": lambda k, d: counted("boot", world["boot"]),
    "Landroid/os/SemSystemProperties;->getBoolean": lambda k, d: counted("boot", world["boot"]),
    "Landroid/provider/Settings$System;->getInt": lambda r, k, d: counted("switch", world["switch"]),
    L + "->read": lambda: counted("list", None if world["pending"] else world["raw"]),
    L + "->apps": lambda d: counted("list", apps(d)),
    "Ljava/util/Collections;->emptySet": frozenset,
    "Ljava/util/Set;->contains": lambda s, x: x in s,
    "Ljava/util/Set;->isEmpty": lambda s: not s,
    "Ljava/util/HashSet;-><init>": lambda s, *src: s.update(*src),
    "Ljava/util/Arrays;->asList": lambda x: x,
    "Ljava/util/ArrayList;-><init>": lambda s, src: s.extend(src),
    "Ljava/util/List;->removeIf": lambda s, pred: s.__setitem__(slice(None), [
        x for x in s if x.packageName not in pred.names]),
    "Lcom/android/server/pm/ComputerEngine$$ExternalSyntheticLambda0;-><init>":
        lambda self, names, kind: setattr(self, "names", names),
    "Landroid/content/pm/ParceledListSlice;->getList": lambda s: s.items,
    "Landroid/content/pm/ParceledListSlice;-><init>": lambda s, items: setattr(s, "items", items),
    "Ljava/lang/String;->split": lambda s, sep: s.split(sep),
    "Ljava/lang/String;->equals": lambda s, o: s == o,
    "Ljava/lang/String;->contains": lambda s, o: o in s,
    "Landroid/text/TextUtils;->isEmpty": lambda s: not s,
    "Landroid/os/Process;->isIsolated": lambda u: world["caller"] == "isolated",
    "Landroid/os/Process;->isSdkSandboxUid": lambda u: world["caller"] == "sandbox",
    "Landroid/os/UserHandle;->getAppId": lambda u: u,
    "Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRootOrShell": lambda u: world["caller"] == "root",
    "Lcom/android/server/pm/Settings;->getSettingLPr": lambda s, u: Obj("SettingBase"),
    "Lcom/android/server/pm/SettingBase;->getFlags": lambda s: flags_of(world["name"]),
    "Lcom/android/server/pm/DefaultAppProvider;->getRoleHolder":
        lambda p, user, role: counted("role", role_holder(user)),
    "Ljava/lang/Integer;->valueOf": lambda i: i,
    "Ljava/util/Map;->get": lambda m, k: m.get(k),
    CE + "->isCallerSameApp": lambda self, uid, pkg: pkg == world["name"],
    "Landroid/content/Context;->getPackageManager": lambda c: "pm",
    "Landroid/content/Context;->getContentResolver": lambda c: "resolver",
    "Landroid/content/pm/PackageManager;->getNameForUid": lambda pm, uid: counted("name", world["name"]),
    "Landroid/content/pm/PackageManager;->getApplicationInfo": app_info,
    "Landroid/content/pm/PackageManager;->resolveActivity": lambda pm, i, f: Obj(
        "ResolveInfo", activityInfo=Obj("ActivityInfo", packageName="com.app.launcher",
                                       applicationInfo=Obj("ApplicationInfo", packageName="com.app.launcher",
                                                           uid=10123 if world["name"] == "com.app.launcher" else 999))),
    "Landroid/content/Intent;-><init>": lambda *x: None,
    "Landroid/content/Intent;->addCategory": lambda i, c: i,
    "Lcom/android/server/pm/pkg/PackageState;->getPackageName": lambda s: s.name,
}
vm = VM(code, mocks, {U + "->DEFAULT_VALUE:Ljava/lang/String;": DEFAULT, U + "->sSwitch:I": -1,
                      HOME + "->sHomes:Ljava/util/Map;": homes})
context = Obj("Context")
engine = Obj("ComputerEngine", mContext=context, mDefaultAppProvider="roles",
             mSettings=Obj("S", mSettings="settings"))
activity_starter = Obj("ActivityStarter", mService=Obj("Atms", mContext=context))

# caller kind -> package name of the calling uid
CALLERS = {"user": "com.app.user", "same": None, "root": "root", "system": "com.app.system",
           "updated": "com.app.updated", "home": "com.app.launcher", "store": "com.android.vending",
           "broken": "com.app.broken", "unnamed": None, "empty": "", "isolated": "com.app.user",
           "sandbox": "com.app.user", "substring": "com.listed"}
TARGETS = {"listed": "com.listed.tool", "gms": "com.google.gms.x", "youtube": "app.youtube.y",
           "unlisted": "com.not.listed", "default": "com.default.hidden"}
LIST = "com.listed.tool,com.google.gms.x,app.youtube.y"
LISTS = {"listed": LIST, "empty": ",", "unset": None}

SWITCH = U + "->sSwitch:I"
FOLLOWED = "->sSwitch:I"
GET = "Landroid/provider/Settings$System;->getInt"
failures, cases, costs = [], 0, []
system_reads = []


def expect(ok, what):
    if not ok:
        failures.append(what)


for (kind, target_kind, list_kind, switch, pending, boot) in itertools.product(
        CALLERS, TARGETS, LISTS, (0, 1), (False, True), (False, True)):
    target = TARGETS[target_kind]
    name = target if kind == "same" else CALLERS[kind]
    world.update(caller=kind, name=name, raw=LISTS[list_kind], switch=switch, pending=pending, boot=boot)
    names = apps(DEFAULT)
    listed = target in names
    system = kind in ("root", "system", "updated")
    home = name == "com.app.launcher"

    def may_hide(target, system, start=False):
        if not boot or kind == "isolated" or not name:
            return False
        if "com.android.vending" in name:
            return True
        if target is None or target in name or any(x in target for x in ("youtube", "microg", "revanced", "gms")):
            return False
        # a caller whose ApplicationInfo cannot be read: hidden from in a query, not on activity start
        return not (start and name == "com.app.broken") and not (system or home) and kind != "sandbox"

    want = boot and name != target and not system and not home and may_hide(target, system) and switch == 1 and listed
    state = Obj("PackageState", name=target)
    count.clear()
    got = vm.call(CE + "->shouldFilterApplicationCustom(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z",
                  engine, state, 10123, 0)
    # system_server, root and shell are never filtered: every package check of theirs must end here,
    # before the boot property and the list properties are read
    if kind == "root" and (count["boot"] or count["list"]):
        system_reads.append((target_kind, list_kind, count["boot"], count["list"]))
    cases += 1
    case = (kind, target_kind, list_kind, switch, pending, boot)
    expect(bool(got) == want, "visibility %s: %s, want %s" % (case, got, want))
    if not listed and boot:
        costs.append((case, "filter", dict(count)))

    # ActivityStarter: "does not exist" (True) when hidden, otherwise on to the normal checks
    count.clear()
    try:
        vm.run(fragment, {"v3": activity_starter, "v20": 10123,
                          "v28": Obj("ActivityInfo", packageName=target)})
        got = True
    except Label as e:
        assert e.args[0] == ":cond_25", e
        got = False
    # the activity path has no uid test for root: only the calling package's flags
    want = bool(may_hide(target, kind in ("system", "updated"), True) and switch == 1 and listed)
    expect(got == want, "activity start %s: %s, want %s" % (case, got, want))
    if not listed:
        costs.append((case, "start", dict(count)))

    # the two list rebuilders: only the Play Store gets them filtered (no target name there)
    items = [Obj("ApplicationInfo", packageName=x) for x in TARGETS.values()]
    store = bool(boot and kind != "isolated" and name and "com.android.vending" in name)
    want = [x for x in TARGETS.values() if not (store and x in names)]
    for method in ("recreateApplicationList(ILandroid/content/Context;ILjava/util/List;)Ljava/util/List;",
                   "recreatePackageList(ILandroid/content/Context;ILandroid/content/pm/ParceledListSlice;)"
                   "Landroid/content/pm/ParceledListSlice;"):
        count.clear()
        sliced = "Package" in method
        got = vm.call(CE + "->" + method, engine, 10123, context, 0,
                      Obj("Slice", items=items) if sliced else items)
        got = got.items if sliced else got
        expect(got is not items and [x.packageName for x in got] == want, "%s %s" % (method[:23], case))
        if not names:
            costs.append((case, method[:23], dict(count)))

    # the public helpers, including that a caller's copy cannot change the stored list
    got = vm.call(U + "->getApps(Landroid/content/ContentResolver;)Ljava/util/Set;", "resolver")
    expect(got == names and isinstance(got, set), "getApps %s: %s" % (case, got))
    got.add("x")
    expect("x" not in vm.call(U + "->getApps(Landroid/content/Context;)Ljava/util/Set;", context), "getApps copy")
    got = vm.call(U + "->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z", context, target)
    expect(bool(got) == bool(boot and switch == 1 and listed), "shouldHideAppList %s" % (case,))

    # the same answer when system_server has been handed the switch, now without a Settings read
    if FOLLOWED in utils:
        vm.statics[SWITCH] = switch
        count.clear()
        got = vm.call(CE + "->shouldFilterApplicationCustom(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z",
                      engine, state, 10123, 0)
        want = (boot and name != target and not system and not home and may_hide(target, system) and switch == 1
                and listed)
        expect(bool(got) == want and not count["switch"], "followed switch %s" % (case,))
        vm.statics[SWITCH] = -1

# the home app is per user of the package asked about; an installed home app that is not the chosen one is an app
FILTER = CE + "->shouldFilterApplicationCustom(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z"
for name, user, target, switch in itertools.product(("com.app.launcher", "com.app.launcher2", "com.app.user"), (0, 10, 11, -1),
                                                    ("com.listed.tool", "com.not.listed"), (0, 1)):
    world.update(caller="user", name=name, raw=LIST, switch=switch, pending=False, boot=True)
    got = bool(vm.call(FILTER, engine, Obj("PackageState", name=target), 10123, user))
    cases += 1
    expect(got == (target == "com.listed.tool" and switch == 1 and homes.get(user) != name),
           "home of user %s, caller %s, %s, switch %d: %s" % (user, name, target, switch, got))

wrong = len(failures)


def lock_order():
    """PackageManagerService filters under its lock; the Settings provider asks PackageManager under its own. Both are
    held at once here, and the switch is not cached, so the read needs the provider. True = both threads finish."""
    package, provider = threading.Lock(), threading.Lock()
    app_in, writer_in = threading.Event(), threading.Event()
    done = []

    def provider_read(r, k, d):
        if not provider.acquire(timeout=1):
            raise TimeoutError("package lock held, waiting for the Settings provider")
        provider.release()
        return 1

    def app():          # setComponentEnabledSetting(another package)
        with package:
            app_in.set()
            writer_in.wait()
            try:
                hidden = vm.call(CE + "->shouldFilterApplicationCustom("
                                 "Lcom/android/server/pm/pkg/PackageStateInternal;II)Z",
                                 engine, Obj("PackageState", name="com.listed.tool"), 10123, 0)
                done.append(("app", bool(hidden)))
            except TimeoutError:
                pass

    def writer():       # SettingsState.isSystemPackage -> getApplicationInfo, stale snapshot
        with provider:
            writer_in.set()
            app_in.wait()
            if package.acquire(timeout=3):
                package.release()
                done.append(("writer", True))

    world.update(caller="user", name="com.app.user", raw=LIST, switch=1, pending=False, boot=True)
    if FOLLOWED in utils:
        vm.call(U + "->setSwitch(I)V", 1)
    old, mocks[GET] = mocks[GET], provider_read
    threads = [threading.Thread(target=t) for t in (app, writer)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    mocks[GET] = old
    if FOLLOWED in utils:
        vm.call(U + "->setSwitch(I)V", -1)
    return ("app", True) in done and ("writer", True) in done


def role_order():
    """The same with the role service: getOrCreateUserState holds its lock and asks PackageManager
    (removeLegacyDefaultBrowserPackageName), while the filter wants the home app. True = both threads finish."""
    package, role = threading.Lock(), threading.Lock()
    both = threading.Barrier(2)
    done = []

    def holder(p, user, name):
        if not role.acquire(timeout=1):
            raise TimeoutError("package lock held, waiting for the role service")
        role.release()
        return role_holder(user)

    def app():
        with package:
            both.wait()
            try:
                done.append(("app", bool(vm.call(FILTER, engine, Obj("PackageState", name="com.listed.tool"), 10123, 0))))
            except TimeoutError:
                pass

    def new_user():
        with role:
            both.wait()
            if package.acquire(timeout=3):
                package.release()
                done.append(("role", True))

    world.update(caller="user", name="com.app.user", raw=LIST, switch=1, pending=False, boot=True)
    name = "Lcom/android/server/pm/DefaultAppProvider;->getRoleHolder"
    old, mocks[name] = mocks[name], holder
    threads = [threading.Thread(target=t) for t in (app, new_user)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    mocks[name] = old
    return ("app", True) in done and ("role", True) in done


role_ordered = role_order()
print("hma_filter: package lock against role service lock: %s" % ("both finish" if role_ordered else "DEADLOCK"))
ordered = lock_order()
print("hma_filter: package lock against Settings provider lock: %s" % ("both finish" if ordered else "DEADLOCK"))

# an unchanged list is not parsed again: the framework class itself must not split it on each check
mocks["Ljava/lang/String;->split"] = lambda s, sep: counted("split", s.split(sep))
world.update(raw=LIST, switch=1, pending=False, boot=True)
count.clear()
for _ in range(3):
    vm.call(U + "->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z", context, "com.listed.tool")
splits = count["split"]
print("hma_filter: 3 checks of an unchanged list: %d parses in HideAppListUtils" % splits)
print("hma_filter: %d cases, %d wrong answers" % (cases, wrong))
dear = [c for c in costs if c[2].get("role") or c[2].get("name")]
print("hma_filter: %d checks that cannot hide anything, %d of them did a role lookup or getNameForUid"
      % (len(costs), len(dear)))
print("hma_filter: %d system/root/shell checks read a property or the list" % len(system_reads))
for f in failures[:5] + dear[:3]:
    print("  ", f)
sys.exit(1 if wrong or dear or splits or system_reads or not ordered or not role_ordered else 0)
