#!/bin/bash
# No shell script may swallow a failed patch: "APPLY_PATCH ... || true" ships a ROM without the change
# and nothing says so. Muting output alone is fine, the build still stops on the failure.
set -e; R=$(cd "$(dirname "$0")/../../../.." && pwd)
python3 - "$R" <<'PY'
import os, re, sys
root, bad, calls = sys.argv[1], [], 0
for top in ("unica", "target", "platform", "scripts"):
    for d, _, files in os.walk(os.path.join(root, top)):
        for f in files:
            if not f.endswith(".sh"):
                continue
            path = os.path.join(d, f)
            text = re.sub(r"\\\n\s*", " ", open(path, errors="replace").read())
            for line in text.splitlines():
                line = line.strip()
                if line.startswith("#") or not re.search(r'\b(APPLY_PATCH|SMALI_PATCH)\s+"', line):
                    continue
                calls += 1
                if re.search(r"\|\|\s*(true\b|:(\s|$)|LOG)", line):
                    bad.append(os.path.relpath(path, root))
for b in bad:
    print("FAIL patch failure swallowed in", b)
print(f"patch failures: {len(bad)} swallowed of {calls} calls")
sys.exit(1 if bad or not calls else 0)
PY
