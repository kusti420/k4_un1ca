"""kernel_check's last-capability probe: own bounding set first, cap_last_cap only when that says nothing."""
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parents[1]
errors = []


def check(name, bnd, last, want):
    with tempfile.TemporaryDirectory() as d:
        root = Path(d)
        if bnd is not None:
            (root/"proc/self").mkdir(parents=True)
            (root/"proc/self/status").write_text(f"Name:\tsh\nCapEff:\t0000000000000000\nCapBnd:\t{bnd}\nCapAmb:\t0000000000000000\n")
        if last is not None:
            (root/"proc/sys/kernel").mkdir(parents=True)
            (root/"proc/sys/kernel/cap_last_cap").write_text(f"{last}\n")
        out = subprocess.run([os.environ.get("KCHECK_SH", "sh"), str(HERE/"kernel_check"), "--boot"], text=True, capture_output=True,
                             check=True, env=dict(os.environ, KCHECK_UNAME="5.4.0", KCHECK_K612VB="", KCHECK_ROOT=d)).stdout
    summary, props = out.splitlines()
    missing = props.split("sys.kernel_check.missing=")[1].split()[0].split(",")
    unknown = summary.partition("not checked: ")[2].rstrip('"').split(", ")
    got = "missing" if "caps" in missing else "unknown" if "caps" in unknown else "present"
    if got != want:
        errors.append(f"{name}: expected {want}, got {got}: {summary}")


check("40", "000001ffffffffff", None, "present")
check("41", "000003ffffffffff", None, "present")
check("63", "ffffffffffffffff", None, "present")
check("37 (stock 5.4)", "0000003fffffffff", None, "missing")
check("38", "0000007fffffffff", None, "missing")
check("39", "000000ffffffffff", None, "missing")
check("the kernel wins over a stale second source", "0000003fffffffff", 40, "missing")
check("a shell's reduced set alone", "00000000000000c0", None, "unknown")
check("a reduced set without holes", "000000000000001f", None, "unknown")
check("an empty set", "0000000000000000", None, "unknown")
check("a reduced set with cap_last_cap", "00000000000000c0", 40, "present")
check("a reduced set with an old cap_last_cap", "00000000000000c0", 37, "missing")
check("neither", None, None, "unknown")

# the boot check's domain reads no file with the generic proc or sysfs label, so no rule for one may come back
rules = (HERE/"sepolicy.cil").read_text()
for bad in ("(allow kernel_check proc (file", "(allow kernel_check sysfs (file (read"):
    if bad in rules:
        errors.append("sepolicy.cil: " + bad)
if errors:
    raise SystemExit("\n".join(errors))
print("capability probe: 15 passed")
