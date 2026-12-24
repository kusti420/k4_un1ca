#!/usr/bin/env python3
"""Runs the /odm/lib64 block of debloat.sh on small trees. Usage: odm_camera_graphs.py [DEBLOAT_SH]"""
import os
from pathlib import Path
import subprocess
import sys
import tempfile

DEBLOAT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1] / "debloat.sh"
GRAPH = "odm/lib64/bm6a81v08s14n04.bin"
ENGINE = "vendor/lib64/libbitmlenginev2.so"
CASES = {
    "A52s vendor": ({GRAPH: b"", ENGINE: b"x\0/vendor/lib/rfsa/adsp/\0bm2n00.bin\0"}, "removed"),
    "vendor that reads the graphs": ({GRAPH: b"", ENGINE: b"x\0/odm/lib64/\0.sm8850\0"}, "kept"),
    "vendor with the remosaic library": (
        {GRAPH: b"", "vendor/lib64/libmlremosaicengine.so": b"\0/odm/lib64/gaussianfiltcoeff.bin\0"}, "kept"),
    "another file in the folder": ({GRAPH: b"", "odm/lib64/libother.so": b""}, "abort"),
    "no such folder": ({"odm/etc/group": b""}, "kept"),
}
SHELL = """
ABORT() { echo abort; exit 0; }
LOG() { :; }
ODM_DEBLOAT=""
%s
if grep -q -x "lib64" <<< "$ODM_DEBLOAT"; then echo removed; else echo kept; fi
"""


def main():
    text = DEBLOAT.read_text()
    begin, end = text.find("\nODM_GRAPHS="), text.find("\nunset ODM_GRAPHS")
    block = text[begin:end] if 0 <= begin < end else ""
    failed = 0
    for name, (files, wanted) in CASES.items():
        with tempfile.TemporaryDirectory() as folder:
            for path, data in files.items():
                target = Path(folder, path)
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(data)
            got = subprocess.run(["bash", "-c", SHELL % block], env=dict(os.environ, WORK_DIR=folder),
                                 capture_output=True, text=True).stdout.strip()
        print("ok  " if got == wanted else "FAIL", f"{name}: {got}, wanted {wanted}")
        failed += got != wanted
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
