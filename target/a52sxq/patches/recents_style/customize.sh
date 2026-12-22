# See module.prop. The panel is built in but OFF by default: it only shows while persist.sys.recents_style is "slim"
# (K4_UN1CA Settings > UI settings > Slim recents).
#
# Seam: com.android.systemui.recents.Recents.toggleRecentApps(), the CommandQueue callback every Recents KEY ends in:
#   - the 3-button navigation bar's Recents button (NavigationBar.onRecentsClick -> CommandQueue.toggleRecentApps),
#   - KEYCODE_APP_SWITCH and the accessibility "Recents" action (StatusBarManagerInternal -> CommandQueue).
# Samsung's body: setup check, MultiStarManager.sRecentKeyConsumed (Good Lock MultiStar's long-press Recents, kept in
# front of the hook), then OverviewProxyRecentsImpl -> the launcher proxy (One UI Home's recents). The hook sits right
# before that last step: SlimRecents.toggle(this) true = return, false (switch off, or the
# panel has thrown once in this process; each logged under tag SlimRecents) = Samsung's code, untouched.
# Thread: CommandQueue.toggleRecentApps runs the callbacks on Dependency.NAVBAR_BG_HANDLER while
# BasicRune.NAVBAR_PERFORMANCE_TUNING is set (it is on this drop), NOT on the main looper as in AOSP; SlimRecents
# decides on the calling thread and posts the panel to the main thread, so either path works.
# NOT covered, by design: the gesture-navigation swipe up and hold (One UI Home's own input consumer, never reaches
# SystemUI), Alt+Tab (showRecentApps, unhooked), the launcher's own entry points (Good Lock Home Up task changer).
#
# Recents.smali lives in smali_classes3, which is at the 64K reference limit on this drop (see qs_ichthys_style), so it
# moves into the panel's own dex together with the panel classes (smali/, generated from src/ by src/build.sh).
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "recents_style: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" "$SRC_DIR/target/a52sxq/patches/recents_style" << 'PYEOF' || ABORT "recents_style: smali patch failed"
import glob, os, re, shutil, sys
root, patch = sys.argv[1], sys.argv[2]
helpers = patch + "/smali"
MARK = "# recents_style"
SUI = "com/android/systemui/"
PKG = SUI + "recents/slim"
RECENTS = "L" + SUI + "recents/Recents;"
SLIM = "L" + PKG + "/SlimRecents;"
CQ = "L" + SUI + "statusbar/CommandQueue;"

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def has(path, *needles):
    s = open(one(path)).read()
    for n in needles:
        assert n in s, (path, n)
    return s

def method(s, sig):
    """(start, end) of the body of the method whose .method line ends with sig"""
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())

# --- everything the panel classes link against (src/stubs mirrors exactly these) ---------------------------------------
has(SUI + "recents/Recents.smali", ".class public " + RECENTS, ".implements " + CQ[:-1] + "$Callbacks;",
    ".field public final mContext:Landroid/content/Context;")
has(SUI + "shared/system/ActivityManagerWrapper.smali",
    ".method public static getTaskThumbnail(I)L" + SUI + "shared/recents/model/ThumbnailData;",
    ".method public static removeTask(I)V")
has(SUI + "shared/recents/model/ThumbnailData.smali", ".field public final thumbnail:Landroid/graphics/Bitmap;",
    # by reflection (SlimTasks.thumbnail, the any-resolution fallback); a miss there only costs that fallback
    ".method public static final fromSnapshot(Landroid/window/TaskSnapshot;)L" + SUI + "shared/recents/model/ThumbnailData;")
# the permissions SlimTasks, SlimMedia and the panel window rely on
manifest = open(root + "/AndroidManifest.xml").read()
for perm in ("REAL_GET_TASKS", "REMOVE_TASKS", "START_TASKS_FROM_RECENTS", "MANAGE_ACTIVITY_TASKS",
             "INTERNAL_SYSTEM_WINDOW", "READ_FRAME_BUFFER", "MEDIA_CONTENT_CONTROL", "WRITE_SETTINGS",
             "QUERY_ALL_PACKAGES"):
    assert '<uses-permission android:name="android.permission.%s"/>' % perm in manifest, "SystemUI lacks " + perm
