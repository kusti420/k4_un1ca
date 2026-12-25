#!/usr/bin/env bash
# Host test of gpudrv (the boot-time part of the GPU driver selector for user drivers): every scenario runs
# the real script against a fake root (GPUDRV_ROOT: /data/gpudrv, /data/adb, /vendor), properties in a file
# (GPUDRV_PROPFILE) and recorded instead of real bind mounts (GPUDRV_FAKEMOUNT). The driver files are tiny fake ELF
# files that carry a version string like the real libraries. Nothing here is shipped.
# Usage: run.sh [-v]   (-v: print the script's log of every boot)
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$HERE/../gpudrv"
SH="${GPUDRV_TEST_SH:-bash}"
VERBOSE=false
[ "${1:-}" = -v ] && VERBOSE=true
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0
FAIL=0

ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL [$CASE]: $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: expected '$3', got '$2'"; }
has() { grep -q -F -- "$2" "$3" && ok || bad "$1: '$2' not in $(basename "$3")"; }
hasnt() { grep -q -F -- "$2" "$3" && bad "$1: '$2' unexpectedly in $(basename "$3")" || ok; }

# the store/incoming slot name the script derives for a module id (slot_name in gpudrv)
mslot() { printf 'm_%s_%s' "$(printf '%s' "$1" | tr -c 'A-Za-z0-9._+-' '_' | cut -c 1-30)" "$(printf '%s' "$1" | sha1sum | cut -c 1-8)"; }

# fake_lib <file> <version or -> [32]: ELF header (64-byte aarch64 or short 32-bit ARM), a version string, padding
fake_lib() {
    mkdir -p "$(dirname "$1")"
    if [ "${3:-}" = 32 ]; then
        printf '\x7fELF\x01\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x03\x00\x28\x00' > "$1"
    else
        printf '\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x03\x00\xb7\x00' > "$1"
        printf '\x01\0\0\0' >> "$1"  # EV_CURRENT
        printf '\0%.0s' {1..8} >> "$1"
        printf '\x40' >> "$1"  # program headers start at offset 64
        printf '\0%.0s' {1..19} >> "$1"
        printf '\x40\0\x38\0\x02\0\0\0\0\0\0\0' >> "$1"
        {
            # PT_LOAD covers the header and table. PT_DYNAMIC ends at the same boundary.
            printf '\x01'; printf '\0%.0s' {1..31}
            printf '\xb0'; printf '\0%.0s' {1..7}; printf '\xb0'; printf '\0%.0s' {1..15}
            printf '\x02'; printf '\0%.0s' {1..7}; printf '\xa0'; printf '\0%.0s' {1..23}
            printf '\x10'; printf '\0%.0s' {1..7}; printf '\x10'; printf '\0%.0s' {1..15}
        } >> "$1"
    fi
    [ "$2" = - ] || printf 'Qualcomm build %s (GIT@0000000000, I0000000000, 1700000000)\n' "$2" >> "$1"
    printf '%s\n' "$(basename "$1")" >> "$1"
}

# fake_set <vendor-like root> <version> [32]: a complete set like the shipped ones
fake_set() {
    local r="$1" v="$2" b="${3:-}" d=lib64
    [ "$b" = 32 ] && d=lib
    for n in libGLESv2_adreno.so libEGL_adreno.so libGLESv1_CM_adreno.so eglSubDriverAndroid.so libq3dtools_esx.so \
        libVkLayer_ADRENO_qprofiler.so; do
        if [ "$n" = libGLESv2_adreno.so ]; then fake_lib "$r/$d/egl/$n" "$v" $b; else fake_lib "$r/$d/egl/$n" - $b; fi
    done
    fake_lib "$r/$d/hw/vulkan.adreno.so" - $b
    for n in libgsl.so libllvm-glnext.so libCB.so libkcl.so libadreno_app_profiles.so libllvm-qgl.so; do
        fake_lib "$r/$d/$n" - $b
    done
    mkdir -p "$r/firmware"
    printf 'sqe %s\n' "$v" > "$r/firmware/a660_sqe.fw"
}

# a fresh device: stock V@0530.0 in /vendor, KernelSU, nothing else
device() {
    rm -rf "$T/root" "$T/props"
    R="$T/root"
    mkdir -p "$R/data/adb/modules" "$R/data/adb/modules_update" "$R/data/adb/ksu" "$R/data/gpudrv/store" \
        "$R/data/gpudrv/incoming" "$R/vendor/etc/permissions" "$R/vendor/gpudrv" "$R/vendor/firmware"
    for n in libGLESv2_adreno.so libEGL_adreno.so libGLESv1_CM_adreno.so eglSubDriverAndroid.so libq3dtools_adreno.so \
        libq3dtools_esx.so; do
        if [ "$n" = libGLESv2_adreno.so ]; then fake_lib "$R/vendor/lib64/egl/$n" V@0530.0; else fake_lib "$R/vendor/lib64/egl/$n" -; fi
    done
    fake_lib "$R/vendor/lib64/hw/vulkan.adreno.so" -
    for n in libgsl.so libllvm-glnext.so libCB.so libkcl.so libOpenCL.so; do fake_lib "$R/vendor/lib64/$n" -; done
    printf 'stock sqe\n' > "$R/vendor/firmware/a660_sqe.fw"
    echo '<feature name="android.hardware.vulkan.version" version="4198400" />' > "$R/vendor/etc/permissions/android.hardware.vulkan.version-1_1.xml"
    echo '<feature name="android.hardware.vulkan.version" version="4206592" />' > "$R/vendor/gpudrv/vulkan.version-1_3.xml"
    echo "ro.gpudrv.drivers=530 762 849 863" > "$T/props"
    echo "ro.gpudrv.default=849" >> "$T/props"
    echo "persist.sys.gpudrv.driver=530" >> "$T/props"
    echo "persist.sys.gpudrv.trial=ok" >> "$T/props"
}

# a phone with no selection stored yet (a new install, a Format Data): no persist.sys.gpudrv.* at all
fresh_device() {
    device
    grep -v '^persist\.sys\.gpudrv\.' "$T/props" > "$T/props.n"; mv "$T/props.n" "$T/props"
}

# KernelSU 4.x layout: <id>/vendor/... + system/vendor -> ../vendor
ksu_module() {
    local dir="$1" id="$2" v="$3"
    mkdir -p "$R/data/adb/$dir/$id/system"
    printf 'id=%s\nname=%s driver\nversion=1\nversionCode=1\n' "$id" "$id" > "$R/data/adb/$dir/$id/module.prop"
    fake_set "$R/data/adb/$dir/$id/vendor" "$v" "${4:-}"
    ln -s ../vendor "$R/data/adb/$dir/$id/system/vendor"
}

# Magisk layout: <id>/system/vendor/...
magisk_module() {
    mkdir -p "$R/data/adb/modules/$1/system/vendor" "$R/data/adb/magisk"
    printf 'id=%s\n' "$1" > "$R/data/adb/modules/$1/module.prop"
    fake_set "$R/data/adb/modules/$1/system/vendor" "$2"
}

# what Settings stages for "Add driver"
staged() {
    local d="$R/data/gpudrv/incoming/$1"
    fake_set "$d" "$2"
    printf 'version=%s\nname=%s\n' "$2" "$3" > "$d/info"
    [ "${4:-}" = noready ] || : > "$d/ready"
}

prop() {
    awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2) } END { print v }' "$T/props"
}

setp() { echo "$1=$2" >> "$T/props"; }

# boot: a new boot (sys.* properties are gone, persist.* stay), then the script as init runs it
boot() {
    grep -v '^sys\.' "$T/props" > "$T/props.n"; mv "$T/props.n" "$T/props"
    : > "$T/mounts"
    # init's post-fs-data latch of the boot reason (customize.sh writes it into gpudrv.rc)
    local why
    why="$(sed -n 's/^persist\.sys\.boot\.reason=//p' "$T/props" | tail -n 1)"
    echo "sys.gpudrv.why=${why:-none}" >> "$T/props"
    grep -q -F 'setprop sys.gpudrv.why ${persist.sys.boot.reason:-none}' "$HERE/../customize.sh" || { echo "FAIL: gpudrv.rc does not latch the boot reason"; exit 1; }
    local n0 empty
    setp sys.gpudrv.resetboot "$(prop persist.sys.gpudrv.reset)"
    n0="$(wc -l < "$T/props")"
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$T/mounts" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
        "$SH" "$SCRIPT" boot V@0530.0 > "$T/out" 2>&1
    eq "exit status" "$?" 0
    # a cleared persist.* is an explicit value ("none", reset 0): an empty one may not replace the stored value
    empty="$(tail -n +$((n0 + 1)) "$T/props" | grep -E '^persist\.[^=]*=$' | tr '\n' ' ')"
    eq "no empty persist value stored" "$empty" ""
    $VERBOSE && { echo "--- [$CASE] boot.log"; cat "$R/data/gpudrv/boot.log"; }
    [ -s "$T/out" ] && bad "script printed: $(head -c 300 "$T/out")"
    eq "scan" "$(prop sys.gpudrv.scan)" 1
}

# what the early-boot rc (gpudrv.rc, generated by customize.sh) and boot_completed then do. init collects every
# early-boot action whose property triggers match when the trigger fires and runs them in file order: the failsafe,
# pending -> testing, sys.gpudrv.active, then the built-in set's binds ("driver=<set> && trial=pending|ok", judged on
# the values before this early-boot changed them), recorded here as "rcmount <set>".
rc_early_boot() {
    local d0 t0
    d0="$(prop persist.sys.gpudrv.driver)"; t0="$(prop persist.sys.gpudrv.trial)"
    [ "$t0" = testing ] && { setp persist.sys.gpudrv.deferred all; setp persist.sys.gpudrv.failed "$d0"; setp persist.sys.gpudrv.driver 530; setp persist.sys.gpudrv.trial failed; }
    if [ "$(prop persist.sys.safemode)" = 1 ] || [ "$(prop sys.gpudrv.resetboot)" = 1 ]; then
        setp sys.gpudrv.active 530
        return 0
    fi
    [ "$t0" = pending ] && [ "$(prop sys.gpudrv.user_trial)" = 1 ] && setp persist.sys.gpudrv.trial testing
    a="$(prop sys.gpudrv.user_active)"; setp sys.gpudrv.active "${a:-530}"
    case "$d0" in
        530 | "" | m_* | u_*) ;;
        *) [ "$(prop sys.gpudrv.builtin)" = "$d0" ] || return 0
           case " $(prop ro.gpudrv.drivers) " in
               *" $d0 "*) [ "$t0" = pending ] && setp persist.sys.gpudrv.trial testing
                           case "$t0" in pending | ok) echo "rcmount $d0" >> "$M"; setp sys.gpudrv.active "$d0" ;; esac ;;
           esac ;;
    esac
    return 0
}
boot_completed() {
    [ "$(prop persist.sys.gpudrv.trial)" = testing ] && setp persist.sys.gpudrv.trial ok
    return 0
}

M="$T/mounts"
L() { echo "$R/data/gpudrv/drivers"; }

CASE="nothing installed"
device; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq "no mounts" "$(wc -l < "$M")" 0
eq "empty list" "$(wc -c < "$(L)")" 0
eq root "$(prop sys.gpudrv.root)" KernelSU
eq vendor "$(prop sys.gpudrv.vendor)" ""

CASE="second run on the same boot"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$T/mounts" GPUDRV_NOLABEL=1 "$SH" "$SCRIPT" boot V@0530.0
has log "already ran on this boot" "$R/data/gpudrv/boot.log"

CASE="built-in selected, no user driver"
device; setp persist.sys.gpudrv.driver 849; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 849
eq "no mounts" "$(wc -l < "$M")" 0

CASE="built-in V@07xx set (762) selected on trial, mounted by the rc, settles"
device; setp persist.sys.gpudrv.driver 762; setp persist.sys.gpudrv.trial pending; boot
eq "kept, the script does not touch a built-in" "$(prop persist.sys.gpudrv.driver)" 762
eq "no user driver mounted by the script" "$(prop sys.gpudrv.user_active)" ""
eq "no mounts from the script" "$(wc -l < "$M")" 0
rc_early_boot
eq "rc: trial testing" "$(prop persist.sys.gpudrv.trial)" testing
eq "rc: the set is bound" "$(cat "$M")" "rcmount 762"
eq "rc: active" "$(prop sys.gpudrv.active)" 762
boot_completed
eq "settled" "$(prop persist.sys.gpudrv.trial)" ok

CASE="KernelSU module, first boot (still in modules_update)"
device; setp persist.sys.gpudrv.driver 863
ksu_module modules_update adreno_test V@0744.0
boot
S="$R/data/gpudrv/store/$(mslot adreno_test)"
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)
eq trial "$(prop persist.sys.gpudrv.trial)" pending
eq prev "$(prop persist.sys.gpudrv.prev)" 863
eq user_active "$(prop sys.gpudrv.user_active)" $(mslot adreno_test)
has list "$(mslot adreno_test)	module	-	V@0744.0 (module adreno_test)" "$(L)"
has egl "bind $S/egl $R/vendor/lib64/egl" "$M"
has gsl "bind $S/lib64/libgsl.so $R/vendor/lib64/libgsl.so" "$M"
has kcl "bind $S/lib64/libkcl.so $R/vendor/lib64/libkcl.so" "$M"
has vulkan "bind $S/lib64/hw/vulkan.adreno.so $R/vendor/lib64/hw/vulkan.adreno.so" "$M"
has sqe "bind $S/firmware/a660_sqe.fw $R/vendor/firmware/a660_sqe.fw" "$M"
hasnt "744 keeps the Vulkan 1.1 declaration" "vulkan.version-1_3.xml" "$M"
[ -f "$S/egl/libadreno_app_profiles.so" ] && ok || bad "a library with no stock counterpart goes to egl/"
[ -f "$S/egl/libllvm-qgl.so" ] && ok || bad "libllvm-qgl.so goes to egl/"
[ -f "$S/egl/libq3dtools_adreno.so" ] && ok || bad "the stock egl library the set lacks is kept"
grep -q "V@0530" "$S/egl/libGLESv2_adreno.so" && bad "stock GLES copied over the set's" || ok
hasnt "no 530 libs bound" "libOpenCL" "$M"
rc_early_boot; boot_completed
eq "trial after boot" "$(prop persist.sys.gpudrv.trial)" ok
eq active "$(prop sys.gpudrv.active)" $(mslot adreno_test)

CASE="next boot: module moved to modules/, unchanged files"
mv "$R/data/adb/modules_update/adreno_test" "$R/data/adb/modules/"
boot
hasnt "no re-import" "imported" "$R/data/gpudrv/boot.log"
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)
eq trial "$(prop persist.sys.gpudrv.trial)" ok
has "mounted again" "bind $S/egl" "$M"

CASE="module updated (new files)"
fake_set "$R/data/adb/modules/adreno_test/vendor" V@0762.0
touch -d '2026-01-01' "$R/data/adb/modules/adreno_test/vendor/lib64/egl/libGLESv2_adreno.so"
setp persist.sys.gpudrv.driver 849
boot
has "re-import" "imported V@0762.0" "$R/data/gpudrv/boot.log"
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)
eq trial "$(prop persist.sys.gpudrv.trial)" pending
eq prev "$(prop persist.sys.gpudrv.prev)" 849
has list "V@0762.0 (module adreno_test)" "$(L)"

CASE="trial boot never completed"
rc_early_boot   # pending -> testing, then the phone hangs: no boot_completed
boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq failed "$(prop persist.sys.gpudrv.failed)" $(mslot adreno_test)
eq trial "$(prop persist.sys.gpudrv.trial)" failed
eq "no mounts" "$(wc -l < "$M")" 0
rc_early_boot
eq "rc leaves it" "$(prop persist.sys.gpudrv.failed)" $(mslot adreno_test)
boot
eq "not selected again" "$(prop persist.sys.gpudrv.driver)" 530
has "still listed" "$(mslot adreno_test)" "$(L)"

CASE="user selects the module again, then uninstalls it"
setp persist.sys.gpudrv.driver $(mslot adreno_test); setp persist.sys.gpudrv.trial ok; setp persist.sys.gpudrv.prev 863
boot
has mounted "bind $S/egl" "$M"
rm -rf "$R/data/adb/modules/adreno_test"
boot
eq "back to previous" "$(prop persist.sys.gpudrv.driver)" 863
[ -d "$S" ] && bad "stored copy deleted" || ok
eq "empty list" "$(wc -c < "$(L)")" 0
eq "no mounts" "$(wc -l < "$M")" 0

CASE="module disabled"
device; ksu_module modules adreno_test V@0744.0; boot
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)
: > "$R/data/adb/modules/adreno_test/disable"
boot
eq "back to previous" "$(prop persist.sys.gpudrv.driver)" 530
eq "no mounts" "$(wc -l < "$M")" 0

