#!/usr/bin/env python3
"""The entry app may only show what the abyssd in this ROM writes: every file of abyssd (out/) it names and every field
the welcome-back card reads must occur in the shipped binary. A line fed by anything else can never appear.

    daemon_files.py [APP_SRC [ABYSSD]]"""
from pathlib import Path
import re
import sys

abyss = Path(__file__).resolve().parents[2]
src = Path(sys.argv[1]) if len(sys.argv) > 1 else abyss / "app/src/org/ichthys/abyss"
daemon = (Path(sys.argv[2]) if len(sys.argv) > 2 else abyss / "prebuilt/system_ext/bin/abyssd").read_bytes()
code = {p.name: p.read_text() for p in sorted(src.glob("*.java"))}
files = {(m, name) for name, text in code.items() for m in re.findall(r'"(/data/misc/abyss/out/[^"]+[.]\w+)"', text)}
fields = set(re.findall(r'[.]get\("(\w+)"\)', code["WelcomeBack.java"]))
if not files or len(fields) < 5 or b"/data/misc/abyss/out/energy.jsonl" not in daemon:
    sys.exit("nothing to compare: the app sources or abyssd are not what this test reads")
missing = [f"{name} reads {path}" for path, name in sorted(files) if path.encode() not in daemon]
missing += [f"WelcomeBack.java reads the field {f}" for f in sorted(fields) if f.encode() not in daemon]
if missing:
    sys.exit("abyssd never writes: " + "\nabyssd never writes: ".join(missing))
print(f"daemon files: {len(files)} paths and {len(fields)} fields, all in abyssd")