# force stop (RecentController.killAppLongClick): SystemUI does not request FORCE_STOP_PACKAGES on this drop; its
# privapp allowlist (com.android.systemui.xml, checked by the shell part below) already grants it, so request it.
FORCE = '<uses-permission android:name="android.permission.FORCE_STOP_PACKAGES"/>'
if FORCE not in manifest:
    i = manifest.index("<uses-permission ")
    manifest = manifest[:i] + FORCE + "\n    " + manifest[i:]
    open(root + "/AndroidManifest.xml", "w").write(manifest)
    print("  - manifest: FORCE_STOP_PACKAGES requested")
assert manifest.count(FORCE) == 1

# --- the One UI members SlimSystem reaches by reflection (split screen, screen pinning) -----------------------------
has(SUI + "recents/Recents.smali", ".field public final mImpl:L" + SUI + "recents/RecentsImplementation;")
has(SUI + "recents/OverviewProxyRecentsImpl.smali",
    ".field public final mLauncherProxyService:L" + SUI + "LauncherProxyService;")
has(SUI + "LauncherProxyService.smali",
    ".field public final mSamsungScreenPinningRequest:L" + SUI + "popup/SamsungScreenPinningRequest;")
has(SUI + "popup/SamsungScreenPinningRequest.smali", ".method public showPrompt(IZLjava/lang/String;)V")
MS = "com/samsung/android/systemui/multistar/"
has(MS + "MultiStarManager.smali", ".field public static final sInstance:L" + MS + "MultiStarManager$1;",
    ".field public mMultiStarSystemFacade:L" + MS + "MultiStarSystemProxyImpl;")
has(MS + "MultiStarManager$1.smali", ".super Landroid/util/Singleton;")
has(MS + "MultiStarSystemProxyImpl.smali", ".field public final mSplitScreen:Lcom/android/wm/shell/splitscreen/SplitScreen;")
has(SUI + "wmshell/WMShell.smali", "iput-object v1, v0, L" + MS + "MultiStarManager;->mMultiStarSystemFacade:L" + MS
    + "MultiStarSystemProxyImpl;")
SS = "com/android/wm/shell/splitscreen/SplitScreenController"
has(SS + "$SplitScreenImpl.smali", ".implements Lcom/android/wm/shell/splitscreen/SplitScreen;",
    ".field public final synthetic this$0:L" + SS + ";")
has(SS + ".smali", ".method public final startTasks(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;)V",
    ".field public final mMainExecutor:Lcom/android/wm/shell/common/ShellExecutor;")
has("com/android/wm/shell/common/ShellExecutor.smali", ".implements Ljava/util/concurrent/Executor;")

# --- the original's drawables and launch animations (res/, copies of frameworks/opt/slimrecent/res) ----------------
pub = open(root + "/res/values/public.xml").read()
for kind in ("drawable", "anim"):
    for f in sorted(glob.glob(patch + "/res/" + kind + "/*.xml")):
        name = os.path.basename(f)
        assert name.startswith("slim_recents_"), name
        dst = os.path.join(root, "res", kind, name)
        want = open(f).read()
        if os.path.exists(dst):
            assert open(dst).read() == want, "SystemUI already has another res/%s/%s" % (kind, name)
            continue
        assert '<public type="%s" name="%s"' % (kind, name[:-4]) not in pub, "SystemUI already has %s/%s" % (kind, name)
        open(dst, "w").write(want)
    print("  - res/%s: %d slim_recents_* files" % (kind, len(glob.glob(patch + "/res/" + kind + "/*.xml"))))
# the windows' animation styles (windowAnimations: the window manager slides the panel, not SystemUI's main thread)
styles_path = root + "/res/values/styles.xml"
styles = open(styles_path).read()
ours = re.findall(r'(    <style name="(slim_recents_[a-z_]+)" parent="">\n.*?\n    </style>\n)',
                  open(patch + "/res/values/styles.xml").read(), re.S)
assert len(ours) == 3, "res/values/styles.xml: expected 3 slim_recents_* styles"
added = 0
for block, name in ours:
    for anim in re.findall(r"@anim/(slim_recents_[a-z_]+)<", block):
        assert os.path.exists(os.path.join(root, "res", "anim", anim + ".xml")), "style %s: missing anim %s" % (name, anim)
    if block in styles:
        continue
    assert ('<style name="%s"' % name) not in styles, "SystemUI already has another style " + name
    assert '<public type="style" name="%s"' % name not in pub, "SystemUI already has style/" + name
    assert styles.rstrip().endswith("</resources>"), "SystemUI styles.xml: no closing </resources>"
    i = styles.rindex("</resources>")
    styles = styles[:i] + block + styles[i:]
    added += 1
