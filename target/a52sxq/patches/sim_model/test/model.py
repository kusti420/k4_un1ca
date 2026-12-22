"""Replay the small init subset used by this module, in system then vendor order."""
import itertools
from pathlib import Path
import shlex
import sys

vendor, system = map(Path, sys.argv[1:])
actions = []
for path in (system, vendor):
    if not path.exists():
        continue
    for line in path.read_text().splitlines():
        words = shlex.split(line, comments=True)
        if not words:
            continue
        if not line.startswith(" "):
            actions.append((words, []))
        else:
            actions[-1][1].append(words)

def replay(model, fail, saved):
    props = {"ro.boot.em.model": model}
    calls = []
    for event in ("init", "fs", "post-fs-data"):
        # init selects all actions before running the first command for an event.
        snapshot = props.copy()
        # Main init.rc loads persisted state before the imported system
        # and vendor post-fs-data actions. Model only the shared property.
        if event == "post-fs-data" and saved:
            props["persist.radio.multisim.config"] = saved
        for trigger, commands in actions:
            if trigger[:2] != ["on", event]:
                continue
            if len(trigger) > 2:
                assert len(trigger) == 4 and trigger[2] == "&&"
                key, value = trigger[3].removeprefix("property:").split("=")
                if snapshot.get(key, "") != value:
                    continue
            for cmd in commands:
                if event == "init" and cmd != ["setprop", "ro.vendor.multisim.a52s_ss", "1"]:
                    sys.exit(f"unexpected selector {cmd}")
                if cmd[0] == "setprop":
                    if event == "init" and fail:
                        continue
                    assert cmd[1] not in props or cmd[1].startswith("persist.")
                    props[cmd[1]] = cmd[2]
                if event != "init":
                    calls.append((event, " ".join(cmd)))
    return calls, props.get("persist.radio.multisim.config")

shared = [("fs", "chown radio radio /mnt/vendor/efs/factory.prop"),
          ("fs", "chmod 0600 /mnt/vendor/efs/factory.prop")]
# SM-A528N KOO GYI1 SimConfig calls property_set at 40f8, 4108 and 411c.
single = [("fs", "setprop ro.multisim.simslotcount 1"),
          ("fs", "setprop ro.vendor.multisim.simslotcount 1"),
          ("fs", "setprop persist.radio.multisim.config ss")]
models = ["SM-A528N", "SM-A528B", "SM-A528B/DS", "SM-A528NX", "unknown", ""]
for model, fail, saved in itertools.product(models, (False, True), ("dsds", "tsts", "ss", None)):
    calls, active = replay(model, fail, saved)
    if model == "SM-A528N" and not fail:
        if active != "ss":
            sys.exit(f"NKS boot with saved {saved!r} kept {active!r}")
        expected = single + shared + [("post-fs-data", "setprop persist.radio.multisim.config ss")]
    else:
        expected = shared + [("fs", "exec_start sim_config")]
    expected += [("post-fs-data", "exec_start network_config")]
    if calls != expected:
        sys.exit(f"{model!r} selector failure={fail} expected {expected}, got {calls}")
print("48 model, persistence and selector controls passed")
