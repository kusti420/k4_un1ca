# Power menu > "Abyss" (next to Power off / Restart). Sourced from ./customize.sh:
#     source "$MODPATH/power_menu.sh"
#
# How Samsung builds the menu (One UI 9): the presenter and the views are in framework.jar
# (com.samsung.android.globalactions.*), the factories SystemUI plugs into it are in SystemUI.apk
# (com.android.systemui.globalactions.*).
#   SamsungGlobalActionsPresenter.createActions()
#     1. FeatureFactory.createActionsCreationStrategies(this) - SystemUI's GlobalActionsFeatureFactory returns a list of
#        ActionsCreationStrategy (SideKeyStrategy, DataModeStrategy, KnoxSDKStrategy, ...); each onCreateActions(ga)
#        may ga.addAction(viewModel)
#     2. createDefaultActions(): "power", "restart", then bug_report / logout / emergency_call / medical_info /
#        emergency, each made by ActionViewModelFactory.createActionViewModel(ga, name)
#   getValidActions() drops what must not show before setup and sorts by ActionInfo.getViewType() (stable):
#   Power off = CENTER_ICON_1P_VIEW, Restart = 3P, Emergency call / Emergency mode = 4P, Medical info = 5P.
#   GlobalActionsContentItemView draws ActionInfo.getIcon() (a SystemUI drawable id) and getLabel(), and calls
#   ActionViewModel.onPress(); Restart's onPress shows the confirm view first (ga.confirmAction) and acts on the next tap.
#
# What this adds, all in SystemUI.apk (framework.jar is only read, to check the members the helper calls):
#   - power_menu/AbyssPowerMenuAction.smali (strategy + view model in one class) into the last smali_classesN
#   - one "new AbyssPowerMenuAction(mContext, mConditionChecker, mUtilFactory)" added to the strategy list at the top of
#     GlobalActionsFeatureFactory.createActionsCreationStrategies
#   - res/drawable/k4_ic_do_abyss.xml (looked up by name at run time, so no resource id is hardcoded)
#   - <uses-permission $ABYSS_PM_PERMISSION> in SystemUI's manifest: the entry app's EnterCountdownActivity is exported
#     only behind that signature permission, and both APKs are signed with the ROM platform key (scripts/apktool.sh)
# The button starts the entry app's EnterCountdownActivity ("Entering Abyss in 3 s", any key or tap cancels), which
# calls the same Enter.request as the app's own "Enter Abyss". SystemUI never touches sys.abyss.request.
#
# Shown when (AbyssPowerMenuAction.isAvailable): Abyss is turned on ($ABYSS_PM_MASTER_PROP is "1", see abyss.rc);
# $ABYSS_PM_PROP is not "0"; user 0, unlocked; not on a locked secure
# lock screen; not FMM / KnoxGuard locked, emergency mode, lock task, repair mode, secure lock device; not in safe
# mode; the entry app is on the system image and enabled; SystemUI holds the permission. Device setup must be done
# (showBeforeProvisioning() is false). Tap = Samsung's confirm view, tap again = countdown; $ABYSS_PM_CONFIRM_PROP=0
# skips the confirm view (the countdown is then the only cancel window, as on IchthysOS).

# The entry app (app/AndroidManifest.xml). If the app is renamed, change ABYSS_PM_PACKAGE; the action and the
# permission follow it. All three are checked against the app's manifest below.
ABYSS_PM_PACKAGE="org.ichthys.abyss"
ABYSS_PM_ACTION="$ABYSS_PM_PACKAGE.action.ENTER_COUNTDOWN"
ABYSS_PM_PERMISSION="$ABYSS_PM_PACKAGE.permission.ENTER"
# The master switch (Settings > K4_UN1CA Settings > Abyss, settings_entry.sh). Not "1" (unset = default): no button.
# abyss_config_prop: SystemUI reads it through the platform_app_all rule in sepolicy/abyss.cil (checked below).
ABYSS_PM_MASTER_PROP="persist.abyss.enabled"
# "0" hides the button; unset or anything else shows it.
ABYSS_PM_PROP="persist.sys.abyss_power_menu"
# "0" = one tap starts the countdown; unset or anything else = tap, then tap again (as Restart).
ABYSS_PM_CONFIRM_PROP="persist.sys.abyss_power_menu_confirm"

