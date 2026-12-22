# Settings > K4_UN1CA Settings, right under "Software update":
#   - "Abyss" master switch (settings/AbyssEnableController.smali, generated from settings/src by settings/build.sh):
#     persist.abyss.enabled 1/0, never written = off. abyss.rc arms / disarms Abyss on it without a reboot; while it is
#     off nothing of Abyss runs or leaves a trace and the power menu item is not built (power_menu.sh).
#   - "Abyss control center": opens org.ichthys.abyss/.EntryActivity (installed by app/install.sh); a Preference with an
#     explicit intent, greyed out while the switch is off (android:dependency). The app itself also only shows "turn
#     Abyss on in Settings first" while it is off (it has a launcher icon).
# The power menu button has no switch here: it follows the master switch (persist.sys.abyss_power_menu=0 still hides
# it, persist.sys.abyss_power_menu_confirm=0 still skips its confirm step; both are set by hand only).
#
# Sourced from target/a52sxq/post_mods.sh. It cannot run from the patch's customize.sh: res/xml/sec_ext_top_settings.xml
# only exists once unica/mods/settings has run, and the target patches run before the mods (same reason as
# home_depth_clock/settings.sh).
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "abyss: SecSettings is not decoded (unica/mods/settings did not run?)"
[ -d "$APKTOOL_DIR/system/priv-app/AbyssEntry/AbyssEntry.apk" ] || ABORT "abyss: the app project is missing (app/install.sh did not run), the Settings row would open nothing"
[ -f "$SRC_DIR/target/a52sxq/patches/abyss/settings/AbyssEnableController.smali" ] || ABORT "abyss: settings/AbyssEnableController.smali missing, run settings/build.sh"
grep -q -F '"persist.abyss.enabled"' "$SRC_DIR/target/a52sxq/patches/abyss/settings/AbyssEnableController.smali" && \
    grep -q "^on property:persist.abyss.enabled=1$" "$SRC_DIR/target/a52sxq/patches/abyss/abyss.rc" || \
    ABORT "abyss: the Settings switch and abyss.rc do not use the same property"
LOG "- Abyss switch and control center row in K4_UN1CA Settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/abyss/settings/AbyssEnableController.smali" << 'PYEOF' || ABORT "Failed to add the Abyss rows to K4_UN1CA Settings"
import glob, os, re, sys
root, helper = sys.argv[1], sys.argv[2]
CLS = "com/samsung/android/settings/extended/AbyssEnableController"
# (No apostrophes in these texts: aapt2 rejects an unescaped one in strings.xml.)
STRINGS = (
    ("sec_ext_abyss_enabled_title", "Abyss"),
    ("sec_ext_abyss_enabled_summary", "Keys-only music mode with Android switched off. Off: Abyss leaves no trace on the system until you turn it on"),
    ("sec_ext_abyss_title", "Abyss control center"),
    ("sec_ext_abyss_summary", "Enter Abyss, Bluetooth, internet, modules"),
)
SWITCH = ('    <SecSwitchPreference android:title="@string/sec_ext_abyss_enabled_title" android:key="sec_ext_abyss_enabled" '
          'android:summary="@string/sec_ext_abyss_enabled_summary" settings:controller="%s" />\n' % CLS.replace("/", "."))
ROW = ('    <Preference android:title="@string/sec_ext_abyss_title" android:key="sec_ext_abyss" android:summary="@string/sec_ext_abyss_summary" '
       'android:dependency="sec_ext_abyss_enabled">\n'
       '        <intent android:targetPackage="org.ichthys.abyss" android:targetClass="org.ichthys.abyss.EntryActivity" />\n'
       '    </Preference>\n')

def have(cls):
    return any(os.path.exists(d + "/" + cls + ".smali") for d in glob.glob(root + "/smali*"))
assert have("com/android/settings/core/TogglePreferenceController"), "TogglePreferenceController"
# another prop-backed switch of the same base class and the same property API, as a sign this build still has both
assert have("com/samsung/android/settings/extended/ui/LiveBlurPreferenceController"), "UN1CA switch controllers"
h = open(helper).read()
for ref in sorted(set(re.findall(r"L(com/android/settings/[\w/$]+);", h))):
    assert have(ref), "the controller uses %s, which this SecSettings build lacks" % ref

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
added = []
for name, text in STRINGS:
    assert "'" not in text, name
    want = '    <string name="%s">%s</string>\n' % (name, text)
    m = re.search(r'<string name="%s">.*?</string>' % re.escape(name), s, re.S)
    if m:
        assert m.group(0) == want.strip(), "%s already exists with other content" % name
        continue
    assert s.count("</resources>") == 1, sf + ": </resources>"
    s = s.replace("</resources>", want + "</resources>")
    added.append(name)
if added:
    open(sf, "w").write(s)
    print("  - strings.xml: " + ", ".join(added))

xf = root + "/res/xml/sec_ext_top_settings.xml"
x = open(xf).read()
assert "xmlns:settings=" in x, "sec_ext_top_settings.xml: settings namespace"
if 'android:key="sec_ext_abyss_enabled"' in x:
    print("  - rows already present")
else:
    assert 'android:key="sec_ext_abyss"' not in x, "the control center row is there without the switch"
    # after the whole "Software update" element (it has an <intent> child)
    m = re.search(r'[ \t]*<Preference [^>]*android:key="sec_ext_software_update"[^>]*>.*?</Preference>\n', x, re.S)
    assert m and len(re.findall(r'android:key="sec_ext_software_update"', x)) == 1, "Software update row (unica/mods/settings sec_ext_top_settings.xml)"
    assert "<Preference" not in m.group(0)[m.group(0).index(">") :], "Software update row layout"
    x = x[:m.end()] + SWITCH + ROW + x[m.end():]
    open(xf, "w").write(x)
    print("  - switch + control center row after Software update in sec_ext_top_settings.xml, controller in " + os.path.basename(dirs[-1]))
x = open(xf).read()
assert x.count('android:key="sec_ext_abyss_enabled"') == 1 and x.count('android:key="sec_ext_abyss"') == 1
# the dependency key must exist in the same screen, or the page throws when it is attached
assert x.index('android:key="sec_ext_abyss_enabled"') < x.index('android:dependency="sec_ext_abyss_enabled"')
PYEOF
unset SECSETTINGS
