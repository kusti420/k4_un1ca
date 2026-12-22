# See module.prop. Adds the K4NowBarGuard helper to SystemUI and two calls into the FaceWidget plugin wrappers; anchored on
# the exact stock instructions, aborts on mismatch, skipped when already applied.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" "$SRC_DIR/target/a52sxq/patches/nowbar_collapse_guard/smali/com/android/systemui/facewidget/plugin/K4NowBarGuard.smali" << 'PYEOF' || ABORT "Failed to add the Now bar collapse guard"
import glob, os, shutil, sys
SUI, HELPER = sys.argv[1], sys.argv[2]
MARK = "# k4 nowbar_collapse_guard"
G = "Lcom/android/systemui/facewidget/plugin/K4NowBarGuard;"

def one(name):
    f = glob.glob(SUI + "/smali*/com/android/systemui/facewidget/plugin/" + name)
    assert len(f) == 1, name
    return f[0]

def method(s, sig):
    assert s.count(sig) == 1, sig
    a = s.index(sig)
    return a, s.index(".end method", a)

mon = one("FaceWidgetKeyguardUpdateMonitorWrapper.smali")
dst = os.path.join(os.path.dirname(mon), "K4NowBarGuard.smali")
shutil.copyfile(HELPER, dst)

s = open(mon).read()
a, b = method(s, ".method public final isFingerprintOptionEnabled()Z\n")
body = s[a:b]
if MARK in body:
    print("  - isFingerprintOptionEnabled: already patched")
else:
    old = "    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->isFingerprintOptionEnabled()Z\n\n    move-result p0\n\n    return p0\n"
    assert body.count(old) == 1, "isFingerprintOptionEnabled body"
    new = old.replace("    return p0\n", "    " + MARK + "\n    invoke-static {p0}, " + G + "->filter(Z)Z\n\n    move-result p0\n\n    return p0\n")
    s = s[:a] + body.replace(old, new) + s[b:]
    open(mon, "w").write(s)
    print("  - isFingerprintOptionEnabled: Now bar collapse guard")

cb = one("FaceWidgetKeyguardStatusCallbackWrapper.smali")
s = open(cb).read()
a, b = method(s, ".method public final setNowBarExpandMode(ZJLandroid/animation/Animator$AnimatorListener;)V\n")
body = s[a:b]
if MARK in body:
    print("  - setNowBarExpandMode: already patched")
else:
    head = ".method public final setNowBarExpandMode(ZJLandroid/animation/Animator$AnimatorListener;)V\n    .locals 2\n\n"
    assert body.startswith(head), "setNowBarExpandMode head"
    body = head + "    " + MARK + "\n    invoke-static {p1}, " + G + "->onExpandMode(Z)V\n\n" + body[len(head):]
    open(cb, "w").write(s[:a] + body + s[b:])
    print("  - setNowBarExpandMode: collapse time recorded")
PYEOF
python3 "$SRC_DIR/target/a52sxq/patches/nowbar_collapse_guard/editor.py" "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" || ABORT "Failed to guard expanded Now Bar editor preview"
