#!/usr/bin/env bash
# Host test for the zstd zram switch: bash settings/test/run.sh
#  - ZramAlgorithmController's logic and switch (javac against test/stubs + src/stubs, no Android SDK needed): off
#    writes the explicit value "lz4" (an empty value may not replace the stored one in /data/property)
#  - a52sxq_launch_tuning.rc with the vendor's init.ramplus.rc (customize.sh pins its text), run through a model of
#    init's queue: the right compressor is set when zram is switched on, also when the zram module loads late, init
#    never waits for the node and a flip of the switch on a running system writes nothing; the generated controller
#    smali matches the source's property and node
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
RAMPLUS = [("property:sys.boot_completed=1", ["swapon_all /vendor/etc/fstab.ramplus"])]
EVENTS = ("early-init", "init", "late-init", "post-fs", "post-fs-data", "zygote-start", "early-boot", "boot")

def boot(node_at, zstd, choice):
    """The compressor zram is switched on with. node_at: the event after which the zram node exists."""
    props = {} if choice is None else {PROP: choice}
    node, known = None, ["lzo-rle", "lzo", "lz4"] + ["zstd"] * zstd
    result = None
    def fire(event, changed=None):
        nonlocal node, result
        for trigger, cmds in actions + RAMPLUS:     # parse order: /system/etc/init, then /vendor/etc/init
            parts = [p.strip() for p in trigger.split("&&")]
            events = [p for p in parts if not p.startswith("property:")]
            conds = dict(p[len("property:"):].split("=", 1) for p in parts if p.startswith("property:"))
            if events != ([event] if event else []) or (changed and changed not in conds):
                continue
            if any(props.get(k, "") != v for k, v in conds.items()):
                continue
            for c in cmds:
                if NODE in c:
                    assert not c.startswith("wait "), "init waits for the zram node: " + c
                if c.startswith("write " + NODE + " "):
                    assert result is None, "written after zram was switched on: " + c
                    v = re.sub(r"\$\{([\w.]+):-(\w+)\}", lambda m: props.get(m[1]) or m[2], c.split(None, 2)[2])
                    if node and v in known:
                        node = v
                elif c.startswith("swapon_all"):
                    result = node
    for e in EVENTS:
        fire(e)
        if e == node_at:
            node = "lzo-rle"
    props["sys.boot_completed"] = "1"
    fire(None, "sys.boot_completed")
    for v in ("zstd", "lz4"):           # the switch flipped on the running system
        props[PROP] = v
        fire(None, PROP)
    return result

cases = 0
for node_at in ("early-init", "post-fs-data", "boot"):
    for zstd in (True, False):
        for choice in (None, "", "lz4", "zstd", "nonsense"):
            want = "zstd" if choice == "zstd" and zstd else "lz4"
            got = boot(node_at, zstd, choice)
            assert got == want, "node after %s, kernel zstd %s, switch %r: %s, expected %s" % (node_at, zstd, choice, got, want)
            cases += 1
owners = [t for t, cmds in actions if any(NODE in c for c in cmds)]
assert owners == ["property:sys.boot_completed=1"], owners
assert '"%s"' % PROP in smali and '"%s"' % NODE in smali, "controller smali is stale: run settings/build.sh"
assert re.search(r'^ *const-string [pv]\d+, "lz4"$', smali, re.M), "controller smali is stale (no explicit off value): run settings/build.sh"
print("rc: one writer, right before swapon; %d boots (late module, no zstd, every switch value) end as chosen" % cases)
PYEOF

V="${HOST_INIT_VERIFIER:-$HOME/git/android/out/host/linux-x86/bin/host_init_verifier}"
if [ -x "$V" ]; then
    "$V" "$RC" > "$TMP/verifier.log" 2>&1 || { cat "$TMP/verifier.log"; echo "host_init_verifier FAILED"; exit 1; }
    echo "host_init_verifier: accepted"
else
    echo "host_init_verifier not found ($V): skipped"
fi
echo "launch_tuning settings test: all passed"
