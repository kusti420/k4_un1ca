import os, re, subprocess, sys
import xml.etree.ElementTree as ET
from pathlib import Path
src, tmp = Path(os.environ["SRC_DIR"]), Path(sys.argv[1])
A = "{http://schemas.android.com/apk/res/android}"
S = "{http://schemas.android.com/apk/res-auto}"
app = tmp / "system/priv-app/SecSettings/SecSettings.apk"
X = "com/samsung/android/settings/extended/"

def put(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)

def cls(desc, parent, *members):
    put(app / "smali_classes3" / (desc + ".smali"), ".class public L%s;\n.super L%s;\n\n%s\n" % (desc, parent, "\n".join(members)))

put(app / "res/values/strings.xml", '<resources>\n' + "".join('    <string name="%s">x</string>\n' % n for n in (
    "sec_ext_ui_settings_title", "sec_function_key_tips_quick_panel_title", "brightness_title", "media_category",
    "switch_on_text", "switch_off_text", "summary_placeholder")) + "</resources>\n")
put(app / "res/xml/sec_ext_ui_settings.xml", '<?xml version="1.0" encoding="utf-8"?>\n<PreferenceScreen android:title="@string/sec_ext_ui_settings_title"\n'
    '  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:settings="http://schemas.android.com/apk/res-auto">\n</PreferenceScreen>\n')
base = "com/android/settings/core/BasePreferenceController"
new = ".method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V"
cls(base, "java/lang/Object", ".field public final mContext:Landroid/content/Context;", new,
    ".method public getPreferenceKey()Ljava/lang/String;", ".method public displayPreference(Landroidx/preference/PreferenceScreen;)V",
    ".method public getSummary()Ljava/lang/CharSequence;")
cls("com/android/settings/core/TogglePreferenceController", base)
cls(X + "ui/LiveBlurPreferenceController", base)
cls(X + "ui/UISettingsPreferenceController", base, new)
cls(X + "utils/Utils", "java/lang/Object", ".method public static getResourceId(Ljava/lang/String;Ljava/lang/String;)I")
cls("com/android/settings/search/BaseSearchIndexProvider", "java/lang/Object", ".method public constructor <init>(I)V")
cls("com/android/settings/dashboard/DashboardFragment", "java/lang/Object", ".method public constructor <init>()V")
cls("androidx/preference/PreferenceGroup", "java/lang/Object", ".method public final findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;")
cls("androidx/preference/PreferenceScreen", "androidx/preference/PreferenceGroup")
cls("androidx/preference/TwoStatePreference", "java/lang/Object", ".method public setChecked(Z)V")
D = "Lcom/android/settingslib/search/SearchIndexableData;"
def index(page):
    return ("    new-instance v0, %s\n\n    const-class v1, %s\n\n    sget-object v2, %s->SEARCH_INDEX_DATA_PROVIDER:Lx;\n\n"
            "    invoke-virtual {p0, v0}, Ly;->addIndex(%s)V\n\n") % (D, page, page, D)
UI, PAGE = "L%sui/UISettingsFragment;" % X, "L%sui/ShoalPageFragment;" % X
cls(X + "search/ExtendedSearchIndexableResources", "java/lang/Object",
    ".method public static register(Lz;)V\n" + index("L%sExtendedSettingsFragment;" % X) + index(UI) + "    return-void\n.end method")

def run(*parts):
    body = 'set -e\nLOG() { :; }\nABORT() { echo "ABORT $*" >&2; exit 1; }\n' + "".join('source "$SRC_DIR/target/a52sxq/%s"\n' % p for p in parts)
    return subprocess.run(["bash", "-c", body], env=dict(os.environ, APKTOOL_DIR=str(tmp)), capture_output=True, text=True)

QS, ME, LAYOUT = "patches/qs_ichthys_style/settings.sh", "patches/quick_panel_page/settings.sh", "settings_layout.sh"
r = run(QS, ME, LAYOUT)
assert r.returncode == 0, r.stderr
ui, page = app / "res/xml/sec_ext_ui_settings.xml", app / "res/xml/sec_ext_shoal_settings.xml"
def keys(path):
    return [n.get(A + "key") for n in ET.parse(path).getroot().iter() if (n.get(A + "key") or "").startswith("sec_ext_shoal")
            and n.tag != "SecPreferenceCategory"]
assert keys(ui) == ["sec_ext_shoal_page"], ("quick panel rows left on UI settings", keys(ui))
nodes = {n.get(A + "key"): n for n in ET.parse(page).getroot().iter()}
assert len(keys(page)) == 14 and keys(page)[0] == "sec_ext_shoal_qs", keys(page)
dep = {k: nodes[k].get(A + "dependency") for k in keys(page)}
free = {k for k, d in dep.items() if d is None}
assert free == {"sec_ext_shoal_qs", "sec_ext_shoal_clock", "sec_ext_shoal_floor"}, ("must work with the panel off", free)
assert all(d in nodes for d in dep.values() if d), dep
assert nodes["sec_ext_shoal_qs"].get(S + "controller").endswith(".ShoalPageSwitchController")
assert all(nodes[k].get(A + "persistent") == "false" for k in keys(page))
reg = (app / "smali_classes3" / (X + "search/ExtendedSearchIndexableResources.smali")).read_text()
assert reg.count(PAGE) == 2 and reg.count("addIndex") == 3 and reg.index(UI) < reg.index(PAGE), "search"
before = {p: p.read_bytes() for p in app.rglob("*") if p.is_file()}
r = run(QS, ME, LAYOUT)
assert r.returncode == 0, r.stderr
assert before == {p: p.read_bytes() for p in app.rglob("*") if p.is_file()}, "a second run changes the result"
r = run(ME, LAYOUT)
assert r.returncode == 0, "this step alone on a finished decode: " + r.stderr
assert before == {p: p.read_bytes() for p in app.rglob("*") if p.is_file()}, "this step alone changes the result"
extra = ('    <SecSwitchPreference android:title="@string/x" android:key="sec_ext_shoal_new" settings:controller="x" />\n')
put(ui, ui.read_text().replace("</PreferenceScreen>", extra + "</PreferenceScreen>"))
r = run(QS, ME, LAYOUT)
assert r.returncode and "sec_ext_shoal_new" in r.stderr, "an option without a place must stop the build"
print("page.py passed: 13 options moved, 11 follow the panel, 2 stay free, search, second run, run alone, unplaced option")
