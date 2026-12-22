# K4_UN1CA Settings > UI settings > IchthysOS quick panel: moves the panel's switch and its options, which
# qs_ichthys_style/settings.sh appends to the UI settings page, to a page of their own (as Slim recents has). Sourced
# from target/a52sxq/post_mods.sh after every settings.sh and before settings_layout.sh.
# Texts: the panel's own ones, and Samsung's (translated in every language) for the group titles and On/Off.
SECSETTINGS="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk"
[ -d "$SECSETTINGS" ] || ABORT "quick_panel_page: SecSettings is not decoded"
LOG "- IchthysOS quick panel settings page"
python3 - "$SECSETTINGS" "$SRC_DIR/target/a52sxq/patches/quick_panel_page/smali" << 'PYEOF' || ABORT "Failed to add the IchthysOS quick panel settings page"
import glob, os, re, sys
root, smali = sys.argv[1], sys.argv[2]
PKG = "com/samsung/android/settings/extended/ui"
JPKG = PKG.replace("/", ".")
MASTER, SLIDER = "sec_ext_shoal_qs", "sec_ext_shoal_slider"
# group title -> (option, the switch it depends on). None: works with the panel off too, so it must stay reachable
# (sec_ext_shoal_clock: Samsung's shade; sec_ext_shoal_floor: auto brightness in system_server).
GROUPS = (
    ("sec_function_key_tips_quick_panel_title", (
        ("sec_ext_shoal_accent", MASTER), ("sec_ext_shoal_tile_haptic", MASTER), ("sec_ext_shoal_show_edit", MASTER),
        ("sec_ext_shoal_notes", MASTER), ("sec_ext_shoal_weather", MASTER), ("sec_ext_shoal_clock", None))),
    ("brightness_title", (
        (SLIDER, MASTER), ("sec_ext_shoal_slider_bottom", SLIDER), ("sec_ext_shoal_slider_haptic", SLIDER),
        ("sec_ext_shoal_auto_pills", SLIDER), ("sec_ext_shoal_floor", None))),
    ("media_category", (("sec_ext_shoal_dock_reserve", MASTER), ("sec_ext_shoal_dock_custom", MASTER))),
)

def find(desc):
    hits = glob.glob(root + "/smali*/" + desc[1:-1] + ".smali")
    assert len(hits) <= 1, "%s: %d copies" % (desc, len(hits))
    return hits[0] if hits else None

# 1. take the rows off the UI settings page
ui = root + "/res/xml/sec_ext_ui_settings.xml"
x = open(ui).read()
rows = {}
def take(m):
    key = re.search(r'android:key="([^"]+)"', m.group(0)).group(1)
    assert key not in rows, key
    rows[key] = m.group(0)
    return ""
x = re.sub(r'    <SecSwitchPreference [^>]*android:key="sec_ext_shoal_[^>]*/>\n', take, x)
x = re.sub(r'    <SecPreference [^>]*android:key="sec_ext_shoal_page"[^>]*/>\n', "", x)   # an earlier run
assert "sec_ext_shoal_" not in x, "a quick panel row was not understood"
shoal = root + "/res/xml/sec_ext_shoal_settings.xml"
if not rows and os.path.exists(shoal):      # only this step runs again on a finished decode: the rows are on the page
    re.sub(r'    <SecSwitchPreference [^>]*android:key="sec_ext_shoal_[^>]*/>\n', take, open(shoal).read())
    for k, r in rows.items():
        rows[k] = re.sub(r'android:persistent="false" (android:dependency="[^"]*" )?', "", r).replace(
            "ShoalPageSwitchController", "ShoalQsStyleController")
want = [MASTER] + [k for _, g in GROUPS for k, _ in g]
assert sorted(want) == sorted(rows), "rows without a place, or gone: %s" % sorted(set(want) ^ set(rows))

# 2. the page
def row(key, dep=None):
    r = rows[key]
    if key == MASTER:
        assert r.count(JPKG + ".ShoalQsStyleController") == 1, r
        r = r.replace("ShoalQsStyleController", "ShoalPageSwitchController")
    extra = 'android:persistent="false" ' + ('android:dependency="%s" ' % dep if dep else "")
    assert "android:persistent" not in r and "android:dependency" not in r and r.count("settings:controller=") == 1, r
    return r.replace("settings:controller=", extra + "settings:controller=")
