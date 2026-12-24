#!/usr/bin/env bash
# Host test of perf_tuning's userfaultfd GC switch: bash test/run.sh. customize.sh is run (build helpers stubbed) on a
# copy of the built init.rc (PT_INITRC, or work_dir under this tree or the main checkout; a minimal one otherwise),
# then boots are simulated on the result: kernel -> value of the persist property when odsign starts.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TREE="$(cd "$HERE/../../../.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
pass=0; failn=0
ok() { pass=$((pass + 1)); }
bad() { failn=$((failn + 1)); echo "FAIL $*"; }
check() { local what="$1"; shift; if "$@"; then ok; else bad "$what"; fi; }

REL=out/target/a52sxq/work_dir/system/system/etc/init/hw/init.rc
MAIN="$(git -C "$TREE" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)"
REAL="${PT_INITRC:-}"
for f in "$TREE/$REL" "${MAIN%/.git}/$REL"; do
    [ -z "$REAL" ] && [ -f "$f" ] && REAL="$f"
done
if [ -n "$REAL" ]; then
    echo "init.rc: $REAL"
    # a work dir built with the change already: take the two added lines out again
    sed -e '/a52sxq perf_tuning: userfaultfd GC/d' -e '/setprop .*enable_uffd_gc_2 /d' -e 's/\${ro\.a52s\.iosched:-ssg}/ssg/' "$REAL" > "$T/stock.rc"
else
    echo "init.rc: minimal fixture (no work dir)"
    printf '%s\n' 'on early-init' '    start ueventd' '' 'on early-fs' '    write /sys/block/sda/queue/scheduler ssg' '    write /sys/class/block/mmcblk0/queue/scheduler ssg' '' 'on post-fs-data' '    load_persist_props' \
        '    exec_start art_boot' '    softdog disable' '    start odsign' '    wait_for_prop odsign.key.done 1' '' \
        'on boot' '    start core' > "$T/stock.rc"
fi

# $1 = work dir name, $2 = init.rc to start from
setup() {
    local w="$T/$1" d
    mkdir -p "$w/system/system/etc/init/hw" "$w/vendor/etc/hyper" "$w/vendor/etc/k6x/hyper" "$w/system/system/bin" "$w/system/system/etc/selinux"
    # the policy lines a52sxq_gc_dexopt's build step edits
    { for d in init shell shell_exec toolbox_exec system_file kmsg_device binder_device servicemanager system_server \
          package_service property_socket apex_info_file; do echo "(type $d)"; done
      for d in domain coredomain property_type system_property_type system_internal_property_type; do
          echo "(typeattributeset $d (init ))"; done; } > "$w/system/system/etc/selinux/plat_sepolicy.cil"
    echo "persist.other. u:object_r:default_prop:s0" > "$w/system/system/etc/selinux/plat_property_contexts"
    cp "$2" "$w/system/system/etc/init/hw/init.rc"
    : > "$w/system/system/build.prop"
    for d in hyper:silver k6x/hyper:gold; do
        {
            for h in LOW_HEAT_MODE_HINT APP_START_LOW_HEAT; do
                printf '"Hint": "%s",\n"ResoureList": [\n  {\n    "Resource" : "CPUMaxFreq",\n    "Value" : "90#"\n  }\n]\n}\n' "$h"
            done
            # the two files differ in the two DDR lines, "gold" on the 6.x side, and the top-app share
            for n in 1 2; do echo "bus_dcvs/DDR/soc:qcom,memlat:ddr:${d#*:}-compute/$n"; done
            [ "$d" = hyper:silver ] && n=1024 || n=4096
            echo "      \"DefaultValue\": \"$n\","
        } > "$w/vendor/etc/${d%:*}/config_vendor.json"
    done
}
run_module() (
    WORK_DIR="$T/$1"
    MODPATH="$HERE"; SRC_DIR="$TREE"
    ABORT() { echo "ABORT: $*"; exit 1; }
    LOG() { :; }
    GET_PROP() { sed -n "s/^$2=//p" "$WORK_DIR/vendor/default.prop" 2>/dev/null | head -n 1; }
    SET_PROP() { printf '%s=%s\n' "$2" "$3" >> "$WORK_DIR/system/system/build.prop"; }
    SET_METADATA() { echo "$*" >> "$WORK_DIR/metadata"; }
    EVAL() { eval "$1"; }
    source <(sed -n '/^SEPOLICY_ADD_TO_ATTRIBUTE()/,/^}/p' "$TREE/scripts/utils/module_utils.sh")
    # the hyper cap is edited once per work dir: put the stock value back for a second run
    sed -i 's/"2035200"/"90#"/' "$WORK_DIR"/vendor/etc/hyper/config_vendor.json "$WORK_DIR"/vendor/etc/k6x/hyper/config_vendor.json
    source "$HERE/customize.sh"
)

