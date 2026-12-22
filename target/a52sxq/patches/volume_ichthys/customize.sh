# See module.prop. OFF by default: the overlay ships disabled and only the switch in K4_UN1CA Settings > UI settings
# (settings.sh, sourced from target/a52sxq/post_mods.sh) enables it; while it is disabled the hooks hand everything to
# One UI unchanged.
#
# What this is: IchthysOS's One UI volume slider as CODE, not a re-skin of One UI 9's panel. The IchthysOS sources
# (~/git/android/frameworks/base/packages/SystemUI/src/com/android/systemui/volume/dialog/: VolumeDialog.kt,
# ui/binder/VolumeDialogViewBinder.kt, sliders/ui/VolumeDialogSliders(ViewBinder).kt, VolumeDialogSliderViewBinder.kt,
# OneUiVolumeSlider.kt, VolumeDialogOverscrollViewBinder.kt, the view models and interactors, OneUiExpandState.kt,
# res/layout/volume_dialog*.xml, res/drawable/oneui_volume_ic_*.xml) are translated to plain Java Views in
# src/com/android/systemui/volume/oneui (Samsung's Compose libraries are R8-rewritten, so the Compose code is ported
# to Views with Compose's own sizing, drawing order, gesture detectors and springs), built to smali/ by src/build.sh
# and installed in a dex of their own. The dialog is its own window (TYPE_VOLUME_OVERLAY), driven by One UI's
# VolumeDialogController through a VolumeDialogController.Callbacks of its own, writing back through the same
# controller (setStreamVolume / setActiveStream / notifyVisible / userActivity).
#
# Hooks (smali, One UI 9 SystemUI, smali_classes4 on this drop), each ABORTs the build when its anchor changed:
#   SamsungVolumeDialogImpl.init(I, VolumeDialog$Callback)  right after One UI registers its controller callbacks:
#                                                            OneUiVolume.init(this) builds the port's plugin graph
#   SamsungVolumeDialogImpl$callbacks$1.onShowRequested     first: OneUiVolume.onShowRequested(this$0, reason,
#                                                            keyguardLocked, lockTask) - true = the IchthysOS dialog
#                                                            took the show (or One UI's own gate says nothing shows),
#                                                            One UI's ACTION_PANEL_SHOW is skipped; false = stock
#   SamsungVolumeDialogImpl$callbacks$1.onPlaySound(IZ / IZI) first: OneUiVolume.onPlaySound(stream, fromKey) - the
#                                                            volume-key tone follows the IchthysOS dialog's visibility
#                                                            (One UI plays it from its store only while its own panel
#                                                            shows); -1 = no tone, else the isFromKey passed on
# Everything else of One UI keeps running: its store, the safety / CSD / limiter warning dialogs (VolumePanelView),
# the AOD volume panel and VolumeStar plugins (OneUiVolume hands those shows back), the QS volume bar.
#
# Switch: the runtime resource overlay com.android.systemui.theme.oneui6volume (product/overlay/OneUi6Volume, mutable,
# disabled by default; the package of the earlier re-skin, so an enabled switch stays enabled across the update). It
# now overlays a single value: volume_panel_shadow_padding (One UI 9: 15 dp, referenced by no layout and no code) =
# 36 dp; OneUiVolume.isOn() reads it. A change is a CONFIG_ASSETS_PATHS configuration change; the next show uses it.
OVERLAY_PACKAGE="com.android.systemui.theme.oneui6volume"
OVERLAY_DIR="overlay/OneUi6Volume"
OVERLAY_APK="$OVERLAY_DIR/OneUi6Volume.apk"
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "volume_ichthys: failed to decode $SYSTEMUI"

