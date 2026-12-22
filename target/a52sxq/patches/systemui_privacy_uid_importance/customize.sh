# SystemUI privacy indicator: direct ActivityManager.getUidImportance (see module.prop). No new method references.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "Failed to patch AppOpsPrivacyItemMonitor"
import glob, sys
A = sys.argv[1]
MARK = "# k4 systemui_privacy_uid_importance"
f = glob.glob(A + "/smali*/com/android/systemui/privacy/AppOpsPrivacyItemMonitor.smali")
assert len(f) == 1, f
f = f[0]
s = open(f).read()
if MARK in s:
    print("  - AppOpsPrivacyItemMonitor already patched")
    sys.exit(0)
sig = ".method public final getUidImportance(I)I"
m0 = s.index(sig)
m1 = s.index(".end method", m0)
body = s[m0:m1]
fld = "Lcom/android/systemui/privacy/AppOpsPrivacyItemMonitor;->activityManager:Landroid/app/ActivityManager;"
assert fld in body and "getRunningAppProcesses" in body and "Landroid/app/ActivityManager;->getUidImportance(I)I" in body, "unexpected getUidImportance body"
new = (sig + "\n    .locals 1\n\n    " + MARK + "\n    iget-object v0, p0, " + fld + "\n\n"
       "    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->getUidImportance(I)I\n\n"
       "    move-result p1\n\n    return p1\n")
s = s[:m0] + new + s[m1:]
open(f, "w").write(s)
print("  - AppOpsPrivacyItemMonitor.getUidImportance: direct ActivityManager.getUidImportance")
PYEOF
