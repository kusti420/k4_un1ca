"""Replay init file operations and run the actual inline snapshot command on fake sysfs."""
from pathlib import Path
import shlex
import subprocess
import tempfile

rc = Path(__file__).resolve().parents[1] / "abyss.rc"
node = "/sys/power/volkey_wakeup"
saved = "/data/misc/abyss/volkey_wakeup.saved"
blocks = {}
for raw in rc.read_text().splitlines():
    if raw.startswith("on "):
        block = blocks.setdefault(raw, [])
    elif raw.startswith("    ") and not raw.strip().startswith("#"):
        block.append(raw.strip())

def action(name, state):
    return blocks[f"on property:sys.abyss.request={name} && property:sys.abyss.state={state}"
                  + (" && property:sys.boot_completed=1" if name == "enter" else "")]

def play(lines, files, props, fault):
    writes = []
    for line in lines:
        if "volkey" not in line:
            continue
        op, *args = shlex.split(line)
        if op == "rm":
            files.pop(args[0], None)
        elif op == "copy":
            src, dst = args
            if src in files and not (src == node and fault in ("full", "read", "save")):
                files[dst] = files[src]
        elif op == "setprop":
            props[args[0]] = args[1]
        elif op == "write":
            dst, value = args
            if value.startswith("${"):
                value = props.get(value[2:-1])
            if value:
                writes.append(value)
                files[dst] = value
        elif op == "exec":
            assert args[:-1] == ["u:r:abyss_wake:s0", "system", "system", "--", "/system/bin/sh", "-c"]
            with tempfile.TemporaryDirectory() as tmp:
                if fault != "read":
                    Path(tmp, "wake").write_text(files[node] + "\n")
                # action.cpp RunBuiltinFunction, then service.cpp ExpandArgsAndExecv.
                script = args[-1].replace(node, "wake")
                for stage in ("action", "service"):
                    assert "$" not in script.replace("$$", ""), f"unescaped dollar in {stage}"
                    script = script.replace("$$", "$")
                mock = 'setprop() { [ "$1" != "$fail" ] || return 1; echo "$1 $2"; }; '
                failed = {"save": "sys.abyss.volkey_saved", "activate": "sys.abyss.volkey_active"}
                result = subprocess.run(["sh", "-c", mock + script], cwd=tmp, text=True,
                    capture_output=True, env={"fail": failed.get(fault, "")})
                for entry in result.stdout.splitlines():
                    key, value = entry.split()
                    props[key] = value
                assert (result.returncode == 0) == (fault not in ("read", "save", "activate") and files[node] in ("0", "1")), result
        else:
            assert op == "chmod", line
    return writes

failures = []
for initial in ("0", "1", "unknown", " 1"):
    files = {node: initial, saved: "1" if initial == "0" else "0"}
    props = {}
    for fault in ("ok", "full", "read", "save", "activate", "ok"):
        writes = play(action("enter", "off"), files, props, fault)
        active = files[node]
        play(action("leave", "active"), files, props, fault)
        expected = "1" if initial in ("0", "1") and fault in ("ok", "full") else initial
        enable = initial in ("0", "1") and fault in ("ok", "full")
        if (active, files[node]) != (expected, initial) or writes != (["1"] if enable else []) or any(props.values()):
            failures.append(f"initial={initial} fault={fault} active={active} restored={files[node]} writes={writes} props={props}")
            files[node] = initial
if failures:
    raise SystemExit("FAIL volkey_wakeup\n" + "\n".join(failures))
print("volkey_wakeup: 24 enter/leave pairs, including full data, failed read/save/activation and unknown values")