LOG "- IchthysOS One UI volume slider (code port) + the $OVERLAY_PACKAGE switch overlay"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" "$APKTOOL_DIR/product/$OVERLAY_APK" "$OVERLAY_PACKAGE" \
    "$(GET_PROP "system" "ro.build.version.incremental")" "$(GET_PROP "system" "ro.build.version.sdk")" \
    "$(GET_PROP "system" "ro.build.version.release")" "$SRC_DIR/target/a52sxq/patches/volume_ichthys" \
    << 'PYEOF' || ABORT "volume_ichthys: failed to install the IchthysOS volume slider"
import glob, os, re, shutil, sys
sui, out, package, tag, sdk, release, patch = sys.argv[1:8]
assert tag and sdk.isdigit() and release, (tag, sdk, release)
MARK = "# volume_ichthys"
HELPER_PKG = "com/android/systemui/volume/oneui"
HELPER = "L" + HELPER_PKG + "/OneUiVolume;"
VDC = "Lcom/android/systemui/plugins/VolumeDialogController"
SVDI = "com/android/systemui/volume/SamsungVolumeDialogImpl"
CB = SVDI + "$callbacks$1"
SENTINEL = ("volume_panel_shadow_padding", "15.0dp", "36.0dp")

def one(path):
    hits = glob.glob(sui + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def read(path):
    return open(one(path)).read()

def method(s, sig):
    """(start of body, end) of the method whose .method line ends with sig"""
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())

def need(s, what, *needles):
    for n in needles:
        assert n in s, (what, n)

# ---- what the helper links against (src/stubs mirrors exactly these) ---------------------------------------------------
c = read("com/android/systemui/plugins/VolumeDialogController.smali")
for sig in ("addCallback(%s$Callbacks;Landroid/os/Handler;)V" % VDC, "removeCallback(%s$Callbacks;)V" % VDC, "getState()V",
            "notifyVisible(Z)V", "userActivity()V", "setActiveStream(IZ)V", "setStreamVolume(IIZ)V", "setRingerMode(IZ)V",
            "setStreamVolumeDualAudio(IILjava/lang/String;)V", "isVolumeStarEnabled()Z"):
    assert re.search(r"^\.method public abstract " + re.escape(sig) + "$", c, re.M), "VolumeDialogController." + sig
cb = read("com/android/systemui/plugins/VolumeDialogController$Callbacks.smali")
ABSTRACT = {"onAccessibilityModeChanged(Ljava/lang/Boolean;)V", "onCaptionComponentStateChanged(Ljava/lang/Boolean;Ljava/lang/Boolean;)V",
            "onCaptionEnabledStateChanged(Ljava/lang/Boolean;Ljava/lang/Boolean;)V", "onConfigurationChanged()V",
            "onDismissRequested(I)V", "onLayoutDirectionChanged(I)V", "onScreenOff()V", "onShowCsdWarning(II)V",
            "onShowRequested(IZI)V", "onShowSafetyWarning(I)V", "onShowSilentHint()V", "onShowVibrateHint()V",
            "onStateChanged(%s$State;)V" % VDC, "onVolumeChangedFromKey()V"}
have = set(re.findall(r"^\.method public abstract (\S+)$", cb, re.M))
assert have == ABSTRACT, ("VolumeDialogController$Callbacks abstract methods changed", sorted(have ^ ABSTRACT))
for sig in ("onKeyEvent(ZZ)V", "onPlaySound(IZ)V", "onPlaySound(IZI)V", "onShowVolumeLimiterToast()V"):
    assert re.search(r"^\.method public " + re.escape(sig) + "$", cb, re.M), "Callbacks default " + sig
st = read("com/android/systemui/plugins/VolumeDialogController$State.smali")
for f in ("activeStream:I", "aodEnabled:Z", "disallowAlarms:Z", "disallowMedia:Z", "disallowRinger:Z", "disallowSystem:Z",
          "remoteMic:Z", "fixedSCOVolume:Z", "dualAudio:Z", "ringerModeExternal:I", "ringerModeInternal:I", "zenMode:I"):
    assert ("\n.field public " + f + "\n") in st, "State." + f
