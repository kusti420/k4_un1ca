#!/usr/bin/env python3
"""Dialer secret codes: the donor apps behind *#0*#, *#34971539# and *#232338# must ship.

Usage: dialer_codes_test.py SRC_DIR [WORK_DIR]
Source check: unica/debloat.sh must not remove the apps.
Product check (WORK_DIR given): each app is in system/app and its manifest registers its codes.
Exit 1 on any miss.
"""
import os, re, subprocess, sys

APPS = {  # dir -> (package, codes that the phone's CSC keystring table routes to it)
    "HMT": ("com.sec.android.app.hwmoduletest", ["0*", "0437"]),
    "FactoryCameraFB": ("com.sec.factory.camera", ["34971539", "7412365", "4562580"]),
    "WlanTest": ("com.sec.android.app.wlantest", ["232338", "232339", "526"]),
}
AAPT2 = os.path.expanduser("~/Android/Sdk/build-tools/36.0.0/aapt2")

def debloated(src):
    text = open(os.path.join(src, "unica/debloat.sh")).read()
    return [d for d in APPS if re.search(rf"^system/app/{re.escape(d)}$", text, re.M)]

def product(work):
    bad = []
    for d, (pkg, codes) in APPS.items():
        apk = os.path.join(work, "system/system/app", d, d + ".apk")
        if not os.path.isfile(apk):
            bad.append(f"{d}: {apk} missing"); continue
        out = subprocess.run([AAPT2, "dump", "xmltree", "--file", "AndroidManifest.xml", apk],
                             capture_output=True, text=True, check=True).stdout
        if f'package="{pkg}"' not in out:
            bad.append(f"{d}: package is not {pkg}")
        hosts = set(re.findall(r'android:host\(0x01010028\)="([^"]+)"', out))
        bad += [f"{d}: no receiver for *#{c}#" for c in codes if c not in hosts]
    return bad

def main():
    src = sys.argv[1]
    bad = [f"unica/debloat.sh removes system/app/{d}" for d in debloated(src)]
    if len(sys.argv) > 2:
        bad += product(sys.argv[2])
    for b in bad:
        print("FAIL", b)
    print(f"dialer codes: {len(bad)} problem(s), {len(APPS)} apps checked" + (" in source and product" if len(sys.argv) > 2 else " in source"))
    return 1 if bad else 0

if __name__ == "__main__":
    sys.exit(main())