CASE="module marked for removal"
device; ksu_module modules adreno_test V@0744.0; : > "$R/data/adb/modules/adreno_test/remove"; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq "empty list" "$(wc -c < "$(L)")" 0

CASE="module already mounted by a metamodule / magic mount"
device; setp persist.sys.gpudrv.driver 849
ksu_module modules adreno_test V@0744.0
cp "$R/data/adb/modules/adreno_test/vendor/lib64/egl/libGLESv2_adreno.so" "$R/vendor/lib64/egl/libGLESv2_adreno.so"
boot
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)
eq external "$(prop sys.gpudrv.external)" $(mslot adreno_test)
eq trial "$(prop persist.sys.gpudrv.trial)" ok
eq prev "$(prop persist.sys.gpudrv.prev)" 849
eq "nothing mounted on top" "$(wc -l < "$M")" 0
eq user_active "$(prop sys.gpudrv.user_active)" $(mslot adreno_test)
has list "$(mslot adreno_test)	module	external	V@0744.0 (module adreno_test)" "$(L)"
eq vendor "$(prop sys.gpudrv.vendor)" ""
setp persist.sys.gpudrv.driver 863   # Settings refuses this; even if it were set, the module's mount wins
boot
eq "locked" "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)

CASE="Magisk module"
device; magisk_module adreno_magisk V@0849.0; boot
eq root "$(prop sys.gpudrv.root)" Magisk
eq driver "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_magisk)
has list "V@0849.0 (module adreno_magisk)" "$(L)"

CASE="module with only 32-bit libraries"
device; ksu_module modules adreno32 V@0744.0 32; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq rejected "$(prop sys.gpudrv.rejected)" "module adreno32: only 32-bit libraries"

CASE="incomplete module"
device; ksu_module modules adreno_x V@0744.0; rm "$R/data/adb/modules/adreno_x/vendor/lib64/libgsl.so"; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq rejected "$(prop sys.gpudrv.rejected)" "module adreno_x: missing libgsl.so"

CASE="module with a 32-bit library in lib64"
device; ksu_module modules adreno_x V@0744.0; fake_lib "$R/data/adb/modules/adreno_x/vendor/lib64/libgsl.so" - 32; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq rejected "$(prop sys.gpudrv.rejected)" "module adreno_x: not a 64-bit ARM library: libgsl.so"

CASE="module without a version string"
device; ksu_module modules adreno_x V@0744.0; fake_lib "$R/data/adb/modules/adreno_x/vendor/lib64/egl/libGLESv2_adreno.so" -; boot
eq rejected "$(prop sys.gpudrv.rejected)" "module adreno_x: no Adreno version string in libGLESv2_adreno.so"

CASE="not a GPU module"
device; mkdir -p "$R/data/adb/modules/other/system/bin"; boot
eq "empty list" "$(wc -c < "$(L)")" 0
eq rejected "$(prop sys.gpudrv.rejected)" ""

CASE="driver added in Settings"
device; staged u_0849_0_abc V@0849.0 mydriver; boot
U="$R/data/gpudrv/store/u_0849_0_abc"
eq "not selected by itself" "$(prop persist.sys.gpudrv.driver)" 530
[ -d "$R/data/gpudrv/incoming/u_0849_0_abc" ] && bad "staging dir removed" || ok
has list "u_0849_0_abc	added	-	V@0849.0 (added: mydriver)" "$(L)"
setp persist.sys.gpudrv.driver u_0849_0_abc; setp persist.sys.gpudrv.trial pending
boot
has mounted "bind $U/egl" "$M"
eq user_active "$(prop sys.gpudrv.user_active)" u_0849_0_abc
rc_early_boot; boot_completed
eq trial "$(prop persist.sys.gpudrv.trial)" ok

CASE="stored driver damaged"
f="$(ls "$U"/lib64/*.so | head -n 1)"; printf 'x' >> "$f"
boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq missing "$(prop sys.gpudrv.missing)" u_0849_0_abc
eq "no mounts" "$(wc -l < "$M")" 0

CASE="added driver selected before the restart (staged), incomplete"
device; staged u_bad V@0849.0 broken; rm "$R/data/gpudrv/incoming/u_bad/lib64/libllvm-glnext.so"
setp persist.sys.gpudrv.driver u_bad; setp persist.sys.gpudrv.trial pending
boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq missing "$(prop sys.gpudrv.missing)" u_bad
eq rejected "$(prop sys.gpudrv.rejected)" "broken: missing libllvm-glnext.so"
[ -e "$R/data/gpudrv/store/u_bad" ] && bad "nothing stored" || ok

CASE="staging never finished (no ready)"
device; staged u_half V@0849.0 half noready; boot
[ -e "$R/data/gpudrv/incoming/u_half" ] && bad "half-staged dir removed" || ok
eq "empty list" "$(wc -c < "$(L)")" 0

CASE="remove an added driver"
device; staged u_a V@0849.0 a; boot
: > "$R/data/gpudrv/incoming/u_a.remove"
boot
[ -e "$R/data/gpudrv/store/u_a" ] && bad "stored files deleted" || ok
[ -e "$R/data/gpudrv/incoming/u_a.remove" ] && bad "request consumed" || ok
eq "empty list" "$(wc -c < "$(L)")" 0

CASE="hide a module"
device; ksu_module modules adreno_test V@0744.0; boot
setp persist.sys.gpudrv.driver 530   # Settings moves the selection away when it hides the selected entry
: > "$R/data/gpudrv/incoming/$(mslot adreno_test).hide"
boot
eq "empty list" "$(wc -c < "$(L)")" 0
[ -e "$R/data/gpudrv/store/$(mslot adreno_test)" ] && bad "stored copy deleted" || ok
boot
hasnt "not imported again" "imported" "$R/data/gpudrv/boot.log"
eq driver "$(prop persist.sys.gpudrv.driver)" 530
rm -rf "$R/data/adb/modules/adreno_test"; boot
eq "forgotten when uninstalled" "$(wc -c < "$R/data/gpudrv/hidden")" 0
ksu_module modules adreno_test V@0744.0; boot
eq "listed again after a new install" "$(prop persist.sys.gpudrv.driver)" $(mslot adreno_test)

CASE="driver flashed into /vendor (TWRP)"
device; setp persist.sys.gpudrv.driver 849
fake_lib "$R/vendor/lib64/egl/libGLESv2_adreno.so" V@0744.0
boot
eq vendor "$(prop sys.gpudrv.vendor)" V@0744.0
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq prev "$(prop persist.sys.gpudrv.prev)" 849
setp persist.sys.gpudrv.driver 849   # the user picks a built-in on purpose: allowed, not reset again
boot
eq driver "$(prop persist.sys.gpudrv.driver)" 849
fake_lib "$R/vendor/lib64/egl/libGLESv2_adreno.so" V@0530.0
boot
eq "stock again" "$(prop sys.gpudrv.vendor)" ""
eq "seen cleared: explicit none" "$(prop persist.sys.gpudrv.vendor_seen)" none
fake_lib "$R/vendor/lib64/egl/libGLESv2_adreno.so" V@0744.0
boot
eq "seen none: flashed again, selected again" "$(prop persist.sys.gpudrv.driver)/$(prop persist.sys.gpudrv.vendor_seen)" 530/V@0744.0

CASE="mount fails half way"
device; ksu_module modules adreno_test V@0744.0
setp persist.sys.gpudrv.driver $(mslot adreno_test); setp persist.sys.gpudrv.trial ok
cat > "$T/failmount" << 'EOF'
EOF
GPUDRV_FAKEMOUNT_FAIL=libgsl.so
export GPUDRV_FAKEMOUNT_FAIL
boot
unset GPUDRV_FAKEMOUNT_FAIL
eq driver "$(prop persist.sys.gpudrv.driver)" 530
eq missing "$(prop sys.gpudrv.missing)" $(mslot adreno_test)
has "undone" "umount $R/vendor/lib64/egl" "$M"
eq user_active "$(prop sys.gpudrv.user_active)" ""

CASE="unknown selection value"
device; setp persist.sys.gpudrv.driver 999; boot
eq driver "$(prop persist.sys.gpudrv.driver)" 530

# ---- REVIEW1 fixes ----

CASE="M2 a module must not replace an unrelated /vendor library"
device; fake_lib "$R/vendor/lib64/libsec-ril.so" -; fake_lib "$R/vendor/lib64/libQSEEComAPI.so" -
ksu_module modules adreno_ril V@0744.0
fake_lib "$R/data/adb/modules/adreno_ril/vendor/lib64/libsec-ril.so" -
fake_lib "$R/data/adb/modules/adreno_ril/vendor/lib64/libQSEEComAPI.so" -
boot
hasnt "libsec-ril.so never bound" "/vendor/lib64/libsec-ril.so" "$M"
hasnt "libQSEEComAPI.so never bound" "/vendor/lib64/libQSEEComAPI.so" "$M"
eq "the set is rejected" "$(prop persist.sys.gpudrv.driver)" 530
has "with an unexpected-file reason" "unexpected file:" "$R/data/gpudrv/boot.log"

CASE="M2 an unexpected library in lib64/egl is rejected too"
device; ksu_module modules adreno_e V@0744.0
fake_lib "$R/data/adb/modules/adreno_e/vendor/lib64/egl/libEGL_mali.so" -
boot
eq "rejected" "$(prop persist.sys.gpudrv.driver)" 530
has reason "unexpected file: libEGL_mali.so" "$R/data/gpudrv/boot.log"

CASE="M2 a file in lib64/hw other than vulkan.adreno.so is rejected"
device; ksu_module modules adreno_hw V@0744.0
fake_lib "$R/data/adb/modules/adreno_hw/vendor/lib64/hw/gralloc.default.so" -
boot
eq "rejected" "$(prop persist.sys.gpudrv.driver)" 530

CASE="M3 a library name with a space is rejected (device shell: must not break the run or re-import forever)"
device; ksu_module modules adreno_sp V@0744.0
fake_lib "$R/data/adb/modules/adreno_sp/vendor/lib64/lib extra.so" -
boot
eq "run still finishes" "$(prop sys.gpudrv.scan)" 1
eq "rejected, stock stays" "$(prop persist.sys.gpudrv.driver)" 530
[ -z "$(ls "$R/data/gpudrv/store" 2> /dev/null)" ] && ok || bad "a set with a whitespace name must not be stored"
boot
eq "no re-import loop (second boot clean)" "$(prop sys.gpudrv.scan)" 1

CASE="M3 check_set fails closed (a glob character in a name is rejected, not accepted)"
device; ksu_module modules adreno_g V@0744.0
fake_lib "$R/data/adb/modules/adreno_g/vendor/lib64/lib*.so" -
boot
eq "rejected" "$(prop persist.sys.gpudrv.driver)" 530

CASE="M3 the reviewer's bypass: a 32-bit libgsl with no version and a spaced name is NOT stored"
device; ksu_module modules adreno_bp V@0744.0
fake_lib "$R/data/adb/modules/adreno_bp/vendor/lib64/libgsl.so" - 32
fake_lib "$R/data/adb/modules/adreno_bp/vendor/lib64/egl/libGLESv2_adreno.so" -
fake_lib "$R/data/adb/modules/adreno_bp/vendor/lib64/lib x.so" -
boot
[ -z "$(ls "$R/data/gpudrv/store" 2> /dev/null)" ] && ok || bad "the poisoned set was stored"
eq "stock stays" "$(prop persist.sys.gpudrv.driver)" 530

CASE="L7 a module that ships the stock driver (vendor symlinked to /vendor) is ignored, not auto-selected"
device; mkdir -p "$R/data/adb/modules/evil"; ln -s "$R/vendor" "$R/data/adb/modules/evil/vendor"
boot
eq "not auto-selected" "$(prop persist.sys.gpudrv.driver)" 530
eq "nothing stored" "$(ls "$R/data/gpudrv/store" 2> /dev/null | wc -l)" 0
eq "empty list" "$(wc -c < "$(L)")" 0

CASE="L5 two ids sharing the first 30 characters get distinct slots (the hash disambiguates), no overwrite/churn"
id1="adreno.driver.very.long.name.aaa"; id2="adreno.driver.very.long.name.bbb"
device; ksu_module modules "$id1" V@0744.0; ksu_module modules "$id2" V@0762.0
boot
eq "two entries" "$(wc -l < "$(L)")" 2
n1="$(mslot "$id1")"; n2="$(mslot "$id2")"
[ "$n1" != "$n2" ] && ok || bad "slot collision"
has "slot for id1" "$n1" "$(L)"
has "slot for id2" "$n2" "$(L)"
boot
eq "no re-import on an unchanged second boot" "$(grep -c imported "$R/data/gpudrv/boot.log")" 0

CASE="L5 a hand-made module directory with an odd id (space) is skipped cleanly"
device; ksu_module modules 'drv a' V@0744.0; boot
eq "not listed" "$(wc -c < "$(L)")" 0
eq "nothing stored" "$(ls "$R/data/gpudrv/store" 2> /dev/null | wc -l)" 0

CASE="L6 a module id with a newline cannot inject lines into the drivers list (skipped, nothing stored)"
device; ksu_module modules "$(printf 'nl\nsig=x')" V@0744.0
boot
eq "run finishes" "$(prop sys.gpudrv.scan)" 1
eq "nothing listed (no injection)" "$(wc -c < "$(L)")" 0
eq "nothing stored" "$(ls "$R/data/gpudrv/store" 2> /dev/null | wc -l)" 0

CASE="L3 a new module on a failsafe boot does not erase the undone record or auto-select"
device; setp persist.sys.gpudrv.driver 863; setp persist.sys.gpudrv.trial testing
ksu_module modules_update adreno_new V@0744.0
boot
eq "failed=863 kept" "$(prop persist.sys.gpudrv.failed)" 863
eq "trial failed" "$(prop persist.sys.gpudrv.trial)" failed
eq "stock, not the new module" "$(prop persist.sys.gpudrv.driver)" 530
has "but the new module is listed" "$(mslot adreno_new)" "$(L)"

CASE="L4 a hidden module disabled for a boot stays hidden and does not override the user's choice when re-enabled"
device; ksu_module modules adreno_h V@0744.0; boot
setp persist.sys.gpudrv.driver 849; : > "$R/data/gpudrv/incoming/$(mslot adreno_h).hide"; boot
eq "hidden now" "$(wc -c < "$(L)")" 0
: > "$R/data/adb/modules/adreno_h/disable"; boot
rm "$R/data/adb/modules/adreno_h/disable"; boot
eq "still hidden after re-enable" "$(wc -c < "$(L)")" 0
eq "user's choice (849) survives" "$(prop persist.sys.gpudrv.driver)" 849

CASE="L2 an empty/unreadable ro.gpudrv.drivers must not destroy a built-in choice"
device; grep -v '^ro.gpudrv.drivers=' "$T/props" > "$T/p2"; mv "$T/p2" "$T/props"
setp persist.sys.gpudrv.driver 849; boot
eq "849 kept" "$(prop persist.sys.gpudrv.driver)" 849

CASE="M4 safe mode runs the stock driver this boot without changing the selection"
device; ksu_module modules adreno_sm V@0744.0; boot
eq "module selected" "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_sm)"
setp persist.sys.safemode 1; boot
eq "selection unchanged" "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_sm)"
eq "but nothing mounted this boot" "$(wc -l < "$M")" 0
eq "active reports stock" "$(prop sys.gpudrv.user_active)" ""
device; ksu_module modules adreno_sm V@0744.0; setp persist.sys.safemode 0; boot
eq "normal boot mounts again" "$(prop sys.gpudrv.user_active)" "$(mslot adreno_sm)"

CASE="M4 the reset prop (settable from adb shell) reverts to the stock driver on the next boot"
device; ksu_module modules adreno_rs V@0744.0; boot
setp persist.sys.gpudrv.driver "$(mslot adreno_rs)"; setp persist.sys.gpudrv.trial ok
setp persist.sys.gpudrv.reset 1; boot
eq "back to stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "reset flag cleared (explicit 0)" "$(prop persist.sys.gpudrv.reset)" 0
eq "nothing mounted" "$(wc -l < "$M")" 0
boot
eq "no second reset: the stored 0 is not a request" "$(grep -c 'reset requested' "$R/data/gpudrv/boot.log")" 0
eq "reset stays 0" "$(prop persist.sys.gpudrv.reset)" 0

CASE="M4 settle promotes a trial to ok only after the window with no system_server restart"
device
printf 'sys.gpudrv.active=849\npersist.sys.gpudrv.driver=849\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=1\n' > "$T/props"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 20 > /dev/null 2>&1
eq "stable -> ok" "$(prop persist.sys.gpudrv.trial)" ok

CASE="M4 settle leaves the trial testing if system_server restarts in the window"
device
printf 'sys.gpudrv.active=849\npersist.sys.gpudrv.driver=849\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=1\n' > "$T/props"
( GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0.3 "$SH" "$SCRIPT" settle 500 > /dev/null 2>&1 ) &
SPID=$!
sleep 0.5; setp sys.system_server.start_count 2
wait $SPID
eq "crash -> still testing" "$(prop persist.sys.gpudrv.trial)" testing

