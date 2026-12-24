# Lock screen shortcuts nearer the corners, with a switch in Settings (see module.prop, settings.sh). SystemUI takes the
# margins of the two buttons from the face widget plugin when it is loaded and falls back to its own
# keyguard_default_shortcut_{bottom,side}_margin. LockShortcutPosition (src/, smali/) answers in both places:
#   near the corners (default)  the plugin is not asked for the margins of the buttons, and the fallback is 16 / 10 dp;
#   Samsung's position          the plugin is asked, and the fallback is the dimension in the apk, both as in stock.
# The dimensions themselves stay as Samsung ships them.
#   KeyguardShortcutManager.getShortcutBottomMargin              plugin and fallback
#   KeyguardSecBottomAreaView.updateShortcutDimensions           plugin and fallback of the side margin
#   KeyguardSecAffordanceView.setNowBarVisibility (2x),
#   Left/RightShortcutImageCreator                               fallback only: they keep asking the plugin, as before
#   KeyguardSecBottomAreaView.onAttachedToWindow/onDetachedFromWindow   the observer of the setting
#   KeyguardSecBottomAreaView.updateLayout                       new setting or new user: read it, then lay out
# smali_classes3 is a few methods below the 64K reference limit on this drop, so KeyguardSecBottomAreaView moves to the
# last dex, where the helper is.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" "$SRC_DIR/target/a52sxq/patches/lockscreen_shortcut_corners/smali" << 'PYEOF' || ABORT "Failed to move the lock screen shortcuts"
import glob, os, re, sys
A, SRC = sys.argv[1:3]
SB = "com/android/systemui/statusbar/"
HELPER = SB + "phone/LockShortcutPosition"
VIEW = SB + "phone/KeyguardSecBottomAreaView"
KSM = SB + "KeyguardShortcutManager"
FWM = "com/android/systemui/facewidget/plugin/PluginFaceWidgetManager"
PLUGIN = "com/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView"
DIMS = VIEW + "$ConfigurationBasedDimensions"
SIDE, BOTTOM = "0x7e07058f", "0x7e07058e"
def one(name):
    hits = glob.glob(glob.escape(A) + "/smali*/" + glob.escape(name) + ".smali")
    assert len(hits) == 1, (name, hits)
    return hits[0]
def declares(cls, *lines):
    text = open(one(cls)).read()
    for line in lines:
        assert len(re.findall(r"^" + re.escape(line) + r"$", text, re.M)) == 1, (cls, line)

# the two dimensions: the ids in the code and in the helper, and Samsung's values
public = open(A + "/res/values/public.xml").read()
dimens = open(A + "/res/values/dimens.xml").read()
helper = open(SRC + "/" + HELPER + ".smali").read()
for name, rid, dp in (("bottom", BOTTOM, "31.0dp"), ("side", SIDE, "24.0dp")):
    assert public.count('<public type="dimen" name="keyguard_default_shortcut_%s_margin" id="%s" />' % (name, rid)) == 1, name
    assert dimens.count('<dimen name="keyguard_default_shortcut_%s_margin">%s</dimen>' % (name, dp)) == 1, name
assert re.search(r"SIDE_MARGIN:I = %s$" % SIDE, helper, re.M), "side margin id in the helper"
# what the helper uses
declares(FWM, ".field public mFaceWidgetPlugin:L%s;" % PLUGIN)
assert re.search(r"^\.field public (final )?mSysuiContext:Landroid/content/Context;$", open(one(FWM)).read(), re.M), "mSysuiContext"
declares(KSM, ".field public isNowBarVisible:Z", ".method public final getShortcutBottomMargin(Z)I",
         ".method public final getFaceWidgetManager()L%s;" % FWM)
declares(DIMS, ".field public shortcutBottomMargin:I", ".field public shortcutSideMargin:I")
declares(VIEW, ".super Landroid/widget/FrameLayout;", ".field public isKeyguardVisible:Z",
         ".field public final shortcutManager$delegate:Lkotlin/Lazy;", ".method public final updateLayout()V")
declares(PLUGIN, ".method public abstract getKeyguardShortcutSideMargin(Z)F")

out = {}
def patch(cls, method, edits):
    """edits: (stock text, new text, how often) inside one method."""
    path = one(cls)
    text = out.get(path) or open(path).read()
    hits = re.findall(r"^\.method [^\n]*%s\n.*?^\.end method$" % re.escape(method), text, re.M | re.S)
    assert len(hits) == 1, (cls, method, len(hits))
    body = hits[0]
    for old, new, count in edits:
        if new in body and body.count(new) == count and old not in body.replace(new, ""):
            continue            # an earlier run
        assert body.count(old) == count, (cls, method, old, body.count(old))
        body = body.replace(old, new)
    out[path] = text.replace(hits[0], body)
    print("  - %s.%s" % (cls.rsplit("/", 1)[1], method))