assert "\n.field public final states:Landroid/util/SparseArray;\n" in st, "State.states"
ss = read("com/android/systemui/plugins/VolumeDialogController$StreamState.smali")
for f in ("dynamic:Z", "level:I", "levelMax:I", "levelMin:I", "muteSupported:Z", "muted:Z", "name:I",
          "bluetoothDeviceAddress:Ljava/lang/String;", "bluetoothDeviceName:Ljava/lang/String;", "remoteFixedVolume:Z",
          "remoteLabel:Ljava/lang/String;", "routedToBluetooth:Z"):
    assert ("\n.field public " + f + "\n") in ss, "StreamState." + f
need(read(SVDI + ".smali"), "SamsungVolumeDialogImpl",
     "\n.field public final volumeController:%s;\n" % VDC,
     "\n.field public final volumePanel:Lcom/android/systemui/volume/VolumePanelImpl;\n")
need(read("com/android/systemui/volume/VolumePanelImpl.smali"), "VolumePanelImpl",
     "\n.field public final infraMediator:Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;\n",
     "\n.field public final store:Lcom/android/systemui/volume/store/VolumePanelStore;\n")
need(read("com/android/systemui/volume/store/VolumePanelStore.smali"), "VolumePanelStore",
     "\n.field public currentState:Lcom/samsung/systemui/splugins/volume/VolumePanelState;\n")
infra = read("com/samsung/systemui/splugins/volume/VolumeInfraMediator.smali")
for sig in ("isSmartView()Z", "isSupportTvVolumeSync()Z"):
    assert re.search(r"^\.method public abstract " + re.escape(sig) + "$", infra, re.M), "VolumeInfraMediator." + sig
vps = read("com/samsung/systemui/splugins/volume/VolumePanelState.smali")
for sig in ("isAllSoundOff()Z", "isMultiSoundBt()Z", "isAnimating()Z", "isQpVolumeBarEnabled()Z", "isShowingVolumeSafetyWarningDialog()Z"):
    assert re.search(r"^\.method public final " + re.escape(sig) + "$", vps, re.M), "VolumePanelState." + sig
assert re.search(r"^\.method public static isAnyOpenNow\(\)Z$", read("com/android/systemui/volume/UiCombinedState.smali"), re.M), \
    "UiCombinedState.isAnyOpenNow"
assert re.search(r"^\.field public static final VOLUME_PARTIAL_BLUR:Z$", read("com/android/systemui/BasicRune.smali"), re.M), \
    "BasicRune.VOLUME_PARTIAL_BLUR"
dep = read("com/android/systemui/Dependency.smali")
need(dep, "Dependency", "\n.field public static sDependency:Lcom/android/systemui/Dependency;\n",
     "getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;")
assert re.search(r"^\.method public isReduceTransparencyEnabled\(\)Z$", read("com/android/systemui/util/SettingsHelper.smali"), re.M), \
    "SettingsHelper.isReduceTransparencyEnabled"
assert not glob.glob(sui + "/smali*/com/android/systemui/volume/oneui6"), "helper classes of the earlier re-skin in this tree"

# resources: the dialog theme, its title string, the sentinel (default configuration only)
assert '<style name="Theme.SystemUI.Dialog.Volume" parent="@style/Theme.SystemUI.Dialog">' in open(sui + "/res/values/styles.xml").read(), \
    "Theme.SystemUI.Dialog.Volume"
assert '<string name="volume_dialog_title">%s volume controls</string>' in open(sui + "/res/values/strings.xml").read(), \
    "volume_dialog_title"
