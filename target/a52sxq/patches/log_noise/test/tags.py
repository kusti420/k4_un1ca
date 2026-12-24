#!/usr/bin/env python3
"""log_noise sets a level that drops the debug flood of each listed tag and keeps its errors."""
import os
import subprocess

HERE = os.path.dirname(os.path.abspath(__file__))
# Run the module's own SET_PROP lines; everything else in customize.sh edits an unpacked ROM.
script = 'SET_PROP() { printf "%s=%s\\n" "$2" "$3"; }\n' + "".join(
    line for line in open(os.path.join(HERE, "..", "customize.sh")) if line.startswith("SET_PROP "))
props = dict(line.split("=", 1) for line in subprocess.run(
    ["bash", "-c", script], check=True, capture_output=True, text=True).stdout.splitlines())

ORDER = "VDIWE"
# tag -> (highest level of the noise, lowest level that must still be printed)
TAGS = {"SatelliteController": ("D", "W"), "TelephonyConfigUpdateInstallReceiver": ("D", "W")}
for tag, (noise, keep) in TAGS.items():
    level = props.get("log.tag." + tag, "V")
    assert ORDER.index(noise) < ORDER.index(level) <= ORDER.index(keep), "%s: level %s" % (tag, level)
print("ok")