ABYSS_PM_SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
ABYSS_PM_FRAMEWORK="system/framework/framework.jar"

[ -f "$MODPATH/power_menu/AbyssPowerMenuAction.smali" ] || ABORT "abyss: power_menu/AbyssPowerMenuAction.smali missing"
[ "$(grep -c -F "\"$ABYSS_PM_MASTER_PROP\"" "$MODPATH/power_menu/AbyssPowerMenuAction.smali")" = 1 ] || \
    ABORT "abyss: the power menu helper does not check $ABYSS_PM_MASTER_PROP (Abyss must be dormant by default)"
grep -q -x -F "(allow platform_app_all abyss_config_prop (file (read getattr map open)))" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil" || \
    ABORT "abyss: SystemUI may not read $ABYSS_PM_MASTER_PROP (sepolicy/abyss.cil), the power menu button would never show"
[ -f "$MODPATH/power_menu/k4_ic_do_abyss.xml" ] || ABORT "abyss: power_menu/k4_ic_do_abyss.xml missing"
[ -f "$MODPATH/app/AndroidManifest.xml" ] || ABORT "abyss: app/AndroidManifest.xml missing, the power menu button would start nothing"

LOG "- Power menu: Abyss button"
DECODE_APK "system_ext" "$ABYSS_PM_SYSTEMUI" || ABORT "abyss: failed to decode $ABYSS_PM_SYSTEMUI"
DECODE_APK "system" "$ABYSS_PM_FRAMEWORK" || ABORT "abyss: failed to decode $ABYSS_PM_FRAMEWORK"
python3 - "$APKTOOL_DIR/system_ext/$ABYSS_PM_SYSTEMUI" "$APKTOOL_DIR/system/${ABYSS_PM_FRAMEWORK//system\//}" "$MODPATH" \
    "$ABYSS_PM_PACKAGE" "$ABYSS_PM_ACTION" "$ABYSS_PM_PERMISSION" "$ABYSS_PM_PROP" "$ABYSS_PM_CONFIRM_PROP" \
    << 'PYEOF' || ABORT "Failed to add the Abyss button to the power menu"
import glob, os, re, sys
from pathlib import Path
root, fw, mod, pkg, action, perm, prop, confirm_prop = sys.argv[1:9]

OURS = "Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;"
FACTORY = "Lcom/android/systemui/globalactions/presentation/features/GlobalActionsFeatureFactory;"
GA = "Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;"
ICON = "k4_ic_do_abyss"
# literal in the helper source -> value for this build
SUBST = (
    ("org.ichthys.abyss.action.ENTER_COUNTDOWN", action),
    ("org.ichthys.abyss", pkg),
    ("org.ichthys.abyss.permission.ENTER", perm),
    ("persist.sys.abyss_power_menu", prop),
    ("persist.sys.abyss_power_menu_confirm", confirm_prop),
)
for v in (pkg, action, perm, prop, confirm_prop):
    assert re.fullmatch(r"[A-Za-z0-9_.]+", v), "unexpected characters in %r" % v
assert len({pkg, action, perm}) == 3 and prop != confirm_prop

def one(pattern):
    hits = glob.glob(pattern)
    assert len(hits) == 1, "%s: %d files" % (pattern, len(hits))
    return hits[0]

# ---- the entry app really has what the button starts -----------------------------------------------------------
am = open(mod + "/app/AndroidManifest.xml").read()
am = re.sub(r"<!--.*?-->", "", am, flags=re.S)
assert len(re.findall(r'<manifest\b[^>]*\bpackage="%s"' % re.escape(pkg), am)) == 1, \
    "app/AndroidManifest.xml is not package %s (renamed? set ABYSS_PM_PACKAGE in power_menu.sh)" % pkg
perms = re.findall(r'<permission\b[^>]*android:name="%s"[^>]*>' % re.escape(perm), am)
assert len(perms) == 1 and 'android:protectionLevel="signature"' in perms[0], \
    "app/AndroidManifest.xml: <permission %s> with protectionLevel signature: %d" % (perm, len(perms))
