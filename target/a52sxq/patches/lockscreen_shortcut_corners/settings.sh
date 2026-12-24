# K4_UN1CA Settings > UI settings > "Lock screen shortcuts near the corners": the switch for this patch (customize.sh).
# Sourced from target/a52sxq/post_mods.sh: sec_ext_ui_settings.xml only exists once unica/mods/settings has run, and the
# target patches run before the mods (as volume_ichthys/settings.sh). Controller: settings/src, built by build.sh.
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "lockscreen_shortcut_corners: SecSettings is not decoded (unica/mods/settings did not run?)"
LOG "- Lock screen shortcut position switch in UN1CA UI settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/lockscreen_shortcut_corners/settings/smali" << 'PYEOF' || ABORT "Failed to add the lock screen shortcut position switch"
import glob, os, re, sys
root, src = sys.argv[1:3]
CLS = "com/samsung/android/settings/extended/ui/LockShortcutCornersController"
KEY = "sec_ext_lock_shortcut_corners"
STRINGS = (
    ("sec_ext_lock_shortcut_corners_title", "Lock screen shortcuts near the corners"),
    ("sec_ext_lock_shortcut_corners_summary", "Moves the two buttons at the bottom of the lock screen, such as Phone and Camera, closer to the corners. Turn off for the Samsung position"),
)
ROW = ('    <SecSwitchPreference android:title="@string/sec_ext_lock_shortcut_corners_title" android:key="%s" '
       'android:summary="@string/sec_ext_lock_shortcut_corners_summary" settings:controller="%s" />\n') % (KEY, CLS.replace("/", "."))

def find(desc):
    hits = glob.glob(glob.escape(root) + "/smali*/" + desc + ".smali")
    assert len(hits) == 1, (desc, hits)
    return open(hits[0]).read()

h = open(src + "/" + CLS + ".smali").read()
assert ".class public L%s;\n.super Lcom/android/settings/core/TogglePreferenceController;\n" % CLS in h and h.count('"%s"' % KEY) == 2, "controller source"
# what the class relies on
t = find("com/android/settings/core/TogglePreferenceController")
assert "\n.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V\n" in t, "TogglePreferenceController constructor"
for sig in ("isChecked()Z", "setChecked(Z)Z"):
    assert re.search(r"^\.method public abstract %s$" % re.escape(sig), t, re.M), "TogglePreferenceController." + sig
assert re.search(r"^\.method public (?!final)[^\n]*getAvailabilityStatus\(\)I$", t, re.M) or "getAvailabilityStatus()I" not in t, \
    "TogglePreferenceController.getAvailabilityStatus is final"
assert re.search(r"^\.field protected (final )?mContext:Landroid/content/Context;$",
                 find("com/android/settingslib/core/AbstractPreferenceController"), re.M), "AbstractPreferenceController.mContext"
assert "\n.method public static isOwner(Landroid/content/Context;)Z\n" in find("com/samsung/android/settings/extended/OwnerOnly"), "OwnerOnly.isOwner"
assert "\n.method public static write(Landroid/content/Context;Ljava/lang/String;I)Z\n" in \
    find("com/samsung/android/settings/extended/ProfileSwitch"), "ProfileSwitch.write"

xf = root + "/res/xml/sec_ext_ui_settings.xml"
x = open(xf).read()
assert 'xmlns:settings="http://schemas.android.com/apk/res-auto"' in x, "settings namespace"
assert x.count("</PreferenceScreen>") == 1, "sec_ext_ui_settings.xml layout"
sf = root + "/res/values/strings.xml"
s = open(sf).read()
assert s.count("</resources>") == 1, "strings.xml layout"
for name, text in STRINGS:
    want = '    <string name="%s">%s</string>\n' % (name, text)
    if '<string name="%s">' % name in s:
        assert want.strip() in s, "%s already exists with other content" % name
    else:
        s = s.replace("</resources>", want + "</resources>")
if 'android:key="%s"' % KEY not in x:
    x = x.replace("</PreferenceScreen>", ROW + "</PreferenceScreen>")
assert x.count('android:key="%s"' % KEY) == 1 and x.count('settings:controller="%s"' % CLS.replace("/", ".")) == 1, "sec_ext_ui_settings.xml"
dirs = sorted((d for d in glob.glob(glob.escape(root) + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
dst = dirs[-1] + "/" + CLS + ".smali"
stale = [f for f in glob.glob(glob.escape(root) + "/smali*/" + CLS + ".smali") if f != dst]
assert not stale, stale
# every anchor held: from here on files are written
os.makedirs(os.path.dirname(dst), exist_ok=True)
open(dst, "w").write(h)
open(sf, "w").write(s)
open(xf, "w").write(x)
print("  - switch in sec_ext_ui_settings.xml, controller in " + os.path.basename(dirs[-1]))
PYEOF
unset SECSETTINGS
