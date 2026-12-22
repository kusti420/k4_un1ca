"""Replay the installed netd restart hook across the framework handoff."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
donor = """service netd1shot /system/bin/netd oneshot
    oneshot

service netd /system/bin/netd
    disabled
    onrestart restart zygote
    onrestart restart zygote_secondary
"""
body = (root / "customize.sh").read_text()
if "# BEGIN netd recovery" in body:
    body = body.split("# BEGIN netd recovery\n")[1].split("# END netd recovery\n")[0]
else:
    body = ":"  # Reproduce the unmodified donor on the old branch.


def install(data, reject=False):
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "etc/init/netd.rc"
        path.parent.mkdir(parents=True)
        path.write_text(data)
        proc = subprocess.run(["bash", "-eu", "-c",
                               'ABYSS_SYS=$1; ABORT(){ exit 17; };\n'+body,
                               "test", tmp], capture_output=True)
        assert proc.returncode == (17 if reject else 0), proc
        if not reject and len(sys.argv) > 1:
            subprocess.run([sys.argv[1], str(path)], check=True)
        return path.read_text()


def replay(data, state):
    # AOSP CheckEvent: event name and current property must both match.
    service = data.split("service netd /system/bin/netd\n")[1].split("\n\n")[0]
    events = []
    restarts = []
    for line in service.splitlines():
        words = line.split()
        if words[:2] == ["onrestart", "trigger"]:
            events.append(words[2])
        elif words[:2] == ["onrestart", "restart"]:
            restarts.append(words[2])
    for block in data.split("\n\n"):
        if not block.startswith("on "):
            continue
        header, cmd = block.strip().splitlines()
        _, name, op, prop = header.split()
        assert op == "&&" and prop.startswith("property:sys.abyss.state=")
        if name in events and prop.split("=")[1] == (state or ""):
            assert cmd.strip() == "restart zygote"
            restarts.append("zygote")
    assert restarts.count("zygote_secondary") == 1
    return restarts.count("zygote")


rc = install(donor)
for state in (None, "", "off", "entering", "active", "leaving"):
    expected = int(state in (None, "", "off"))
    assert replay(rc, state) == expected, f"netd recovered zygote incorrectly in {state!r}"
assert rc.split("service netd /")[0] == donor.split("service netd /")[0]
abyss = (root / "abyss.rc").read_text()
enter = abyss.split("    setprop sys.abyss.state entering\n")[1].split("    setprop sys.abyss.state active\n")[0]
assert "    stop zygote\n" in enter and "    stop netd\n" not in enter
leave = abyss.split("    setprop sys.abyss.state leaving\n")[1].split("    setprop sys.abyss.state off\n")[0]
assert leave.index("    stop netd\n    start netd\n") < leave.index(
    "on property:sys.abyss.leave_stage=framework && property:sys.abyss.state=leaving\n    start zygote\n")
hook = "    onrestart restart zygote\n"
for malformed in (rc, donor.replace(hook, ""), donor+hook, hook+donor.replace(hook, "")):
    install(malformed, reject=True)
assert replay(rc.replace("state=off", "state=active"), "active") == 1
assert replay(rc.replace("state=off", "state=active"), "off") == 0
print("netd recovery: six lifecycle states, handoff and malformed policies passed")