def ask_plugin(reg, mgr, sig):
    use = "    if-eqz %s, " % reg
    old = "    iget-object %s, %s, L%s;->mFaceWidgetPlugin:L%s;\n\n" % (reg, mgr, FWM, PLUGIN)
    new = "    invoke-static {%s}, L%s;->plugin(L%s;)L%s;\n\n    move-result-object %s\n\n" % (mgr, HELPER, FWM, PLUGIN, reg)
    return old + use, new + use, 1
def fallback(res, reg, rid=None):
    call = "    invoke-%s {%s, %s}, L%s;->%s(%sI)I\n"
    old = call % ("virtual", res, reg, "android/content/res/Resources", "getDimensionPixelSize", "")
    new = call % ("static", res, reg, HELPER, "px", "Landroid/content/res/Resources;")
    head = "    const %s, %s\n\n" % (reg, rid) if rid else ""
    return head + old, head + new, 1

patch(KSM, "getShortcutBottomMargin(Z)I", (ask_plugin("v0", "p0", ""), fallback("p0", "p1", BOTTOM)))
patch(VIEW, "updateShortcutDimensions(L%s;)V" % DIMS, (ask_plugin("v2", "v1", ""), fallback("v0", "v1", SIDE)))
nowbar = "setNowBarVisibility(Ljava/util/function/Consumer;ZZ)V"
text = open(one(SB + "KeyguardSecAffordanceView")).read()
assert text.count("const v12, %s\n" % SIDE) == 1, "setNowBarVisibility: side margin"
patch(SB + "KeyguardSecAffordanceView", nowbar, (fallback("v9", "v12"), fallback("v10", "v12")))
patch("com/android/systemui/keyguardimage/LeftShortcutImageCreator", "Landroid/graphics/Point;)Landroid/graphics/Bitmap;", (fallback("v1", "v2", SIDE),))
patch("com/android/systemui/keyguardimage/RightShortcutImageCreator", "Landroid/graphics/Point;)Landroid/graphics/Bitmap;", (fallback("v2", "v3", SIDE),))

call = "    invoke-static {p0%s}, L" + HELPER + ";->%s(L" + VIEW + ";%s)V\n\n"
old = "    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V\n\n"
patch(VIEW, "onDetachedFromWindow()V", ((old, call % ("", "detach", "") + old, 1),))
patch(VIEW, "onAttachedToWindow()V", (("    return-void\n", call % ("", "attach", "") + "    return-void\n", 1),))
old = "    invoke-virtual {p0, v1}, L%s;->updateShortcutDimensions(L%s;)V\n" % (VIEW, DIMS)
patch(VIEW, "updateLayout()V", ((old, call % (", v1", "refresh", "L%s;" % DIMS) + old, 1),))
view = one(VIEW)
field = ".field public shortcutPosition:L%s;\n" % HELPER
if field not in out[view]:
    at = ".field public showShortcutsIfPossible:"
    assert out[view].count("\n" + at) == 1, "fields of KeyguardSecBottomAreaView"
    out[view] = out[view].replace("\n" + at, "\n" + field + "\n" + at)
assert out[view].count(field) == 1

# nobody else may use the two dimensions, or a new reader would not follow the switch
for path in glob.glob(glob.escape(A) + "/smali*/**/*.smali", recursive=True):
    if path in out:
        text = out[path]
        assert not re.search(r"const [vp]\d+, (?:%s|%s)\n\n    invoke-virtual" % (SIDE, BOTTOM), text), path
    elif not path.endswith(HELPER + ".smali"):
        text = open(path, errors="replace").read()
        assert SIDE not in text and BOTTOM not in text, "new reader of the shortcut margins: " + path

# every anchor held: from here on files are written
dirs = sorted((d for d in glob.glob(glob.escape(A) + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
stale = glob.glob(glob.escape(A) + "/smali*/" + HELPER + ".smali")
last = stale[0][:-len(HELPER) - 7] if stale else dirs[-1]
assert len(stale) <= 1, stale
os.makedirs(os.path.dirname(last + "/" + HELPER), exist_ok=True)
for path, text in out.items():
    if path == view:
        os.remove(path)
        path = last + "/" + VIEW + ".smali"
    open(path, "w").write(text)
open(last + "/" + HELPER + ".smali", "w").write(helper)
one(VIEW), one(HELPER)
print("  - KeyguardSecBottomAreaView and its setting observer in " + os.path.basename(last))
PYEOF