pub = open(sui + "/res/values/public.xml").read()
# An RRO maps matching resource names to its target. Keep the package label local.
label = "a52sxq_oneui6_volume_overlay_label"
assert label not in pub, "overlay label collides with a target resource"
assert ('<public type="dimen" name="%s" id=' % SENTINEL[0]) in pub, "sentinel dimen"
defs = [f for f in glob.glob(sui + "/res/values*/dimens.xml") if '<dimen name="%s">' % SENTINEL[0] in open(f).read()]
assert defs == [sui + "/res/values/dimens.xml"], ("sentinel dimen configurations", defs)
assert ('<dimen name="%s">%s</dimen>' % SENTINEL[:2]) in open(defs[0]).read(), "sentinel dimen value"
# overlaying it must change nothing of One UI: no resource and no code of SystemUI uses it
sid = re.search(r'<public type="dimen" name="%s" id="(0x[0-9a-f]{8})"' % SENTINEL[0], pub)
assert sid, "sentinel dimen id"
ref = "@dimen/" + SENTINEL[0]
users = [f for f in glob.glob(sui + "/res/*/*.xml") if ref + "<" in open(f).read() or ref + '"' in open(f).read()]
assert not users, ("sentinel dimen used by SystemUI resources", users)
import subprocess
g = subprocess.run(["grep", "-rlF", "--include=*.smali", "-e", sid.group(1), "-e", "R$dimen;->%s:" % SENTINEL[0]]
                   + glob.glob(sui + "/smali*"), stdout=subprocess.PIPE, universal_newlines=True)
assert g.returncode == 1, ("sentinel dimen used by SystemUI code", g.returncode, g.stdout.split())

# the helper itself: what customize.sh calls, and nothing of the stubs shipped
src = os.path.join(patch, "smali", HELPER_PKG)
assert os.path.isdir(src) and os.listdir(os.path.join(patch, "smali")) == ["com"], "helper smali (src/build.sh)"
h = open(os.path.join(src, "OneUiVolume.smali")).read()
for sig in ("init(Ljava/lang/Object;)V", "onShowRequested(Ljava/lang/Object;IZI)Z", "onPlaySound(IZ)I"):
    assert (".method public static " + sig) in h, "OneUiVolume." + sig
assert ('"%s"' % SENTINEL[0]) in h, "OneUiVolume sentinel name"

# ---- hooks -------------------------------------------------------------------------------------------------------------
def hook_init(s):
    if MARK in s:
        return None
    a, b = method(s, "init(ILcom/android/systemui/plugins/VolumeDialog$Callback;)V")
    body = s[a:b]
    add = "    invoke-interface {p2, v0, p1}, %s;->addCallback(%s$Callbacks;Landroid/os/Handler;)V\n" % (VDC, VDC)
    assert body.count(add) == 1, "SamsungVolumeDialogImpl.init: controller addCallback"
    before = body[:body.index(add)]
    assert not re.search(r"^\s+(?:iget-object|move-object(?:/from16)?|move-result-object|new-instance|const[^\s]*|check-cast|sget-object) p0\b",
                         before, re.M), "SamsungVolumeDialogImpl.init: p0 is not this at the hook"
    assert ("    iget-object p2, p0, L%s;->volumeController:%s;\n" % (SVDI, VDC)) in before, "init: p2 = volumeController"
    new = body.replace(add, add + "\n    %s: the IchthysOS volume dialog\n    invoke-static {p0}, %s->init(Ljava/lang/Object;)V\n" % (MARK, HELPER), 1)
    return s[:a] + new + s[b:]

def hook_show(s):
    a, b = method(s, "onShowRequested(IZI)V")
    body = s[a:b]
    if MARK in body:
        return None
    assert body.startswith("    .locals 0\n"), "onShowRequested registers"
    assert "ACTION_PANEL_SHOW:Lcom/samsung/systemui/splugins/volume/VolumePanelAction$ActionType;" in body, "onShowRequested: ACTION_PANEL_SHOW"
    new = ("    .locals 1\n\n    %s: the IchthysOS dialog takes the show (true) or leaves it to One UI\n"
           "    iget-object v0, p0, L%s;->this$0:L%s;\n\n"
           "    invoke-static {v0, p1, p2, p3}, %s->onShowRequested(Ljava/lang/Object;IZI)Z\n\n"
           "    move-result v0\n\n    if-eqz v0, :volume_ichthys_stock\n\n    return-void\n\n    :volume_ichthys_stock\n"
           % (MARK, CB, SVDI, HELPER)) + body[len("    .locals 0\n"):]
    return s[:a] + new + s[b:]

