#!/usr/bin/env python3
"""log_noise sets log.tag.ARGOS=I: argosd's once-a-second D samples are not written, errors still are."""
import pathlib, subprocess, tempfile

mod = pathlib.Path(__file__).resolve().parent.parent / "customize.sh"
with tempfile.TemporaryDirectory() as tmp:
    for d in ("system/system/etc/selinux", "system/system/system_ext/etc/selinux", "vendor/etc/selinux"):
        (pathlib.Path(tmp) / d).mkdir(parents=True)
    for f in ("system/system/etc/selinux/plat_sepolicy.cil", "system/system/system_ext/etc/selinux/system_ext_sepolicy.cil",
              "vendor/etc/selinux/vendor_sepolicy.cil"):
        (pathlib.Path(tmp) / f).write_text("")
    stub = 'SET_PROP() { echo "PROP $*"; }; LOG() { :; }; ABORT() { echo "ABORT $*" >&2; exit 1; }; WORK_DIR="$1"; source "$2"'
    out = subprocess.run(["bash", "-c", stub, "t", tmp, str(mod)], check=True, capture_output=True, text=True).stdout
    assert "PROP system log.tag.ARGOS I" in out.splitlines(), "log.tag.ARGOS=I is not set"
print("ok")