CASE="L1 best-effort: more than MAX_NEW new modules are not all imported in one boot"
device; for i in 1 2 3 4 5 6; do ksu_module modules "big$i" V@0744.0; done; boot
imp="$(grep -c imported "$R/data/gpudrv/boot.log")"
[ "$imp" -le 4 ] && ok || bad "imported $imp new modules in one boot (cap is 4)"

CASE="polish 3: the stock driver is never on trial (pending left by an older Settings)"
device; setp persist.sys.gpudrv.driver 530; setp persist.sys.gpudrv.trial pending; boot
eq "trial ok" "$(prop persist.sys.gpudrv.trial)" ok
rc_early_boot
eq "rc does not turn it into testing" "$(prop persist.sys.gpudrv.trial)" ok

CASE="polish 3: testing left on the stock driver records no failure"
device; setp persist.sys.gpudrv.driver 530; setp persist.sys.gpudrv.trial testing; boot
eq "trial ok" "$(prop persist.sys.gpudrv.trial)" ok
eq "no gpu_failed=530" "$(prop persist.sys.gpudrv.failed)" ""

CASE="race review: settle re-run after a system_server restart (start_count 2) never promotes"
device
printf 'sys.gpudrv.active=849\npersist.sys.gpudrv.driver=849\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=2\n' > "$T/props"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 20 > /dev/null 2>&1
eq "trial stays testing" "$(prop persist.sys.gpudrv.trial)" testing
eq "status prop" "$(prop sys.gpudrv.settle)" "failed: system_server restarted this boot (start_count 2), trial stays testing"

CASE="polish 3: settle on the stock driver promotes at once (no 150 s window)"
device
printf 'persist.sys.gpudrv.driver=530\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\n' > "$T/props"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=5 timeout 4 "$SH" "$SCRIPT" settle 150 > /dev/null 2>&1
eq "ok without waiting" "$(prop persist.sys.gpudrv.trial)" ok

CASE="polish 2: boot.log is group-writable so settle (user system) can append its result"
device; boot
eq "boot.log mode" "$(stat -c %a "$R/data/gpudrv/boot.log")" 660

CASE="polish 2: settle writes its result to boot.log and sys.gpudrv.settle"
device; boot
printf 'sys.gpudrv.active=u_x\npersist.sys.gpudrv.driver=u_x\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=1\n' > "$T/props"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 20 > /dev/null 2>&1
has "result in boot.log" "settle: 20s stable, trial ok" "$R/data/gpudrv/boot.log"
eq "status prop" "$(prop sys.gpudrv.settle)" "ok: 20s stable"
printf 'sys.gpudrv.active=u_x\npersist.sys.gpudrv.driver=u_x\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=1\n' > "$T/props"
( GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0.3 "$SH" "$SCRIPT" settle 500 > /dev/null 2>&1 ) &
SPID=$!
sleep 0.5; setp sys.system_server.start_count 2
wait $SPID
has "crash result in boot.log" "system_server restarted (1 -> 2)" "$R/data/gpudrv/boot.log"
eq "crash status prop" "$(prop sys.gpudrv.settle)" "failed: system_server restarted (1 -> 2), trial stays testing"

CASE="polish 4: persist.sys.gpudrv.prev is cleared when it equals the current choice"
device; setp persist.sys.gpudrv.prev 530; boot
eq "prev cleared (530 == 530): explicit none" "$(prop persist.sys.gpudrv.prev)" none
boot
eq "none is nothing: stays none, stock kept" "$(prop persist.sys.gpudrv.prev)/$(prop persist.sys.gpudrv.driver)" none/530
device; ksu_module modules adreno_p V@0744.0; setp persist.sys.gpudrv.driver 849; boot
eq "prev kept while it differs (module auto-selected, prev 849)" "$(prop persist.sys.gpudrv.prev)" 849
rm -rf "$R/data/adb/modules/adreno_p"; boot
eq "module gone: back to prev" "$(prop persist.sys.gpudrv.driver)" 849
eq "then prev cleared" "$(prop persist.sys.gpudrv.prev)" none
device; ksu_module modules adreno_q V@0744.0; setp persist.sys.gpudrv.driver 849; setp persist.sys.gpudrv.prev none; boot
eq "prev none: a new module still records 849 as prev" "$(prop persist.sys.gpudrv.prev)" 849
rm -rf "$R/data/adb/modules/adreno_q"; setp persist.sys.gpudrv.prev none; boot
eq "module gone with prev none: the stock driver, not 'none'" "$(prop persist.sys.gpudrv.driver)" 530

CASE="polish 1: the drivers list names the module id (not the slot) as its 5th field"
device; ksu_module modules k4test_adreno849 V@0744.0; boot
sl="$(mslot k4test_adreno849)"
eq "module line" "$(grep "^$sl	" "$(L)")" "$sl	module	-	V@0744.0 (module k4test_adreno849)	k4test_adreno849"
device; ksu_module modules adreno_ext V@0744.0
cp "$R/data/adb/modules/adreno_ext/vendor/lib64/egl/libGLESv2_adreno.so" "$R/vendor/lib64/egl/libGLESv2_adreno.so"; boot
eq "external line" "$(cut -f 5 "$(L)")" adreno_ext
device; staged u_0849_0_m V@0849.0 mine; boot
eq "added line: empty module field" "$(awk -F '\t' '{ print NF ":" $5 }' "$(L)")" "5:"

# --- the default driver (ro.gpudrv.default = 849 since 9.3.106; the stock 530 stays the fallback) -----------------

CASE="default: no selection stored (new install) -> the default with a trial boot, mounted by the rc"
fresh_device; boot
eq "selected" "$(prop persist.sys.gpudrv.driver)" 849
eq "on trial" "$(prop persist.sys.gpudrv.trial)" pending
eq "no failure recorded" "$(prop persist.sys.gpudrv.failed)" ""
eq "no user driver mounted by the script" "$(prop sys.gpudrv.user_active)" ""
has "logged" "no driver selected yet: the default 849 is selected with a trial boot" "$R/data/gpudrv/boot.log"
rc_early_boot
eq "rc: trial testing" "$(prop persist.sys.gpudrv.trial)" testing
eq "rc: the set is bound" "$(cat "$M")" "rcmount 849"
eq "rc: active" "$(prop sys.gpudrv.active)" 849
boot_completed
eq "settled" "$(prop persist.sys.gpudrv.trial)" ok

CASE="default: the next boot keeps it (no second trial), the rc mounts it again"
boot
eq "still selected" "$(prop persist.sys.gpudrv.driver)" 849
eq "trial stays ok" "$(prop persist.sys.gpudrv.trial)" ok
hasnt "not selected again" "no driver selected yet" "$R/data/gpudrv/boot.log"
rc_early_boot
eq "rc: bound" "$(cat "$M")" "rcmount 849"
eq "rc: active" "$(prop sys.gpudrv.active)" 849

# Clean restart controls. The generated shutdown action is checked separately in rootfree.py.
CASE="clean restart: one more full trial, never a promotion"
fresh_device; boot; rc_early_boot
eq "first trial eligible" "$(prop sys.gpudrv.can_retry)" 1
setp persist.sys.gpudrv.clean_restart "$(prop sys.gpudrv.active)"
setp persist.sys.boot.reason reboot,userrequested
boot
eq "retry pending" "$(prop persist.sys.gpudrv.trial)" pending
eq "marker consumed" "$(prop persist.sys.gpudrv.clean_restart)" none
rc_early_boot
eq "still selected" "$(prop sys.gpudrv.active)" 849
eq "full new trial" "$(prop persist.sys.gpudrv.trial)" testing
eq "cannot arm a second retry" "$(prop sys.gpudrv.can_retry)" ""
boot; rc_early_boot
eq "second interruption reverts" "$(prop persist.sys.gpudrv.driver)" 530
eq "retry failed" "$(prop persist.sys.gpudrv.failed)" 849

for why in "" reboot,rescueparty_warm_reboot reboot,shell reboot,userrequested-extra shutdown,thermal shutdown,battery reboot,recovery-other; do
    CASE="clean restart: reject reason [$why]"
    fresh_device; boot; rc_early_boot
    setp persist.sys.gpudrv.clean_restart 849
    setp persist.sys.boot.reason "$why"
    boot; rc_early_boot
    eq "failed trial" "$(prop persist.sys.gpudrv.failed)" 849
    eq "stock active" "$(prop sys.gpudrv.active)" 530
    eq "marker discarded" "$(prop persist.sys.gpudrv.clean_restart)" none
done
for marker in "" 863 849; do
    CASE="clean restart: absent, mismatched or unsafe marker [$marker]"
    fresh_device; boot; rc_early_boot
    setp persist.sys.gpudrv.clean_restart "$marker"
    setp persist.sys.boot.reason reboot,userrequested
    [ "$marker" != 849 ] || setp persist.sys.safemode 1
    boot; rc_early_boot
    eq "no retry" "$(prop persist.sys.gpudrv.failed)" 849
    eq "stock active" "$(prop sys.gpudrv.active)" 530
done

CASE="clean restart: explicit reset always wins"
fresh_device; boot; rc_early_boot
setp persist.sys.gpudrv.clean_restart 849
setp persist.sys.boot.reason reboot,userrequested
setp persist.sys.gpudrv.reset 1
boot; rc_early_boot
eq "reset" "$(prop persist.sys.gpudrv.driver)" 530
eq "no retry armed" "$(prop sys.gpudrv.can_retry)" ""

CASE="clean restart: marker clear silently dropped"
fresh_device; boot; rc_early_boot
setp persist.sys.gpudrv.clean_restart 849
setp persist.sys.boot.reason reboot,userrequested
sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.clean_restart ] || return 0' "$SCRIPT" > "$T/deny.sh"
SCRIPT="$T/deny.sh" boot
rc_early_boot
eq "marker write failed" "$(prop persist.sys.gpudrv.clean_restart)" 849
eq "unconfirmed consumption cannot retry" "$(prop persist.sys.gpudrv.failed)" 849

CASE="clean restart: module retry needs a stable framework"
device; ksu_module modules clean_trial V@0744.0
boot; rc_early_boot
eq "active module" "$(prop sys.gpudrv.active)" "$(mslot clean_trial)"
eq "eligible" "$(prop sys.gpudrv.can_retry)" 1
setp persist.sys.gpudrv.clean_restart "$(prop sys.gpudrv.active)"
setp persist.sys.boot.reason reboot,userrequested
boot; rc_early_boot
eq "module mounted again" "$(prop sys.gpudrv.active)" "$(mslot clean_trial)"
eq "testing until stable" "$(prop persist.sys.gpudrv.trial)" testing
eq "no further retry" "$(prop sys.gpudrv.can_retry)" ""
setp sys.boot_completed 1
setp sys.system_server.start_count 1
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 150
eq "settled after full window" "$(prop persist.sys.gpudrv.trial)" ok
eq "window unchanged" "$(prop sys.gpudrv.settle)" "ok: 150s stable"

CASE="default: the trial boot never settles -> back to the stock driver, stored, no trial loop"
fresh_device; boot; rc_early_boot   # pending -> testing, bound; then the phone never settles
eq "was testing" "$(prop persist.sys.gpudrv.trial)" testing
boot
eq "back to stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "the default recorded as failed" "$(prop persist.sys.gpudrv.failed)" 849
eq "trial failed" "$(prop persist.sys.gpudrv.trial)" failed
has "logged" "previous boot with 849 never settled: back to V@0530" "$R/data/gpudrv/boot.log"
rc_early_boot
eq "rc: nothing bound" "$(wc -l < "$M")" 0
eq "rc: stock active" "$(prop sys.gpudrv.active)" 530
boot; rc_early_boot
eq "stays on stock (stored selection)" "$(prop persist.sys.gpudrv.driver)" 530
eq "no new trial" "$(prop persist.sys.gpudrv.trial)" failed
eq "still nothing bound" "$(wc -l < "$M")" 0
hasnt "the default is not selected again" "no driver selected yet" "$R/data/gpudrv/boot.log"
setp persist.sys.gpudrv.failed none; setp persist.sys.gpudrv.trial ok   # the user acknowledges the banner in Settings
boot; rc_early_boot
eq "acknowledged: still stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "still nothing bound" "$(wc -l < "$M")" 0
eq "acknowledged: the record stays none (nothing)" "$(prop persist.sys.gpudrv.failed)" none

CASE="a recorded failure cleared by the reset prop is stored as none, never empty"
fresh_device; setp persist.sys.gpudrv.trial failed; setp persist.sys.gpudrv.failed 849; setp persist.sys.gpudrv.reset 1; boot
eq "failed cleared: explicit none" "$(prop persist.sys.gpudrv.failed)" none
eq "trial ok" "$(prop persist.sys.gpudrv.trial)" ok
fresh_device; boot
eq "nothing ever failed: the property is not created" "$(grep -c '^persist.sys.gpudrv.failed=' "$T/props")" 0

CASE="default: the trial boot never settles and the rc's own failsafe ran first (script did not run that boot)"
fresh_device; boot; rc_early_boot
grep -v '^sys\.' "$T/props" > "$T/props.n"; mv "$T/props.n" "$T/props"
rc_early_boot   # next boot: the rc alone reverts (testing -> failed, 530)
eq "rc failsafe: stock stored" "$(prop persist.sys.gpudrv.driver)" 530
eq "rc failsafe: failed recorded" "$(prop persist.sys.gpudrv.failed)" 849
boot
eq "script agrees" "$(prop persist.sys.gpudrv.driver)" 530
eq "record kept" "$(prop persist.sys.gpudrv.failed)" 849
eq "trial failed" "$(prop persist.sys.gpudrv.trial)" failed

CASE="default: a lost selection with a testing/failed trial never retries the default (no loop)"
fresh_device; setp persist.sys.gpudrv.trial testing; boot
eq "testing + no selection: failsafe to stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "failed = the default it was testing" "$(prop persist.sys.gpudrv.failed)" 849
eq "trial failed" "$(prop persist.sys.gpudrv.trial)" failed
fresh_device; setp persist.sys.gpudrv.trial failed; setp persist.sys.gpudrv.failed 849; boot
eq "failed + no selection: stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "trial stays failed" "$(prop persist.sys.gpudrv.trial)" failed
eq "record kept" "$(prop persist.sys.gpudrv.failed)" 849
rc_early_boot
eq "nothing bound" "$(wc -l < "$M")" 0

CASE="default: an explicit 530 (every phone that ran 9.3.105 or older, or the user's choice) stays 530, no trial"
device; setp persist.sys.gpudrv.driver 530; setp persist.sys.gpudrv.trial ok; boot
eq "stays" "$(prop persist.sys.gpudrv.driver)" 530
eq "no trial" "$(prop persist.sys.gpudrv.trial)" ok
hasnt "not defaulted" "no driver selected yet" "$R/data/gpudrv/boot.log"
rc_early_boot
eq "nothing bound" "$(wc -l < "$M")" 0
eq "stock active" "$(prop sys.gpudrv.active)" 530

CASE="default: an explicit 849 (trial ok) stays 849 with no new trial"
device; setp persist.sys.gpudrv.driver 849; setp persist.sys.gpudrv.trial ok; boot
eq "stays" "$(prop persist.sys.gpudrv.driver)" 849
eq "trial ok" "$(prop persist.sys.gpudrv.trial)" ok
rc_early_boot
eq "bound" "$(cat "$M")" "rcmount 849"
eq "active" "$(prop sys.gpudrv.active)" 849

CASE="default: 849 picked in Settings (pending) goes through the same trial"
device; setp persist.sys.gpudrv.driver 849; setp persist.sys.gpudrv.trial pending; boot
eq "pending kept" "$(prop persist.sys.gpudrv.trial)" pending
rc_early_boot
eq "testing" "$(prop persist.sys.gpudrv.trial)" testing
eq "bound" "$(cat "$M")" "rcmount 849"
boot_completed
eq "ok" "$(prop persist.sys.gpudrv.trial)" ok

CASE="default: no ro.gpudrv.default, or one that is the stock / not a built-in -> the stock driver, no trial"
fresh_device; grep -v '^ro.gpudrv.default=' "$T/props" > "$T/p2"; mv "$T/p2" "$T/props"; boot
eq "no default prop: stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "no trial" "$(prop persist.sys.gpudrv.trial)" ""
fresh_device; setp ro.gpudrv.default 530; boot
eq "default = stock: stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "no trial" "$(prop persist.sys.gpudrv.trial)" ""
fresh_device; setp ro.gpudrv.default 999; boot
eq "unknown default: stock" "$(prop persist.sys.gpudrv.driver)" 530
fresh_device; grep -v '^ro.gpudrv.drivers=' "$T/props" > "$T/p2"; mv "$T/p2" "$T/props"; boot
eq "unreadable list: stock" "$(prop persist.sys.gpudrv.driver)" 530

