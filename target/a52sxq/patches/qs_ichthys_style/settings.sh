# K4_UN1CA Settings > UI settings > "IchthysOS quick panel" switch for the Shoal panel (persist.sys.qs_panel_style).
# Sourced from target/a52sxq/post_mods.sh: sec_ext_ui_settings.xml only exists once unica/mods/settings has run, and the
# target patches run before the mods (as home_depth_clock/settings.sh). Controller: settings/ShoalQsStyleController.smali.
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "qs_ichthys_style: SecSettings is not decoded (unica/mods/settings did not run?)"
LOG "- IchthysOS quick panel switch in UN1CA UI settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/settings/ShoalQsStyleController.smali" "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/settings/ShoalQsOptionController.smali" << 'PYEOF' || ABORT "Failed to add the IchthysOS quick panel switch"
import glob, os, re, sys
root, helper, option_helper = sys.argv[1], sys.argv[2], sys.argv[3]
CLS = "com/samsung/android/settings/extended/ui/ShoalQsStyleController"
OPT_CLS = "com/samsung/android/settings/extended/ui/ShoalQsOptionController"
# the panel's own options (ShoalQsOptionController.ROWS): key, title, summary
OPTIONS = (
    ("sec_ext_shoal_accent", "Accent colour", "Active tiles, dots, clock seconds and sliders in the theme colour, as IchthysOS"),
    ("sec_ext_shoal_clock", "Clock in the collapsed shade", "The IchthysOS clock with seconds also in the collapsed shade. The status bar restarts when you change this"),
    ("sec_ext_shoal_tile_haptic", "Tile haptics", "Vibrate when a tile turns on or off and on a long press"),
    ("sec_ext_shoal_slider", "Brightness slider", "Show the brightness slider in the quick panel"),
    ("sec_ext_shoal_slider_bottom", "Brightness slider below the tiles", "Put the brightness slider under the tiles"),
    ("sec_ext_shoal_slider_haptic", "Brightness slider haptics", "Vibrate while dragging the brightness slider"),
    ("sec_ext_shoal_auto_pills", "Auto brightness buttons", "Show the minimum brightness and auto brightness buttons beside the slider"),
    ("sec_ext_shoal_floor", "Minimum auto brightness", "Auto brightness never goes below the minimum set on the slider"),
    ("sec_ext_shoal_weather", "Weather in the header", "Condition, temperature and the high and low of the day from One UI Weather"),
    ("sec_ext_shoal_dock_reserve", "Keep the media player place", "Keep the space of the docked media player while nothing plays"),
    ("sec_ext_shoal_dock_custom", "Fourth media button", "Add the first custom action of the app to the docked media player"),
    ("sec_ext_shoal_show_edit", "Edit button", "Show the button that opens the tile editor"),
    ("sec_ext_shoal_notes", "Notes page", "A notes page left of the tiles"),
)
STRINGS = (
    ("sec_ext_shoal_qs_title", "IchthysOS quick panel (experimental)"),
    ("sec_ext_shoal_qs_summary", "Quick settings tiles in the IchthysOS layout. The button grid and button images of Good Lock QuickStar and the One UI quick panel layout settings do not apply while this is on. The status bar restarts when you change this"),
)
# Earlier texts of the strings above: a SecSettings decode that already carries one is updated instead of aborting.
# (No apostrophes in these texts: aapt2 rejects an unescaped one in strings.xml.)
SUPERSEDED = {
    "sec_ext_shoal_qs_summary": ("Quick settings tiles in the IchthysOS layout. The status bar restarts when you change this",),
}
ROW = ('    <SecSwitchPreference android:title="@string/sec_ext_shoal_qs_title" android:key="sec_ext_shoal_qs" '
       'android:summary="@string/sec_ext_shoal_qs_summary" settings:controller="com.samsung.android.settings.extended.ui.ShoalQsStyleController" />\n')

def load(desc):
    return any(os.path.exists(d + "/" + desc[1:-1] + ".smali") for d in glob.glob(root + "/smali*"))
assert load("Lcom/android/settings/core/TogglePreferenceController;"), "TogglePreferenceController"
assert load("Lcom/samsung/android/settings/extended/ui/LiveBlurPreferenceController;"), "UN1CA UI settings controllers"

dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
dst = dirs[-1] + "/" + CLS + ".smali"
stale = [f for f in glob.glob(root + "/smali*/" + CLS + ".smali") if f != dst]
assert not stale, stale
os.makedirs(os.path.dirname(dst), exist_ok=True)
open(dst, "w").write(open(helper).read())
opt_dst = dirs[-1] + "/" + OPT_CLS + ".smali"
stale = [f for f in glob.glob(root + "/smali*/" + OPT_CLS + ".smali") if f != opt_dst]
assert not stale, stale
open(opt_dst, "w").write(open(option_helper).read())

sf = root + "/res/values/strings.xml"
s = open(sf).read()
STRINGS = STRINGS + tuple(x for key, title, summary in OPTIONS
                          for x in ((key + "_title", title), (key + "_summary", summary)))
for name, text in STRINGS:
    want = '    <string name="%s">%s</string>\n' % (name, text)
    if '<string name="%s">' % name in s:
        for was in SUPERSEDED.get(name, ()):
            s = s.replace('<string name="%s">%s</string>' % (name, was), want.strip())
        assert want.strip() in s, "%s already exists with other content" % name
        continue
    assert s.count("</resources>") == 1
    s = s.replace("</resources>", want + "</resources>")
open(sf, "w").write(s)

xf = root + "/res/xml/sec_ext_ui_settings.xml"
x = open(xf).read()
if 'android:key="sec_ext_shoal_qs"' not in x:
    assert x.count("</PreferenceScreen>") == 1, xf
    x = x.replace("</PreferenceScreen>", ROW + "</PreferenceScreen>")
for key, title, summary in OPTIONS:
    if ('android:key="%s"' % key) in x:
        continue
    row = ('    <SecSwitchPreference android:title="@string/%s_title" android:key="%s" '
           'android:summary="@string/%s_summary" settings:controller="com.samsung.android.settings.extended.ui.ShoalQsOptionController" />\n'
           % (key, key, key))
    assert x.count("</PreferenceScreen>") == 1, xf
    x = x.replace("</PreferenceScreen>", row + "</PreferenceScreen>")
open(xf, "w").write(x)
assert open(xf).read().count('android:key="sec_ext_shoal_qs"') == 1
for key, title, summary in OPTIONS:
    assert open(xf).read().count('android:key="%s"' % key) == 1, key
print("  - switch in sec_ext_ui_settings.xml, controller in " + os.path.basename(dirs[-1]))
PYEOF
unset SECSETTINGS
