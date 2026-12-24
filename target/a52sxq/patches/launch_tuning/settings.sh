# K4_UN1CA Settings > System settings > "Stronger RAM compression (zstd)" switch (persist.sys.zram_algorithm, read at boot
# by a52sxq_launch_tuning.rc). Sourced from target/a52sxq/post_mods.sh: sec_ext_system_settings.xml only exists once
# unica/mods/settings has run, and the target patches run before the mods (as volume_ichthys/settings.sh).
# Controller: settings/ZramAlgorithmController.smali (source and host test in settings/).
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "launch_tuning: SecSettings is not decoded (unica/mods/settings did not run?)"
# the switch is useless without the rc action that reads the property
grep -q -x -F '    write /sys/block/zram0/comp_algorithm ${persist.sys.zram_algorithm:-lz4}' "$WORK_DIR/system/system/etc/init/a52sxq_launch_tuning.rc" \
    || ABORT "launch_tuning: a52sxq_launch_tuning.rc does not read the zram compressor property"
# persist.sys.zram_algorithm is ui_config_prop (patch ui_props: hidden from apps, Settings = system_app may set it,
# init reads every property at boot): its exact context and system_app's set rule must both be in place
grep -q -E '^persist\.sys\.zram_algorithm[[:space:]]+u:object_r:ui_config_prop:s0[[:space:]]+exact' "$WORK_DIR/system/system/etc/selinux/plat_property_contexts" \
    || ABORT "launch_tuning: persist.sys.zram_algorithm is not ui_config_prop (patch ui_props did not run?)"
grep -q -x -F "(allow system_app ui_config_prop (property_service (set)))" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil" \
    || ABORT "launch_tuning: system_app may not set ui_config_prop"
LOG "- Stronger RAM compression (zstd) switch in UN1CA System settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/launch_tuning/settings/ZramAlgorithmController.smali" << 'PYEOF' || ABORT "Failed to add the zstd RAM compression switch"
import glob, os, re, sys
root, helper = sys.argv[1], sys.argv[2]
CLS = "com/samsung/android/settings/extended/ui/ZramAlgorithmController"
# (No apostrophes in these texts: aapt2 rejects an unescaped one in strings.xml.)
# The summary is the row's text until the controller's getSummary() replaces it (same sentence plus the compressor in
# use, or "no zstd" on a kernel without it); the smali must carry the same sentence.
STRINGS = (
    ("sec_ext_zram_zstd_title", "Stronger RAM compression (zstd)"),
    ("sec_ext_zram_zstd_summary", "Fits more apps in memory but uses more CPU. Takes effect after a restart."),
)
ROW = ('    <SecSwitchPreference android:title="@string/sec_ext_zram_zstd_title" android:key="sec_ext_zram_zstd" '
       'android:summary="@string/sec_ext_zram_zstd_summary" settings:controller="com.samsung.android.settings.extended.ui.ZramAlgorithmController" />\n')

def find(desc):
    hits = [d + "/" + desc[1:-1] + ".smali" for d in glob.glob(root + "/smali*") if os.path.exists(d + "/" + desc[1:-1] + ".smali")]
    assert len(hits) == 1, (desc, hits)
    return open(hits[0]).read()
toggle = find("Lcom/android/settings/core/TogglePreferenceController;")
# updateState() must refresh the summary from getSummary(), or the row would never show the compressor in use
assert "Lcom/android/settingslib/core/AbstractPreferenceController;->refreshSummary(Landroidx/preference/Preference;)V" in toggle, "TogglePreferenceController.updateState no longer refreshes the summary"
apc = find("Lcom/android/settingslib/core/AbstractPreferenceController;")
assert ".method public getSummary()Ljava/lang/CharSequence;" in apc, "AbstractPreferenceController.getSummary"
base = find("Lcom/android/settings/core/BasePreferenceController;")
assert ".field public static final DISABLED_DEPENDENT_SETTING:I = 0x5" in base, "DISABLED_DEPENDENT_SETTING"
find("Lcom/samsung/android/settings/extended/ui/LiveBlurPreferenceController;")

dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
dst = dirs[-1] + "/" + CLS + ".smali"
stale = [f for f in glob.glob(root + "/smali*/" + CLS + ".smali") if f != dst]
assert not stale, stale
os.makedirs(os.path.dirname(dst), exist_ok=True)
src = open(helper).read()
assert ".class public L" + CLS + ";" in src and '"persist.sys.zram_algorithm"' in src, "controller smali"
assert '"%s"' % STRINGS[1][1] in src, "controller smali and strings.xml summary differ"
open(dst, "w").write(src)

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

xf = root + "/res/xml/sec_ext_system_settings.xml"
x = open(xf).read()
if 'android:key="sec_ext_zram_zstd"' not in x:
    end = "    </SecPreferenceCategory>\n</PreferenceScreen>"
    assert x.count(end) == 1 and 'android:key="sec_ext_category_performance"' in x, xf
    x = x.replace(end, ROW + end)
    open(xf, "w").write(x)
assert open(xf).read().count('android:key="sec_ext_zram_zstd"') == 1
print("  - switch in sec_ext_system_settings.xml, controller in " + os.path.basename(dirs[-1]))
PYEOF
unset SECSETTINGS