CASE="default: the reset prop on a phone with no selection stores the stock driver, no prev"
fresh_device; setp persist.sys.gpudrv.reset 1; boot
eq "stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "trial ok" "$(prop persist.sys.gpudrv.trial)" ok
eq "no prev" "$(prop persist.sys.gpudrv.prev)" ""

CASE="default: a new driver module on a phone with no selection wins (trial), the default is the previous choice"
fresh_device; ksu_module modules_update adreno_first V@0744.0; boot
eq "module selected" "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_first)"
eq "trial" "$(prop persist.sys.gpudrv.trial)" pending
eq "prev = the default" "$(prop persist.sys.gpudrv.prev)" 849

CASE="default: the settle window runs for the default (not the stock short-cut)"
device
printf 'sys.gpudrv.active=849\npersist.sys.gpudrv.driver=849\npersist.sys.gpudrv.trial=testing\nsys.boot_completed=1\nsys.system_server.start_count=1\n' > "$T/props"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 20 > /dev/null 2>&1
eq "stable -> ok" "$(prop persist.sys.gpudrv.trial)" ok
eq "status" "$(prop sys.gpudrv.settle)" "ok: 20s stable"

# --- guard: driver modules get skip_mount before any metamodule mounts (KernelSU) ---------------------------------
# guard: as ksud's post-fs-data.d script / the init.rc action runs it (u:r:ksu), before ksud moves updates in
guard() {
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null "$SH" "$SCRIPT" guard > "$T/gout" 2>&1
    eq "guard exit status" "$?" 0
    [ -s "$T/gout" ] && bad "guard printed: $(head -c 300 "$T/gout")"
    $VERBOSE && { echo "--- [$CASE] guard log"; cat "$R/data/adb/.gpudrv_guard.log" 2> /dev/null; }
    return 0
}
GL() { echo "$R/data/adb/.gpudrv_guard.log"; }
ours() { head -n 1 "$1" 2> /dev/null | grep -q '^gpudrv: Adreno GPU driver module' && ok || bad "$2: $1 not our skip_mount"; }
nofile() { [ -e "$1" ] || [ -L "$1" ] && bad "$2: $1 exists" || ok; }
plain_mod() { mkdir -p "$R/data/adb/modules/$1/system/etc"; printf 'id=%s\n' "$1" > "$R/data/adb/modules/$1/module.prop"; }

CASE="split ABI module prefers the complete 64-bit system/vendor set"
device
ksu_module modules split_gpu V@0744.0 32
unlink "$R/data/adb/modules/split_gpu/system/vendor"
fake_set "$R/data/adb/modules/split_gpu/system/vendor" V@0849.0
guard
ours "$R/data/adb/modules/split_gpu/skip_mount" marked
has "64-bit guard" "skip_mount set (selector check: ok)" "$(GL)"
boot
eq driver "$(prop persist.sys.gpudrv.driver)" "$(mslot split_gpu)"
eq trial "$(prop persist.sys.gpudrv.trial)" pending
has list "V@0849.0 (module split_gpu)" "$(L)"

glist() { sed -n "s/^$1 //p" "$R/data/adb/.gpudrv_guard.list" 2> /dev/null | tr '\n' ' ' | sed 's/ $//'; }
helper() { mkdir -p "$R/system/etc"; cp "$HERE/../../cause_line/k4cause.sh" "$R/system/etc/"; : > "$T/causes"; export K4CAUSE_OUT="$T/causes"; }
causes() { eq "cause lines" "$(grep -c -E '^K4CAUSE action=gpu_driver step=gpudrv/\S+ expected=\S+ got=\S+ waiting_on=none since=unknown last_good=unknown src=adreno_driver$' "$T/causes")" "$1"
    [ -z "$2" ] || has "cause" "$2" "$T/causes"; }
CASE="cause: a driver that is added, mounted and settles says nothing"
device; helper
staged u_one V@0849.0 my_private_name; setp persist.sys.gpudrv.driver u_one; setp persist.sys.gpudrv.trial pending; boot
causes 0 ""
CASE="cause: a mount that fails is named once"
device; helper
staged u_one V@0849.0 my_private_name
setp persist.sys.gpudrv.driver u_one; setp persist.sys.gpudrv.trial pending
GPUDRV_FAKEMOUNT_FAIL=/vendor/lib64/egl boot
causes 1 "step=gpudrv/mount expected=driver_mounted_over_/vendor got=bind_egl"
CASE="cause: a driver with a missing library is named once, without the name the user gave it"
device; helper
staged u_one V@0849.0 my_private_name; rm "$R/data/gpudrv/incoming/u_one/lib64/libgsl.so"; boot
causes 1 "step=gpudrv/add_driver expected=installed got=missing_libgsl.so"
hasnt "cause" my_private_name "$T/causes"
CASE="cause: a stored driver that is damaged is named once"
device; helper
staged u_one V@0849.0 my_private_name; boot; setp persist.sys.gpudrv.driver u_one; setp persist.sys.gpudrv.trial ok
echo x >> "$R/data/gpudrv/store/u_one/lib64/libgsl.so"; boot
causes 1 "step=gpudrv/selected_driver expected=complete_stored_driver got=a_file_or_size_differs_from_the_record"
CASE="cause: a trial that never settled is named once"
device; helper
staged u_one V@0849.0 my_private_name; boot; setp persist.sys.gpudrv.driver u_one; setp persist.sys.gpudrv.trial testing; boot
causes 1 "step=gpudrv/trial"
unset K4CAUSE_OUT

CASE="guard: many modules with long ids - setprop takes at most 91 bytes"
device
for i in 1 2 3 4 5; do ksu_module modules "a_driver_module_with_quite_a_long_identifier_$i" V@0849.0; done
guard
eq "guard prop" "$(prop sys.gpudrv.guard)" 5
eq "all ids in the list" "$(glist driver | wc -w)" 5
eq "list only for root" "$(stat -c %a "$R/data/adb/.gpudrv_guard.list")" 600
eq "no value over 91 bytes" "$(LC_ALL=C awk '{ v = substr($0, index($0, "=") + 1) } length(v) > 91' "$T/props")" ""

CASE="guard: an installed KernelSU driver module gets skip_mount; the selector still imports it"
device; ksu_module modules adreno_g V@0849.0; plain_mod plain_g
guard
ours "$R/data/adb/modules/adreno_g/skip_mount" marked
eq "marker mode" "$(stat -c %a "$R/data/adb/modules/adreno_g/skip_mount")" 644
nofile "$R/data/adb/modules/plain_g/skip_mount" "plain module"
eq "guard prop" "$(prop sys.gpudrv.guard)" 1
eq "guard list" "$(glist driver)" adreno_g
has "log" "adreno_g ($R/data/adb/modules): Adreno GPU driver module, skip_mount set (selector check: ok)" "$(GL)"
boot
eq "imported and selected" "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_g)"
eq "trial" "$(prop persist.sys.gpudrv.trial)" pending
eq "mounted by the selector" "$(prop sys.gpudrv.user_active)" "$(mslot adreno_g)"
before="$(cat "$R/data/adb/modules/adreno_g/skip_mount")"
guard
eq "idempotent" "$(cat "$R/data/adb/modules/adreno_g/skip_mount")" "$before"
eq "idempotent prop" "$(prop sys.gpudrv.guard)" 1
eq "idempotent list" "$(glist driver)" adreno_g

CASE="guard: a fresh install (modules_update) - marked before ksud moves it in, the first boot after the install"
device
mkdir -p "$R/data/adb/modules/adreno_n" && printf 'id=adreno_n\n' > "$R/data/adb/modules/adreno_n/module.prop" && : > "$R/data/adb/modules/adreno_n/update"
ksu_module modules_update adreno_n V@0849.0
guard
ours "$R/data/adb/modules_update/adreno_n/skip_mount" "staged copy marked"
nofile "$R/data/adb/modules/adreno_n/skip_mount" "placeholder (no driver files) not marked"
# ksud's handle_updated_modules: the staged directory replaces modules/<id>
rm -rf "$R/data/adb/modules/adreno_n" && mv "$R/data/adb/modules_update/adreno_n" "$R/data/adb/modules/adreno_n"
ours "$R/data/adb/modules/adreno_n/skip_mount" "moved in with it"
boot
eq "imported and selected" "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_n)"

CASE="guard: Mountify / Magic Mount layout, 32-bit only, rejected by the allowlist, disabled - all marked"
device
mkdir -p "$R/data/adb/modules/mfy_drv/system/vendor" && printf 'id=mfy_drv\n' > "$R/data/adb/modules/mfy_drv/module.prop"
fake_set "$R/data/adb/modules/mfy_drv/system/vendor" V@0849.0
ksu_module modules drv32 V@0849.0 32
ksu_module modules drv_extra V@0849.0 && fake_lib "$R/data/adb/modules/drv_extra/vendor/lib64/libsec-ril.so" -
ksu_module modules drv_off V@0849.0 && : > "$R/data/adb/modules/drv_off/disable"
guard
for x in mfy_drv drv32 drv_extra drv_off; do ours "$R/data/adb/modules/$x/skip_mount" "$x"; done
has "32-bit reason" "drv32 ($R/data/adb/modules): Adreno GPU driver module, skip_mount set (selector check: only 32-bit libraries)" "$(GL)"
has "allowlist reason" "drv_extra ($R/data/adb/modules): Adreno GPU driver module, skip_mount set (selector check: unexpected file: libsec-ril.so)" "$(GL)"
eq "guard prop" "$(prop sys.gpudrv.guard)" 4
eq "guard list" "$(glist driver)" "drv32 drv_extra drv_off mfy_drv"

CASE="guard: a module's own skip_mount is never touched; ours goes when the driver set is gone"
device
ksu_module modules drv_own V@0849.0 && echo "my own" > "$R/data/adb/modules/drv_own/skip_mount"
ksu_module modules drv_empty V@0849.0 && : > "$R/data/adb/modules/drv_empty/skip_mount"
ksu_module modules drv_link V@0849.0 && ln -s /nonexistent "$R/data/adb/modules/drv_link/skip_mount"
plain_mod plain_own && echo "user skip" > "$R/data/adb/modules/plain_own/skip_mount"
plain_mod was_drv && echo "gpudrv: Adreno GPU driver module: old" > "$R/data/adb/modules/was_drv/skip_mount"
guard
eq "own content" "$(cat "$R/data/adb/modules/drv_own/skip_mount")" "my own"
eq "own empty" "$(stat -c %s "$R/data/adb/modules/drv_empty/skip_mount")" 0
eq "own link" "$(readlink "$R/data/adb/modules/drv_link/skip_mount")" /nonexistent
eq "plain module's own" "$(cat "$R/data/adb/modules/plain_own/skip_mount")" "user skip"
nofile "$R/data/adb/modules/was_drv/skip_mount" "ours removed from a module without a driver set"
has "own logged" "drv_own ($R/data/adb/modules): Adreno GPU driver module with its own skip_mount, left as it is" "$(GL)"
eq "guard prop (only ours)" "$(prop sys.gpudrv.guard)" 0
eq "guard list (only ours)" "$(glist driver)" ""

CASE="guard: skip_mount files of builds up to 9.3.119 (old marks) are ours: renewed, or removed with the driver set"
device
ksu_module modules drv_old V@0849.0 && echo "k""4-gpu-driver: Adreno GPU driver module: old build" > "$R/data/adb/modules/drv_old/skip_mount"
plain_mod apex_old && mkdir -p "$R/data/adb/modules/apex_old/system/apex" && : > "$R/data/adb/modules/apex_old/system/apex/x.apex" && \
    echo "k""4-apex-guard: module ships files under system/apex (old build)" > "$R/data/adb/modules/apex_old/skip_mount"
plain_mod was_drv_old && echo "k""4-gpu-driver: Adreno GPU driver module: old" > "$R/data/adb/modules/was_drv_old/skip_mount"
plain_mod was_apex_old && echo "k""4-apex-guard: module ships files (old)" > "$R/data/adb/modules/was_apex_old/skip_mount"
echo "old guard log" > "$R/data/adb/.k""4_gpu_guard.log"
guard
ours "$R/data/adb/modules/drv_old/skip_mount" "old driver mark renewed"
first="$(head -n 1 "$R/data/adb/modules/apex_old/skip_mount" 2> /dev/null)"
case "$first" in "apex-guard: module ships files under system/apex (x.apex)"*) ok ;; *) bad "apex_old skip_mount: '$first'" ;; esac
eq "renewed marker mode" "$(stat -c %a "$R/data/adb/modules/drv_old/skip_mount")" 644
nofile "$R/data/adb/modules/drv_old/skip_mount.new" "no temp file"
nofile "$R/data/adb/modules/was_drv_old/skip_mount" "old driver mark removed without a driver set"
nofile "$R/data/adb/modules/was_apex_old/skip_mount" "old apex mark removed without system/apex"
nofile "$R/data/adb/.k""4_gpu_guard.log" "old guard log removed"
eq "guard list" "$(glist driver)" "drv_old"
eq "guard_apex list" "$(glist apex)" "apex_old"

CASE="guard: a module with files under system/apex is never mounted (Play system updates / apexd), its own skip_mount is kept"
device
plain_mod apex_mod && mkdir -p "$R/data/adb/modules/apex_mod/system/apex" && : > "$R/data/adb/modules/apex_mod/system/apex/com.android.bt.apex"
plain_mod apex_own && mkdir -p "$R/data/adb/modules/apex_own/system/apex" && : > "$R/data/adb/modules/apex_own/system/apex/x.apex" && echo "user skip" > "$R/data/adb/modules/apex_own/skip_mount"
plain_mod apex_empty && mkdir -p "$R/data/adb/modules/apex_empty/system/apex"
plain_mod was_apex && echo "apex-guard: module ships files under system/apex (old)" > "$R/data/adb/modules/was_apex/skip_mount"
mkdir -p "$R/data/adb/modules_update/apex_upd/system/apex" && printf 'id=apex_upd\n' > "$R/data/adb/modules_update/apex_upd/module.prop" && mkdir "$R/data/adb/modules_update/apex_upd/system/apex/com.android.foo.apex"
ksu_module modules adreno_a V@0849.0
guard
first="$(head -n 1 "$R/data/adb/modules/apex_mod/skip_mount" 2> /dev/null)"
case "$first" in "apex-guard: module ships files under system/apex (com.android.bt.apex)"*) ok ;; *) bad "apex_mod skip_mount: '$first'" ;; esac
eq "marker mode" "$(stat -c %a "$R/data/adb/modules/apex_mod/skip_mount")" 644
first="$(head -n 1 "$R/data/adb/modules_update/apex_upd/skip_mount" 2> /dev/null)"
case "$first" in "apex-guard: module ships files under system/apex (com.android.foo.apex)"*) ok ;; *) bad "apex_upd (a directory entry, staged copy): '$first'" ;; esac
eq "own skip_mount kept" "$(cat "$R/data/adb/modules/apex_own/skip_mount")" "user skip"
nofile "$R/data/adb/modules/apex_empty/skip_mount" "empty system/apex dir is not content"
nofile "$R/data/adb/modules/was_apex/skip_mount" "ours removed when the content is gone"
ours "$R/data/adb/modules/adreno_a/skip_mount" "driver module still marked by the driver check"
eq "apex guard prop" "$(prop sys.gpudrv.guard_apex)" 2
eq "apex guard list" "$(glist apex)" "apex_mod apex_upd"
eq "driver guard list unchanged" "$(glist driver)" "adreno_a"
has "log" "apex_mod ($R/data/adb/modules): module with system/apex content (com.android.bt.apex), skip_mount set" "$(GL)"
has "own logged" "apex_own ($R/data/adb/modules): module with system/apex content and its own skip_mount, left as it is" "$(GL)"
has "removal logged" "was_apex ($R/data/adb/modules): no system/apex content any more, its skip_mount removed" "$(GL)"
before="$(cat "$R/data/adb/modules/apex_mod/skip_mount")"
guard
eq "idempotent" "$(cat "$R/data/adb/modules/apex_mod/skip_mount")" "$before"

CASE="guard: nothing with Magisk, nothing without modules, odd directory names skipped"
device; magisk_module adreno_mg V@0849.0
guard
nofile "$R/data/adb/modules/adreno_mg/skip_mount" "Magisk"
device; rm -rf "$R/data/adb/modules" "$R/data/adb/modules_update"
guard
nofile "$R/data/adb/.gpudrv_guard.log" "no modules: no log"
device; ksu_module modules "bad id" V@0849.0
guard
nofile "$R/data/adb/modules/bad id/skip_mount" "odd id"
device; ksu_module modules drv_ro V@0849.0 && chmod 555 "$R/data/adb/modules/drv_ro"
if [ "$(id -u)" != 0 ]; then
    guard
    has "write failure logged" "drv_ro ($R/data/adb/modules): Adreno GPU driver module, could not set skip_mount" "$(GL)"
