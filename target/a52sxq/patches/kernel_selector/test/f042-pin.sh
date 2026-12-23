#!/usr/bin/env bash
# package-board.txt is the board helper inside the r17 packages. It lets r01 install 6.12 by hand;
# twrp/board.sh is stricter: the ROM itself never moves an r01 phone off 5.4.
# Replay only the shipped updater's post-unpack decision. Never run partition code.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - "${1:-test/package-board.txt}" <<'PY'
import hashlib
import struct
import pathlib
import subprocess
import sys
import tempfile
import zipfile

board = pathlib.Path(sys.argv[1]).read_bytes()
if not board:
    sys.exit("empty board helper")
failures = 0
for variant in ("6.12", "6.12-susfs"):
    folder = pathlib.Path("prebuilt") / variant
    package, = folder.glob("*.zip")
    pin = hashlib.sha256(package.read_bytes()).hexdigest()
    if (folder / "SHA256SUMS").read_text() != f"{pin}  {package.name}\n":
        sys.exit(f"{variant}: stale pin")
    with zipfile.ZipFile(package) as archive:
        name = "META-INF/com/google/android/update-binary"
        if archive.namelist().count(name) != 1:
            sys.exit(f"{variant}: missing or duplicate updater")
        script = archive.read(name)
        # A guard update without matching DTBO entries would strand r01 at boot.
        raw = archive.read("kernel/dtbo.raw")
        magic, size, hdr, step, count, off, page, version = struct.unpack_from(">8I", raw)
        if (magic, hdr, step, count, off, page, version) != (0xd7b7ab1e, 32, 32, 2, 32, 4096, 0):
            sys.exit(f"{variant}: missing r02/r01 table")
        with tempfile.TemporaryDirectory() as tmp:
            dt = pathlib.Path(tmp) / "entry"
            pos = off + step * count
            for i, sub in enumerate((2, 1)):
                length, start = struct.unpack_from(">II", raw, off + i * step)
                if start != pos or start + length > size:
                    sys.exit(f"{variant}: invalid entry extent")
                dt.write_bytes(raw[start:start+length])
                pos += length
                board_id = subprocess.check_output(["fdtget", "-tx", dt, "/", "qcom,board-id"]).strip()
                if board_id != f"22 {sub}".encode():
                    sys.exit(f"{variant}: incorrect board entry {i}")
            if pos != size or size > len(raw):
                sys.exit(f"{variant}: wrong DTBO size")
    subprocess.run(["sh", "-n"], input=script, check=True)
    start = b'\nunpack\n'
    end = b'\nui_print "Package: $TITLE"\n'
    if script.count(start) != 1 or script.count(end) != 1 or script.index(end) <= script.index(start):
        sys.exit(f"{variant}: cannot isolate preflight")
    guard = script[script.index(start) + len(start):script.index(end) + 1]
    if guard and (not guard.startswith(board) or not guard.endswith(b"esac\n")):
        sys.exit(f"{variant}: unexpected preflight boundaries")
    if guard.count(board) != 1:
        print(f"{variant}: board helper absent or changed", file=sys.stderr)
        failures += 1
    harness = b"""
MODE=$1
rev_stub=$2
K4_KEEP_TESTMODE=1
K4_KEEP_TEST_ROOT=$3
getprop() { [ "$1" = ro.boot.revision ] || exit 99; printf '%s' "$rev_stub"; }
abort() { echo "$*"; exit 42; }
""" + guard + b'\necho proceed\n'
    cases = rejected = 0
    with tempfile.TemporaryDirectory() as root:
        proc = pathlib.Path(root) / "proc"
        proc.mkdir()
        for rev, config, cmdline, early in [
            ("0", "", "", True), ("00", "", "", True), ("0x0000", "", "", True),
            ("01", "", "", False), ("0x0001", "", "", False),
            ("2", "", "", False), ("", "", "", False), ("unknown", "", "", False),
            ("", 'androidboot.revision = "01"', "", False),
            ("", 'androidboot.revision = "00"', "", True),
            ("", "", "a=b androidboot.revision=0", True),
            ("2", 'androidboot.revision = "1"', "", False),
        ]:
            (proc / "bootconfig").write_text(config + "\n")
            (proc / "cmdline").write_text(cmdline + "\n")
            for mode in ("install", "ak", "restore", "akrestore"):
                deny = early and mode in ("install", "ak")
                run = subprocess.run(["sh", "-s", "--", mode, rev, root],
                                     input=harness, stdout=subprocess.PIPE)
                expected = 42 if deny else 0
                if run.returncode != expected or (b"5.4" not in run.stdout if deny else run.stdout != b"proceed\n"):
                    print(f"{variant}: {mode} {rev=!r} {config=!r} {cmdline=!r} expected {expected}, got {run.returncode} {run.stdout!r}", file=sys.stderr)
                    failures += 1
                cases += 1
                rejected += run.returncode == 42
    print(f"{variant}: {cases} cases, {rejected} rejected")
if failures:
    sys.exit(f"F042: {failures} failures")
PY
