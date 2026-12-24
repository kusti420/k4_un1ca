# K4_UN1CA Settings > UI settings > "Slim recents (experimental)": the switch for the Slim Recents panel
# (persist.sys.recents_style) on a row that opens its settings page (as IchthysOS's "Slim Recents settings"): every
# Settings.System key the panel reads, with the original's defaults. Sourced from target/a52sxq/post_mods.sh:
# sec_ext_ui_settings.xml only exists once unica/mods/settings has run, and the target patches run before the mods (as
# qs_ichthys_style/settings.sh). Classes: settings/smali (generated from settings/src by settings/build.sh); every
# SecSettings member they use is checked here against the decoded apk (as home_depth_clock/settings.sh).
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
[ -d "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" ] || ABORT "recents_style: SecSettings is not decoded (unica/mods/settings did not run?)"
LOG "- Slim recents switch and settings page in UN1CA UI settings"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$SRC_DIR/target/a52sxq/patches/recents_style/settings/smali" << 'PYEOF' || ABORT "Failed to add the Slim recents settings"
import glob, os, re, sys
root, smali = sys.argv[1], sys.argv[2]
PKG = "com/samsung/android/settings/extended/ui"
SWITCH = "L%s/RecentsStyleController;" % PKG
ROWS = "L%s/SlimRecentsSettingController;" % PKG
PAGE = "L%s/SlimRecentsSettingsFragment;" % PKG
PARENTS = {SWITCH: "Lcom/android/settings/core/TogglePreferenceController;",
           ROWS: "Lcom/android/settings/core/BasePreferenceController;",
           PAGE: "Lcom/android/settings/dashboard/DashboardFragment;"}
# (No apostrophes in these texts: aapt2 rejects an unescaped one in strings.xml.)
STRINGS = (
    ("sec_ext_slim_recents_title", "Slim recents (experimental)"),
    ("sec_ext_slim_recents_summary", "The Recents button opens a side panel of recent apps, as on IchthysOS, instead of the One UI recents screen. Swipe gestures still open the One UI recents screen"),
    ("sec_ext_slim_recents_main_title", "Use Slim recents"),
    ("sec_ext_slim_recents_panel_category", "Panel"),
    ("sec_ext_slim_recents_gravity_title", "Panel position"),
    ("sec_ext_slim_recents_scale_title", "Panel size"),
    ("sec_ext_slim_recents_expanded_title", "Card thumbnails"),
    ("sec_ext_slim_recents_max_apps_title", "Maximum apps"),
    ("sec_ext_slim_recents_corner_radius_title", "Card corner radius"),
    ("sec_ext_slim_recents_animation_title", "Open and close animation"),
    ("sec_ext_slim_recents_blacklist_title", "Hidden apps"),
    ("sec_ext_slim_recents_icon_pack_title", "Icon pack"),
    ("sec_ext_slim_recents_membar_category", "Memory bar"),
    ("sec_ext_slim_recents_mem_display_title", "Show RAM bar"),
    ("sec_ext_slim_recents_mem_display_summary", "Show a memory usage bar at the top of the panel"),
    ("sec_ext_slim_recents_mem_clear_title", "Long-press to clear all"),
    ("sec_ext_slim_recents_mem_clear_summary", "Long-press the memory bar to close all recent apps except favorites"),
    ("sec_ext_slim_recents_mem_bar_color_title", "RAM bar color"),
    ("sec_ext_slim_recents_mem_text_color_title", "RAM text color"),
    ("sec_ext_slim_recents_sidebar_category", "App sidebar"),
    ("sec_ext_slim_recents_sidebar_title", "Show the app sidebar"),
    ("sec_ext_slim_recents_sidebar_summary", "A column of chosen apps on the other screen edge while the panel is open. Fling an app sideways to start it when recents close"),
    ("sec_ext_slim_recents_sidebar_content_title", "Sidebar apps"),
    ("sec_ext_slim_recents_sidebar_scale_title", "Sidebar size"),
    ("sec_ext_slim_recents_sidebar_labels_title", "Hide app names"),
    ("sec_ext_slim_recents_sidebar_simultaneous_title", "Open together with the panel"),
    ("sec_ext_slim_recents_sidebar_bg_title", "Sidebar background color"),
    ("sec_ext_slim_recents_sidebar_text_title", "Sidebar text color"),
    ("sec_ext_slim_recents_tips_title", "Tips"),
    ("sec_ext_slim_recents_tips_previous_title", "Previous app"),
    ("sec_ext_slim_recents_tips_previous_summary", "Press Recents again to switch to the previous app."),
    ("sec_ext_slim_recents_tips_cards_title", "Card options"),
    ("sec_ext_slim_recents_tips_cards_summary", "Touch and hold a card for app info, split screen and force stop, or touch and hold its icon to make it a favorite."),
    ("sec_ext_slim_recents_tips_close_title", "Close all apps"),
    ("sec_ext_slim_recents_tips_close_summary", "Pinch the list together to close all apps."),
    ("sec_ext_slim_recents_tips_pin_title", "Pin an app"),
    ("sec_ext_slim_recents_tips_pin_summary", "With “Allow apps to be pinned to screen” on in “More security settings”, the pin on the card of the current app pins it."),
)

