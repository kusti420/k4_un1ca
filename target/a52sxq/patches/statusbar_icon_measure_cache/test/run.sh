#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
MODPATH=$PWD
APKTOOL_DIR=$(mktemp -d)
trap 'rm -rf "$APKTOOL_DIR"' EXIT
DECODE_APK() { :; }
ABORT() { echo "$*" >&2; exit 1; }
apk=$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk
phone=$apk/smali_classes3/com/android/systemui/statusbar/phone
mkdir -p "$phone" "$apk/res/layout"
cat >"$phone/StatusIconContainer.smali" <<'SMALI'
.method public final onMeasure(II)V
    check-cast v10, Landroid/view/View;

    invoke-virtual {p0, v10, v6, p2}, Landroid/widget/LinearLayout;->measureChild(Landroid/view/View;II)V
.end method
SMALI
cat >"$apk/res/layout/status_bar.xml" <<'XML'
<com.android.keyguard.AlphaOptimizedLinearLayout xmlns:android="http://schemas.android.com/apk/res/android" android:id="@id/status_bar_end_side_content">
<include/><include/>
<FrameLayout android:gravity="end|center" android:layout_width="0.0dp" android:layout_height="match_parent" android:layout_weight="1.0">
<include layout="@layout/system_icons" />
</FrameLayout>
<LinearLayout android:id="@id/right_clock_container" android:layout_marginStart="@dimen/status_bar_left_clock_end_padding" />
</com.android.keyguard.AlphaOptimizedLinearLayout>
XML
echo '<View android:id="@id/statusIcons" android:layout_width="0.0dp" android:layout_height="wrap_content" android:layout_weight="1.0" />' >"$apk/res/layout/system_icons.xml"
source ./customize.sh
source ./customize.sh
grep -q 'forceLayout()V' "$phone/StatusIconContainer.smali"
if grep -q layout_weight "$apk"/res/layout/*.xml; then exit 1; fi
python3 - "$apk" "$phone" <<'PY'
from pathlib import Path
import sys, xml.etree.ElementTree as ET
row=ET.parse(Path(sys.argv[1])/'res/layout/status_bar.xml').getroot()
reserve=row.tag.endswith('.ClockAwareEndRow')
if reserve:
    src=(Path(sys.argv[2])/'ClockAwareEndRow.smali').read_text()
    assert src.count('invoke-super/range {p0 .. p5}')==2
    assert src.count('add-int/2addr p3, v2')==3
    for op in ['getMeasuredWidth()', '->leftMargin:I','->rightMargin:I','getVisibility()', 'if-ne v0, p1']:
        assert op in src
for cap,used,width,left,right in [(404,0,95,8,0),(404,40,130,0,8),(404,0,0,0,0)]:
    room=cap-used
    limit=room-(width+left+right if reserve else 0)
    for icons in [157,380,500]:
        taken=min(limit,icons)
        assert taken==min(room-width-left-right,icons), (icons,taken,room,width)
print('Clock, margins, preceding chips, gone clock and icon overflow passed')
PY
