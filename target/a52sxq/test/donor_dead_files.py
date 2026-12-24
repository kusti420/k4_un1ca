#!/usr/bin/env python3
# Copyright (c) 2026 kusti420
# SPDX-License-Identifier: GPL-3.0-or-later
"""S26 Ultra files that nothing on the A52s can open leave the build, and stay when something can.

Runs the blocks of debloat.sh and post_mods.d/log_video_luts.sh on small trees.
Usage: donor_dead_files.py [target/a52sxq] [WORK_DIR: also print what goes from a real build, read only]"""
import os
import subprocess
import sys
import tempfile
from pathlib import Path

TARGET = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
S = "system/system/"
MODEL = S + "etc/mediacontextanalyzer/07-21_Locator_SM8850-SNPE239.dlc"
QVIRT = {"product/bin/vendor.qti.qvirt-service": "", "product/bin/init.qti.display.sh": "", "product/lib64/libbase.so": "",
         "product/etc/init/vendor.qti.qvirt-service.rc": "service vendor.qvirtservice /product/bin/x\n  disabled\n"}
LIB = S + "lib64/libgpptxr.so"
LUT = S + "cameradata/logCubefiles/3DLUT.cube"
RC = S + "etc/init/hw/init.rc"
FF = S + "etc/floating_feature.xml"
ACTION = ("# Log\non property:persist.sys.loglut_preloaded=\n\n    mkdir /data/vendor/LogVideofilters 0775 system system\n"
          "\tcopy  /system/cameradata/logCubefiles/a /data/vendor/LogVideofilters/a\n\t#exec x\n"
          "    setprop persist.sys.loglut_preloaded preload_done\n")
INIT = "on boot\n    start a\n\n" + ACTION + "\non property:b=1\n    start b\n"
LEFT = "on boot\n    start a\n\n# Log\n\non property:b=1\n    start b\n"
NO_KEY = "<SecFloatingFeatureSet>\n</SecFloatingFeatureSet>\n"
KEY = NO_KEY.replace("\n<", "\n    <SEC_FLOATING_FEATURE_CAMERA_CONFIG_LOG_VIDEO>V1.0</SEC_FLOATING_FEATURE_CAMERA_CONFIG_LOG_VIDEO>\n<")

DEBLOAT_CASES = {
    "models, vendor without SNPE 2": ({MODEL: "", S + "etc/mediacontextanalyzer/Locator.dlc": "->07-21_Locator_SM8850-SNPE239.dlc"},
                                      "system/etc/mediacontextanalyzer"),
    "models, vendor with SNPE 2": ({MODEL: "", "vendor/lib64/libSnpeHtpV68Stub.so": ""}, ""),
    "models for another chip": ({MODEL: "", MODEL.replace("SM8850", "SM7325"): ""}, "abort"),
    "qvirt, never started": (QVIRT, "bin/vendor.qti.qvirt-service bin/vendor.qti.qvirt-service_rs "
                             "etc/init/vendor.qti.qvirt-service.rc etc/init/vendor.qti.qvirt-service_rs.rc "
                             "etc/vintf/manifest/vendor.qti.qvirt-service.xml lib64"),
    "qvirt, started by the vendor": (dict(QVIRT, **{"vendor/etc/init/a.rc": "on boot\n    start vendor.qvirtservice\n"}), ""),
    "qvirt, not disabled": (dict(QVIRT, **{"product/etc/init/vendor.qti.qvirt-service.rc": "service vendor.qvirtservice x\n"}), ""),
    "qvirt, another program in product": (dict(QVIRT, **{"product/bin/other": ""}),
                                          "bin/vendor.qti.qvirt-service bin/vendor.qti.qvirt-service_rs "
                                          "etc/init/vendor.qti.qvirt-service.rc etc/init/vendor.qti.qvirt-service_rs.rc "
                                          "etc/vintf/manifest/vendor.qti.qvirt-service.xml"),
    "library nobody names": ({LIB: "libgpptxr.so"}, "system/lib64/libgpptxr.so"),
    "library another one opens": ({LIB: "", S + "lib64/liba.so": "x\0libgpptxr.so\0"}, ""),
    "library offered to apps": ({LIB: "", S + "etc/public.libraries-a.txt": "libgpptxr.so\n"}, ""),
    "none of the files": ({"product/bin/init.qti.display.sh": ""}, ""),
}
LUT_CASES = {
    "tables, no Log video": ({LUT: "", RC: INIT, FF: NO_KEY}, "removed", LEFT),
    "tables, Log video key": ({LUT: "", RC: INIT, FF: KEY}, "kept", INIT),
    "tables, camera with Log video": ({LUT: "", RC: INIT, FF: NO_KEY, S + "cameradata/camera-feature.xml":
                                       '<local name="SUPPORT_LOG_VIDEO" value="true"/>'}, "kept", INIT),
    "tables, no feature file": ({LUT: "", RC: INIT}, "abort", INIT),
    "tables, unknown init action": ({LUT: "", RC: INIT.replace("preload_done", "x"), FF: NO_KEY}, "abort",
                                    INIT.replace("preload_done", "x")),
    "tables, action runs into the next one": ({LUT: "", RC: INIT.replace("    setprop persist.sys.loglut_preloaded preload_done\n", "") +
                                               "    setprop persist.sys.loglut_preloaded preload_done\n", FF: NO_KEY}, "abort", None),
}
COMMON = 'ABORT() { echo abort; exit 0; }\nLOG() { :; }\n'


