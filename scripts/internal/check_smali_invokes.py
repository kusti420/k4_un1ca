#!/usr/bin/env python3
#
# Checks every invoke-* in the decoded smali of the work dir for the register count its method signature needs
# (one per argument, two for J/D, one more for the receiver of a non-static call). apktool assembles a wrong count
# without complaint, but ART's verifier then rejects the whole class at its first use: in system_server that is a
# VerifyError on every boot (9.3.74: SecNandswapQuota.start passed {v1, v2, v3} for postDelayed(Runnable, long)).
#
# Usage: check_smali_invokes.py <dir>...  (exit 1 and one line per bad invoke if any is found)

import argparse
import hashlib
import io
import json
import os
import tempfile
from pathlib import Path
import re
import sys

INVOKE = re.compile(
    r"^\s*invoke-(virtual|super|direct|static|interface)(/range)?\s+\{([^}]*)\},\s*"
    r"(\[*L[^;]+;|\[+[ZBSCIJFD])->([^(\s]+)\(([^)]*)\)")
PARAM = re.compile(r"\[*(?:L[^;]+;|[ZBSCIJFD])")
REG = re.compile(r"^[vp](\d+)$")


def slots(params):
    n = 0
    for p in PARAM.findall(params):
        n += 2 if p in ("J", "D") else 1
    return n


def passed(regs, is_range):
    regs = regs.strip()
    if not regs:
        return 0
    if is_range:
        a, b = [r.strip() for r in regs.split("..")]
        ma, mb = REG.match(a), REG.match(b)
        if not ma or not mb or a[0] != b[0]:
            return None
        return int(mb.group(1)) - int(ma.group(1)) + 1
    return len([r for r in regs.split(",") if r.strip()])


def check_file(path, f):
    bad = checked = 0
    for no, line in enumerate(f, 1):
        if "invoke-" not in line:
            continue
        m = INVOKE.match(line)
        if not m:
            continue
        kind, rng, regs, _, meth, params = m.groups()
        want = slots(params) + (0 if kind == "static" else 1)
        got = passed(regs, rng is not None)
        checked += 1
        if got is not None and got != want:
            bad += 1
            print("%s:%d: %s passes %d register(s), %s needs %d"
                  % (path, no, "invoke-" + kind + (rng or ""), got, meth + "(" + params + ")", want))
    return checked, bad


def main(dirs, cache_path=None):
    previous = {}
    current = {}
    if cache_path is not None:
        version = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
        try:
            cached_version, counts = json.loads(cache_path.read_bytes())
            if cached_version == version and isinstance(counts, dict):
                previous = counts
        except (FileNotFoundError, UnicodeDecodeError, ValueError, TypeError):
            pass
    bad = checked = 0
    for top in dirs:
        for root, _, files in os.walk(top):
            for name in files:
                if not name.endswith(".smali"):
                    continue
                path = os.path.join(root, name)
                if cache_path is None:
                    with open(path, encoding="utf-8", errors="replace") as stream:
                        count, errors = check_file(path, stream)
                else:
                    data = Path(path).read_bytes()
                    digest = hashlib.sha256(data).hexdigest()
                    count = previous.get(digest)
                    errors = 0
                    if type(count) is not int or count < 0:
                        with io.TextIOWrapper(io.BytesIO(data), encoding="utf-8", errors="replace") as stream:
                            count, errors = check_file(path, stream)
                    if errors == 0:
                        current[digest] = count
                checked += count
                bad += errors
    if cache_path is not None and not bad:
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.NamedTemporaryFile(mode="w", dir=cache_path.parent, delete=False) as tmp:
            try:
                json.dump([version, current], tmp, separators=(",", ":"))
                tmp.close()
                os.replace(tmp.name, cache_path)
            finally:
                Path(tmp.name).unlink(missing_ok=True)
    print("checked %d invokes, %d with a wrong register count" % (checked, bad), file=sys.stderr)
    if not checked:
        print("no invoke found in %s: nothing was checked" % " ".join(map(str, dirs)), file=sys.stderr)
    return 1 if bad or not checked else 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, help="reuse successful checks by file content")
    parser.add_argument("dirs", nargs="*", default=["."])
    args = parser.parse_args()
    sys.exit(main(args.dirs, args.cache))
