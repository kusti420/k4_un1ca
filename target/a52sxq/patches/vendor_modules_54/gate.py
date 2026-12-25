#!/usr/bin/env python3
"""Let init run the vendor's module loading only without the 6.12 kernel marker.

usage: gate.py VENDOR_DIR

Each run of loading commands (vendor_modprobe.sh, modprobe without -r) becomes an action of its own, with the
trigger it had plus "property:ro.boot.a52sxq.k612vb=" (true when the property is unset). The commands before and
after it keep their trigger and the order stays the same. "modprobe -r" is left alone: it goes by module name and
would also unload a 6.12 module. Writes nothing unless all three files are as expected.
"""
import re
import sys
from pathlib import Path

GATE = " && property:ro.boot.a52sxq.k612vb="
LOAD = re.compile(r"\s+exec(_background)? u:r:vendor_modprobe:s0 -- "
                  r"/vendor/bin/(vendor_modprobe\.sh$|modprobe (?!-r ))")
# file: loading commands in the A528B vendor
FILES = {"hw/init.target.rc": 4, "hw/init.a52sxq.rc": 1, "netmgrd.rc": 14}


def gate(text):
    out, trigger, gated, found, done = [], None, False, 0, 0
    for line in text.splitlines():
        words = line.split()
        if words and not line[0].isspace() and words[0] in ("on", "service", "import"):
            trigger, gated = (line.rstrip() if words[0] == "on" else None), False
            done += words[0] == "on" and trigger.endswith(GATE)
        elif LOAD.match(line):
            if trigger is None:
                raise ValueError(f"loading command outside an action: {line.strip()}")
            found += 1
            if not gated and not trigger.endswith(GATE):
                # nothing but comments in the action so far: change its trigger, do not leave an empty action
                head = len(out) - 1
                while not out[head].strip() or out[head].lstrip().startswith("#"):
                    head -= 1
                if out[head].rstrip() == trigger:
                    out[head] = trigger + GATE
                else:
                    out += ["", trigger + GATE]
                gated = True
        elif gated and words and not words[0].startswith("#"):
            out += ["", trigger]
            gated = False
        out.append(line)
    return "\n".join(out) + "\n", found, done


def main():
    base = Path(sys.argv[1]) / "etc/init"
    new = {}
    for name, want in FILES.items():
        text = (base / name).read_text()
        result, found, done = gate(text)
        if found != want:
            sys.exit(f"{name}: {found} module loading commands, expected {want}")
        if done and result != text:
            sys.exit(f"{name}: only partly gated")
        new[base / name] = result
    # a loader in a file this list does not know would still run on 6.12
    for rc in sorted(base.rglob("*.rc")):
        if str(rc.relative_to(base)) not in FILES and any(LOAD.match(x) for x in rc.read_text().splitlines()):
            sys.exit(f"{rc.relative_to(base)}: unknown module loading command")
    for path, text in new.items():
        if path.read_text() != text:
            path.write_text(text)


if __name__ == "__main__":
    main()