page = (
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<PreferenceScreen android:title="@string/sec_ext_shoal_qs_title" '
    'settings:hierarchicalParentFragment="%s.UISettingsFragment" settings:topLevelPreferenceKey="sec_ext_ui_settings"\n'
    '  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:settings="http://schemas.android.com/apk/res-auto">\n'
    % JPKG) + row(MASTER)
for title, options in GROUPS:
    page += '    <SecPreferenceCategory android:title="@string/%s" android:key="sec_ext_shoal_group_%s">\n' % (title, title)
    page += "".join(row(k, d) for k, d in options) + "    </SecPreferenceCategory>\n"
page += "</PreferenceScreen>\n"
open(shoal, "w").write(page)
strings = open(root + "/res/values/strings.xml").read()
for name in set(re.findall(r"@string/(\w+)", page)) | {"switch_on_text", "switch_off_text", "summary_placeholder"}:
    assert strings.count('<string name="%s">' % name) == 1, "string/" + name

# 3. the row that opens it; settings_layout.sh puts it in its group
assert x.count("</PreferenceScreen>") == 1
x = x.replace("</PreferenceScreen>",
    '    <SecPreference android:title="@string/sec_ext_shoal_qs_title" android:key="sec_ext_shoal_page" '
    'android:summary="@string/summary_placeholder" android:fragment="%s.ShoalPageFragment" '
    'settings:controller="%s.ShoalPageEntryController" />\n</PreferenceScreen>' % (JPKG, JPKG))
open(ui, "w").write(x)

# 4. the classes, with every SecSettings member they use checked (they are compiled against stubs)
files = sorted(glob.glob(smali + "/" + PKG + "/*.smali"))
ours = {"L%s/%s;" % (PKG, os.path.basename(f)[:-6]): open(f).read() for f in files}
assert len(ours) == 3, sorted(ours)
def declared(desc, kind, member):
    while desc:
        text = ours.get(desc) or (find(desc) and open(find(desc)).read())
        if not text:
            return False
        hit = re.search(r"^\.%s ([^\n]* )?%s( = .*)?$" % (kind, re.escape(member)), text, re.M)
        if hit:
            assert not re.search(r"\bprivate\b", hit.group(1) or ""), "%s->%s is private" % (desc, member)
            return True
        desc = re.search(r"^\.super (L[^;]+;)$", text, re.M).group(1)
    return False
for desc, text in ours.items():
    for owner, member in set(re.findall(r"(L(?:androidx|com)/[^;]+;)->(\S+)", text)):
        assert declared(owner, "field" if ":" in member else "method", member), "%s uses %s->%s" % (desc, owner, member)
    parent = re.search(r"^\.super (L[^;]+;)$", text, re.M).group(1)
    for sig in re.findall(r"^\.method public (\w+\(\S*)$", text, re.M):
        up = parent
        while find(up):
            src = open(find(up)).read()
            assert not re.search(r"^\.method [^\n]*\bfinal\b[^\n]* %s$" % re.escape(sig), src, re.M), "%s->%s is final" % (up, sig)
            up = re.search(r"^\.super (L[^;]+;)$", src, re.M).group(1)
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
for desc, text in ours.items():
    dst = dirs[-1] + "/" + desc[1:-1] + ".smali"
    assert find(desc) in (None, dst), desc
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "w").write(text)

# 5. Settings search: the options were found on the UI settings page, so this page is registered too
reg = find("Lcom/samsung/android/settings/extended/search/ExtendedSearchIndexableResources;")
assert reg, "ExtendedSearchIndexableResources"
r = open(reg).read()
UI, PAGE = "L%s/UISettingsFragment;" % PKG, "L%s/ShoalPageFragment;" % PKG
if PAGE not in r:
    block = re.findall(r"    new-instance v0, Lcom/android/settingslib/search/SearchIndexableData;\n(?:(?!    new-instance)[^\n]*\n)*?"
                       r"    invoke-virtual \{p0, v0\}, [^\n]*->addIndex\([^\n]*\n\n", r)
    block = [b for b in block if UI in b]
    assert len(block) == 1, "the UI settings page in the search index"
    r = r.replace(block[0], block[0] + block[0].replace(UI, PAGE))
    open(reg, "w").write(r)
assert r.count(PAGE) == 2, "search registration"
print("  - %d options on the page, 3 classes, search index" % (len(want) - 1))
PYEOF
unset SECSETTINGS
