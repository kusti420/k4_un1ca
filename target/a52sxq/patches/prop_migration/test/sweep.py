#!/usr/bin/env python3
"""No shipped file may read or write a name in a namespace prop_migration retires: it deletes them every boot.

Scans every patch source and, given a built work_dir (argument or WORK_DIR), every file in it including the
dex entries of apk/jar files. Test folders, documentation and module.prop are not shipped."""
import os, re, sys, zipfile
from pathlib import Path

RETIRED = re.compile(b"persist\\.sys\\.k" + b"4\\.|persist\\.sys\\.uni" + b"ca\\.|persist\\.uni" + b"ca\\.")
ROOT = Path(__file__).resolve().parents[5]


def files(top):
    for folder, dirs, names in os.walk(top):
        dirs[:] = [d for d in dirs if d not in ("test", "tests", "__pycache__", ".git")]
        for name in names:
            path = Path(folder, name)
            if path.is_file() and not path.is_symlink() and path.suffix != ".md" and name != "module.prop":
                yield path


def count(path):
    if path.suffix in (".apk", ".jar") and zipfile.is_zipfile(path):
        with zipfile.ZipFile(path) as z:
            return sum(len(RETIRED.findall(z.read(n))) for n in z.namelist() if n.endswith((".dex", ".sh", ".rc", ".prop")))
    total, tail = 0, b""
    with open(path, "rb") as f:
        while block := f.read(1 << 22):
            data = tail + block
            # a match wholly inside the carried bytes was already counted
            total += sum(m.end() > len(tail) for m in RETIRED.finditer(data))
            tail = data[-32:]
    return total


tops = [ROOT / d for d in ("target", "unica", "platform") if (ROOT / d).is_dir()]
work = (sys.argv[1] if len(sys.argv) > 1 else os.environ.get("WORK_DIR", ""))
if work:
    tops.append(Path(work))
hits = [(n, p) for top in tops for p in files(top) if (n := count(p))]
for n, p in hits:
    print(f"FAIL retired property name x{n}: {p}")
print(f"sweep: {sum(n for n, _ in hits)} hits in {len(hits)} files; work_dir {'scanned: ' + work if work else 'NOT SCANNED'}")
sys.exit(1 if hits else 0)
