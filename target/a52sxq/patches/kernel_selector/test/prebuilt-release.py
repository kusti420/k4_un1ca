#!/usr/bin/env python3
"""The shipped 6.12 packages must be release packages.

A lab package has the same kernel but an older installer that stops on boot flag 0, a "LAB ONLY" note and a lab title.
2026-12-22: the r16 lab packages were merged like that, and every other check stayed green.

Usage: prebuilt-release.py [PACKAGE.zip ...]   default: both packages of this tree
"""
import hashlib, pathlib, re, subprocess, sys, zipfile

INSTALLER = "META-INF/com/google/android/update-binary"
CONF = "a52s-k612.conf"


def flag_answers(script):
    """What the installer's own boot_flag() check does with each value: value -> accepted."""
    m = re.search(r'case "\$value" in ([^)]*)\) printf \'%s\' "\$value" ;; \*\) return 1 ;; esac', script)
    if not m:
        raise ValueError("the boot flag check is not where this test expects it")
    code = "f() { value=$1; " + m[0] + "; }; f \"$1\""
    return {v: subprocess.run(["sh", "-c", code, "sh", v], capture_output=True, text=True).stdout == v for v in "0123"}


def problems(files):
    bad = []
    if flag_answers(files[INSTALLER].decode(errors="replace")) != {"0": True, "1": True, "2": True, "3": False}:
        bad.append("the installer does not accept exactly the boot flags 0, 1 and 2")
    lab = [n for n, b in files.items() if n.endswith((".txt", ".conf")) and b"LAB ONLY" in b]
    if lab:
        bad.append("lab note in " + ", ".join(lab))
    title = re.search(r"^TITLE=(.*)$", files[CONF].decode(), re.M)
    if not title or not re.fullmatch(r".+ - Linux 6\.12 kernel.* for the Galaxy A52s 5G, any ROM", title[1]):
        bad.append(f"not a release title: {title and title[1]}")
    for line in files["SHA256SUMS"].decode().splitlines():
        want, name = line.split(None, 1)
        name = name.lstrip("*").removeprefix("./")
        if name not in files or hashlib.sha256(files[name]).hexdigest() != want:
            bad.append(f"SHA256SUMS does not match {name}")
    return bad


def main():
    here = pathlib.Path(__file__).resolve().parent.parent / "prebuilt"
    todo = [pathlib.Path(a) for a in sys.argv[1:]] or sorted(here.glob("6.12*/*.zip"))
    if len(todo) < 1 or (len(sys.argv) == 1 and len(todo) != 2):
        sys.exit(f"expected two packages in {here}, found {len(todo)}")
    failed = False
    for path in todo:
        with zipfile.ZipFile(path) as z:
            files = {n: z.read(n) for n in z.namelist()}
        bad = problems(files)
        if len(sys.argv) == 1:
            line = (path.parent / "SHA256SUMS").read_text().split()
            if line != [hashlib.sha256(path.read_bytes()).hexdigest(), path.name]:
                bad.append("SHA256SUMS beside the package does not match it")
        failed |= bool(bad)
        print(f"{path.name}: " + ("; ".join(bad) if bad else "ok"))
    sys.exit(failed)


if __name__ == "__main__":
    main()