# one piece per <activity> (some are self-closing): from its tag to the next one
acts = [a for a in re.split(r"(?=<activity\b)", am.split("</application>")[0])[1:]
        if '<action android:name="%s"' % action in a]
assert len(acts) == 1, "app/AndroidManifest.xml: activities handling %s: %d" % (action, len(acts))
head = acts[0][:acts[0].index(">")]
assert 'android:exported="true"' in head and 'android:permission="%s"' % perm in head, \
    "the activity handling %s must be exported and require %s" % (action, perm)
assert '<category android:name="android.intent.category.DEFAULT"' in acts[0], \
    "the activity handling %s needs category DEFAULT (it is started by action + package)" % action
print("  - entry app: %s, %s" % (re.search(r'android:name="([^"]+)"', head).group(1), action))

# ---- helper: every Samsung / SystemUI member it uses exists in this build --------------------------------------
h = open(mod + "/power_menu/AbyssPowerMenuAction.smali").read()
assert h.count("\n.class public final %s\n" % OURS) + h.startswith(".class public final %s\n" % OURS) == 1, "helper class name"
for lit, _ in SUBST:
    assert h.count('"%s"' % lit) == 1, 'helper: "%s" x%d' % (lit, h.count('"%s"' % lit))
assert h.count('"%s"' % ICON) == 1, "helper: icon name"

def smali_of(cls):
    rel = cls[1:-1] + ".smali"
    base = fw if cls.startswith("Lcom/samsung/android/globalactions/") else root
    return one(base + "/smali*/" + rel)

code = "\n".join(l for l in h.split("\n") if not l.lstrip().startswith("#"))
checked = 0
for cls in sorted(set(re.findall(r"L(?:com/samsung/android/globalactions|com/android/systemui)/[\w/$]+;", code))):
    if cls != OURS:
        smali_of(cls)
for cls, name, sig in sorted(set(re.findall(r"(L[\w/$]+;)->([\w<>$]+)(\([^)]*\)\S+)", code))):
    if cls == OURS or not cls.startswith(("Lcom/samsung/android/globalactions/", "Lcom/android/systemui/")):
        continue
    t = open(smali_of(cls)).read()
    assert len(re.findall(r"^\.method (?:[\w-]+ )*%s%s$" % (re.escape(name), re.escape(sig)), t, re.M)) == 1, \
        "%s->%s%s is not in this build" % (cls, name, sig)
    checked += 1
for cls, name, typ in sorted(set(re.findall(r"(L[\w/$]+;)->([\w$]+):(\S+)", code))):
    if cls == OURS or not cls.startswith(("Lcom/samsung/android/globalactions/", "Lcom/android/systemui/")):
        continue
    t = open(smali_of(cls)).read()
    assert len(re.findall(r"^\.field [^\n]*\b%s:%s$" % (re.escape(name), re.escape(typ)), t, re.M)) == 1, \
        "%s->%s:%s is not in this build" % (cls, name, typ)
    checked += 1
assert checked >= 20, "helper reference check matched only %d members" % checked
for iface, need in (("Lcom/samsung/android/globalactions/presentation/strategies/ActionsCreationStrategy;", 1),
                    ("Lcom/samsung/android/globalactions/presentation/viewmodel/ActionViewModel;", 3)):
    # the helper implements every abstract method of the two interfaces, and nothing else is abstract there
    t = open(smali_of(iface)).read()
    abstract = re.findall(r"^\.method public abstract (?:\w+ )*([\w$]+\([^)]*\)\S+)$", t, re.M)
    assert len(abstract) == need, "%s: %d abstract methods" % (iface, len(abstract))
    for a in abstract:
        assert len(re.findall(r"^\.method public %s$" % re.escape(a), h, re.M)) == 1, "helper does not implement %s" % a
# the stock order this relies on: Restart is 3P, and the strategies run before the default actions
t = open(smali_of("Lcom/samsung/android/globalactions/presentation/viewmodel/DefaultActionViewModelFactory;")).read()
m = re.findall(r"new-instance v\d+, Lcom/samsung/android/globalactions/presentation/viewmodel/RestartActionViewModel;"
               r"(?:(?!new-instance v\d+, Lcom/samsung/android/globalactions/presentation/viewmodel/\w+ActionViewModel;).)*?"
               r"ViewType;->(\w+):", t, re.S)