def hook_sound(s, sig):
    a, b = method(s, sig)
    body = s[a:b]
    if MARK in body:
        return None
    assert body.startswith("    .locals 2\n"), sig + " registers"
    assert "ACTION_PLAY_SOUND_ON" in body and "->isFromKey(Z)" in body, sig + ": PLAY_SOUND_ON isFromKey"
    new = ("    .locals 2\n\n    %s: the volume-key tone follows the IchthysOS dialog\n"
           "    invoke-static {p1, p2}, %s->onPlaySound(IZ)I\n\n    move-result v0\n\n"
           "    if-gez v0, :volume_ichthys_sound\n\n    return-void\n\n    :volume_ichthys_sound\n"
           "    if-eqz v0, :volume_ichthys_not_key\n\n    const/4 p2, 0x1\n\n    goto :volume_ichthys_sound_go\n\n"
           "    :volume_ichthys_not_key\n    const/4 p2, 0x0\n\n    :volume_ichthys_sound_go\n"
           % (MARK, HELPER)) + body[len("    .locals 2\n"):]
    return s[:a] + new + s[b:]

svdi = read(SVDI + ".smali")
cbs = read(CB + ".smali")
assert "\n.field public final synthetic this$0:L%s;\n" % SVDI in cbs, "callbacks this$0"
svdi_new = hook_init(svdi)
cbs_new = cbs
for f in (hook_show, lambda t: hook_sound(t, "onPlaySound(IZ)V"), lambda t: hook_sound(t, "onPlaySound(IZI)V")):
    r = f(cbs_new)
    if r is not None:
        cbs_new = r
assert (svdi_new is None) == (cbs_new == cbs), "hooks half present (an older run of this patch?)"
# every anchor held: from here on files are written

if svdi_new is not None:
    open(one(SVDI + ".smali"), "w").write(svdi_new)
    open(one(CB + ".smali"), "w").write(cbs_new)
print("  - hooks: SamsungVolumeDialogImpl.init, $callbacks$1.onShowRequested / onPlaySound x2%s"
      % ("" if svdi_new is not None else " (already present)"))

old = glob.glob(sui + "/smali*/" + HELPER_PKG)
nums = sorted(int(os.path.basename(d)[len("smali_classes"):]) for d in glob.glob(sui + "/smali_classes*")
              if re.fullmatch(r"smali_classes\d+", os.path.basename(d)))
assert nums and nums == list(range(2, nums[-1] + 1)), ("smali_classesN directories", nums)
if old:
    assert len(old) == 1, old
    dexroot = old[0][:-len(HELPER_PKG) - 1]
    shutil.rmtree(old[0])
else:
    dexroot = "%s/smali_classes%d" % (sui, nums[-1] + 1)
    assert not os.path.exists(dexroot), dexroot
shutil.copytree(src, os.path.join(dexroot, HELPER_PKG))
print("  - %d helper classes -> %s" % (len(os.listdir(src)), os.path.relpath(dexroot, sui)))