cat > "$T/boot.py" << 'PY'
import re, sys
# init in miniature: early-init actions, then post-fs-data up to "start odsign". argv: work dir, k612vb, stored value
work, k612, stored = sys.argv[1], sys.argv[2], sys.argv[3]
etc = work + "/system/system/etc/init/"
actions = []
for f in ("hw/init.rc", "a52sxq_uffd_gc.rc"):
    try:
        text = open(etc + f).read()
    except FileNotFoundError:
        continue
    cur = None
    for line in text.split("\n"):
        if line.startswith(("on ", "service ", "import ")):
            cur = None
            if line.startswith("on "):
                cur = (line[3:].strip(), [])
                actions.append(cur)
        elif cur and line.strip() and not line.strip().startswith("#"):
            cur[1].append(line.split())
props = {}
if k612:
    props["ro.boot.a52sxq.k612vb"] = k612
KEY = "persist.device_config.runtime_native_boot.enable_uffd_gc_2"
def expand(v):
    return re.sub(r"\$\{([^}:]+)(?::-([^}]*))?\}", lambda m: props.get(m[1]) or m[2] or "", v)
def fire(stage):
    for trig, cmds in actions:
        parts = [p.strip() for p in trig.split("&&")]
        if parts[0] != stage or any(props.get(p[9:].split("=")[0], "") != p.split("=", 1)[1] for p in parts[1:]):
            continue
        for c in cmds:
            if c[0] == "setprop" and len(c) == 3:
                props[c[1]] = expand(c[2])
            elif c == ["load_persist_props"] and stored != "-":
                props[KEY] = stored
            elif c == ["start", "odsign"]:
                print(props.get(KEY, "unset"))
                sys.exit(0)
fire("early-init")
fire("post-fs-data")
sys.exit("odsign never started")
PY
is() { local got; got="$(python3 "$T/boot.py" "$T/w" "$2" "$3" 2>&1)"; if [ "$got" = "$4" ]; then ok; else bad "$1: got '$got' want '$4'"; fi; }

setup w "$T/stock.rc"
check "module runs" run_module w
RC="$T/w/system/system/etc/init/hw/init.rc"
is "6.12, nothing stored" 1 - true
is "6.12, after 5.4" 1 false true
is "5.4, nothing stored" "" - false
is "5.4, after 6.12" "" true false
is "unknown kernel" 2 - false
is "unknown kernel, stale true" 2 true false
n() { grep -n -E "^[[:space:]]*$1" "$RC" | cut -d: -f1 | head -1; }
SET_AT="$(n 'setprop persist\.device_config\.runtime_native_boot\.enable_uffd_gc_2 ')"
check "directly before start odsign" [ "$((${SET_AT:-0} + 1))" = "$(n 'start odsign$')" ]
check "after load_persist_props" [ "${SET_AT:-0}" -gt "$(n 'load_persist_props$')" ]
check "after art_boot" [ "${SET_AT:-0}" -gt "$(n 'exec_start art_boot$')" ]
sed 's/\${ro\.a52s\.iosched:-ssg}/ssg/' "$RC" > "$T/nosched.rc"
check "init.rc: only the comment, the setprop and the scheduler names changed" [ "$(diff "$T/stock.rc" "$T/nosched.rc" | grep -c '^[<>]')" = 2 ]
check "ro prop stays false" grep -q -x "ro.dalvik.vm.enable_uffd_gc=false" "$T/w/system/system/build.prop"
check "rc labelled" grep -q "a52sxq_uffd_gc.rc 0 0 644 u:object_r:system_file:s0" "$T/w/metadata"
check "ro.a52s.uffd_gc hidden from apps" grep -q -E "^ro\.a52s\.uffd_gc +u:object_r:ui_config_prop:s0 exact string$" "$HERE/../ui_props/sepolicy/property_contexts"

W="$T/w/system/system"
check "gc_dexopt: script installed" cmp -s "$HERE/a52sxq_gc_dexopt" "$W/bin/a52sxq_gc_dexopt"
check "gc_dexopt: rc installed" cmp -s "$HERE/a52sxq_gc_dexopt.rc" "$W/etc/init/a52sxq_gc_dexopt.rc"
check "gc_dexopt: labelled" [ "$(grep -c 'a52sxq_gc_dexopt.*u:object_r:system_file:s0' "$T/w/metadata")" = 2 ]
for a in domain coredomain; do
    check "gc_dexopt: in $a" grep -q "^(typeattributeset $a (.*a52sxq_gc_dexopt " "$W/etc/selinux/plat_sepolicy.cil"
