# Status bar: force a fresh measure of every status icon (see module.prop). The call reuses the existing
# Landroid/view/View;->forceLayout()V method reference in smali_classes3, so no method reference is added.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "Failed to patch the status icon measure cache"
import glob, sys
A = sys.argv[1]
MARK = "# k4 statusbar_icon_measure_cache"
f = glob.glob(A + "/smali*/com/android/systemui/statusbar/phone/StatusIconContainer.smali")
assert len(f) == 1, f
f = f[0]
s = open(f).read()
if MARK in s:
    print("  - StatusIconContainer already patched")
    sys.exit(0)
m0 = s.index(".method public final onMeasure(II)V")
m1 = s.index(".end method", m0)
body = s[m0:m1]
old = "    check-cast v10, Landroid/view/View;\n\n    invoke-virtual {p0, v10, v6, p2}, Landroid/widget/LinearLayout;->measureChild(Landroid/view/View;II)V\n"
assert body.count(old) == 1, "measureChild site"
new = ("    check-cast v10, Landroid/view/View;\n\n    " + MARK + ": bypass the per-view measure cache\n"
       "    invoke-virtual {v10}, Landroid/view/View;->forceLayout()V\n\n"
       "    invoke-virtual {p0, v10, v6, p2}, Landroid/widget/LinearLayout;->measureChild(Landroid/view/View;II)V\n")
s = s[:m0] + body.replace(old, new, 1) + s[m1:]
open(f, "w").write(s)
print("  - StatusIconContainer.onMeasure: icons measured fresh, not from the measure cache")
PYEOF

# The right-side icon row was also frozen by layout weights: statusIcons (0dp, weight 1) inside the wrap_content
# system_icons row, and the 0dp weighted FrameLayout inside the wrap_content status_bar_end_side_content. In a
# wrap_content LinearLayout a weighted 0dp child is re-measured EXACTLY at the width its first pass produced, so one
# short first pass (an icon still 0 px, a state change mid-layout) kept Wi-Fi/mute clipped off the left edge until
# SystemUI restarted (PHONE_A_SERIAL 9.3.206 2026-12-05: statusIcons 65 px, mute x=-81, wifi x=-42). Both rows now
# wrap their content; IndicatorGarden still caps the area through gardenMaxWidth on system_icon_area.
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "Failed to unweight the status icon rows"
import sys
A = sys.argv[1] + "/res/layout/"
edits = {
    "status_bar.xml": ('<FrameLayout android:gravity="end|center" android:layout_width="0.0dp" android:layout_height="match_parent" android:layout_weight="1.0">',
                       '<FrameLayout android:gravity="end|center" android:layout_width="wrap_content" android:layout_height="match_parent">'),
    "system_icons.xml": ('android:id="@id/statusIcons" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0"',
                         'android:id="@id/statusIcons" android:layout_width="wrap_content" android:layout_height="wrap_content"'),
}
for name, (old, new) in edits.items():
    s = open(A + name).read()
    if new in s and old not in s:
        print("  - %s already unweighted" % name)
        continue
    assert s.count(old) == 1, name
    open(A + name, "w").write(s.replace(old, new, 1))
    print("  - %s: status icon row wraps its content" % name)
PYEOF

# Preserve the end row's AlphaOptimizedLinearLayout contract and the icon frame's single pass.
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" "$MODPATH" <<'PYEOF' || ABORT "Failed to reserve QuickStar clock width"
from pathlib import Path
import re, sys, xml.etree.ElementTree as ET
apk, module = map(Path, sys.argv[1:])
xml = apk / 'res/layout/status_bar.xml'
text = xml.read_text()
aid = '{http://schemas.android.com/apk/res/android}id'
row, = [e for e in ET.fromstring(text).iter() if e.get(aid) == '@id/status_bar_end_side_content']
assert row[-2].tag == 'FrameLayout' and row[-2][0].get('layout') == '@layout/system_icons'
assert row[-1].get(aid) == '@id/right_clock_container'
old = 'com.android.keyguard.AlphaOptimizedLinearLayout'
new = 'com.android.systemui.statusbar.phone.ClockAwareEndRow'
assert row.tag in (old, new), row.tag
if row.tag == old:
    pattern = r'<' + re.escape(old) + r'(\s[^>]*android:id="@id/status_bar_end_side_content"[^>]*>.*?)</' + re.escape(old) + '>'
    text, count = re.subn(pattern, lambda m: '<'+new+m[1]+'</'+new+'>', text, flags=re.S)
    assert count == 1
    ET.fromstring(text)
    xml.write_text(text)
host, = apk.glob('smali*/com/android/systemui/statusbar/phone/StatusIconContainer.smali')
source = module / 'ClockAwareEndRow.smali'
host.with_name(source.name).write_bytes(source.read_bytes())
PYEOF