assert m == ["CENTER_ICON_3P_VIEW"], "Restart view type: %s" % m
t = open(smali_of("Lcom/samsung/android/globalactions/presentation/SamsungGlobalActionsPresenter;")).read()
m = re.search(r"^\.method public (?:\w+ )*createActions\(\)V\n.*?^\.end method\n", t, re.M | re.S)
assert m and 0 < m.group(0).find("->createActionsCreationStrategies(") < m.group(0).find("->createDefaultActions()V"), \
    "SamsungGlobalActionsPresenter.createActions order"
print("  - helper references: %d members present" % checked)

# ---- hook: one more strategy at the top of the list ------------------------------------------------------------
f = one(root + "/smali*/" + FACTORY[1:-1] + ".smali")
s = open(f).read()
for name, typ in (("mContext", "Landroid/content/Context;"),
                  ("mConditionChecker", "Lcom/samsung/android/globalactions/util/ConditionChecker;"),
                  ("mUtilFactory", "Lcom/samsung/android/globalactions/util/UtilFactory;")):
    assert len(re.findall(r"^\.field [^\n]*\b%s:%s$" % (name, re.escape(typ)), s, re.M)) == 1, "GlobalActionsFeatureFactory.%s" % name
meths = re.findall(r"^\.method public (?:final )?createActionsCreationStrategies\(%s\)Ljava/util/List;\n.*?^\.end method\n" % re.escape(GA),
                   s, re.M | re.S)
assert len(meths) == 1, "GlobalActionsFeatureFactory.createActionsCreationStrategies: %d" % len(meths)
body = meths[0]
MARK = "    # k4_un1ca abyss: power menu button\n"
HOOK = (MARK +
        "    new-instance v1, %s\n\n" % OURS +
        "    iget-object v2, p0, %s->mContext:Landroid/content/Context;\n\n" % FACTORY +
        "    iget-object v3, p0, %s->mConditionChecker:Lcom/samsung/android/globalactions/util/ConditionChecker;\n\n" % FACTORY +
        "    iget-object v4, p0, %s->mUtilFactory:Lcom/samsung/android/globalactions/util/UtilFactory;\n\n" % FACTORY +
        "    invoke-direct {v1, v2, v3, v4}, %s-><init>(Landroid/content/Context;"
        "Lcom/samsung/android/globalactions/util/ConditionChecker;Lcom/samsung/android/globalactions/util/UtilFactory;)V\n\n" % OURS +
        "    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z\n\n")
if MARK in body:
    assert body.count(HOOK) == 1, "abyss marker present but the hook differs"
    print("  - GlobalActionsFeatureFactory already hooked")
else:
    assert OURS not in s, "AbyssPowerMenuAction referenced without the marker"
    # the list is created first thing; v1-v4 are scratch there (every later use loads them again)
    top = re.compile(r"(\A[^\n]+\n    \.locals (\d+)\n\n    new-instance v0, Ljava/util/ArrayList;\n\n"
                     r"    invoke-direct \{v0\}, Ljava/util/ArrayList;-><init>\(\)V\n\n)(?=    iget-object v1, p0, )")
    hits = top.findall(body)
    assert len(hits) == 1, "strategy list creation at the top of createActionsCreationStrategies: %d" % len(hits)
    assert int(hits[0][1]) >= 5, ".locals %s: v1-v4 are not all locals" % hits[0][1]
    assert body.count("new-instance v0, Ljava/util/ArrayList;") == 1 and body.rstrip().split("\n")[-2].strip() == "return-object v0", \
        "v0 is not the returned strategy list"
    new = top.sub(lambda g: g.group(1) + HOOK, body)
    assert new.count(HOOK) == 1
    open(f, "w").write(s.replace(body, new))
    print("  - hooked %s" % os.path.relpath(f, root))