fi
chmod 755 "$R/data/adb/modules/drv_ro"

CASE="data directory of builds up to 9.3.119: stored drivers move, the selection keeps working, the old dir is emptied"
device; staged u_0849_0_abc V@0849.0 mydriver; boot
setp persist.sys.gpudrv.driver u_0849_0_abc; setp persist.sys.gpudrv.trial ok
OLDD="$R/data/k""4gpu"
ksu_module modules adreno_h V@0849.0
echo "$(mslot adreno_h)" > "$R/data/gpudrv/hidden"
echo "last boot of the old build" > "$R/data/gpudrv/boot.log"
mv "$R/data/gpudrv" "$OLDD"
mkdir -p "$OLDD/incoming/u_pending" "$OLDD/store/.tmp.u_x" "$R/data/gpudrv/store" "$R/data/gpudrv/incoming"
: > "$OLDD/incoming/u_pending/ready"
boot
U="$R/data/gpudrv/store/u_0849_0_abc"
[ -f "$U/info" ] && ok || bad "stored driver moved"
has mounted "bind $U/egl" "$M"
eq user_active "$(prop sys.gpudrv.user_active)" u_0849_0_abc
eq driver "$(prop persist.sys.gpudrv.driver)" u_0849_0_abc
eq missing "$(prop sys.gpudrv.missing)" ""
eq migrated "$(prop sys.gpudrv.migrated)" 1
eq "old dir emptied (init removes it)" "$(ls -A "$OLDD" | wc -l)" 0
eq "hidden list kept" "$(cat "$R/data/gpudrv/hidden")" "$(mslot adreno_h)"
[ -e "$R/data/gpudrv/store/$(mslot adreno_h)" ] && bad "hidden module stays hidden (not imported)" || ok
has "old boot log is the previous log" "last boot of the old build" "$R/data/gpudrv/boot.log.prev"
has "move logged" "drivers of the earlier data directory: moved u_0849_0_abc" "$R/data/gpudrv/boot.log"
[ -e "$R/data/gpudrv/incoming/u_pending" ] && bad "old pending request not carried over" || ok
rmdir "$OLDD"
boot
eq "no old dir: nothing to do" "$(prop sys.gpudrv.migrated)" ""
hasnt "nothing logged" "earlier data directory" "$R/data/gpudrv/boot.log"

CASE="data directory of builds up to 9.3.119: a slot already in the new store wins, a failed move is retried"
device; staged u_0849_0_abc V@0849.0 mydriver; boot
OLDD="$R/data/k""4gpu"
mkdir -p "$OLDD/store/u_0849_0_abc" "$OLDD/store/u_other"
echo old > "$OLDD/store/u_0849_0_abc/info"; echo other > "$OLDD/store/u_other/info"
chmod 555 "$R/data/gpudrv/store"
if [ "$(id -u)" != 0 ]; then
    boot
    eq "not migrated yet" "$(prop sys.gpudrv.migrated)" ""
    [ -f "$OLDD/store/u_other/info" ] && ok || bad "a failed move keeps the old copy"
    has "kept logged" "could not move (left there, retried next boot): u_other" "$R/data/gpudrv/boot.log"
fi
chmod 755 "$R/data/gpudrv/store"
boot
eq migrated "$(prop sys.gpudrv.migrated)" 1
eq "new slot kept" "$(head -n 1 "$R/data/gpudrv/store/u_0849_0_abc/info")" "version=V@0849.0"
eq "other moved" "$(cat "$R/data/gpudrv/store/u_other/info")" other
eq "old dir emptied" "$(ls -A "$OLDD" | wc -l)" 0

CASE="diag: the previous boot's log is kept and the boot reason is logged"
device; boot
setp persist.sys.gpudrv.driver 849; setp persist.sys.gpudrv.trial testing
echo "settle: 150s window for 849" >> "$R/data/gpudrv/boot.log"
setp persist.sys.boot.reason reboot,rescueparty_warm_reboot
boot
has "previous log kept" "settle: 150s window for 849" "$R/data/gpudrv/boot.log.prev"
has "boot reason at start" "start (stock V@0530.0, previous boot ended: reboot,rescueparty_warm_reboot)" "$R/data/gpudrv/boot.log"
has "failed trial logged" "previous boot with 849 never settled" "$R/data/gpudrv/boot.log"
hasnt "current log starts fresh" "settle: 150s window" "$R/data/gpudrv/boot.log"
eq "prev log mode" "$(stat -c %a "$R/data/gpudrv/boot.log.prev")" 660

CASE="diag: no clean shutdown recorded"
device; boot
has "empty reason" "start (stock V@0530.0, previous boot ended: no clean shutdown)" "$R/data/gpudrv/boot.log"

CASE="active module update needs a fresh trial even with the same slot"
device
setp persist.sys.gpudrv.driver 849
ksu_module modules active_update V@0744.0
find "$R/data/adb/modules/active_update/vendor" -type f -exec touch -d '2026-01-01' {} +
boot
rc_early_boot; boot_completed
eq settled "$(prop persist.sys.gpudrv.trial)" ok
stamp_path="$R/data/gpudrv/store/$(mslot active_update)/source_stamp"
rm -f "$stamp_path"
boot
hasnt "legacy cache does not reselect" "imported" "$R/data/gpudrv/boot.log"
eq "legacy trial" "$(prop persist.sys.gpudrv.trial)" ok
[ -s "$stamp_path" ] && ok || bad "legacy stamp missing"
cp -a "$R/data/adb/modules/active_update" "$R/data/adb/modules_update/"
boot
hasnt "identical repack" "imported" "$R/data/gpudrv/boot.log"
eq "identical trial" "$(prop persist.sys.gpudrv.trial)" ok
# Same-length damage to the stored copy must not survive the fast path.
cached="${stamp_path%/*}/egl/libGLESv2_adreno.so"
original="$R/data/adb/modules_update/active_update/vendor/lib64/egl/libGLESv2_adreno.so"
printf X | dd of="$cached" bs=1 count=1 conv=notrunc status=none
touch -r "$original" "$cached"
boot
cmp -s "$original" "$cached" && ok || bad "damaged cached library reused"
eq "repair trial" "$(prop persist.sys.gpudrv.trial)" pending
rc_early_boot; boot_completed
boot
hasnt "no repeated repair" "imported" "$R/data/gpudrv/boot.log"
eq "repair settled" "$(prop persist.sys.gpudrv.trial)" ok
rm -rf "$R/data/adb/modules_update/active_update"
ksu_module modules_update active_update V@0762.0
# ZIP repacks commonly preserve every timestamp and library size.
find "$R/data/adb/modules_update/active_update/vendor" -type f -exec touch -d '2026-01-01' {} +
boot
has imported "imported V@0762.0" "$R/data/gpudrv/boot.log"
eq slot "$(prop sys.gpudrv.user_active)" "$(mslot active_update)"
eq prev "$(prop persist.sys.gpudrv.prev)" 849
eq retrial "$(prop persist.sys.gpudrv.trial)" pending
rc_early_boot
eq testing "$(prop persist.sys.gpudrv.trial)" testing
boot
eq reverted "$(prop persist.sys.gpudrv.driver)" 530
eq failed "$(prop persist.sys.gpudrv.failed)" "$(mslot active_update)"
eq unmounted "$(wc -l < "$M")" 0

CASE="vendor EGL changes refresh only inherited files"
device
ksu_module modules inherited V@0744.0
boot
rc_early_boot; boot_completed
egl="$R/vendor/lib64/egl"
stored="$R/data/gpudrv/store/$(mslot inherited)/egl"
echo updated > "$egl/libq3dtools_adreno.so"
echo added > "$egl/extra.so"
boot
cmp -s "$egl/libq3dtools_adreno.so" "$stored/libq3dtools_adreno.so" && ok || bad "old stock library retained"
cmp -s "$egl/extra.so" "$stored/extra.so" && ok || bad "new stock library absent"
eq "refresh trial" "$(prop persist.sys.gpudrv.trial)" pending
rc_early_boot; boot_completed
setp persist.sys.gpudrv.driver 530
rm "$egl/libq3dtools_adreno.so"
boot
[ ! -e "$stored/libq3dtools_adreno.so" ] && ok || bad "obsolete stock library retained"
eq "preserve stock selection" "$(prop persist.sys.gpudrv.driver)" 530
eq "no unwanted trial" "$(prop persist.sys.gpudrv.trial)" ok
boot
hasnt "stable vendor" "imported" "$R/data/gpudrv/boot.log"

CASE="vendor library relocation preserves a manual stock selection"
for change in add remove; do
    if [ "$change" = add ]; then
        fake_lib "$R/vendor/lib64/libllvm-qgl.so" -
        expected=lib64
        obsolete=egl
    else
        rm "$R/vendor/lib64/libllvm-qgl.so"
        expected=egl
        obsolete=lib64
    fi
    boot
    eq "$change selection" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$change trial" "$(prop persist.sys.gpudrv.trial)" ok
    eq "$change mounts" "$(wc -l < "$M")" 0
    cmp -s "$R/data/adb/modules/inherited/vendor/lib64/libllvm-qgl.so" "${stored%/egl}/$expected/libllvm-qgl.so" && ok || bad "$change wrong location"
    [ ! -e "${stored%/egl}/$obsolete/libllvm-qgl.so" ] && ok || bad "$change obsolete copy"
done

CASE="repairing an inactive module respects manual selection"
for damage in missing truncated overwritten; do
    setp persist.sys.gpudrv.driver 530
    setp persist.sys.gpudrv.trial ok
    cached="$stored/libGLESv2_adreno.so"
    case $damage in
        missing) rm "$cached" ;;
        truncated) : > "$cached" ;;
        overwritten) printf X | dd of="$cached" bs=1 count=1 conv=notrunc status=none ;;
    esac
    boot
    cmp -s "$R/data/adb/modules/inherited/vendor/lib64/egl/libGLESv2_adreno.so" "$cached" && ok || bad "$damage repair failed"
    eq "$damage stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$damage trial" "$(prop persist.sys.gpudrv.trial)" ok
    eq "$damage mounts" "$(wc -l < "$M")" 0
done

CASE="inactive repair deferred by low storage stays inactive on retry"
mkdir -p "$T/low"
cat > "$T/low/df" <<'DF'
#!/bin/sh
echo "Filesystem 1K-blocks Used Available Use% Mounted"
echo "fixture 100000 99999 1 99% /data"
DF
chmod +x "$T/low/df"
rm "$cached"
PATH="$T/low:$PATH" boot
has "storage gate" "low on storage" "$R/data/gpudrv/boot.log"
eq "stock on failure" "$(prop persist.sys.gpudrv.driver)" 530
eq "failed repair mounts" "$(wc -l < "$M")" 0
[ ! -d "$stored" ] && ok || bad "damaged payload retained"
boot
cmp -s "$R/data/adb/modules/inherited/vendor/lib64/egl/libGLESv2_adreno.so" "$cached" && ok || bad "retry failed"
eq "stock on retry" "$(prop persist.sys.gpudrv.driver)" 530
eq "retry trial" "$(prop persist.sys.gpudrv.trial)" ok
eq "retry mounts" "$(wc -l < "$M")" 0

CASE="inactive repair survives a failed publication rename"
mkdir -p "$T/rename"
cat > "$T/rename/mv" <<'MV'
#!/bin/sh
case "$1" in */store/.tmp.m_*) exit 1 ;; esac
exec /usr/bin/mv "$@"
MV
chmod +x "$T/rename/mv"
rm "$cached"
PATH="$T/rename:$PATH" boot
has "publication failure" "copy failed" "$R/data/gpudrv/boot.log"
eq "failure mounts" "$(wc -l < "$M")" 0
boot
cmp -s "$R/data/adb/modules/inherited/vendor/lib64/egl/libGLESv2_adreno.so" "$cached" && ok || bad "publication retry failed"
eq "retry selection" "$(prop persist.sys.gpudrv.driver)" 530
eq "retry mounts" "$(wc -l < "$M")" 0

CASE="interrupted repair before and after publication"
slot_dir=${stored%/egl}
backup="${slot_dir%/*}/.repair.${slot_dir##*/}"
mv "$slot_dir" "$backup"
boot
eq "recovered selection" "$(prop persist.sys.gpudrv.driver)" 530
[ -f "$cached" ] && [ ! -e "$backup" ] && ok || bad "repair not restored"
mkdir "$backup"
echo obsolete > "$backup/info"
boot
[ -f "$cached" ] && [ ! -e "$backup" ] && ok || bad "stale backup took precedence"
eq "cleanup selection" "$(prop persist.sys.gpudrv.driver)" 530

CASE="safe mode cannot settle an unmounted module trial"
device
ksu_module modules safe_trial V@0744.0
boot
setp persist.sys.safemode 1
boot
rc_early_boot; boot_completed
eq "safe active" "$(prop sys.gpudrv.active)" 530
eq "safe mounts" "$(wc -l < "$M")" 0
eq "still pending" "$(prop persist.sys.gpudrv.trial)" pending
setp persist.sys.safemode 0
boot
rc_early_boot
eq "normal trial" "$(prop persist.sys.gpudrv.trial)" testing
eq "normal active" "$(prop sys.gpudrv.active)" "$(mslot safe_trial)"
boot
eq "unsettled reverted" "$(prop persist.sys.gpudrv.driver)" 530

CASE="safe mode defers new module selection until normal boot"
device
setp persist.sys.gpudrv.driver 849
ksu_module modules_update waiting V@0744.0
setp persist.sys.safemode 1
boot
eq "saved choice" "$(prop persist.sys.gpudrv.driver)" 849
eq "saved trial" "$(prop persist.sys.gpudrv.trial)" ok
eq "safe mounts" "$(wc -l < "$M")" 0
setp persist.sys.safemode 0
boot
eq "normal selection" "$(prop persist.sys.gpudrv.driver)" "$(mslot waiting)"
eq "normal trial" "$(prop persist.sys.gpudrv.trial)" pending

CASE="explicit reset wins over a waiting module"
device
ksu_module modules_update waiting V@0744.0
setp persist.sys.gpudrv.reset 1
boot
eq "reset selection" "$(prop persist.sys.gpudrv.driver)" 530
eq "reset mounts" "$(wc -l < "$M")" 0
eq "reset consumed" "$(prop persist.sys.gpudrv.reset)" 0
boot
eq "reset retained" "$(prop persist.sys.gpudrv.driver)" 530
eq "no delayed mounts" "$(wc -l < "$M")" 0

CASE="delayed module import respects recovery after storage returns"
mkdir -p "$T/recovery-low"
cat > "$T/recovery-low/df" <<'DF'
#!/bin/sh
echo "Filesystem 1K-blocks Used Available Use% Mounted"
echo "fixture 100000 99999 1 99% /data"
DF
chmod +x "$T/recovery-low/df"
for reason in reset failed; do
    device
    ksu_module modules_update waiting V@0744.0
    setp persist.sys.gpudrv.driver 849
    if [ "$reason" = reset ]; then
        setp persist.sys.gpudrv.reset 1
    else
        setp persist.sys.gpudrv.trial testing
    fi
    PATH="$T/recovery-low:$PATH" boot
    has "$reason storage gate" "low on storage" "$R/data/gpudrv/boot.log"
    eq "$reason stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$reason mounts" "$(wc -l < "$M")" 0
    PATH="$T/recovery-low:$PATH" boot
    boot
    has "$reason available" "V@0744.0 (module waiting)" "$(L)"
    eq "$reason retained" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$reason retry mounts" "$(wc -l < "$M")" 0
    ksu_module modules fresh V@0762.0
    boot
    eq "$reason new module" "$(prop persist.sys.gpudrv.driver)" "$(mslot fresh)"
done

CASE="no space for deferred signature during stock recovery"
cat > "$T/recovery-low/mkdir" <<'MK'
#!/bin/sh
case "$1" in */store/m_*) exit 1 ;; esac
exec /usr/bin/mkdir "$@"
MK
chmod +x "$T/recovery-low/mkdir"
device
ksu_module modules_update waiting V@0744.0
setp persist.sys.gpudrv.reset 1
PATH="$T/recovery-low:$PATH" boot
has "marker failure" "cannot record deferred import" "$R/data/gpudrv/boot.log"
PATH="$T/recovery-low:$PATH" boot
boot
has "recovered module" "V@0744.0 (module waiting)" "$(L)"
eq "still stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "still no mounts" "$(wc -l < "$M")" 0
eq "fallback cleared" "$(prop persist.sys.gpudrv.deferred)" none

CASE="reset interrupted before a slow module scan"
device
setp persist.sys.gpudrv.driver 849
setp persist.sys.gpudrv.reset 1
ksu_module modules_update waiting V@0744.0
sed '/^    # driver modules$/a\    exit 97' "$SCRIPT" > "$T/interrupt.sh"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$T/mounts" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
    "$SH" "$T/interrupt.sh" boot V@0530.0 > "$T/interrupt.log" 2>&1