if added:
    open(styles_path, "w").write(styles)
print("  - res/values/styles.xml: %d slim_recents_* window animation styles (%d added)" % (len(ours), added))
# the names SlimRes looks up are the files above
res = open(patch + "/src/" + PKG + "/SlimRes.java").read()
for name in re.findall(r'"(slim_recents_[a-z_]+)"', res):
    assert glob.glob(patch + "/res/*/" + name + ".xml") or any(n == name for _, n in ours), \
        "SlimRes names a missing resource: " + name
# the colours SlimTheme reads by name
theme = open(patch + "/src/" + PKG + "/SlimTheme.java").read()
m = re.search(r"static final String\[\] NAMES = \{(.*?)\};", theme, re.S)
assert m, "SlimTheme.NAMES not found"
names = re.findall(r'"([a-z0-9_]+)"', m.group(1))
assert len(names) == 8, names
public = open(root + "/res/values/public.xml").read()
for n in names:
    assert '<public type="color" name="%s" ' % n in public, "SystemUI colour gone: " + n
# the Recents button of the navigation bar still ends in CommandQueue.toggleRecentApps, and that in the callback
nav = [f for f in glob.glob(root + "/smali*/" + SUI + "navigationbar/views/NavigationBar*.smali")
       if "invoke-virtual {p0}, " + CQ + "->toggleRecentApps()V" in open(f).read()]
assert nav, "NavigationBar no longer sends the Recents button through CommandQueue.toggleRecentApps"
has(SUI + "statusbar/CommandQueue$Callbacks.smali", ".method public toggleRecentApps()V")

# --- the hook ----------------------------------------------------------------------------------------------------------
p = one(SUI + "recents/Recents.smali")
s = open(p).read()
a, b = method(s, "public final toggleRecentApps()V")
body = s[a:b]
call = "    invoke-static {p0}, %s->toggle(%s)Z\n" % (SLIM, RECENTS)
if call in body:
    print("  - Recents.toggleRecentApps already hooked")
else:
    assert SLIM not in s, "Recents.smali mentions SlimRecents outside the hook"
    anchor = ("    sget-boolean v0, Lcom/samsung/android/systemui/multistar/MultiStarManager;->sRecentKeyConsumed:Z\n\n"
              "    const/4 v1, 0x0\n\n"
              "    if-nez v0, :cond_3\n\n")
    after = ("    iget-object p0, p0, " + RECENTS + "->mImpl:L" + SUI + "recents/RecentsImplementation;\n\n"
             "    check-cast p0, L" + SUI + "recents/OverviewProxyRecentsImpl;\n")
    assert body.count(anchor) == 1 and body.count(anchor + after) == 1, "Recents.toggleRecentApps changed (anchor)"
    locals_ = re.match(r"    \.locals (\d+)\n", body)
    assert locals_ and int(locals_.group(1)) >= 2, "Recents.toggleRecentApps changed (.locals)"
    # v0 is free after the anchor (the next write to it is a const-string), :goto_0 is the method's plain return
    i = body.index(anchor) + len(anchor)
    uses = [l.strip() for l in body[i:].splitlines() if re.search(r"\bv0\b", l)]
    assert uses and uses[0].startswith("const-string v0,"), "Recents.toggleRecentApps reads v0 after the anchor"
    assert body.count("    :goto_0\n    return-void\n") == 1, "Recents.toggleRecentApps changed (:goto_0)"
    hook = ("    %s: the Slim Recents panel takes the key while persist.sys.recents_style=slim (false = One UI recents)\n"
            "%s\n    move-result v0\n\n    if-nez v0, :goto_0\n\n") % (MARK, call)
    s = s[:a + i] + hook + s[a + i:]
    open(p, "w").write(s)
    print("  - Recents.toggleRecentApps -> SlimRecents.toggle()")

# preloadRecentApps (the Recents button's touch-down: RecentController.preloadRecentApps loads the list there) and start
# (the warm-up once SystemUI has settled): a static call first in each body, p0 only. Both do nothing with the switch off.
for sig, entry in (("public final preloadRecentApps()V", "preload"), ("public final start()V", "started")):
    s = open(p).read()
    a, b = method(s, sig)
    body = s[a:b]
    call = "    invoke-static {p0}, %s->%s(%s)V\n" % (SLIM, entry, RECENTS)
    if call in body:
        print("  - Recents.%s already hooked" % sig.split()[-1])
        continue
    m = re.match(r"    \.locals \d+\n", body)
    assert m, "Recents.%s changed (.locals)" % sig
    hook = "\n    %s: Slim recents %s (nothing while persist.sys.recents_style is not slim)\n%s" % (MARK, entry, call)
    s = s[:a + m.end()] + hook + s[a + m.end():]
    open(p, "w").write(s)
    print("  - Recents.%s -> SlimRecents.%s()" % (sig.split()[-1], entry))

