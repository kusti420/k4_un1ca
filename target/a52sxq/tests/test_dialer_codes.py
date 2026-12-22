#!/usr/bin/env python3
"""Dialer secret codes: the donor apps behind *#0*#, *#34971539# and *#232338# must ship.

Usage: test_dialer_codes.py [SRC_DIR [WORK_DIR]]
SRC_DIR defaults to the checkout this file lives in; without WORK_DIR only the source check runs.
Source check: unica/debloat.sh must not remove the apps or a provider one of them reads.
Product check (WORK_DIR given): each app is in system/app and its manifest registers its codes; each
required provider ships with its privapp permission file and declares its authority.
Exit 1 on any miss.
"""
import os, re, subprocess, sys, zipfile
from pathlib import Path

APPS = {  # dir -> (package, codes that the phone's CSC keystring table routes to it)
    "HMT": ("com.sec.android.app.hwmoduletest", ["0*", "0437"]),
    "FactoryCameraFB": ("com.sec.factory.camera", ["34971539", "7412365", "4562580"]),
    "WlanTest": ("com.sec.android.app.wlantest", ["232338", "232339", "526"]),
}
# content authority -> (kept app that reads it, priv-app dir, provider package)
PROVIDERS = {
    "com.samsung.android.providers.factory.FactoryTestProvider":
        ("HMT", "FactoryTestProvider", "com.samsung.android.providers.factory"),
}
AAPT2 = os.path.expanduser("~/Android/Sdk/build-tools/36.0.0/aapt2")

def debloated(src):
    text = open(os.path.join(src, "unica/debloat.sh")).read()
    paths = [f"system/app/{d}" for d in APPS]
    for _, d, pkg in PROVIDERS.values():
        paths += [f"system/priv-app/{d}", f"system/etc/permissions/privapp-permissions-{pkg}.xml"]
    return [p for p in paths if re.search(rf"^{re.escape(p)}$", text, re.M)]

def manifest(apk):
    return subprocess.run([AAPT2, "dump", "xmltree", "--file", "AndroidManifest.xml", apk],
                          capture_output=True, text=True, check=True).stdout

def providers(work):
    bad = []
    system = os.path.join(work, "system/system")
    for auth, (app, d, pkg) in PROVIDERS.items():
        user = os.path.join(system, "app", app, app + ".apk")
        if os.path.isfile(user):
            with zipfile.ZipFile(user) as z:
                if not any(auth.encode() in z.read(n) for n in z.namelist() if re.match(r"classes\d*\.dex$", n)):
                    bad.append(f"{app}: no longer names {auth}, update PROVIDERS")
        xml = os.path.join(system, f"etc/permissions/privapp-permissions-{pkg}.xml")
        if not os.path.isfile(xml):
            bad.append(f"{d}: {xml} missing")
        apk = os.path.join(system, "priv-app", d, d + ".apk")
        if not os.path.isfile(apk):
            bad.append(f"{d}: {apk} missing ({app} reads {auth})"); continue
        out = manifest(apk)
        if f'package="{pkg}"' not in out or f'="{auth}"' not in out:
            bad.append(f"{d}: does not provide {auth} as {pkg}")
    return bad

def product(work):
    bad = []
    for d, (pkg, codes) in APPS.items():
        apk = os.path.join(work, "system/system/app", d, d + ".apk")
        if not os.path.isfile(apk):
            bad.append(f"{d}: {apk} missing"); continue
        out = manifest(apk)
        if f'package="{pkg}"' not in out:
            bad.append(f"{d}: package is not {pkg}")
        hosts = set(re.findall(r'android:host\(0x01010028\)="([^"]+)"', out))
        bad += [f"{d}: no receiver for *#{c}#" for c in codes if c not in hosts]
    return bad

def main():
    src = sys.argv[1] if len(sys.argv) > 1 else str(Path(__file__).resolve().parents[3])
    bad = [f"unica/debloat.sh removes {p}" for p in debloated(src)]
    if len(sys.argv) > 2:
        bad += product(sys.argv[2]) + providers(sys.argv[2])
    for b in bad:
        print("FAIL", b)
    if len(sys.argv) <= 2:
        print("dialer codes: product check NOT RUN (no WORK_DIR given)")
    print(f"dialer codes: {len(bad)} problem(s), {len(APPS)} apps and {len(PROVIDERS)} provider(s) checked" + (" in source and product" if len(sys.argv) > 2 else " in source"))
    return 1 if bad else 0

if __name__ == "__main__":
    sys.exit(main())