eq "interruption reached" "$?" 97
eq "stock before scan" "$(prop persist.sys.gpudrv.driver)" 530
eq "reset still pending" "$(prop persist.sys.gpudrv.reset)" 1
: > "$M"
rc_early_boot
eq "no built-in mount after interruption" "$(wc -l < "$M")" 0
boot
eq "retry uses stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "reset consumed after scan" "$(prop persist.sys.gpudrv.reset)" 0
eq "no waiting module mounts" "$(wc -l < "$M")" 0

CASE="reset remains armed when driver write fails"
device
setp persist.sys.gpudrv.driver 849
setp persist.sys.gpudrv.reset 1
setp sys.gpudrv.resetboot "$(prop persist.sys.gpudrv.reset)"
sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.driver ] || return 1' "$SCRIPT" > "$T/deny.sh"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$T/mounts" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
    "$SH" "$T/deny.sh" boot V@0530.0 > "$T/deny.log" 2>&1
eq "write blocked" "$(prop persist.sys.gpudrv.driver)" 849
eq "still armed" "$(prop persist.sys.gpudrv.reset)" 1
: > "$M"
rc_early_boot
eq "failed write leaves stock active" "$(prop sys.gpudrv.active)" 530
eq "no built-in binds on reset" "$(wc -l < "$M")" 0
boot
eq "retry restored stock" "$(prop persist.sys.gpudrv.driver)" 530
eq "retry cleared request" "$(prop persist.sys.gpudrv.reset)" 0

CASE="driver trial must be recorded before the first bind"
for fault in driver trial marker interrupt; do
    device
    ksu_module modules arm_trial V@0744.0
    : > "$M"
    if [ "$fault" = interrupt ]; then
        sed '/^bind() {/a\    exit 97' "$SCRIPT" > "$T/arm.sh"
    elif [ "$fault" = marker ]; then
        sed '/^sp() {/a\    [ "$1" != sys.gpudrv.user_trial ] || return 1' "$SCRIPT" > "$T/arm.sh"
    else
        sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.'"$fault"' ] || return 1' "$SCRIPT" > "$T/arm.sh"
    fi
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$M" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
        "$SH" "$T/arm.sh" boot V@0530.0 > "$T/arm.log" 2>&1
    status=$?
    eq "$fault no binds" "$(wc -l < "$M")" 0
    if [ "$fault" = interrupt ]; then
        eq "first bind reached" "$status" 97
        eq "trial driver" "$(prop persist.sys.gpudrv.driver)" "$(mslot arm_trial)"
        eq "trial armed" "$(prop persist.sys.gpudrv.trial)" pending
        rc_early_boot
        boot
        eq "failure reverted" "$(prop persist.sys.gpudrv.driver)" 530
        eq "failure recorded" "$(prop persist.sys.gpudrv.failed)" "$(mslot arm_trial)"
    else
        eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
        eq "$fault inactive" "$(prop sys.gpudrv.user_active)" ""
        eq "$fault no trial" "$(prop persist.sys.gpudrv.trial)" ok
    fi
done

CASE="active slot replacement interrupted after publication"
device
ksu_module modules in_place V@0744.0
boot
rc_early_boot; boot_completed
ksu_module modules_update in_place V@0762.0
touch -d '2026-01-01' "$R/data/adb/modules_update/in_place/vendor/lib64/egl/libGLESv2_adreno.so"
grep -v "^sys\." "$T/props" > "$T/props.n"; mv "$T/props.n" "$T/props"
sed '/^            stamp=$(source_stamp/i\            exit 97' "$SCRIPT" > "$T/publish.sh"
GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$M" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
    "$SH" "$T/publish.sh" boot V@0530.0 > "$T/publish.log" 2>&1
eq "publication reached" "$?" 97
has "replacement live" "version=V@0762.0" "$R/data/gpudrv/store/$(mslot in_place)/info"
eq "replacement pending" "$(prop persist.sys.gpudrv.trial)" pending
boot
eq "retry pending" "$(prop persist.sys.gpudrv.trial)" pending
rc_early_boot
boot
eq "unsettled reverted" "$(prop persist.sys.gpudrv.driver)" 530
eq "no bad binds" "$(wc -l < "$M")" 0

CASE="Settings replaces a settled driver in its selected slot"
device
staged u_same V@0744.0 old
setp persist.sys.gpudrv.driver u_same
setp persist.sys.gpudrv.trial pending
boot
rc_early_boot; boot_completed
staged u_same V@0762.0 replacement
boot
eq "added retrial" "$(prop persist.sys.gpudrv.trial)" pending
eq "added active" "$(prop sys.gpudrv.user_active)" u_same

CASE="failed Settings replacement preserves the previous slot"
mkdir -p "$T/publish"
cat > "$T/publish/mv" <<'MV'
#!/bin/sh
case "$1" in */store/.tmp.u_same) if [ "$fault" = rename ]; then exit 1; fi ;; esac
exec /usr/bin/mv "$@"
MV
chmod +x "$T/publish/mv"
cat > "$T/publish/stat" <<'STAT'
#!/bin/sh
if [ "$fault" = manifest-stat ] && [ "${PWD##*/}" = .tmp.u_same ]; then case " $* " in *" egl/libGLESv2_adreno.so "*) exit 1 ;; esac; fi
exec /usr/bin/stat "$@"
STAT
cat > "$T/publish/chmod" <<'CHMOD'
#!/bin/sh
case "$3$2" in
    */.tmp.u_same/info)
        if [ "$fault" = manifest-mode ]; then exit 1; fi
        if [ "$fault" = manifest-short ]; then sed -i '$d' "$2"; fi ;;
esac
exec /usr/bin/chmod "$@"
CHMOD
chmod +x "$T/publish/stat" "$T/publish/chmod"
export fault
for fault in invalid rename interrupted manifest-stat manifest-mode manifest-short; do
    device
    staged u_same V@0744.0 original
    setp persist.sys.gpudrv.driver u_same
    setp persist.sys.gpudrv.trial pending
    boot
    rc_early_boot; boot_completed
    store="$R/data/gpudrv/store"
    cp -a "$store/u_same" "$T/reference-$fault"
    if [ "$fault" = interrupted ]; then
        mv "$store/u_same" "$store/.repair.u_same"
        boot
    else
        staged u_same V@0762.0 replacement
        if [ "$fault" = invalid ]; then
            rm "$R/data/gpudrv/incoming/u_same/lib64/libgsl.so"
            boot
        else
            PATH="$T/publish:$PATH" boot
        fi
        has "$fault rejected" "not installed" "$R/data/gpudrv/boot.log"
    fi
    diff -qr "$T/reference-$fault" "$store/u_same" >/dev/null 2>&1 && ok || bad "$fault lost original"
    eq "$fault active" "$(prop sys.gpudrv.user_active)" u_same
    eq "$fault trial" "$(prop persist.sys.gpudrv.trial)" ok
    [ ! -e "$store/.repair.u_same" ] && [ ! -e "$store/.tmp.u_same" ] && ok || bad "$fault stale staging"
done

CASE="boot rejects incomplete stored driver inventory"
for damage in truncated duplicate extra missing-core no-version wrong-version changed-lib; do
    device
    staged u_verify V@0744.0 verified
    setp persist.sys.gpudrv.driver u_verify
    setp persist.sys.gpudrv.trial pending
    boot
    rc_early_boot; boot_completed
    saved="$R/data/gpudrv/store/u_verify"
    case $damage in
        truncated) sed -i '$d' "$saved/info" ;;
        duplicate) sed -i '$d' "$saved/info"; grep -m1 '^f ' "$saved/info" > "$T/row"; cat "$T/row" >> "$saved/info" ;;
        extra) echo unlisted > "$saved/egl/extra.so" ;;
        missing-core) rm "$saved/lib64/libgsl.so"; sed -i '/^f lib64\/libgsl.so /d' "$saved/info" ;;
        no-version) sed -i '/^version=/d' "$saved/info" ;;
        wrong-version) sed -i 's/^version=.*/version=V@0630.0/' "$saved/info" ;;
        changed-lib) fake_lib "$saved/egl/libGLESv2_adreno.so" V@0630.0 ;;
    esac
    boot
    eq "$damage stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$damage missing" "$(prop sys.gpudrv.missing)" u_verify
    eq "$damage no mounts" "$(wc -l < "$M")" 0
done

CASE="Vulkan 1.3 is declared only from V@0849 on (744 to 837 report 1.1 on the 642L)"
for version in V@0762.45 V@0837.6 V@0849.0 V@0863.1; do
    device; ksu_module modules adreno_vk "$version"; boot
    eq "$version mounted" "$(prop sys.gpudrv.user_active)" "$(mslot adreno_vk)"
    case $version in
        V@0849.0 | V@0863.1) has "$version 1.3" "bind $R/vendor/gpudrv/vulkan.version-1_3.xml" "$M" ;;
        *) hasnt "$version 1.1" "vulkan.version-1_3.xml" "$M" ;;
    esac
done

CASE="a pack of two releases needs its private helpers (v762 of 9.3.129 and 9.3.130)"
mixed() { # <helpers present: 0 1 2>
    device; ksu_module modules adreno_mix V@0762.45
    V="$R/data/adb/modules/adreno_mix/vendor/lib64"
    printf 'notadreno_utils.so\0notgsl.so\0notllvm-glnext.so\0' >> "$V/hw/vulkan.adreno.so"
    [ "$1" = 0 ] || { fake_lib "$V/notadreno_utils.so" -; fake_lib "$V/notgsl.so" -; fake_lib "$V/notllvm-glnext.so" -
        printf 'notllvm-qgl.so\0' >> "$V/notllvm-glnext.so"; }
    [ "$1" != 2 ] || fake_lib "$V/notllvm-qgl.so" -
    boot
}
mixed 0
eq "without them: stock" "$(prop persist.sys.gpudrv.driver)" 530
has "names them" "missing notadreno_utils.so notgsl.so notllvm-glnext.so" "$R/data/gpudrv/boot.log"
eq "nothing mounted" "$(wc -l < "$M")" 0
mixed 1
eq "one helper of a helper missing: stock" "$(prop persist.sys.gpudrv.driver)" 530
has "names it" "missing notllvm-qgl.so" "$R/data/gpudrv/boot.log"
mixed 2
S="$R/data/gpudrv/store/$(mslot adreno_mix)"
eq "complete: on trial" "$(prop persist.sys.gpudrv.trial)" pending
eq "complete: mounted" "$(prop sys.gpudrv.user_active)" "$(mslot adreno_mix)"
for n in notadreno_utils.so notgsl.so notllvm-glnext.so notllvm-qgl.so; do
    [ -f "$S/egl/$n" ] && ok || bad "$n is not in egl/"
done
hasnt "they cover no vendor file" "lib64/not" "$M"

CASE="Vulkan feature preflight"
for fault in source target stale legacy; do
    device
    version=V@0863.1
    [ "$fault" != legacy ] || version=V@0530.55.1
    staged u_vk "$version" verified
    setp persist.sys.gpudrv.driver u_vk
    setp persist.sys.gpudrv.trial pending
    xml="$R/vendor/gpudrv/vulkan.version-1_3.xml"
    stock="$R/vendor/etc/permissions/android.hardware.vulkan.version-1_1.xml"
    case $fault in
        source|legacy) rm "$xml" ;;
        target) rm "$stock" ;;
        stale) cp "$stock" "$xml" ;;
    esac
    boot
    if [ "$fault" = legacy ]; then
        eq legacy "$(prop sys.gpudrv.user_active)" u_vk
        has legacy-egl "bind $R/data/gpudrv/store/u_vk/egl" "$M"
    else
        eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
        eq "$fault missing" "$(prop sys.gpudrv.missing)" u_vk
        eq "$fault no mounts" "$(wc -l < "$M")" 0
    fi
done

CASE="built-in Vulkan preflight"
for fault in source target stale valid legacy; do
    device
    setp persist.sys.gpudrv.driver 849
    setp persist.sys.gpudrv.trial pending
    xml="$R/vendor/gpudrv/vulkan.version-1_3.xml"
    stock="$R/vendor/etc/permissions/android.hardware.vulkan.version-1_1.xml"
    case $fault in
        source) rm "$xml" ;;
        target) rm "$stock" ;;
        stale) cp "$stock" "$xml" ;;
        legacy) rm "$xml"; setp ro.gpudrv.drivers "530 530_55 849"; setp persist.sys.gpudrv.driver 530_55 ;;
    esac
    boot
    rc_early_boot
    case $fault in
        valid) eq valid "$(prop sys.gpudrv.active)" 849 ;;
        legacy) eq legacy "$(prop sys.gpudrv.active)" 530_55 ;;
        *)
            eq "$fault stock" "$(prop sys.gpudrv.active)" 530
            eq "$fault no mounts" "$(wc -l < "$M")" 0
            eq "$fault missing" "$(prop sys.gpudrv.missing)" 849
            eq "$fault settled" "$(prop persist.sys.gpudrv.trial)" ok ;;
    esac
done

CASE="interrupted selector cannot settle an unmounted trial"
for choice in 849 u_deferred; do
    device
    setp persist.sys.gpudrv.driver "$choice"
    setp persist.sys.gpudrv.trial pending
    : > "$M"
    rc_early_boot
    eq "$choice stock" "$(prop sys.gpudrv.active)" 530
    eq "$choice untested" "$(prop persist.sys.gpudrv.trial)" pending
    boot_completed
    eq "$choice not promoted" "$(prop persist.sys.gpudrv.trial)" pending
done

CASE="settle retains the original trial and restart evidence"
for fault in changed restart late-count interrupted stale healthy; do
    device
    setp persist.sys.gpudrv.driver 849
    setp persist.sys.gpudrv.trial testing
    setp sys.gpudrv.active 849
    setp sys.boot_completed 1
    [ "$fault" = late-count ] || setp sys.system_server.start_count 1
    [ "$fault" != stale ] || setp sys.gpudrv.active 863
    case $fault in
        changed) sed '/^    waited=0/a\    sp persist.sys.gpudrv.driver 863' "$SCRIPT" ;;
        restart|late-count) sed '/^    window=/a\    sp sys.system_server.start_count 2' "$SCRIPT" ;;
        interrupted) sed '/^settle() {/a\    sleep() { return 1; }' "$SCRIPT" ;;
        *) cat "$SCRIPT" ;;
    esac > "$T/settle.sh"
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 \
        "$SH" "$T/settle.sh" settle 20 > "$T/settle.log" 2>&1
    eq "$fault exit" "$?" 0
    expected=testing
    [ "$fault" != healthy ] || expected=ok
    eq "$fault trial" "$(prop persist.sys.gpudrv.trial)" "$expected"
done

CASE="settle confirms property writes before reporting success"
for driver in 530 849; do
    for result in 0 1; do
        device
        setp persist.sys.gpudrv.driver "$driver"
        setp persist.sys.gpudrv.trial testing
        setp sys.gpudrv.active "$driver"
        setp sys.boot_completed 1
        setp sys.system_server.start_count 1
        sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.trial ] || return '"$result" "$SCRIPT" > "$T/settle.sh"
        GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 \
            "$SH" "$T/settle.sh" settle 20 > "$T/settle.log" 2>&1
        eq "$driver/$result exit" "$?" 0
        eq "$driver/$result trial" "$(prop persist.sys.gpudrv.trial)" testing
        eq "$driver/$result status" "$(prop sys.gpudrv.settle)" "failed: trial result not confirmed"
        has "$driver/$result log" "settle: trial result not confirmed" "$R/data/gpudrv/boot.log"
    done
done

CASE="retry failed stock selection after incomplete rollback"
for fault in denied dropped; do
    device
    setp persist.sys.gpudrv.driver 849
    setp persist.sys.gpudrv.trial testing
    result=1
    [ "$fault" != dropped ] || result=0
    sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.driver ] || return '"$result" "$SCRIPT" > "$T/rollback.sh"
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$M" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
        "$SH" "$T/rollback.sh" boot V@0530.0 > "$T/rollback.log" 2>&1
    eq "$fault exit" "$?" 0
    eq "$fault stale selection" "$(prop persist.sys.gpudrv.driver)" 849
    eq "$fault recorded" "$(prop persist.sys.gpudrv.failed)" 849
    eq "$fault failed" "$(prop persist.sys.gpudrv.trial)" failed
    if [ "$fault" = dropped ]; then
        ksu_module modules_update waiting V@0744.0
    fi
    boot
    rc_early_boot
    eq "$fault recovered selection" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$fault stock" "$(prop sys.gpudrv.active)" 530
    eq "$fault no mounts" "$(wc -l < "$M")" 0
    eq "$fault preserved reason" "$(prop persist.sys.gpudrv.failed)" 849
    eq "$fault preserved failure" "$(prop persist.sys.gpudrv.trial)" failed
    if [ "$fault" = dropped ]; then
        has "module still available" "$(mslot waiting)" "$(L)"
    fi
