#!/usr/bin/env python3
"""Our Settings texts arrive unchanged in the decoded app, and no text of the ROM has an apostrophe aapt2 refuses."""
import glob
import subprocess
import sys
import tempfile
from pathlib import Path

mod = Path(__file__).resolve().parents[1]
top = mod.parents[2]
tool = [sys.executable, "-B", str(mod / "merge_values.py")]
with tempfile.TemporaryDirectory() as d:
    dest, bad = Path(d, "dest.xml"), Path(d, "bad.xml")
    files = sorted((mod / "SecSettings.apk/res").glob("values*/*.xml"))
    assert len(files) >= 5, files
    lines = 0
    for f in files:
        dest.write_text('<?xml version="1.0"?>\n<resources>\n    <string name="old">x</string>\n</resources>\n')
        subprocess.run(tool + [str(f), str(dest)], check=True)
        ours = [l for l in f.read_text().splitlines() if "?xml" not in l and "resources>" not in l]
        assert dest.read_text().splitlines()[3:-1] == ours, f
        lines += len(ours)
    bad.write_text("<resources>\n<string name=\"a\">Rien n'a</string>\n</resources>\n")
    assert subprocess.run(tool + ["--check", str(bad)], capture_output=True).returncode == 1, "planted apostrophe not seen"
    assert subprocess.run(tool + [str(bad), str(dest)], capture_output=True).returncode == 1, "a bad merge passed"
every = [p for r in ("unica", "target") for p in glob.glob(f"{top}/{r}/**/res/values*/*.xml", recursive=True)]
assert len(every) > len(files)
subprocess.run(tool + ["--check", *every], check=True)
print(f"values: {len(files)} files, {lines} lines unchanged; no unescaped apostrophe in {len(every)} resource files of the ROM")