_cache = {}
def load(desc):
    if desc not in _cache:
        hits = glob.glob(root + "/smali*/" + desc[1:-1] + ".smali")
        assert len(hits) <= 1, "%s: %d copies" % (desc, len(hits))
        _cache[desc] = open(hits[0]).read() if hits else None
    return _cache[desc]

def supers(desc):
    seen, todo, left = [], [(desc, True)], False
    while todo:
        d, is_super = todo.pop(0)
        if d in seen:
            continue
        s = load(d)
        if s is None:
            left = left or (is_super and d != "Ljava/lang/Object;")
            continue
        seen.append(d)
        todo += [(c, is_super) for c in re.findall(r"^\.super (L[^;]+;)$", s, re.M)]
        todo += [(c, False) for c in re.findall(r"^\.implements (L[^;]+;)$", s, re.M)]
    return seen, left

def declares(desc, kind, member, text=None):
    return re.search(r"^\.%s (?:[^\n]* )?%s$" % (kind, re.escape(member)), text or load(desc), re.M)

dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
ours_files = sorted(glob.glob(os.path.join(smali, PKG, "*.smali")))
names = [os.path.basename(f) for f in ours_files]
for need in ("RecentsStyleController.smali", "SlimRecentsSettingController.smali", "SlimRecentsSettingsFragment.smali",
             "SlimRecentsSettings.smali"):
    assert need in names, need
src = open(os.path.join(smali, PKG, "RecentsStyleController.smali")).read()
assert '"persist.sys.recents_style"' in src and '"off"' in src, "RecentsStyleController.smali: property / explicit off"
ours = ["L%s/%s;" % (PKG, n[:-6]) for n in names]
for f, desc in zip(ours_files, ours):
    h = open(f).read()
    assert h.startswith(".class "), f
    # 1. every SecSettings member a class uses exists with that signature (compiled against stubs)
    checked = 0
    for owner, member in sorted(set(re.findall(r"(L(?:androidx|com/android/settings|com/android/settingslib|com/samsung)/[^;]+;)->([^\s]+)", h))):
        if owner in ours:
            continue
        kind = "field" if ":" in member else "method"
        assert load(owner), "%s is not in this SecSettings" % owner
        chain, left = supers(owner)
        assert any(declares(d, kind, member) for d in chain) or (left and kind == "method"), \
            "%s->%s not found in this SecSettings" % (owner, member)
        checked += 1
    # members reached through our own classes (inherited fields like mContext, super calls)
    parent = PARENTS.get(desc)
    if parent:
        assert re.search(r"^\.super %s$" % re.escape(parent), h, re.M) and load(parent), (desc, parent)
        for member in sorted(set(re.findall(r"%s->([^\s]+)" % re.escape(desc), h))):
            kind = "field" if ":" in member else "method"
            if declares(None, kind, member, h):
                continue
            chain, left = supers(parent)
            assert any(declares(d, kind, member) for d in chain) or (left and kind == "method"), \
                "%s->%s not found in the SecSettings parents" % (desc, member)
            checked += 1
        for member in sorted(set(re.findall(r"invoke-super \{[^}]*\}, (L[^;]+;)->([^\s]+)", h))):
            chain, left = supers(member[0])
            assert any(declares(d, "method", member[1]) for d in chain) or left, "super %s->%s" % member
        # 2. no final method overridden, no abstract method left
        mine = set(re.findall(r"^\.method (?!.*\b(?:static|private|constructor)\b)[^\n]*? ([\w$]+\([^)]*\)\S+)$", h, re.M))
        chain, _ = supers(parent)
        abstract, concrete = set(), set()
        for d in chain:
            for flags, sig in re.findall(r"^\.method ([^\n]*? )?([\w$<>-]+\([^)]*\)\S+)$", load(d), re.M):
                flags = " " + (flags or "")
                assert not (sig in mine and " final " in flags), "%s->%s is final" % (d, sig)
                (abstract if " abstract " in flags else concrete).add(sig)
        missing = sorted(abstract - concrete - mine)
        assert not missing, "%s: base has abstract methods the class lacks: %s" % (desc, missing)
    # 3. into the highest-numbered dex
    dst = dirs[-1] + "/" + desc[1:-1] + ".smali"
    stale = [g for g in glob.glob(root + "/smali*/" + desc[1:-1] + ".smali") if g != dst]
    assert not stale, stale
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, "w").write(h)
print("  - %d classes in %s, SecSettings references checked" % (len(ours), os.path.basename(dirs[-1])))
for w in ("Landroidx/preference/SecSwitchPreference;", "Landroidx/preference/SecSwitchPreferenceScreen;",
          "Landroidx/preference/SecPreference;", "Landroidx/preference/SecPreferenceCategory;",
          "Landroidx/preference/TwoStatePreference;", "Lcom/samsung/android/settings/widget/SecInsetCategoryPreference;"):
    assert load(w), w
