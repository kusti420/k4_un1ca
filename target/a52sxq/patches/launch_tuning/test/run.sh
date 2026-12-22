#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/../.."
python3 -I - <<'PY'
"""Check both descriptions against the shared init switch without touching a device."""
from pathlib import Path
import re

kernel = Path("kernel_6x_mode/a52sxq_kernel_6x.rc")
launch = Path("launch_tuning/a52sxq_launch_tuning.rc")
flag = "property:ro.boot.a52sxq.k612vb=1"
switch = "sys.a52sxq.k6x_perf"
control = "persist." + switch


def actions(path):
    for line in path.read_text().splitlines():
        if line.startswith("on "):
            trigger = line
        elif line.startswith("    "):
            yield trigger, line.strip()


(trigger, assignment), = [(t, cmd) for t, cmd in actions(kernel)
                         if cmd.startswith("setprop " + switch + " ")]
assert trigger == "on zygote-start && " + flag
default = re.fullmatch(re.escape("setprop " + switch + " ${" + control + ":-")
                       + r"(on|off)\}", assignment).group(1)
for path, event, marker, count in (
    (kernel, "early-boot", "mount none /vendor/etc/k6x/", 4),
    (launch, "property:vendor.post_boot.parsed=1", "/scaling_governor walt", 3),
):
    triggers = [t for t, cmd in actions(path) if marker in cmd]
    assert triggers == [f"on {event} && {flag} && property:{switch}=on"] * count, triggers

for override, expected in [(None, "on"), ("on", "on"), ("off", "off"), ("unknown", "unknown")]:
    for k612vb in ("1", "0", None):
        selected = (default if override is None else override) if k612vb == "1" else None
        assert selected == (expected if k612vb == "1" else None), (k612vb, override, selected)
print(f"fallback={default}, 4 HAL mounts and 3 governor writes gated, 12 selection cases passed")

errors = []
for path in (kernel, launch, kernel.with_name("module.prop"), launch.with_name("module.prop")):
    text = path.read_text()
    if re.findall(r"\b(on|off) by default\b", text.lower()) != [default]:
        errors.append(f"{path} default disagrees with {assignment}")
    if f"setprop {control} off" not in text or f"setprop {control} on" in text:
        errors.append(f"{path} missing or misleading off control")
    if ":-off}" in text and default == "on":
        errors.append(f"{path} obsolete off fallback")
    if path != kernel and kernel.name not in text:
        errors.append(f"{path} missing switch source")
if errors:
    raise SystemExit("\n".join(errors))
print("Both module descriptions and both init comments agree with the switch")
PY
