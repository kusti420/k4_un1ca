#!/usr/bin/env python3
"""Which commands init runs, in order, from the vendor rc files with and without the 6.12 marker.

usage: run.py [VENDOR_DIR]   (default: the stock A528B vendor, then the last build)
UNPATCHED=1 skips the change; the test must then fail.
"""
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[4]
sys.path.insert(0, str(HERE.parent))
from gate import FILES, LOAD  # noqa: E402

MARK = "ro.boot.a52sxq.k612vb"


def vendor():
    if len(sys.argv) > 1:
        return Path(sys.argv[1])
    for d in ("out/fw/SM-A528B_BTU/vendor", "out/target/a52sxq/work_dir/vendor"):
        if (ROOT / d / "etc/init/netmgrd.rc").is_file():
            return ROOT / d
    print("NOT TESTED: no unpacked vendor (give its path)")
    sys.exit(2)


def plan(base, marker):
    """[(trigger without the marker condition, command)] in init's order for one kernel."""
    out = []
    for name in FILES:
        trigger, runs = None, False
        for line in (base / name).read_text().splitlines():
            words = line.split()
            if not words or words[0].startswith("#"):
                continue
            if not line[0].isspace():
                trigger = None
                if words[0] == "on":
                    conds = " ".join(words[1:]).split(" && ")
                    mine = [c for c in conds if c.startswith(f"property:{MARK}=")]
                    # init compares with "" when the property is not set
                    runs = all(c.split("=", 1)[1] == marker for c in mine)
                    trigger = (name, " && ".join(c for c in conds if c not in mine))
            elif trigger and runs:
                out.append((trigger, line))
    return out


def main():
    src, bad = vendor(), []
    with tempfile.TemporaryDirectory() as tmp:
        stock, new = Path(tmp) / "stock", Path(tmp) / "new"
        for d in (stock, new):
            for name in FILES:
                (d / "etc/init" / name).parent.mkdir(parents=True, exist_ok=True)
                shutil.copy(src / "etc/init" / name, d / "etc/init" / name)
        run = lambda: subprocess.run([sys.executable, str(HERE.parent / "gate.py"), str(new)],
                                     capture_output=True, text=True)
        read = lambda: [(new / "etc/init" / n).read_text() for n in FILES]
        if not os.environ.get("UNPATCHED"):
            r = run()
            if r.returncode:
                sys.exit("FAIL: " + r.stderr)
            once = read()
            if run().returncode or read() != once:
                bad.append("a second run changes the files")
        before = plan(stock / "etc/init", "")
        other, k612 = plan(new / "etc/init", ""), plan(new / "etc/init", "1")
        if other != before:
            bad.append("without the marker the commands or their order differ from stock")
        left = [c for _, c in k612 if LOAD.match(c)]
        if left:
            bad.append(f"6.12 still runs {len(left)} module loading commands")
        if k612 != [x for x in before if not LOAD.match(x[1])]:
            bad.append("on 6.12 something else than the module loading is missing or moved")
        # layouts the change does not know must stop the build and leave the files alone
        for name, text in (("netmgrd.rc", "on boot\n    exec u:r:vendor_modprobe:s0 -- /vendor/bin/modprobe -a x\n"),
                           ("other.rc", "on boot\n    exec u:r:vendor_modprobe:s0 -- /vendor/bin/modprobe -a x\n")):
            for n in FILES:
                shutil.copy(stock / "etc/init" / n, new / "etc/init" / n)
            (new / "etc/init" / name).write_text(text)
            state = read()
            if run().returncode == 0 or read() != state:
                bad.append(f"an unknown {name} was accepted")
    for b in bad:
        print("FAIL:", b)
    if not bad:
        print(f"ok: {len(before)} commands without the marker as in stock, {len(k612)} on 6.12")
    sys.exit(bool(bad))


if __name__ == "__main__":
    main()