chain, _ = supers("Landroidx/preference/SecSwitchPreference;")
assert "Landroidx/preference/TwoStatePreference;" in chain, "SecSwitchPreference is a TwoStatePreference"

# 4. strings (English only)
sf = root + "/res/values/strings.xml"
s = open(sf).read()
added = 0
for name, text in STRINGS:
    want = '    <string name="%s">%s</string>\n' % (name, text)
    if '<string name="%s">' % name in s:
        assert want.strip() in s, "%s already exists with other content" % name
        continue
    assert s.count("</resources>") == 1
    s = s.replace("</resources>", want + "</resources>")
    added += 1
open(sf, "w").write(s)
print("  - %d strings" % added)

# 5. the page
C = ROWS[1:-1].replace("/", ".")
def row(tag, key, title, extra=""):
    return ('        <%s android:title="@string/sec_ext_slim_recents_%s_title" android:key="%s" android:persistent="false" '
            '%ssettings:controller="%s" />\n') % (tag, title, key, extra, C)
SUM = 'android:summary="@string/summary_placeholder" '
def tip(key):    # a text to read: no controller. Not selectable="false": Samsung greys the title of such a row
    return ('        <SecPreference android:title="@string/sec_ext_slim_recents_tips_%s_title" '
            'android:key="sec_ext_slim_recents_tips_%s" android:summary="@string/sec_ext_slim_recents_tips_%s_summary" '
            'android:persistent="false" />\n') % (key, key, key)