# ---- helper class into the last dex ----------------------------------------------------------------------------
for lit, val in SUBST:
    h = h.replace('"%s"' % lit, '"%s"' % val)
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
# Re-run on an already patched tree (partial build): the helper stays in the dex it was put in, which is no longer the
# last one once a later module (qs_ichthys_style) has added its own dex.
have = glob.glob(root + "/smali*/" + OURS[1:-1] + ".smali")
assert len(have) <= 1, have
dst = have[0] if have else dirs[-1] + "/" + OURS[1:-1] + ".smali"
os.makedirs(os.path.dirname(dst), exist_ok=True)
# The partial builder watches ctime. Rewriting an identical helper or drawable
# makes an AbyssEntry-only edit rebuild the entire SystemUI APK.
def write_if_changed(path, text):
    path = Path(path)
    data = text.encode("utf-8")
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)

write_if_changed(dst, h)
print("  - helper in %s" % os.path.relpath(dst, root).split(os.sep)[0])

# ---- icon ------------------------------------------------------------------------------------------------------
icon = open(mod + "/power_menu/%s.xml" % ICON).read()
assert icon.count("<vector ") == 1 and icon.rstrip().endswith("</vector>"), "icon is not a vector drawable"
for ref in ("tw_ic_do_poweroff", "tw_ic_do_restart"):
    # the stock icons it is drawn to match: same 64dp canvas
    t = open(one(root + "/res/drawable/%s.xml" % ref)).read()
    assert 'android:viewportWidth="64.0"' in t and 'android:width="64.0dp"' in t, "%s is no longer a 64dp vector" % ref
others = [x for x in glob.glob(root + "/res/*/%s.*" % ICON) if x != root + "/res/drawable/%s.xml" % ICON]
assert not others, others
pub = open(root + "/res/values/public.xml").read()
assert not re.search(r'<public type="(?!drawable")\w+" name="%s" ' % ICON, pub), "resource name %s is taken" % ICON
write_if_changed(root + "/res/drawable/%s.xml" % ICON, icon)
print("  - res/drawable/%s.xml" % ICON)

# ---- confirm line, in the languages the Abyss app ships -----------------------------------------------------
CONFIRM = {"": "Tap again to enter Abyss",
           "-ar": "انقر مرة أخرى للدخول إلى Abyss",
           "-de": "Zum Starten von Abyss erneut tippen",
           "-es": "Vuelve a tocar para entrar en Abyss",
           "-fr": "Touchez à nouveau pour entrer dans Abyss",
           "-ja": "もう一度タップしてAbyssを起動",
           "-ru": "Нажмите ещё раз, чтобы войти в Abyss",
           "-tr": "Abyss\\'e girmek için tekrar dokunun"}
for q, text in CONFIRM.items():
    f = root + "/res/values%s/strings.xml" % q
    s = open(f, encoding="utf-8").read()
    row = '    <string name="k4_abyss_power_menu_confirm">%s</string>\n' % text
    if 'name="k4_abyss_power_menu_confirm"' not in s:
        assert s.count("</resources>") == 1, f
        s = s.replace("</resources>", row + "</resources>")
        open(f, "w", encoding="utf-8").write(s)
    assert s.count(row) == 1, "k4_abyss_power_menu_confirm differs in " + f

# ---- SystemUI holds the entry app's signature permission -------------------------------------------------------
mf = root + "/AndroidManifest.xml"
x = open(mf).read()
assert len(re.findall(r'<manifest\b[^>]*\bpackage="com\.android\.systemui"', x)) == 1, "SystemUI manifest"
LINE = '    <uses-permission android:name="%s"/>\n' % perm
if LINE not in x:
    assert perm not in x, "%s is in SystemUI's manifest in another form" % perm
    first = re.compile(r'(?<=\n)(?=    <uses-permission android:name="[\w.]+"/>\n)')
    assert first.search(x), "no <uses-permission> in SystemUI's manifest"
    x = first.sub(LINE, x, count=1)
    open(mf, "w").write(x)
    print("  - uses-permission %s" % perm)
else:
    print("  - uses-permission already present")
assert open(mf).read().count(LINE) == 1
PYEOF
unset ABYSS_PM_MASTER_PROP ABYSS_PM_PACKAGE ABYSS_PM_ACTION ABYSS_PM_PERMISSION ABYSS_PM_PROP ABYSS_PM_CONFIRM_PROP ABYSS_PM_SYSTEMUI ABYSS_PM_FRAMEWORK