done

CASE="rollback interrupted before module scan"
for state in testing failed; do
    device
    setp persist.sys.gpudrv.driver 849
    setp persist.sys.gpudrv.trial "$state"
    if [ "$state" = failed ]; then setp persist.sys.gpudrv.failed 849; fi
    ksu_module modules_update waiting V@0744.0
    sed '/^    # driver modules$/a\    exit 97' "$SCRIPT" > "$T/interrupt.sh"
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$M" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
        "$SH" "$T/interrupt.sh" boot V@0530.0 > "$T/interrupt.log" 2>&1
    eq "$state interrupted" "$?" 97
    rc_early_boot
    eq "$state stock during interruption" "$(prop sys.gpudrv.active)" 530
    boot
    rc_early_boot
    eq "$state stock on recovery" "$(prop sys.gpudrv.active)" 530
    eq "$state failed driver" "$(prop persist.sys.gpudrv.failed)" 849
    eq "$state no mounts" "$(wc -l < "$M")" 0
    has "$state module listed" "$(mslot waiting)" "$(L)"
    ksu_module modules_update later V@0863.0
    boot
    eq "$state later module" "$(prop persist.sys.gpudrv.driver)" "$(mslot later)"
done

CASE="trial previous driver after module removal"
for kind in builtin added denied; do
    device
    previous=849
    if [ "$kind" = added ]; then
        staged u_previous V@0744.0 previous
        previous=u_previous
        boot
    fi
    setp persist.sys.gpudrv.driver "$previous"
    ksu_module modules temporary V@0863.0
    boot
    rc_early_boot; boot_completed
    eq "$kind saved" "$(prop persist.sys.gpudrv.prev)" "$previous"
    mv "$R/data/adb/modules/temporary" "$R/removed"
    original=$SCRIPT
    if [ "$kind" = denied ]; then
        sed '/^sp() {/a\    [ "$1" != persist.sys.gpudrv.trial ] || return 1' "$SCRIPT" > "$T/deny.sh"
        SCRIPT="$T/deny.sh"
    fi
    boot
    SCRIPT=$original
    rc_early_boot
    if [ "$kind" = denied ]; then
        eq "unarmed stock" "$(prop sys.gpudrv.active)" 530
        eq "unarmed no mounts" "$(wc -l < "$M")" 0
        continue
    fi
    eq "$kind restored" "$(prop sys.gpudrv.active)" "$previous"
    eq "$kind trial" "$(prop persist.sys.gpudrv.trial)" testing
    boot
    rc_early_boot
    eq "$kind recovery" "$(prop sys.gpudrv.active)" 530
    eq "$kind recorded" "$(prop persist.sys.gpudrv.failed)" "$previous"
done

CASE="inactive module restores previous driver without losing its cache"
for marker in remove disable update-remove update-disable; do
    device
    setp persist.sys.gpudrv.driver 849
    ksu_module modules temporary V@0744.0
    boot
    rc_early_boot; boot_completed
    slot=$(mslot temporary)
    eq "$marker selected" "$(prop sys.gpudrv.active)" "$slot"
    case $marker in update-*) ksu_module modules_update temporary V@0863.0 ;; esac
    : > "$R/data/adb/modules/temporary/${marker#update-}"
    boot
    rc_early_boot
    eq "$marker previous" "$(prop sys.gpudrv.active)" 849
    eq "$marker protected" "$(prop persist.sys.gpudrv.trial)" testing
    eq "$marker no damage warning" "$(prop sys.gpudrv.missing)" ""
    eq "$marker unlisted" "$(wc -c < "$(L)")" 0
    has "$marker old cache" "version=V@0744.0" "$R/data/gpudrv/store/$slot/info"
    boot_completed
    boot
    rc_early_boot
    eq "$marker stable" "$(prop sys.gpudrv.active)" 849
    eq "$marker settled" "$(prop persist.sys.gpudrv.trial)" ok
done

CASE="incomplete module update preserves installed driver state"
for mode in hidden inactive; do
    device
    ksu_module modules retained V@0744.0
    boot
    rc_early_boot; boot_completed
    slot=$(mslot retained)
    setp persist.sys.gpudrv.driver 849
    if [ "$mode" = hidden ]; then : > "$R/data/gpudrv/incoming/$slot.hide"; fi
    boot
    mkdir -p "$R/data/adb/modules_update/retained"
    boot
    eq "$mode no stale import" "$(wc -c < "$(L)")" 0
    if [ "$mode" = hidden ]; then
        has "hide retained" "$slot" "$R/data/gpudrv/hidden"
    else
        has "cache retained" "version=V@0744.0" "$R/data/gpudrv/store/$slot/info"
    fi
    rmdir "$R/data/adb/modules_update/retained"
    boot
    eq "$mode chosen driver" "$(prop persist.sys.gpudrv.driver)" 849
    eq "$mode no binds" "$(wc -l < "$M")" 0
    if [ "$mode" = hidden ]; then
        eq "still hidden" "$(wc -c < "$(L)")" 0
    else
        has "inactive listed" "$slot" "$(L)"
    fi
    mv "$R/data/adb/modules/retained" "$R/gone"
    boot
    eq "$mode hidden cleanup" "$(wc -c < "$R/data/gpudrv/hidden")" 0
    [ ! -d "$R/data/gpudrv/store/$slot" ] && ok || bad "$mode stale cache"
done

CASE="hide request survives unavailable storage"
device
ksu_module modules hide_retry V@0744.0
boot
rc_early_boot; boot_completed
slot=$(mslot hide_retry)
setp persist.sys.gpudrv.driver 849
request="$R/data/gpudrv/incoming/$slot.hide"
: > "$request"
original=$SCRIPT
sed 's|^HIDDEN=.*|HIDDEN="$BASE/unavailable/hidden"|' "$SCRIPT" > "$T/hide.sh"
SCRIPT="$T/hide.sh"
boot
SCRIPT=$original
[ -f "$request" ] && ok || bad "request lost"
eq "selection preserved" "$(prop persist.sys.gpudrv.driver)" 849
eq "no binds" "$(wc -l < "$M")" 0
eq "not listed" "$(wc -c < "$(L)")" 0
boot
[ ! -e "$request" ] && ok || bad "retry not consumed"
has "hidden after retry" "$slot" "$R/data/gpudrv/hidden"
eq "retry selection" "$(prop persist.sys.gpudrv.driver)" 849
eq "retry no binds" "$(wc -l < "$M")" 0

CASE="failed removal keeps request and blocks stale driver"
for fault in store incoming; do
    device
    staged u_delete V@0744.0 installed
    setp persist.sys.gpudrv.driver u_delete
    setp persist.sys.gpudrv.trial pending
    boot
    rc_early_boot; boot_completed
    base="$R/data/gpudrv"
    if [ "$fault" = incoming ]; then staged u_delete V@0863.0 replacement; fi
    : > "$base/incoming/u_delete.remove"
    original=$SCRIPT
    {
        cat <<'WRAPPER'
rm() {
    case " $* " in
        *"/$blocked/u_delete "*)
            # Other operands can be removed even when one fails.
            for path in "$@"; do
                case "$path" in
                    */u_delete.remove) command rm "$path" ;;
                esac
            done
            return 1 ;;
    esac
    command rm "$@"
}
WRAPPER
        cat "$SCRIPT"
    } > "$T/blocked.sh"
    SCRIPT="$T/blocked.sh"
    export blocked="$fault"
    boot
    unset blocked
    SCRIPT=$original
    [ -f "$base/incoming/u_delete.remove" ] && ok || bad "$fault request lost"
    eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$fault no binds" "$(wc -l < "$M")" 0
    eq "$fault unavailable" "$(wc -c < "$(L)")" 0
    has "$fault deferred" "u_delete: removal deferred" "$base/boot.log"
    boot
    [ ! -e "$base/incoming/u_delete.remove" ] && [ ! -e "$base/store/u_delete" ] &&
        [ ! -e "$base/incoming/u_delete" ] && ok || bad "$fault retry incomplete"
    eq "$fault retry no binds" "$(wc -l < "$M")" 0
done

CASE="vendor layout changed after Settings import"
for fault in vulkan lib sqe optional-sqe moved; do
    device
    staged u_layout V@0744.0 layout
    if [ "$fault" = optional-sqe ]; then
        rm "$R/data/gpudrv/incoming/u_layout/firmware/a660_sqe.fw"
    fi
    boot
    setp persist.sys.gpudrv.driver u_layout
    setp persist.sys.gpudrv.trial pending
    case "$fault" in
        vulkan) rm "$R/vendor/lib64/hw/vulkan.adreno.so" ;;
        lib) rm "$R/vendor/lib64/libgsl.so" ;;
        sqe|optional-sqe) rm "$R/vendor/firmware/a660_sqe.fw" ;;
        moved) fake_lib "$R/vendor/lib64/libllvm-qgl.so" - ;;
    esac
    boot
    rc_early_boot
    if [ "$fault" = optional-sqe ]; then
        eq "optional driver active" "$(prop sys.gpudrv.active)" u_layout
        hasnt "optional firmware untouched" a660_sqe "$M"
    else
        eq "$fault stock" "$(prop sys.gpudrv.active)" 530
        eq "$fault skipped" "$(prop sys.gpudrv.missing)" u_layout
        eq "$fault no partial binds" "$(wc -l < "$M")" 0
        eq "$fault trial not started" "$(prop persist.sys.gpudrv.trial)" ok
    fi
done

CASE="Settings slot inherited EGL drift"
for change in added removed changed supplied legacy; do
    device
    staged u_egl V@0744.0 layout
    boot
    setp persist.sys.gpudrv.driver u_egl
    setp persist.sys.gpudrv.trial pending
    egl="$R/vendor/lib64/egl"
    case "$change" in
        added) fake_lib "$egl/new_stock.so" - ;;
        removed) rm "$egl/libq3dtools_adreno.so" ;;
        changed) printf X | dd of="$egl/libq3dtools_adreno.so" bs=1 count=1 conv=notrunc status=none ;;
        supplied) echo update >> "$egl/libEGL_adreno.so" ;;
        legacy) sed -i '/^supplied_egl=/d' "$R/data/gpudrv/store/u_egl/info" ;;
    esac
    boot
    rc_early_boot
    case "$change" in
        supplied|legacy) eq "$change active" "$(prop sys.gpudrv.active)" u_egl ;;
        *)
            eq "$change fallback" "$(prop sys.gpudrv.active)" 530
            eq "$change no binds" "$(wc -l < "$M")" 0
            staged u_egl V@0744.0 layout
            setp persist.sys.gpudrv.driver u_egl
            setp persist.sys.gpudrv.trial pending
            boot
            rc_early_boot
            eq "$change reimport" "$(prop sys.gpudrv.active)" u_egl ;;
    esac
done

CASE="stored Settings library compatibility"
for fault in legacy-change legacy-remove legacy-ok legacy-arm32 vulkan egl support; do
    device
    stock="$R/vendor/lib64/egl/vendor_extra.so"
    fake_lib "$stock" -
    staged u_compat V@0744.0 compat
    boot
    slot="$R/data/gpudrv/store/u_compat"
    case "$fault" in legacy-*) sed -i '/^supplied_egl=/d' "$slot/info" ;; esac
    case "$fault" in
        legacy-change) printf X | dd of="$stock" bs=1 seek=25 conv=notrunc status=none ;;
        legacy-remove) rm "$stock" ;;
        legacy-arm32|vulkan) fake_lib "$slot/lib64/hw/vulkan.adreno.so" - 32 ;;
        egl) fake_lib "$slot/egl/libGLESv2_adreno.so" V@0744.0 32 ;;
        support) fake_lib "$slot/lib64/libgsl.so" - 32 ;;
    esac
    setp persist.sys.gpudrv.driver u_compat
    setp persist.sys.gpudrv.trial pending
    boot
    rc_early_boot
    if [ "$fault" = legacy-ok ]; then
        eq "legacy active" "$(prop sys.gpudrv.active)" u_compat
    else
        eq "$fault fallback" "$(prop sys.gpudrv.active)" 530
        eq "$fault no binds" "$(wc -l < "$M")" 0
    fi
done

CASE="invalid ARM64 driver object headers"
for fault in executable relocatable ident version truncated; do
    device
    ksu_module modules bad_header V@0744.0
    lib="$R/data/adb/modules/bad_header/vendor/lib64/libgsl.so"
    case "$fault" in
        executable) offset=16; byte=2 ;;
        relocatable) offset=16; byte=1 ;;
        ident) offset=6; byte=0 ;;
        version) offset=20; byte=0 ;;
        truncated) truncate -s 30 "$lib" ;;
    esac
    if [ "$fault" != truncated ]; then
        printf "%b" "\\0$byte" | dd of="$lib" bs=1 seek="$offset" conv=notrunc status=none
    fi
    boot
    eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$fault no binds" "$(wc -l < "$M")" 0
    eq "$fault reason" "$(prop sys.gpudrv.rejected)" "module bad_header: not a 64-bit ARM library: libgsl.so"
done

CASE="ARM64 program table bounds"
for fault in short overlap high-offset bad-size bad-entry zero-count oversized valid; do
    device
    ksu_module modules table V@0744.0
    lib="$R/data/adb/modules/table/vendor/lib64/libgsl.so"
    case "$fault" in
        short) truncate -s 175 "$lib" ;;
        overlap) offset=32 ;;
        high-offset) offset=39 ;;
        bad-size) offset=52 ;;
        bad-entry) offset=54 ;;
        zero-count) offset=56 ;;
        oversized) offset=57 ;;
        valid) truncate -s 176 "$lib" ;;
    esac
    case "$fault" in
        short|valid) ;;
        *) byte=1; [ "$fault" != zero-count ] || byte=0
           printf "%b" "\\0$byte" | dd of="$lib" bs=1 seek="$offset" conv=notrunc status=none ;;
    esac
    boot
    if [ "$fault" = valid ]; then
        eq "exact fit" "$(prop sys.gpudrv.user_active)" "$(mslot table)"
    else
        eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
        eq "$fault no binds" "$(wc -l < "$M")" 0
    fi
done

CASE="driver segment bounds"
for fault in missing-load missing-dynamic short-memory load-range dynamic-range high-offset; do
    device
    ksu_module modules segment V@0744.0
    lib="$R/data/adb/modules/segment/vendor/lib64/libgsl.so"
    byte=0
    case "$fault" in
        missing-load) offset=64 ;;
        missing-dynamic) offset=120 ;;
        short-memory) offset=104 ;;
        load-range) offset=72; byte=77 ;;
        dynamic-range) offset=128; byte=377 ;;
        high-offset) offset=76; byte=1 ;;
    esac
    printf "%b" "\\0$byte" | dd of="$lib" bs=1 seek="$offset" conv=notrunc status=none
    boot
    eq "$fault stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$fault no binds" "$(wc -l < "$M")" 0
done

CASE="copy damage before driver publication"
for fault in short same-size firmware inherited; do
    device
    staged u_copy V@0744.0 original
    setp persist.sys.gpudrv.driver u_copy
    setp persist.sys.gpudrv.trial pending
    boot
    rc_early_boot; boot_completed
    store="$R/data/gpudrv/store"
    cp -a "$store/u_copy" "$T/copy-$fault"
    staged u_copy V@0762.0 replacement
    original=$SCRIPT
    sed '/^    label_set "\$t" || {.*return 1; }$/a\
    case "$damage" in\
        short) : > "$t/lib64/libgsl.so" ;;\
        same-size) printf X | dd of="$t/lib64/hw/vulkan.adreno.so" bs=1 seek=176 conv=notrunc status=none ;;\
        firmware) : > "$t/firmware/a660_sqe.fw" ;;\
        inherited) : > "$t/egl/libq3dtools_adreno.so" ;;\
    esac' "$SCRIPT" > "$T/copy.sh"
    SCRIPT="$T/copy.sh"
    damage="$fault" boot
    SCRIPT=$original
    diff -qr "$T/copy-$fault" "$store/u_copy" >/dev/null 2>&1 && ok || bad "$fault lost original"
    eq "$fault active" "$(prop sys.gpudrv.user_active)" u_copy
    eq "$fault settled" "$(prop persist.sys.gpudrv.trial)" ok
    has "$fault rejected" "not installed" "$R/data/gpudrv/boot.log"
done