page = (
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<PreferenceScreen android:title="@string/sec_ext_slim_recents_title" '
    'settings:hierarchicalParentFragment="com.samsung.android.settings.extended.ui.UISettingsFragment" '
    'settings:topLevelPreferenceKey="sec_ext_ui_settings"\n'
    '  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:settings="http://schemas.android.com/apk/res-auto">\n'
    '    <SecSwitchPreference android:title="@string/sec_ext_slim_recents_main_title" android:key="sec_ext_slim_recents_main" '
    'android:summary="@string/sec_ext_slim_recents_summary" android:persistent="false" settings:controller="%s" />\n'
    '    <SecPreferenceCategory android:title="@string/sec_ext_slim_recents_panel_category" android:key="sec_ext_slim_recents_panel">\n'
    + row("SecPreference", "recent_panel_gravity", "gravity", SUM)
    + row("SecPreference", "recent_panel_scale_factor", "scale", SUM)
    + row("SecPreference", "recent_panel_expanded_mode", "expanded", SUM)
    + row("SecPreference", "recents_max_apps", "max_apps", SUM)
    + row("SecPreference", "slim_recents_corner_radius", "corner_radius", SUM)
    + row("SecPreference", "slim_recent_enter_exit_animation", "animation", SUM)
    + row("SecPreference", "slim_recents_blacklist_values", "blacklist", SUM)
    + row("SecPreference", "slim_recents_icon_pack", "icon_pack", SUM) +
    '    </SecPreferenceCategory>\n'
    '    <SecPreferenceCategory android:title="@string/sec_ext_slim_recents_membar_category" android:key="sec_ext_slim_recents_membar">\n'
    + row("SecSwitchPreference", "slim_recents_mem_display", "mem_display",
          'android:summary="@string/sec_ext_slim_recents_mem_display_summary" ')
    + row("SecSwitchPreference", "slim_recents_mem_display_long_click_clear", "mem_clear",
          'android:summary="@string/sec_ext_slim_recents_mem_clear_summary" android:dependency="slim_recents_mem_display" ')
    + row("SecPreference", "slim_mem_bar_color", "mem_bar_color", SUM + 'android:dependency="slim_recents_mem_display" ')
    + row("SecPreference", "slim_mem_text_color", "mem_text_color", SUM + 'android:dependency="slim_recents_mem_display" ') +
    '    </SecPreferenceCategory>\n'
    '    <SecPreferenceCategory android:title="@string/sec_ext_slim_recents_sidebar_category" android:key="sec_ext_slim_recents_sidebar">\n'
    + row("SecSwitchPreference", "use_recent_app_sidebar", "sidebar", 'android:summary="@string/sec_ext_slim_recents_sidebar_summary" ')
    + row("SecPreference", "recent_app_sidebar_content", "sidebar_content", SUM + 'android:dependency="use_recent_app_sidebar" ')
    + row("SecPreference", "recent_app_sidebar_scale_factor", "sidebar_scale", SUM + 'android:dependency="use_recent_app_sidebar" ')
    + row("SecSwitchPreference", "recent_app_sidebar_disable_labels", "sidebar_labels", 'android:dependency="use_recent_app_sidebar" ')
    + row("SecSwitchPreference", "recent_app_sidebar_open_simultaneously", "sidebar_simultaneous", 'android:dependency="use_recent_app_sidebar" ')
    + row("SecPreference", "recent_app_sidebar_bg_color", "sidebar_bg", SUM + 'android:dependency="use_recent_app_sidebar" ')
    + row("SecPreference", "recent_app_sidebar_text_color", "sidebar_text", SUM + 'android:dependency="use_recent_app_sidebar" ') +
    '    </SecPreferenceCategory>\n'
    '    <SecPreferenceCategory android:title="@string/sec_ext_slim_recents_tips_title" android:key="sec_ext_slim_recents_tips">\n'
    + ''.join(tip(k) for k in ("previous", "cards", "close", "pin")) +
    '    </SecPreferenceCategory>\n'
    '</PreferenceScreen>\n'
) % SWITCH[1:-1].replace("/", ".")
assert re.search(r'<string name="summary_placeholder">', open(sf).read()), "string/summary_placeholder"
xp = root + "/res/xml/sec_ext_slim_recents_settings.xml"
if os.path.exists(xp):
    assert open(xp).read() == page, "sec_ext_slim_recents_settings.xml already exists with other content"
else:
    open(xp, "w").write(page)
used = set(re.findall(r"@string/([a-z0-9_]+)", page))
have = set(n for n, _ in STRINGS) | {"summary_placeholder"}
assert used <= have, "page uses strings settings.sh does not add: %s" % sorted(used - have)
print("  - page sec_ext_slim_recents_settings.xml (%d rows)" % page.count("settings:controller="))

# 6. the row in UN1CA UI settings: the switch, and a tap opens the page (as Hide my applist)
ROW = ('    <SecSwitchPreferenceScreen android:title="@string/sec_ext_slim_recents_title" android:key="sec_ext_slim_recents" '
       'android:summary="@string/sec_ext_slim_recents_summary" android:fragment="%s" settings:controller="%s" />\n'
       % (PAGE[1:-1].replace("/", "."), SWITCH[1:-1].replace("/", ".")))
xf = root + "/res/xml/sec_ext_ui_settings.xml"
x = open(xf).read()
if 'android:key="sec_ext_slim_recents"' not in x:
    assert x.count("</PreferenceScreen>") == 1, xf
    x = x.replace("</PreferenceScreen>", ROW + "</PreferenceScreen>")
    open(xf, "w").write(x)
assert open(xf).read().count(ROW) == 1, "sec_ext_ui_settings.xml: the Slim recents row"
print("  - switch row in sec_ext_ui_settings.xml opens the page")
PYEOF
unset SECSETTINGS
