#!/usr/bin/env python3
"""pin_ghosts.py LOG_FOLDER [WORK_DIR]: files Pageboost pinned at boot although ART ran another copy. Exit 1 = found, 2 = cannot tell.
Evidence: odrefresh reports valid or fresh artifacts in /data ("Boot images on /data OK", "Compiling boot classpath"), or the collector property is CMC."""
import os, re, sys

d = sys.argv[1]
log = open(d + "/logcat.txt", errors="replace").read()
prop = open(d + "/getprop.txt", errors="replace").read()
pins = sorted(set(re.findall(r"Pageboost: successfully pinned (\S+)", log)))
if not pins:
    print("no pin line in this log"); sys.exit(2)
on_data = re.search(r"odrefresh: (Boot images on /data OK|Compiling boot classpath)", log) or \
    "[persist.device_config.runtime_native_boot.enable_uffd_gc_2]: [true]" in prop
z32 = re.search(r"^\[ro\.zygote\]: \[(?!zygote64\])", prop, re.M)
bad = [p for p in pins if (p.endswith((".odex", ".oat")) and p.startswith("/system/") and on_data) or
       (p.startswith("/system/lib/") and not z32)]
total = 0
for p in bad:
    f = os.path.join(sys.argv[2], "system" + p) if len(sys.argv) > 2 else ""
    n = os.path.getsize(f) if os.path.isfile(f) else 0
    total += n
    print("GHOST PIN %s %.1f MB" % (p, n / 1e6))
print("%d pinned, %d not in use, %.1f MB" % (len(pins), len(bad), total / 1e6))
sys.exit(1 if bad else 0)
