# Lock screen shortcuts nearer the corners (see module.prop). KeyguardShortcutManager.getShortcutBottomMargin and
# KeyguardSecBottomAreaView.updateShortcutDimensions take the margins from the face widget plugin when it is loaded
# and only fall back to SystemUI's keyguard_default_shortcut_{bottom,side}_margin; always use the fallback, and
# shrink it.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "Failed to move the lock screen shortcuts"
import glob, re, sys
A = sys.argv[1]
def one(pattern):
    hits = glob.glob(A + "/smali*/" + pattern)
    assert len(hits) == 1, pattern
    return hits[0]
def patch(path, old, new, what):
    s = open(path).read()
    if new in s and old not in s:
        print("  - %s already patched" % what); return
    assert s.count(old) == 1, what
    open(path, "w").write(s.replace(old, new, 1)); print("  - " + what)
P = "Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;"
old = "    if-eqz v0, :cond_0\n\n    invoke-interface {v0, p1}, " + P + "->getKeyguardShortcutBottomMargin(Z)F"
patch(one("com/android/systemui/statusbar/KeyguardShortcutManager.smali"), old, old.replace("if-eqz v0, :cond_0", "goto :cond_0"),
      "shortcut bottom margin from SystemUI, not the lock screen plugin")
old = "    if-eqz v2, :cond_3\n\n    invoke-interface {v2, v0}, " + P + "->getKeyguardShortcutSideMargin(Z)F"
patch(one("com/android/systemui/statusbar/phone/KeyguardSecBottomAreaView.smali"), old, old.replace("if-eqz v2, :cond_3", "goto :cond_3"),
      "shortcut side margin from SystemUI, not the lock screen plugin")
f = A + "/res/values/dimens.xml"
for name, val in (("keyguard_default_shortcut_bottom_margin", "16.0dp"), ("keyguard_default_shortcut_side_margin", "10.0dp")):
    s = open(f).read()
    s2, n = re.subn(r'(<dimen name="%s">)[^<]+(</dimen>)' % name, r'\g<1>%s\2' % val, s)
    assert n == 1, name
    open(f, "w").write(s2)
print("  - lock screen shortcut margins: 10 dp side, 16 dp bottom")
PYEOF
