#!/usr/bin/env python3
"""Parts of the donor product image that can never do anything here must not ship.

Usage: test_dead_overlays.py PRODUCT_DIR [SRC_DIR]
PRODUCT_DIR: product partition of the source firmware or of a built work_dir (read only).
1. A resource overlay without a single resource: idmap2 cannot build an idmap for it ("failed to retrieve loaded
   package at index 0"), OverlayManager keeps it in STATE_NO_IDMAP and tries again on every boot.
2. The display script of the source: no branch of it names an A52s SoC id.
Every such part has to be on the debloat list. Exit 1 on a miss, or when nothing could be read.
"""
import os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

AAPT2 = os.path.expanduser("~/Android/Sdk/build-tools/36.0.0/aapt2")
A52S_SOC = {"475", "497", "498", "499", "515"}  # SM7325 ids of the vendor's own init.qti.display_boot.sh
product = Path(sys.argv[1])
src = Path(sys.argv[2] if len(sys.argv) > 2 else Path(__file__).resolve().parents[3])

def aapt(*args):
    r = subprocess.run([AAPT2, "dump", *args], capture_output=True, text=True)
    return r.stdout

def resources(apk):
    """Number of resources of an overlay; None when the package is not an overlay."""
    if "targetPackage" not in aapt("xmltree", "--file", "AndroidManifest.xml", str(apk)):
        return None
    return len(re.findall(r"^\s+resource 0x", aapt("resources", str(apk)), re.M))

apks = sorted((product / "overlay").rglob("*.apk"))
with ThreadPoolExecutor(8) as pool:
    found = dict(zip(apks, pool.map(resources, apks)))
overlays = {a: n for a, n in found.items() if n is not None}
if not any(overlays.values()):
    sys.exit("INCOMPLETE: no overlay with resources read below %s" % product)
dead = [str(a.relative_to(product)) for a, n in overlays.items() if n == 0]

script = product / "bin/init.qti.display.sh"
if script.is_file():
    text = "\n".join(l for l in script.read_text().splitlines() if not l.lstrip().startswith("#"))
    if not A52S_SOC & set(re.findall(r"\b\d{3}\b", text)):
        dead += ["bin/init.qti.display.sh", "etc/init/init.qti.display.rc"]

env = dict(os.environ, SOURCE_FIRMWARE="SM-S948B/EUX", TARGET_CODENAME="a52sxq", SRC_DIR=str(src),
           WORK_DIR=str(product.parent))
listed = subprocess.run(["bash", "-c", 'LOG(){ :; }; . "$SRC_DIR/target/a52sxq/debloat.sh" >&2; echo "$PRODUCT_DEBLOAT"'],
                        env=env, capture_output=True, text=True)
if "overlay/UwbRROverlay.apk" not in listed.stdout.split():
    sys.exit("INCOMPLETE: debloat list not read: " + listed.stderr[-400:])
missing = [d for d in dead if d not in listed.stdout.split()]
for d in dead:
    print("%s %s" % ("MISSING from debloat" if d in missing else "debloated", d))
print("%d overlays read, %d dead parts, %d still shipped" % (len(overlays), len(dead), len(missing)))
sys.exit(bool(missing))
