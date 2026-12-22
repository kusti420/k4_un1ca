#!/usr/bin/env bash
# Host test for the zstd zram switch: bash settings/test/run.sh
#  - ZramAlgorithmController's logic and switch (javac against test/stubs + src/stubs, no Android SDK needed): off
#    writes the explicit value "lz4" (an empty value may not replace the stored one in /data/property)
#  - a52sxq_launch_tuning.rc: lz4 is written first and the zstd override last, both only from the post-fs-data / boot
#    events (which end before sys.boot_completed, when zram is sized and switched on), never from a bare property
#    trigger; the generated controller smali matches the source's property and node
#  - host_init_verifier on the rc when the binary is there (HOST_INIT_VERIFIER, default the IchthysOS tree's)
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
RC="$HERE/../a52sxq_launch_tuning.rc"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls"
javac -nowarn -d "$TMP/stubs" $(find "$HERE/test/stubs" -name '*.java') \
    $(find "$HERE/src/stubs" -name '*.java' ! -name SemSystemProperties.java ! -name OwnerOnly.java)
javac -nowarn -cp "$TMP/stubs" -d "$TMP/cls" "$HERE/src/com/samsung/android/settings/extended/ui/ZramAlgorithmController.java" \
    "$HERE/test/ZramAlgorithmControllerTest.java"
java -cp "$TMP/cls:$TMP/stubs" com.samsung.android.settings.extended.ui.ZramAlgorithmControllerTest

python3 - "$RC" "$HERE/ZramAlgorithmController.smali" << 'PYEOF'
import re, sys
rc, smali = open(sys.argv[1]).read(), open(sys.argv[2]).read()
NODE, PROP = "/sys/block/zram0/comp_algorithm", "persist.sys.zram_algorithm"
actions, cur = [], None
for line in rc.splitlines():
    s = line.strip()
    if s.startswith("on "):
        cur = (s[3:].strip(), [])
        actions.append(cur)
    elif s and not s.startswith("#") and cur:
        cur[1].append(s)
writes = [(t, c.split()[2]) for t, cmds in actions for c in cmds if c.startswith("write " + NODE + " ")]
assert writes == [("post-fs-data", "lz4"), ("boot", "lz4"), ("boot && property:%s=zstd" % PROP, "zstd")], writes
assert '"%s"' % PROP in smali and '"%s"' % NODE in smali, "controller smali is stale: run settings/build.sh"
assert re.search(r'^ *const-string [pv]\d+, "lz4"$', smali, re.M), "controller smali is stale (no explicit off value): run settings/build.sh"
print("rc: lz4 at post-fs-data and boot, then the zstd override at boot; no bare property trigger")
PYEOF

V="${HOST_INIT_VERIFIER:-$HOME/git/android/out/host/linux-x86/bin/host_init_verifier}"
if [ -x "$V" ]; then
    "$V" "$RC" > "$TMP/verifier.log" 2>&1 || { cat "$TMP/verifier.log"; echo "host_init_verifier FAILED"; exit 1; }
    echo "host_init_verifier: accepted"
else
    echo "host_init_verifier not found ($V): skipped"
fi
echo "launch_tuning settings test: all passed"
