# K4_UN1CA Settings > UI settings: puts the rows that the patches appended into groups. Sourced from post_mods.sh after
# every */settings.sh, because only then is the page complete. A row that has no place in the list below stops the
# build, so a new option cannot end up in a random spot. System settings is static (unica/mods/settings).
python3 - "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/res/xml/sec_ext_ui_settings.xml" << 'PYEOF' || ABORT "settings_layout: K4 UI settings page"
import re, sys
path = sys.argv[1]
GROUPS = (
    (None, ("sec_ext_native_blur", "sec_ext_lock_shortcut_corners", "sec_ext_oneui6_volume",
            "sec_ext_boot_sound")),
    ("home_clock", ("sec_ext_home_depth_clock", "sec_ext_home_depth_clock_style", "sec_ext_home_depth_clock_position",
                    "sec_ext_home_depth_clock_color")),
    ("experimental", ("sec_ext_slim_recents", "sec_ext_shoal_page")),
)
x = open(path).read()
head = x.index(">\n", x.index("<PreferenceScreen")) + 2
end = x.index("</PreferenceScreen>")
body = re.sub(r"    (?:<SecPreferenceCategory [^>]*>|</SecPreferenceCategory>)\n", "", x[head:end])   # an earlier run
body = body.replace("    <com.samsung.android.settings.widget.SecInsetCategoryPreference />\n", "")
rows = [m.group(0) for m in re.finditer(r"    <(\w[\w.]*) [^>]*(?:(?<=/)>|(?<!/)>.*?\n    </\1>)\n", body, re.S)]
assert "".join(rows) == body and all(r.count("android:key=") == 1 for r in rows), "a row on the page was not understood"
keys = [re.search(r'android:key="([^"]+)"', r).group(1) for r in rows]
assert len(set(keys)) == len(keys), "a key is on the page twice"
left, out = dict(zip(keys, rows)), ""
for name, want in GROUPS:
    part = ""
    for w in want:
        for k in [k for k in left if k == w or (w.endswith("*") and k.startswith(w[:-1]))]:
            part += left.pop(k)
    if name and part:
        part = ('    <SecPreferenceCategory android:title="@string/sec_ext_category_%s" android:key="sec_ext_category_%s">\n'
                % (name, name)) + part + "    </SecPreferenceCategory>\n"
    out += part
assert not left, "no group for: %s (add it to target/a52sxq/settings_layout.sh)" % ", ".join(left)
open(path, "w").write(x[:head] + out + x[end:])
print("  - %d rows in groups" % len(rows))
PYEOF