def run(script, folder):
    result = subprocess.run(["bash", "-c", COMMON + script], capture_output=True, text=True,
                            env=dict(os.environ, WORK_DIR=str(folder), SRC_DIR=str(TARGET.resolve().parents[1])))
    return " ".join(result.stdout.split())


def debloat(folder):
    text = (TARGET / "debloat.sh").read_text()
    begin = text.find("\nMCA_MODELS=")
    block = text[begin:] if begin >= 0 else ""
    return run(f'SYSTEM_DEBLOAT=""; PRODUCT_DEBLOAT=""\n{block}\necho $SYSTEM_DEBLOAT $PRODUCT_DEBLOAT', folder)


def tables(folder):
    step = TARGET / "post_mods.d/log_video_luts.sh"
    if not step.exists() or step.name not in (TARGET / "post_mods.sh").read_text():
        return "kept"
    out = run('source "$SRC_DIR/scripts/utils/module_utils.sh"\nABORT() { echo abort; exit 0; }\nLOG() { :; }\n'
              'DELETE_FROM_WORK_DIR() { echo "deleted $1 $2"; }\n' + step.read_text(), folder)
    return {"deleted system system/cameradata/logCubefiles": "removed", "": "kept"}.get(out, out)


def main():
    failed = 0

    def report(name, good, got):
        nonlocal failed
        print("ok  " if good else "FAIL", f"{name}: {got or 'nothing goes'}")
        failed += not good

    def plant(folder, files):
        for path, data in files.items():
            Path(folder, path).parent.mkdir(parents=True, exist_ok=True)
            if data.startswith("->"):
                Path(folder, path).symlink_to(data[2:])
            else:
                Path(folder, path).write_text(data)

    for name, (files, wanted) in DEBLOAT_CASES.items():
        with tempfile.TemporaryDirectory() as folder:
            plant(folder, files)
            got = debloat(folder)
        report(name, got == wanted, got)
    for name, (files, wanted, init) in LUT_CASES.items():
        with tempfile.TemporaryDirectory() as folder:
            plant(folder, files)
            got = tables(folder)
            left = Path(folder, RC).read_text()
        report(name, got == wanted and init in (None, left), got)
    # the models may only go where unica/mods/miracle switches the feature off
    mod = (TARGET.resolve().parents[1] / "unica/mods/miracle/customize.sh").read_text()
    report("same vendor test as unica/mods/miracle",
           all('ls "$WORK_DIR/vendor/lib64/"libSnpeHtpV*Stub.so' in t for t in (mod, (TARGET / "debloat.sh").read_text())), "checked")
    if len(sys.argv) > 2:
        print("real build:", debloat(sys.argv[2]))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
