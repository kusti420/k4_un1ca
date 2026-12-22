"""Check the HYPER ownership rule against an extracted ROM vendor partition."""
import json
import shlex
import sys
from pathlib import Path

vendor = Path(sys.argv[1])
rc = Path(__file__).resolve().parents[1] / "a52sxq_kernel_6x.rc"
resources = json.loads((vendor / "etc/hyper/config_chipset.json").read_text())["Resources"]
prime, = [resource for resource in resources if resource["Name"] == "CoreNumPrimeMax"]
node = prime["BoostPath"]
assert prime["Handler"] == "sysfs" and node == "/sys/devices/system/cpu/cpu7/core_ctl/max_cpus"

service_rc = (vendor / "etc/init/hyper-default-sec.rc").read_text()
service = service_rc.split("service vendor.samsung.hardware.hyper-default ", 1)[1].split("\n\n", 1)[0]
assert any(line.split() == ["user", "system"] for line in service.splitlines())

events = []
for line in rc.read_text().splitlines():
    words = shlex.split(line, comments=True)
    if not words:
        continue
    if words[0] == "on":
        trigger = words[1:]
    elif words[0] in ("chmod", "chown") and "/core_ctl/" in words[-1]:
        assert words == ["chown", "system", "root", node], words
        events.append(trigger)

kernel = "property:ro.boot.a52sxq.k612vb=1"
assert events == [
    ["early-boot", "&&", kernel],
    ["property:vendor.post_boot.parsed=1", "&&", kernel],
], events
print("HYPER uid, prime-max handler, 6.x triggers and single-node scope verified")
