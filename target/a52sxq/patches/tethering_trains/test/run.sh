#!/usr/bin/env bash
# Host test of tethering_gate: the real script against real BPF objects (the shipped a52_netd*.o in ../../tethering
# and the known trains in ../known), a fake apex-updated-list.xml, a52_netd.known as check_netd.py --list writes it,
# kmsg and properties in files. Nothing here is shipped.
# Usage: run.sh [-v]   TGATE_TEST_SH=<shell> runs the gate with another shell (phone: mksh).
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$HERE/../tethering_gate"
SH="${TGATE_TEST_SH:-bash}"
VERBOSE=false
[ "${1:-}" = -v ] && VERBOSE=true
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0; FAIL=0
ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL [$CASE]: $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: expected '$3', got '$2'"; }
has() { grep -q -F -- "$2" "$3" && ok || bad "$1: '$2' not in $(basename "$3"): $(cat "$3")"; }
prop() { awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2) } END { print v }' "$T/props"; }

TRAIN="$HERE/../known/372038420_train_netd.o"
TRAIN373="$HERE/../known/373041100_train_netd.o"
TRAIN3735="$HERE/../known/373511120_train_netd.o"
FACTORY="$HERE/../known/371021120_factory_netd.o"
UNION="$HERE/../../tethering/netd_a52rb_train.o"   # what the ROM ships as a52_netd.o (TARGET_TETHERING_RESIGN_APEX=false)
V373="$HERE/../../tethering/netd_a52_373041100.o"  # shipped as a52_netd.373041100.o
V3735="$HERE/../../tethering/netd_a52_373511120.o" # shipped as a52_netd.373511120.o
OLD="$HERE/../../tethering/netd_a52.o"             # the pre-train frozen object (the 2026-10-10 failure)
for f in "$TRAIN" "$TRAIN373" "$TRAIN3735" "$FACTORY" "$UNION" "$V373" "$V3735" "$OLD"; do [ -f "$f" ] || { echo "missing $f"; exit 1; }; done
# what the ROM installs under /system/etc/bpf, and the a52_netd.known the build writes for the known trains
mkdir -p "$T/bpf"; cp "$UNION" "$T/bpf/a52_netd.o"; cp "$V373" "$T/bpf/a52_netd.373041100.o"
cp "$V3735" "$T/bpf/a52_netd.373511120.o"
python3 "$HERE/../check_netd.py" --list --loader "$T/bpf/a52_netd.o" "$HERE"/../known/*_netd.o > "$T/bpf/a52_netd.known" || { echo "check_netd.py --list failed"; exit 1; }
teth() { printf '<apex-info-list><apex-info moduleName="com.android.tethering" modulePath="/dev/block/dm-60" versionCode="%s" isActive="true"/></apex-info-list>' "$1"; }
with_teth="$(teth 372038420)"
with_teth373="$(teth 373041100)"
with_teth3735="$(teth 373511120)"
with_teth_unknown="$(teth 374099999)"
with_teth_nover='<apex-info-list><apex-info moduleName="com.android.tethering" modulePath="/dev/block/dm-60" isActive="true"/></apex-info-list>'
without_teth='<apex-info-list><apex-info moduleName="com.android.tzdata" modulePath="/dev/block/dm-61" versionCode="372000000" isActive="true"/></apex-info-list>'

run() { # live ours updated-xml   (ours "" = let the gate pick from $T/bpf like the loader does)
    : > "$T/props"; : > "$T/kmsg"; printf '%s\n' "$3" > "$T/updated.xml"
    TGATE_LIVE="$1" TGATE_OURS="$2" TGATE_OURS_DIR="$T/bpf" TGATE_KNOWN="${TGATE_KNOWN_OVERRIDE:-$T/bpf/a52_netd.known}" \
        TGATE_UPDATED="$T/updated.xml" TGATE_KMSG="$T/kmsg" TGATE_PROPFILE="$T/props" \
        "$SH" "$SCRIPT" > "$T/out" 2>&1
    eq "exit status" "$?" 0
    [ -s "$T/out" ] && bad "printed: $(head -c 300 "$T/out")"
    $VERBOSE && { echo "--- [$CASE] kmsg"; cat "$T/kmsg"; echo "--- props"; cat "$T/props"; }
    return 0
}

CASE="shipped union a52_netd.o covers the 372038420 train: no gap, no property"
run "$TRAIN" "$UNION" "$with_teth"
has "kmsg" "every map pin is in" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

# Legacy pin-only manifest for the explicit pin checker fixtures.
grep -v '^loader ' "$T/bpf/a52_netd.known" > "$T/legacy.known"
CASE="the pre-train object (netd_a52.o) under the train: the 2026-10-10 gap is reported and the revert requested"
TGATE_KNOWN_OVERRIDE="$T/legacy.known" run "$TRAIN" "$OLD" "$with_teth"
has "kmsg names the map" "netd_loopback_permission_enabled_map" "$T/kmsg"
has "kmsg asks for the revert" "asking apexd to revert this update" "$T/kmsg"
case "$(prop sys.tethering_gap)" in *netd_loopback_permission_enabled_map*) ok ;; *) bad "property: '$(prop sys.tethering_gap)'" ;; esac
[ "$(prop sys.tethering_gap | wc -c)" -le 92 ] && ok || bad "property longer than 91 chars"

CASE="factory Tethering re-activated (rollback boot) under the union object: covered"
run "$FACTORY" "$UNION" "$with_teth"
has "kmsg" "every map pin is in" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="a gap exists but Tethering was not part of this update boot: no verdict"
run "$TRAIN" "$OLD" "$without_teth"
has "kmsg" "Tethering not updated in this boot" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="unreadable live object: no verdict, no property"
run "$T/nonexistent.o" "$UNION" "$with_teth"
has "kmsg" "no verdict" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="an object without pin strings (empty file): no verdict"
: > "$T/empty.o"
run "$T/empty.o" "$UNION" "$with_teth"
has "kmsg" "no map pin list" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="same object on both sides: never a gap"
TGATE_KNOWN_OVERRIDE="$T/legacy.known" run "$TRAIN" "$TRAIN" "$with_teth"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="the 26Q4 train 373041100 (180-byte map defs): known version, its own object is picked and covers it"
run "$TRAIN373" "" "$with_teth373"
has "kmsg: version known" "updated Tethering 373041100 is a version this ROM build verified" "$T/kmsg"
has "kmsg: versioned object" "every map pin is in a52_netd.373041100.o" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="the train 373511120 (netd.o differs from 373041100's): known version, its own object is picked and covers it"
run "$TRAIN3735" "" "$with_teth3735"
has "kmsg: version known" "updated Tethering 373511120 is a version this ROM build verified" "$T/kmsg"
has "kmsg: versioned object" "every map pin is in a52_netd.373511120.o" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="the 372038420 train: known version, no versioned object, the default a52_netd.o is picked"
run "$TRAIN" "" "$with_teth"
has "kmsg: default object" "every map pin is in a52_netd.o" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="a Tethering version the build never saw: reverted before the loader runs, whatever its pins look like"
run "$TRAIN" "" "$with_teth_unknown"
has "kmsg names the version" "updated Tethering 374099999 is not a version this ROM build knows" "$T/kmsg"
has "kmsg asks for the revert" "asking apexd to revert this update" "$T/kmsg"
eq "property" "$(prop sys.tethering_gap)" "unknown Tethering 374099999"
grep -q "every map pin" "$T/kmsg" && bad "pin check ran after the version verdict" || ok

CASE="the 373041100 train under a ROM that only knows 371/372 (the 2026-11-02 failure): unknown version -> one clean revert"
printf '%s\n' "$(grep -v 373041100 "$T/bpf/a52_netd.known")" > "$T/old.known"
TGATE_KNOWN_OVERRIDE="$T/old.known" run "$TRAIN373" "" "$with_teth373"
has "kmsg" "updated Tethering 373041100 is not a version this ROM build knows" "$T/kmsg"
eq "property" "$(prop sys.tethering_gap)" "unknown Tethering 373041100"

CASE="a52_netd.known unreadable: version not checked, the pin check still runs"
TGATE_KNOWN_OVERRIDE="$T/nonexistent.known" run "$TRAIN373" "" "$with_teth373"
has "kmsg: version not checked" "version 373041100 not checked" "$T/kmsg"
has "kmsg: pins" "every map pin is in a52_netd.373041100.o" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="updated-list entry without a versionCode: version not checked, pins against the default object"
run "$TRAIN" "" "$with_teth_nover"
has "kmsg" "has no versionCode" "$T/kmsg"
has "kmsg: pins" "every map pin is in a52_netd.o" "$T/kmsg"
eq "no property" "$(prop sys.tethering_gap)" ""

CASE="known version but its pins are not covered (a stale versioned object): the pin check still catches it"
cp "$OLD" "$T/bpf/a52_netd.373041100.o"
TGATE_KNOWN_OVERRIDE="$T/legacy.known" run "$TRAIN373" "" "$with_teth373"
has "kmsg" "does not create:" "$T/kmsg"
case "$(prop sys.tethering_gap)" in *loopback_permission_enabled_map*) ok ;; *) bad "property: '$(prop sys.tethering_gap)'" ;; esac
cp "$V373" "$T/bpf/a52_netd.373041100.o"

CASE="factory reactivation with the factory versionCode"
run "$FACTORY" "" "$(teth 371021120)"
eq "factory still accepted" "$(prop sys.tethering_gap)" ""
eq "one digest per known version" "$(grep -c '^loader ' "$T/bpf/a52_netd.known")" 4

CASE="missing versioned object, same pin names but incompatible map value size"
rm "$T/bpf/a52_netd.373041100.o"
TGATE_KNOWN_OVERRIDE="$T/legacy.known" run "$TRAIN373" "" "$with_teth373"
eq "old gate missed fallback" "$(prop sys.tethering_gap)" ""
run "$TRAIN373" "" "$with_teth373"
eq "fallback refused" "$(prop sys.tethering_gap)" "loader mismatch 373041100"
cp "$V373" "$T/bpf/a52_netd.373041100.o"
CASE="wrong bytes under correct versioned name"
cp "$UNION" "$T/bpf/a52_netd.373511120.o"
run "$TRAIN3735" "" "$with_teth3735"
eq "wrong file refused" "$(prop sys.tethering_gap)" "loader mismatch 373511120"
cp "$V3735" "$T/bpf/a52_netd.373511120.o"
run "$TRAIN3735" "" "$with_teth3735"
eq "restored file accepted" "$(prop sys.tethering_gap)" ""

CASE="exact attribute names: a lookalike module or a versionCode suffix attribute is not Tethering's version"
run "$TRAIN" "" '<apex-info-list>
<apex-info moduleName="comXandroidYtethering" versionCode="374099999"/>
</apex-info-list>'
eq "lookalike module ignored" "$(prop sys.tethering_gap)" ""
run "$TRAIN" "" '<apex-info-list>
<apex-info	moduleName="com.android.tethering" versionCode="374099999" subversionCode="372038420"/>
</apex-info-list>'
eq "tab separator and suffix attribute" "$(prop sys.tethering_gap)" "unknown Tethering 374099999"
CASE="the device open mode is one the gate's SELinux domain has"
# A plain file stands for /dev/kmsg: a sentinel that survives means the gate opened it for append, else for write.
grep -q 'exec u:r:apex_dm_relabel:s0 .*/system/bin/tethering_gate' "$HERE/../mainline_tethering_gate.rc" && ok || bad "the rc no longer runs the gate in apex_dm_relabel"
printf 'sentinel\n' > "$T/devkmsg"
sed "s|/dev/kmsg|$T/devkmsg|g" "$SCRIPT" > "$T/gate_dev"
printf '%s\n' "$without_teth" > "$T/updated.xml"
env -u TGATE_KMSG TGATE_UPDATED="$T/updated.xml" TGATE_PROPFILE="$T/props" "$SH" "$T/gate_dev"
has "device line" "tethering_gate: Tethering not updated" "$T/devkmsg"
mode=write; grep -q -x sentinel "$T/devkmsg" && mode=append
python3 "$HERE/../../wifi_watchdog/test/kmsg_policy.py" apex_dm_relabel "$mode" > "$T/policy" 2>&1 && ok || bad "$(cat "$T/policy")"

