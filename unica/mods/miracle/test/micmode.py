#!/usr/bin/env python3
"""The mic mode choice may only be offered when the vendor's audio HAL knows the parameter it sends in a phone call.

Runs customize.sh up to the pet detector (all its floating features) with the real SET_FLOATING_FEATURE_CONFIG."""
import re
import subprocess
import sys
import tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[4]
KEY = "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_MICMODE_QUICK_PANEL"
STUBS = """set -eu
LOG() { :; }
LOG_STEP_IN() { :; }
LOG_STEP_OUT() { :; }
LOGE() { echo "$*" >&2; }
_CHECK_NON_EMPTY_PARAM() { [ "$2" ]; }
"""
# name, wanted value, value in the source's file, HAL file, text in the HAL
CASES = [
    # SM7325: the HAL has the internet call keys only
    ("a52s HAL", None, "TRUE", "lib/hw/audio.primary.lahaina.so", "l_mic_input_control_mode"),
    ("a52s HAL, 2mic", None, None, "lib/hw/audio.primary.lahaina.so", "l_mic_input_control_mode_2mic"),
    # SM8850
    ("s26 HAL", "TRUE", "TRUE", "lib64/hw/libaudiocorehal.qti.so", "l_mic_input_control_mode_call"),
    ("s26 HAL, new key", "TRUE", None, "lib64/hw/libaudiocorehal.qti.so", "l_mic_input_control_mode_call"),
    ("unknown vendor", None, "TRUE", None, None),
]


def main():
    utils = (SRC / "scripts/utils/module_utils.sh").read_text()
    func = re.findall(r"^SET_FLOATING_FEATURE_CONFIG\(\)\n.*?^}\n", utils, re.M | re.S)
    mod = (SRC / "unica/mods/miracle/customize.sh").read_text()
    part, found, _ = mod.partition("# Pet detection")
    assert len(func) == 1 and found and KEY in part, "the tested parts are not where this test looks"
    bad = 0
    for name, want, source, hal, text in CASES:
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            xml = work / "system/system/etc/floating_feature.xml"
            for d in (xml.parent, work / "vendor/lib/hw", work / "vendor/lib64/hw"):
                d.mkdir(parents=True)
            line = f"    <{KEY}>{source}</{KEY}>\n" if source else ""
            xml.write_text(f"<SecFloatingFeatureSet>\n{line}</SecFloatingFeatureSet>\n")
            if hal:
                (work / "vendor" / hal).write_bytes(b"x\0" + text.encode() + b"\0y")
            script = work / "run.sh"
            script.write_text(STUBS + func[0] + part)
            subprocess.run(["bash", str(script)], check=True, env={"PATH": "/usr/bin:/bin", "WORK_DIR": tmp})
            out = xml.read_text()
            assert "GENAI_CONFIG_LLM_VERSION>" in out, f"{name}: the module part did not run"
            got = re.findall(f"<{KEY}>(.*)</{KEY}>", out)
        ok = got == ([want] if want else [])
        bad += not ok
        print("ok  " if ok else "FAIL", f"{name}: offered {got or 'no'}, wanted {want or 'no'}")
    return 1 if bad else 0


sys.exit(main())
