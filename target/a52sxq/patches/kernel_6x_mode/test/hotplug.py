"""Replay the actual k6x system table transformation against a stock vendor tree."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
script = (root / "customize.sh").read_text()
fragment = script[script.index("# The HAL also obtains"):script.index('SET_METADATA "vendor" "etc/k6x"')]
stock = Path(sys.argv[1]).read_bytes()
old = b"/sys/module/msm_performance/"
new = b"/sys/kernel/msm_performance/"
event = b"events/cpu_hotplug"
maximum = b"parameters/cpu_max_freq"
expected = stock.replace(old + maximum, new + maximum).replace(old + event, new + event)
with tempfile.TemporaryDirectory() as tmp:
    folder = Path(tmp)
    (folder / "perf").mkdir()
    source = folder / "commonsysnodesconfigs.xml"
    output = folder / "perf" / source.name
    def run(data):
        source.write_bytes(data)
        proc = subprocess.run(["bash", "-ec", 'ABORT() { exit 21; }; PERF=$1; K6X=$1; SRC=$2\n' + fragment,
                               "replay", folder, root])
        assert source.read_bytes() == data
        return proc.returncode
    assert run(stock) == 0
    assert output.read_bytes() == expected, "wrong CPU hotplug or maximum path"
    assert 'genfscon sysfs /kernel/msm_performance/events/cpu_hotplug u:object_r:vendor_sysfs_msm_perf:s0' in (root / 'genfs_contexts_6x').read_text().splitlines()
    for path in (maximum, event):
        assert run(stock.replace(old + path, b"/changed")) == 21
print("6.x CPU maximum and hotplug mapped, stock unchanged, both drifts rejected")
