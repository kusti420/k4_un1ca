#!/usr/bin/env python3
"""Replay shim death against published init states, without a phone."""
from collections import Counter
from pathlib import Path
import sys

clients = """ril-daemon vendor.audio-hal sec-camera-provider-4-0 gnss_service
nfc_hal_service vendor.qti.hardware.display.composer display-color-hal-1-0
perf-hal-2-2 drk_hal emservice cass vendor.ipacm vendor.cnss_diag""".split()
rc = Path(sys.argv[1]) if len(sys.argv) > 1 else (
    Path(__file__).resolve().parents[1] / "android.system.suspend-hidl-shim.rc")
commands = []
event = None
for line in rc.read_text().splitlines():
    words = line.split("#")[0].split()
    if not words:
        continue
    if words[0] == "service":
        assert words[1] == "system_suspend_hidl"
        event = None
    elif words[0] == "on":
        _, event, op, guard = words
        assert op == "&&" and guard.startswith("property:init.svc.")
        key, value = guard[len("property:init.svc."):].split("=")
    elif event is None:
        if words[0] == "onrestart":
            commands.append((None, None, None, words[1:]))
    else:
        commands.append((event, key, value, words))


def recover(states, reaped=None):
    """ActionManager matches conditions at dispatch. do_restart checks again at execution."""
    queue = [None]
    restarted = Counter()
    for current in queue:
        assert len(queue) <= 2, "repeated event"
        for event, key, value, cmd in commands:
            if current != event or (key and states.get(key) != value):
                continue
            if cmd[0] == "trigger":
                queue.append(cmd[1])
                continue
            assert cmd[:-1] in (["restart"], ["restart", "--only-if-running"]), cmd
            service = cmd[-1]
            state = "stopped" if service == reaped else states.get(service)
            # Service::StopOrReset retains SVC_RUNNING up to reap. Restart
            # during that interval clears SVC_DISABLED and undoes the stop.
            if len(cmd) == 3 and state not in ("running", "stopping"):
                continue
            if state != "restarting":
                restarted[service] += 1
    return restarted


failures = []
live = dict.fromkeys(clients, "running")
cases = [("early boot", {}, None), ("normal recovery", live, None)]
for service in clients:
    for state in ("stopping", "stopped", "restarting", None):
        cases.append((f"{service} {state}", {**live, service: state}, None))
    cases.append((f"{service} reaped after selection", live, service))
for label, states, reaped in cases:
    expected = Counter(s for s in clients if states.get(s) == "running" and s != reaped)
    actual = recover(states, reaped)
    if actual != expected:
        failures.append(f"{label}: extra {actual - expected}, missing {expected - actual}")
print(f"shim recovery {len(cases)-len(failures)}/{len(cases)}")
if failures:
    sys.exit("\n".join(failures[:5]))