CASE="failed staged module update preserves inactive installed cache"
for fault in invalid rename; do
    device
    ksu_module modules retained V@0744.0
    boot
    rc_early_boot; boot_completed
    setp persist.sys.gpudrv.driver 849
    boot
    slot=$(mslot retained)
    cache="$R/data/gpudrv/store/$slot"
    cp -a "$cache" "$T/reference-$fault-update"
    ksu_module modules_update retained V@0863.0
    update="$R/data/adb/modules_update/retained"
    if [ "$fault" = invalid ]; then
        rm "$update/vendor/lib64/libgsl.so"
        boot
    else
        original=$SCRIPT
        { cat <<'WRAP'
mv() {
    case "$1" in */store/.tmp.m_*) return 1 ;; esac
    command mv "$@"
}
WRAP
          cat "$SCRIPT"; } > "$T/rename.sh"
        SCRIPT="$T/rename.sh"
        boot
        SCRIPT=$original
    fi
    diff -qr "$T/reference-$fault-update" "$cache" >/dev/null 2>&1 && ok || bad "$fault lost cache"
    eq "$fault not listed" "$(wc -c < "$(L)")" 0
    eq "$fault no binds" "$(wc -l < "$M")" 0
    mv "$update" "$R/cancelled"
    boot
    eq "$fault preserves choice" "$(prop persist.sys.gpudrv.driver)" 849
    eq "$fault remains inactive" "$(wc -l < "$M")" 0
    has "$fault original listed" "V@0744.0" "$(L)"
done

CASE="interrupted Settings publication keeps the usable copy"
for state in damaged healthy removed; do
    device
    staged u_swap V@0744.0 original
    boot
    store="$R/data/gpudrv/store"
    mv "$store/u_swap" "$R/original"
    staged u_swap V@0863.0 replacement
    boot
    mv "$R/original" "$store/.repair.u_swap"
    setp persist.sys.gpudrv.driver u_swap
    setp persist.sys.gpudrv.trial pending
    if [ "$state" != healthy ]; then : > "$store/u_swap/lib64/libgsl.so"; fi
    if [ "$state" = removed ]; then : > "$R/data/gpudrv/incoming/u_swap.remove"; fi
    boot
    rc_early_boot
    [ ! -e "$store/.repair.u_swap" ] && ok || bad "$state backup left"
    if [ "$state" = removed ]; then
        eq "removed stock" "$(prop sys.gpudrv.active)" 530
        [ ! -e "$store/u_swap" ] && ok || bad "removed driver resurrected"
        continue
    fi
    version=V@0744.0
    [ "$state" != healthy ] || version=V@0863.0
    has "$state chosen version" "version=$version" "$store/u_swap/info"
    eq "$state active" "$(prop sys.gpudrv.active)" u_swap
    eq "$state trial" "$(prop persist.sys.gpudrv.trial)" testing
done

CASE="temporary read failure during Settings recovery"
for mode in retry replace remove; do
    device
    staged u_io V@0744.0 original
    boot
    store="$R/data/gpudrv/store"
    cp -a "$store/u_io" "$store/.repair.u_io"
    : > "$store/u_io/lib64/libgsl.so"
    setp persist.sys.gpudrv.driver u_io
    setp persist.sys.gpudrv.trial pending
    original=$SCRIPT
    sed '/^slot_inventory() {/a\    return 1' "$SCRIPT" > "$T/read-failure.sh"
    SCRIPT="$T/read-failure.sh"
    boot
    SCRIPT=$original
    [ -f "$store/.repair.u_io/info" ] && ok || bad "$mode lost backup"
    eq "$mode stock" "$(prop persist.sys.gpudrv.driver)" 530
    eq "$mode no mounts" "$(wc -l < "$M")" 0
    case "$mode" in
        replace) if [ -d "$store/.repair.u_io" ]; then : > "$store/.repair.u_io/lib64/libgsl.so"; fi; staged u_io V@0863.0 replacement ;;
        remove) : > "$R/data/gpudrv/incoming/u_io.remove" ;;
    esac
    boot
    [ ! -e "$store/.repair.u_io" ] && ok || bad "$mode backup still present"
    case "$mode" in
        retry) [ -s "$store/u_io/lib64/libgsl.so" ] && ok || bad "usable backup not recovered" ;;
        replace) has "fresh replacement" "version=V@0863.0" "$store/u_io/info" ;;
        remove) [ ! -e "$store/u_io" ] && ok || bad "removed slot still present" ;;
    esac
done

CASE="Settings recovery with obstructed slot path"
for obstruction in file dangling removal; do
    device
    staged u_block V@0744.0 original
    boot
    store="$R/data/gpudrv/store"
    mv "$store/u_block" "$store/.repair.u_block"
    setp persist.sys.gpudrv.driver u_block
    setp persist.sys.gpudrv.trial ok
    case "$obstruction" in
        file) echo incomplete > "$store/u_block" ;;
        dangling) ln -s absent "$store/u_block" ;;
        removal) echo incomplete > "$store/u_block"; : > "$R/data/gpudrv/incoming/u_block.remove" ;;
    esac
    boot
    rc_early_boot
    if [ "$obstruction" = removal ]; then
        eq "removed stock" "$(prop sys.gpudrv.active)" 530
        [ ! -e "$store/u_block" ] && [ ! -e "$store/.repair.u_block" ] && ok || bad "removal incomplete"
    else
        eq "$obstruction restored" "$(prop sys.gpudrv.active)" u_block
        eq "$obstruction protected" "$(prop persist.sys.gpudrv.trial)" testing
        [ -f "$store/u_block/info" ] && [ ! -L "$store/u_block" ] && ok || bad "$obstruction lost original"
        boot
        eq "$obstruction recovery" "$(prop persist.sys.gpudrv.driver)" 530
        eq "$obstruction recorded" "$(prop persist.sys.gpudrv.failed)" u_block
    fi
done

# Only the user, a new module or different driver files start a trial. Every kind of driver goes through its trial with the
# real settle once and is then accepted; what follows says whether an event puts it on trial again. The selector does not
# ask which kernel runs, only whether the start is root-free (last block). -v prints the table.
MATRIX="$T/matrix"; : > "$MATRIX"
SLOT=""
select_kind() { # select_kind <kind>: a phone whose user just chose this driver, before the restart
    device
    sed -i 's/^ro\.gpudrv\.drivers=.*/ro.gpudrv.drivers=530 530_55 762 849 863/' "$T/props"
    case "$1" in
        added) SLOT=u_0762_0_mine; staged "$SLOT" V@0762.0 mine ;;
        module) SLOT="$(mslot adreno_mine)"; ksu_module modules adreno_mine V@0762.0 ;;
        *) SLOT="$1" ;;
    esac
    # a new module is selected by the selector itself, everything else by Settings
    [ "$1" = module ] || { setp persist.sys.gpudrv.driver "$SLOT"; setp persist.sys.gpudrv.trial pending; }
    setp persist.sys.boot.reason reboot,userrequested
}
settle_now() { # settle_now <start count>
    setp sys.boot_completed 1; setp sys.system_server.start_count "$1"
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_KMSG=/dev/null GPUDRV_SLEEP=0 "$SH" "$SCRIPT" settle 150
}
accepted() { # accepted <kind>: chosen, tried and accepted
    select_kind "$1"; boot; rc_early_boot
    eq "$1: on trial once" "$(prop persist.sys.gpudrv.trial)" testing
    settle_now 1
    eq "$1: accepted" "$(prop persist.sys.gpudrv.trial)" ok
}
rom_update() { # the same driver files in a new image: new inodes and times. The phone comes from recovery.
    local f
    while IFS= read -r f; do cp "$f" "$f.new"; mv "$f.new" "$f"; done < <(find "$R/vendor" -type f)
    setp persist.sys.boot.reason reboot,recovery
}
row() { # row <kind> <event> <expected trial> <expected driver>
    local t d
    t="$(prop persist.sys.gpudrv.trial)"; d="$(prop sys.gpudrv.active)"
    printf '%-8s %-34s trial %-8s driver %s\n' "$1" "$2" "$t" "$d" >> "$MATRIX"
    eq "$1, $2: trial" "$t" "$3"
    eq "$1, $2: driver" "$d" "$4"
}
# rm that cannot delete what Settings staged (9.3.240: uid system, 0700, no right to override it)
mkdir -p "$T/keeprm"
cat > "$T/keeprm/rm" <<'RM'
#!/bin/sh
case "$*" in */incoming/u_*) echo "rm: Permission denied" >&2; exit 1 ;; esac
exec /usr/bin/rm "$@"
RM
chmod +x "$T/keeprm/rm"

for kind in 849 530_55 added module; do
    CASE="trial owner: $kind"
    accepted "$kind"
    boot; rc_early_boot; row "$kind" "restart" ok "$SLOT"
    settle_now 1
    rom_update; boot; rc_early_boot; row "$kind" "ROM update" ok "$SLOT"
    # the framework restarts while apps are optimized, then the phone starts again
    settle_now 2
    setp persist.sys.boot.reason none; boot; rc_early_boot
    row "$kind" "soft reboot in ROM update, accepted" ok "$SLOT"
    # a crash long after the trial is no trial
    setp persist.sys.boot.reason none; boot; rc_early_boot; row "$kind" "crash, accepted" ok "$SLOT"

    accepted "$kind"
    # the staged copy cannot be deleted: it is there again on every boot
    [ "$kind" != added ] || staged "$SLOT" V@0762.0 mine
    for n in 1 2; do PATH="$T/keeprm:$PATH" boot; rc_early_boot; done
    row "$kind" "restarts, staged copy undeletable" ok "$SLOT"
    [ "$kind" != added ] || { [ -d "$R/data/gpudrv/incoming/$SLOT" ] && ok || bad "the staged copy was deleted, nothing tested"; }

    # a driver that really breaks the phone still falls back
    select_kind "$kind"; boot; rc_early_boot
    setp persist.sys.boot.reason none; boot; rc_early_boot; row "$kind" "crash on trial" failed 530
    eq "$kind: recorded" "$(prop persist.sys.gpudrv.failed)" "$SLOT"
    select_kind "$kind"; boot; rc_early_boot; settle_now 2
    eq "$kind: framework crash is not accepted" "$(prop persist.sys.gpudrv.trial)" testing
    setp persist.sys.boot.reason reboot,rescueparty_warm_reboot; boot; rc_early_boot
    row "$kind" "framework crash on trial" failed 530

    # an orderly end during the trial, once
    for why in reboot,userrequested shutdown,userrequested reboot,recovery reboot,recovery-update; do
        select_kind "$kind"; boot; rc_early_boot
        [ "$(prop sys.gpudrv.can_retry)" = 1 ] && setp persist.sys.gpudrv.clean_restart "$(prop sys.gpudrv.active)"
        case "$why" in *recovery*) rom_update ;; esac
        setp persist.sys.boot.reason "$why"; boot; rc_early_boot
        row "$kind" "$why on trial" testing "$SLOT"
        eq "$kind: once" "$(prop sys.gpudrv.can_retry)" ""
        setp persist.sys.boot.reason none; boot; rc_early_boot
        row "$kind" "then a crash" failed 530
    done

    # the root-free image runs stock and leaves the stored state alone, the next rooted start goes on with it
    accepted "$kind"
    grep '^persist\.sys\.gpudrv' "$T/props" > "$T/before"
    setp ro.boot.a52sxq.rootfree 1
    GPUDRV_ROOT="$R" GPUDRV_PROPFILE="$T/props" GPUDRV_FAKEMOUNT="$T/mounts" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
        "$SH" "$SCRIPT" boot V@0530.0 && ok || bad "root-free start failed"
    grep '^persist\.sys\.gpudrv' "$T/props" | cmp -s - "$T/before" && ok || bad "$kind: root-free start changed the state"
    setp ro.boot.a52sxq.rootfree 0; boot; rc_early_boot; row "$kind" "root-free start, then rooted" ok "$SLOT"
done

CASE="trial owner: an update from a build that could not delete the staged copy"
for leftover in same different damaged; do
    accepted added
    staged "$SLOT" V@0762.0 mine
    [ "$leftover" != different ] || printf 'other build\n' >> "$R/data/gpudrv/incoming/$SLOT/lib64/libgsl.so"
    [ "$leftover" != damaged ] || rm "$R/data/gpudrv/store/$SLOT/egl/libEGL_adreno.so"
    rom_update; boot; rc_early_boot
    case "$leftover" in same) want=ok ;; *) want=testing ;; esac
    row added "staged copy left over: $leftover" "$want" "$SLOT"
    [ ! -e "$R/data/gpudrv/incoming/$SLOT" ] && ok || bad "$leftover: staged copy still there"
done

CASE="trial owner: the selected module with other file times"
for change in same different damaged; do
    accepted module
    find "$R/data/adb/modules/adreno_mine/vendor" -type f -exec touch -d '2026-02-02' {} +
    [ "$change" != different ] || printf 'other build\n' >> "$R/data/adb/modules/adreno_mine/vendor/lib64/libgsl.so"
    [ "$change" != damaged ] || rm "$R/data/gpudrv/store/$SLOT/egl/libEGL_adreno.so"
    boot; rc_early_boot
    case "$change" in same) want=ok ;; *) want=testing ;; esac
    row module "restored with other times: $change" "$want" "$SLOT"
    [ "$change" != same ] || {
        boot; rc_early_boot
        hasnt "the new times are recorded" "other times" "$R/data/gpudrv/boot.log"
        eq "still accepted" "$(prop persist.sys.gpudrv.trial)" ok
        [ ! -e "$R/data/gpudrv/store/$SLOT/info.new" ] && ok || bad "info.new left"
    }
done
$VERBOSE && cat "$MATRIX"

# As init runs it: root, group system, with the capabilities of sepolicy.cil and no others, on files Settings staged with
# umask 077 as uid system. Needs a subuid range (unshare --map-auto).
CASE="staged by uid system, no right to override file permissions"
caps="$(sed -n 's/^(allow gpudrv self (capability (\(.*\))))$/\1/p' "$HERE/../sepolicy.cil")"
case " $caps " in *" dac_"*) bad "gpudrv may override file permissions: $caps" ;; *) ok ;; esac
as_init() { # as_init <command>: in a user namespace where this user is root
    unshare --map-auto --map-root-user bash -c "$1" as_init "$R" "$T" "$SH" "$SCRIPT" "$caps"
}
device
staged u_sys V@0744.0 "by system"
mkdir -p "$R/data/gpudrv/incoming/.tmp_u_half/lib64"; : > "$R/data/gpudrv/incoming/.tmp_u_half/lib64/x"
staged u_kept V@0744.0 waiting
echo blocked > "$R/data/gpudrv/store/.repair.u_kept"; ln -s /etc/hostname "$R/data/gpudrv/incoming/link"
if as_init true 2> /dev/null; then
    as_init '
        in="$1/data/gpudrv/incoming"
        find "$in" -type d -exec chmod 700 {} +; find "$in" -type f -exec chmod 600 {} +
        chown -hR 1000:1000 "$in"; chmod 770 "$in"
        set -- "$@" ""; for c in $5; do set -- "$1" "$2" "$3" "$4" "$5" "$6,+$c"; done
        GPUDRV_ROOT="$1" GPUDRV_PROPFILE="$2/props" GPUDRV_FAKEMOUNT="$2/mounts" GPUDRV_NOLABEL=1 GPUDRV_KMSG=/dev/null \
            setpriv --regid 1000 --clear-groups --inh-caps=-all --bounding-set="-all$6" "$3" "$4" boot V@0530.0
        stat -c "%u:%g %a %n" "$in"/* "$in"/u_*/lib64 > "$2/owners" 2> /dev/null
        chown -hR 0:0 "$1"' > "$T/out" 2>&1
    has "imported" "u_sys: added V@0744.0" "$R/data/gpudrv/boot.log"
    [ -f "$R/data/gpudrv/store/u_sys/info" ] && ok || bad "not in the store"
    [ ! -e "$R/data/gpudrv/incoming/u_sys" ] && ok || bad "the staged copy was not deleted"
    [ ! -e "$R/data/gpudrv/incoming/.tmp_u_half" ] && ok || bad "an unfinished copy was not deleted"
    # what stays for a later boot is still open to Settings (group system)
    has "kept for Settings" "0:1000 770 $R/data/gpudrv/incoming/u_kept/lib64" "$T/owners"
    has "links are left alone" "1000:1000 777 $R/data/gpudrv/incoming/link" "$T/owners"
else
    bad "no user namespace with a subuid range, the import without file permission overrides was not tested"
fi

# the phone's mksh ends the function on a failed redirection of ":" (a special builtin); bash does so in POSIX mode only
CASE="boot.log cannot be created (storage full): the selected module driver is used all the same"
printf '#!/bin/bash\nexec bash --posix "$@"\n' > "$T/posixsh"
chmod 755 "$T/posixsh"
device; setp persist.sys.gpudrv.driver 863
ksu_module modules adreno_test V@0744.0
ln -s "$T/none/log" "$R/data/gpudrv/boot.log"
SH="$T/posixsh" boot
eq driver "$(prop persist.sys.gpudrv.driver)" "$(mslot adreno_test)"
eq user_active "$(prop sys.gpudrv.user_active)" "$(mslot adreno_test)"

CASE="built-in sets and lab tools"
python3 -B "$HERE/deps.py" > "$T/out" 2>&1 && ok || bad "$(cat "$T/out")"
bash "$HERE/lab762/test.sh" > "$T/out" 2>&1 && ok || bad "$(cat "$T/out")"

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
