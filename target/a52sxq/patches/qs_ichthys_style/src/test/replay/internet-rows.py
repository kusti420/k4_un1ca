#!/usr/bin/env python3
"""The Internet dialog's Wi-Fi rows may not have a fixed height (dialog/internet_rows.py on the last build's layouts).

The measured check, every text size, is src/test/render/internet.sh (needs apktool and the Robolectric cache).
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

module = Path(__file__).resolve().parents[3]
tree = Path(os.environ.get("K4_TREE", Path.home() / "agents/claude-handoff/oneui9-205-private"))
res = tree / "out/target/a52sxq/apktool/system_ext/priv-app/SystemUI/SystemUI.apk/res"
script = module / "dialog/internet_rows.py"
names = ("layout/internet_list_item.xml", "layout/internet_connectivity_dialog.xml")

calls = (module / "customize.sh").read_text()
assert calls.count("dialog/internet_rows.py") == 1, "customize.sh does not run dialog/internet_rows.py"
if not all((res / n).is_file() for n in names):
    print("SKIPPED PART: internet dialog rows not checked, no decoded SystemUI under %s (K4_TREE)" % res, file=sys.stderr)
    sys.exit(0)

with tempfile.TemporaryDirectory() as tmp:
    out = Path(tmp)
    (out / "layout").mkdir()
    for n in names:
        shutil.copy(res / n, out / n)
    run = [sys.executable, str(script), str(out)]
    subprocess.run(run, check=True, capture_output=True)
    once = [(out / n).read_bytes() for n in names]
    subprocess.run(run, check=True, capture_output=True)
    assert once == [(out / n).read_bytes() for n in names], "a second run changes the layouts again"
    for n in names:
        xml = (out / n).read_text()
        fixed = re.findall(r'android:layout_height="@dimen/internet_dialog_wifi_network_height"', xml)
        assert not fixed, "%s: %d element(s) still have the fixed row height" % (n, len(fixed))
    # a layout that no longer matches stops the build and nothing is written
    bad = out / names[1]
    bad.write_text(bad.read_text().replace("@id/wifi_connected_layout", "@id/renamed"))
    before = [(out / n).read_bytes() for n in names]
    assert subprocess.run(run, capture_output=True).returncode != 0, "a missing row was not reported"
    assert before == [(out / n).read_bytes() for n in names], "a failed run wrote a layout"
print("internet dialog rows: OK", file=sys.stderr)