done
check "gc_dexopt: may read the APEX list, rule once" [ "$(grep -c '^(allow a52sxq_gc_dexopt apex_info_file ' "$W/etc/selinux/plat_sepolicy.cil")" = 1 ]
check "gc_dexopt: state property labelled once" [ "$(grep -c -x 'persist.a52sxq.gc_apps u:object_r:a52sxq_gc_dexopt_prop:s0 exact string' "$W/etc/selinux/plat_property_contexts")" = 1 ]
cp "$RC" "$T/once.rc"; cp "$W/etc/selinux/plat_sepolicy.cil" "$T/once.cil"
check "second run succeeds" run_module w
check "second run changes nothing" cmp -s "$T/once.rc" "$RC"
check "second run leaves the policy alone" cmp -s "$T/once.cil" "$W/etc/selinux/plat_sepolicy.cil"

# the build must stop when the anchor is not there exactly once
abort_case() {
    setup "$1" "$T/$1.rc"
    local out rc
    out="$(run_module "$1" 2>&1)"; rc=$?
    if [ "$rc" != 0 ] && [[ "$out" == *"ABORT: perf_tuning: cannot set the userfaultfd"* ]]; then ok; else bad "$1: no abort"; fi
    check "$1: init.rc untouched" cmp -s "$T/$1.rc" "$T/$1/system/system/etc/init/hw/init.rc"
}
sed '/^ *start odsign$/d' "$T/stock.rc" > "$T/missing.rc"; abort_case missing
sed 's/^\( *\)start odsign$/&\n&/' "$T/stock.rc" > "$T/twice.rc"; abort_case twice
sed '/^ *load_persist_props$/d' "$T/stock.rc" > "$T/noload.rc"; abort_case noload

# I/O scheduler: what init writes to each queue, per kernel
cat > "$T/ios.py" << 'PY'
import re, sys
work, k612 = sys.argv[1], sys.argv[2]
etc = work + "/system/system/etc/init/"
props = {}
try:
    on = False
    for l in open(etc + "a52sxq_iosched.rc"):
        if l.startswith("on "):
            on = l.split() == ["on", "early-init", "&&", "property:ro.boot.a52sxq.k612vb=1"] and k612 == "1"
        elif on and l.split()[:1] == ["setprop"]:
            props[l.split()[1]] = l.split()[2]
except FileNotFoundError:
    pass
names = set()
for l in open(etc + "hw/init.rc"):
    w = l.split()
    if w[:1] == ["write"] and w[1].endswith("/queue/scheduler"):
        names.add(re.sub(r"\$\{([^:}]+):-([^}]*)\}", lambda m: props.get(m[1], m[2]), w[2]))
print(" ".join(sorted(names)))
PY
check "iosched: 6.12 writes the scheduler the kernel has" [ "$(python3 -I "$T/ios.py" "$T/w" 1)" = mq-deadline ]
check "iosched: any other kernel keeps stock ssg" [ "$(python3 -I "$T/ios.py" "$T/w" "")" = ssg ]
check "iosched: rc installed" cmp -s "$HERE/a52sxq_iosched.rc" "$W/etc/init/a52sxq_iosched.rc"
check "ro.a52s.iosched hidden from apps" grep -q -E "^ro\.a52s\.iosched +u:object_r:ui_config_prop:s0 exact string$" "$HERE/../ui_props/sepolicy/property_contexts"
check "iosched: rc labelled" [ "$(grep -c 'a52sxq_iosched.rc .*u:object_r:system_file:s0' "$T/w/metadata")" -ge 1 ]
sed 's|^\( *write /sys/block/sda/queue/scheduler \)ssg$|\1bfq|' "$T/stock.rc" > "$T/othersched.rc"
setup othersched "$T/othersched.rc"
ios_out="$(run_module othersched 2>&1)"; ios_rc=$?
check "iosched: unexpected scheduler name aborts" [ "$ios_rc" != 0 ]
check "iosched: it says why" grep -q "cannot set the I/O scheduler" <<< "$ios_out"
# ART's CPU variant: the stock name "kryo300" gives the donor's ART no CPU feature, any other value is left alone
for v in kryo300:1 cortex-a73:0; do
    setup "isa_${v%:*}" "$T/stock.rc"
    echo "dalvik.vm.isa.arm64.variant=${v%:*}" > "$T/isa_${v%:*}/vendor/default.prop"
    run_module "isa_${v%:*}" > "$T/isa.log" 2>&1 || bad "isa ${v%:*}: customize.sh failed"
    n="$(grep -c -x -F 'dalvik.vm.isa.arm64.variant=cortex-a76' "$T/isa_${v%:*}/system/system/build.prop")"
    check "isa ${v%:*}: cortex-a76 set ${v#*:} time(s), got $n" [ "$n" = "${v#*:}" ]
done

check "a52sxq_gc_dexopt host test" bash "$HERE/test/gc_dexopt.sh"

echo "$pass passed, $failn failed"
[ "$failn" = 0 ]