CASE="mainline_diag names the cause from the line the gate writes to the kernel log"
awk '/^gate_request\(\) \{/,/^}/' "$HERE/../../play_system_updates/mainline_diag" > "$T/gate_request.sh"
for c in "unknown|$TRAIN|$with_teth_unknown|374099999" "pins|$TRAIN373|$with_teth373|373041100" "loader|$TRAIN373|$with_teth373|373041100"; do
    IFS='|' read -r want live xml ver <<< "$c"
    case "$want" in
        pins) cp "$OLD" "$T/bpf/a52_netd.373041100.o"; TGATE_KNOWN_OVERRIDE="$T/legacy.known" run "$live" "" "$xml" ;;
        loader) rm "$T/bpf/a52_netd.373041100.o"; run "$live" "" "$xml" ;;
        *) run "$live" "" "$xml" ;;
    esac
    cp "$V373" "$T/bpf/a52_netd.373041100.o"
    mkdir -p "$T/cap"; sed 's/^/<12>[   12.345678] /' "$T/kmsg" > "$T/cap/failed_staged_boot_kmsg.txt"
    got="$(CAP="$T/cap" CAP_FRESH=1 GATE_VER="$ver" bash -c '. "$1"; gate_request' _ "$T/gate_request.sh")"
    eq "diag cause" "$got" "$want"
done

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