# ---- the switch overlay: one target dimension and local labels -------------------------------------------------------------------------------
labels = {
    "": "One UI volume slider",
    "-ar": "شريط تمرير درجة الصوت في One UI",
    "-de": "One UI-Lautstärkeregler",
    "-es": "Barra de volumen de One UI",
    "-fr": "Curseur de volume One UI",
    "-ja": "One UIの音量調整バー",
    "-ru": "Ползунок громкости One UI",
    "-tr": "One UI ses kaydırıcısı",
}
files = {
    "apktool.yml": """\
version: v3.0.3-8-c0886b27-SNAPSHOT
apkFileName: %(apk)s
usesFramework:
  ids:
  - 1
  tag: %(tag)s
sdkInfo:
  minSdkVersion: %(sdk)s
  targetSdkVersion: %(sdk)s
versionInfo:
  versionCode: 1
  versionName: 1.0
resourcesInfo:
  packageId: 127
  compactEntries: false
  keepRawValues: false
doNotCompress:
- arsc
""" % dict(apk=os.path.basename(out), tag=tag, sdk=sdk),
    "AndroidManifest.xml": """\
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:compileSdkVersion="%(sdk)s" android:compileSdkVersionCodename="%(release)s" package="%(package)s" platformBuildVersionCode="%(sdk)s" platformBuildVersionName="%(release)s">
    <application android:hasCode="false" android:label="@string/%(label)s"/>
    <overlay android:targetPackage="com.android.systemui"/>
</manifest>
""" % dict(sdk=sdk, release=release, package=package, label=label),
    "res/values/dimens.xml": '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <dimen name="%s">%s</dimen>\n</resources>\n'
                             % (SENTINEL[0], SENTINEL[2]),
}
for suffix, title in labels.items():
    files["res/values%s/strings.xml" % suffix] = (
        '<resources>\n    <string name="%s">%s</string>\n</resources>\n' % (label, title))
changed = False
for rel, text in files.items():
    p = os.path.join(out, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    if not (os.path.exists(p) and open(p).read() == text):
        open(p, "w").write(text)
        changed = True
# scripts/apktool.sh copies original/META-INF into the build; a new package has none
os.makedirs(os.path.join(out, "original", "META-INF"), exist_ok=True)
for rel in [os.path.relpath(os.path.join(d, f), out) for d, _, fs in os.walk(os.path.join(out, "res")) for f in fs]:
    if rel not in files:   # sources of the earlier re-skin
        os.remove(os.path.join(out, rel))
        changed = True
for d, _, _ in sorted(os.walk(os.path.join(out, "res")), reverse=True):
    if not os.listdir(d):
        os.rmdir(d)
have = sorted(os.path.relpath(os.path.join(d, f), out) for d, _, fs in os.walk(os.path.join(out, "res")) for f in fs)
assert have == sorted(rel for rel in files if rel.startswith("res/")), ("unexpected files in the overlay sources", have)
print("  - %s: sentinel %s = %s%s" % (package, SENTINEL[0], SENTINEL[2], "" if changed else " (already present)"))
PYEOF

SET_METADATA "product" "$OVERLAY_DIR" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "product" "$OVERLAY_APK" 0 0 644 "u:object_r:system_file:s0"

# One UI only installs system-partition packages named in /system/etc/sysconfig/allowed-system-preload-apps.xml
# (see pure_black_theme: without the entry the overlay is never installed and the switch stays hidden)
PRELOAD_ALLOWLIST="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
if [ -f "$PRELOAD_ALLOWLIST" ]; then
    if grep -q "<allowed-system-preload package=\"$OVERLAY_PACKAGE\"" "$PRELOAD_ALLOWLIST"; then
        LOG "- $OVERLAY_PACKAGE is already an allowed system preload package"
    else
        [ "$(grep -c "^</config>" "$PRELOAD_ALLOWLIST")" = "1" ] || ABORT "volume_ichthys: unexpected ${PRELOAD_ALLOWLIST//$WORK_DIR/} layout"
        LOG "- Allowing $OVERLAY_PACKAGE as a system preload package"
        EVAL "sed -i \"s|^</config>|    <allowed-system-preload package=\\\"$OVERLAY_PACKAGE\\\"/>\n</config>|\" \"$PRELOAD_ALLOWLIST\""
        grep -q "<allowed-system-preload package=\"$OVERLAY_PACKAGE\"" "$PRELOAD_ALLOWLIST" || ABORT "volume_ichthys: failed to patch ${PRELOAD_ALLOWLIST//$WORK_DIR/}"
    fi
else
    LOG "- No allowed-system-preload-apps.xml in this source, nothing to allow"
fi
unset OVERLAY_PACKAGE OVERLAY_DIR OVERLAY_APK SYSTEMUI PRELOAD_ALLOWLIST
