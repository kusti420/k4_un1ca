"""Run the actual boot diagnostic with synthetic proc files on both kernel lines."""
import os
from pathlib import Path
import subprocess
import tempfile

script = Path(__file__).resolve().parents[1].joinpath("kernel_check").read_text()
controllers = "cpuset cpu cpuacct blkio memory freezer".split()
fault = """
grep() {
    case "$*" in
        *"$KCHECK_ROOT/proc/cgroups")
            case "$*" in *"$FAULT"*) return 2 ;; esac ;;
    esac
    command grep "$@"
}
"""


def check(release, root, label, expected, inject=""):
    data = (fault if inject else "") + script
    proc = subprocess.run(["sh", "-s", "--", "--boot"], input=data, text=True,
                          capture_output=True, check=True, env=dict(os.environ,
                          KCHECK_UNAME=release, KCHECK_K612VB="1" if release.startswith("6.") else "0", KCHECK_ROOT=str(root), FAULT=inject))
    summary, props = proc.stdout.splitlines()
    missing = props.split("sys.kernel_check.missing=")[1].split()[0].split(",")
    unknown = summary.partition("not checked: ")[2].rstrip('"').split(", ")
    if (("cgroups" in missing) != (expected == "missing")
            or ("cgroups" in unknown) != (expected == "unknown")
            or ("Android cgroup setup fails" in summary) != (expected == "missing")
            or (expected == "missing" and "sys.kernel_check.ok=0" not in props)):
        return f"{release} {label} expected {expected}, got {summary} {props}"


errors = []
with tempfile.TemporaryDirectory() as d:
    root = Path(d)
    for name in ("sys/kernel/btf/vmlinux", "sys/class/power_supply/battery/pd_disable"):
        (root/name).parent.mkdir(parents=True)
        (root/name).touch()
    cg = root/"proc/cgroups"
    cg.parent.mkdir()
    full = "".join(f"{name} 0 1 1\n" for name in controllers)
    for release in ("5.4.0", "6.12.97"):
        cg.write_text(full)
        errors.append(check(release, root, "complete", "present"))
        for name in controllers:
            cg.write_text(full.replace(f"{name} 0 1 1\n", ""))
            errors.append(check(release, root, name, "missing"))
            cg.write_text(full)
            errors.append(check(release, root, name, "unknown", "^" + name + "["))
        cg.unlink()
        cg.mkdir()
        errors.append(check(release, root, "directory", "unknown"))
        cg.rmdir()
if any(errors):
    raise SystemExit("\n".join(filter(None, errors)))
print(f"cgroup boot diagnostics: {len(errors)} passed")