# --- the panel classes: a dex of their own, Recents with them ------------------------------------------------------------
src = os.path.join(helpers, PKG)
names = sorted(os.listdir(src))
for need in ("SlimRecents.smali", "SlimPanel.smali", "SlimCardView.smali", "SlimTasks.smali", "SlimLogic.smali",
             "SlimTheme.smali", "SlimSystem.smali", "SlimRes.smali", "SlimIcons.smali", "SlimMedia.smali",
             "SlimSidebar.smali", "SlimText.smali"):
    assert need in names, need
assert all(n.endswith(".smali") for n in names), names
t = open(os.path.join(src, "SlimRecents.smali")).read()
assert (".method public static toggle(%s)Z" % RECENTS) in t, "SlimRecents entry point"
for entry in ("preload", "started"):
    assert (".method public static %s(%s)V" % (entry, RECENTS)) in t, "SlimRecents." + entry
# the window animation style names SlimLogic hands to SlimRes are the ones spliced into styles.xml above
logic = open(patch + "/src/" + PKG + "/SlimLogic.java").read()
m = re.search(r'static final String WINDOW_LEFT = "([a-z_]+)", WINDOW_RIGHT = "([a-z_]+)",\s*WINDOW_SCALE = "([a-z_]+)";', logic)
assert m and sorted(m.groups()) == sorted(n for _, n in ours), ("SlimLogic.WINDOW_* vs res/values/styles.xml", m and m.groups())
assert '"persist.sys.recents_style"' in open(os.path.join(src, "SlimLogic.smali")).read(), "SlimLogic.PROP"
old = glob.glob(root + "/smali*/" + PKG)
nums = sorted(int(os.path.basename(d)[len("smali_classes"):]) for d in glob.glob(root + "/smali_classes*")
              if re.fullmatch(r"smali_classes\d+", os.path.basename(d)))
assert nums and nums == list(range(2, nums[-1] + 1)), ("smali_classesN directories", nums)
if old:
    assert len(old) == 1, old
    dexroot = old[0][:-len(PKG) - 1]
    shutil.rmtree(old[0])
else:
    dexroot = "%s/smali_classes%d" % (root, nums[-1] + 1)
    assert not os.path.exists(dexroot), dexroot
dst = os.path.join(dexroot, PKG)
shutil.copytree(src, dst)
print("  - %d panel classes -> %s" % (len(names), os.path.relpath(dst, root)))
to = os.path.join(dexroot, SUI + "recents", "Recents.smali")
if os.path.abspath(p) != os.path.abspath(to):
    os.makedirs(os.path.dirname(to), exist_ok=True)
    shutil.move(p, to)
assert os.path.abspath(one(SUI + "recents/Recents.smali")) == os.path.abspath(to), "Recents.smali not moved"
print("  - Recents.smali -> " + os.path.relpath(dexroot, root))
PYEOF
LOG "- Slim Recents panel built in; the Recents button opens it only while persist.sys.recents_style=slim"
unset SYSTEMUI

# The privapp allowlist (ro.control_privapp_permissions=enforce) must grant the FORCE_STOP_PACKAGES requested above,
# or the package manager refuses SystemUI at boot. It does on this drop (AOSP's com.android.systemui.xml); ABORT if not.
PRIVAPP="$WORK_DIR/system/system/system_ext/etc/permissions/com.android.systemui.xml"
[ -f "$PRIVAPP" ] || ABORT "File not found: ${PRIVAPP//$WORK_DIR/}"
python3 - "$PRIVAPP" << 'PYEOF' || ABORT "recents_style: com.android.systemui.xml does not allow FORCE_STOP_PACKAGES"
import re, sys
s = open(sys.argv[1]).read()
m = re.search(r'<privapp-permissions package="com.android.systemui">(.*?)</privapp-permissions>', s, re.S)
assert m and re.search(r'<permission name="android.permission.FORCE_STOP_PACKAGES"\s*/>', m.group(1))
print("  - privapp allowlist grants FORCE_STOP_PACKAGES")
PYEOF
unset PRIVAPP
