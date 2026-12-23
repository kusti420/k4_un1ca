# K4_UN1CA Settings > UI settings > "One UI volume slider (IchthysOS)" switch for the overlay of this patch (customize.sh).
# Sourced from target/a52sxq/post_mods.sh: sec_ext_ui_settings.xml only exists once unica/mods/settings has run, and the
# target patches run before the mods (as qs_ichthys_style/settings.sh). A plain standalone switch: the row is appended
# to the end of the page as it is when this runs, whatever other rows are there or not. Controller:
# settings/OneUi6VolumeController.smali.
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "volume_ichthys: SecSettings is not decoded (unica/mods/settings did not run?)"
[ -d "$APKTOOL_DIR/product/overlay/OneUi6Volume/OneUi6Volume.apk" ] || ABORT "volume_ichthys: the overlay sources are missing (customize.sh did not run?)"
LOG "- One UI volume slider (IchthysOS) switch in UN1CA UI settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/volume_ichthys/settings/OneUi6VolumeController.smali" << 'PYEOF' || ABORT "Failed to add the One UI 6 volume panel switch"
import glob, os, re, sys
root, helper = sys.argv[1], sys.argv[2]
CLS = "com/samsung/android/settings/extended/ui/OneUi6VolumeController"
KEY = "sec_ext_oneui6_volume"
STRINGS = (
    ("sec_ext_oneui6_volume_title", "One UI volume slider (IchthysOS)"),
    ("sec_ext_oneui6_volume_summary", "The One UI volume slider of IchthysOS: slim pill with the current step"),
)
ROW = ('    <SecSwitchPreference android:title="@string/sec_ext_oneui6_volume_title" android:key="%s" '
       'android:summary="@string/sec_ext_oneui6_volume_summary" settings:controller="%s" />\n') % (KEY, CLS.replace("/", "."))

def find(desc):
    hits = [f for d in glob.glob(root + "/smali*") for f in [d + "/" + desc + ".smali"] if os.path.exists(f)]
    assert len(hits) == 1, (desc, hits)
    return open(hits[0]).read()

h = open(helper).read()
assert (".class public L%s;\n.super Lcom/android/settings/core/TogglePreferenceController;\n" % CLS) in h and \
    "\n.implements Ljava/lang/Runnable;\n" in h, "unexpected helper source"
assert '"com.android.systemui.theme.oneui6volume"' in h, "helper overlay package"
# what the class relies on: TogglePreferenceController(Context, String) with overridable availability / isChecked /
# setChecked, no run() of its own, and AbstractPreferenceController.mContext
t = find("com/android/settings/core/TogglePreferenceController")
assert "\n.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V\n" in t, "TogglePreferenceController constructor"
for sig in ("isChecked()Z", "setChecked(Z)Z"):
    assert re.search(r"^\.method public abstract %s$" % re.escape(sig), t, re.M), "TogglePreferenceController." + sig
assert re.search(r"^\.method public (?!final)[^\n]*getAvailabilityStatus\(\)I$", t, re.M) or "getAvailabilityStatus()I" not in t, \
    "TogglePreferenceController.getAvailabilityStatus is final"
assert not re.search(r"^\.method [^\n]*\brun\(\)V$", t, re.M), "TogglePreferenceController now has its own run()"
ctx = find("com/android/settingslib/core/AbstractPreferenceController")
assert re.search(r"^\.field protected (final )?mContext:Landroid/content/Context;$", ctx, re.M), "AbstractPreferenceController.mContext"
find("com/samsung/android/settings/extended/ui/LiveBlurPreferenceController")   # the UN1CA UI settings page is there
assert "\n.method public static isOwner(Landroid/content/Context;)Z\n" in find("com/samsung/android/settings/extended/OwnerOnly"), "OwnerOnly.isOwner"

xf = root + "/res/xml/sec_ext_ui_settings.xml"
x = open(xf).read()
assert 'xmlns:settings="http://schemas.android.com/apk/res-auto"' in x, "settings namespace"
assert x.count("</PreferenceScreen>") == 1, "sec_ext_ui_settings.xml layout"
# every anchor held: from here on files are written

dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
dst = dirs[-1] + "/" + CLS + ".smali"
stale = [f for f in glob.glob(root + "/smali*/" + CLS + ".smali") if f != dst]
assert not stale, stale
os.makedirs(os.path.dirname(dst), exist_ok=True)
open(dst, "w").write(h)

sf = root + "/res/values/strings.xml"
s = open(sf).read()
for name, text in STRINGS:
    want = '    <string name="%s">%s</string>\n' % (name, text)
    if '<string name="%s">' % name in s:
        assert want.strip() in s, "%s already exists with other content" % name
        continue
    assert s.count("</resources>") == 1
    s = s.replace("</resources>", want + "</resources>")
open(sf, "w").write(s)

if 'android:key="%s"' % KEY not in x:
    x = x.replace("</PreferenceScreen>", ROW + "</PreferenceScreen>")
    open(xf, "w").write(x)
x = open(xf).read()
assert x.count('android:key="%s"' % KEY) == 1 and x.count('settings:controller="%s"' % CLS.replace("/", ".")) == 1 \
    and x.count("</PreferenceScreen>") == 1, "sec_ext_ui_settings.xml"
print("  - switch in sec_ext_ui_settings.xml, controller in " + os.path.basename(dirs[-1]))
PYEOF
unset SECSETTINGS
