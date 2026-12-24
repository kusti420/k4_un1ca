#!/usr/bin/env bash
# Host test of ksu_fit: kernel UAPI probe, and the manager's update hint off by default without touching a choice.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/bin" "$T/tmp" "$T/apk/lib/arm64-v8a"
printf '#!/bin/sh\necho "$1=$2" >> "%s/props"\n' "$T" > "$T/bin/setprop"
printf '#!/bin/sh\n[ -e "%s/open" ]\n' "$T" > "$T/bin/pidof"
chmod +x "$T/bin/"*
fail() { echo "FAIL $*"; exit 1; }
ksud() { printf '#!/bin/sh\n[ "$*" = "debug info" ] || exit 1\necho "version: 35203"\necho "uapi_version: %s"\n' "$2" > "$1"; chmod +x "$1"; }
fit() { PATH="$T/bin:$PATH" KSU_FIT_KSUD="$T/ksud" KSU_FIT_APK="$T/rom.apk" KSU_FIT_TMP="$T/tmp" KSU_FIT_USERS="$T/user" \
    sh "$HERE/ksu_fit" "$1" > "$T/log" 2>&1; }
probe() { : > "$T/props"; fit uapi || fail "$1: exit"; [ "$(cat "$T/props")" = "sys.k4.ksu_uapi=$2" ] || fail "$1: $(cat "$T/props")"
    [ -z "$(ls -A "$T/tmp")" ] || fail "$1: temp files left"; }

probe "nothing there" 0
ksud "$T/apk/lib/arm64-v8a/libksud.so" 5; (cd "$T/apk" && zip -q "$T/rom.apk" lib/arm64-v8a/libksud.so)
probe "clean install, no ksud yet" 5
ksud "$T/ksud" 7; probe "installed ksud" 7
ksud "$T/ksud" 0; printf '#!/bin/sh\nexit 1\n' > "$T/apk/lib/arm64-v8a/libksud.so"; (cd "$T/apk" && zip -q "$T/rom.apk" lib/arm64-v8a/libksud.so)
probe "kernel without KernelSU" 0

D="$T/user/0/com.resukisu.resukisu"; X="$D/shared_prefs/settings.xml"
HEAD="<?xml version='1.0' encoding='utf-8' standalone='yes' ?>"
val() { python3 - "$X" "$1" <<'PY'
import sys, xml.etree.ElementTree as E
r = E.parse(sys.argv[1]).getroot(); assert r.tag == "map"
v = [e.get("value") for e in r if e.get("name") == sys.argv[2]]; assert len(v) < 2, v
print(v[0] if v else "unset")
PY
}
is() { [ "$(val "$2")" = "$3" ] || fail "$1: $2 is $(val "$2"), not $3"; }
put() { mkdir -p "$D/shared_prefs"; printf '%s\n' "$HEAD" "$@" > "$X"; cp "$X" "$T/before"; }
kept() { cmp -s "$X" "$T/before" || fail "$1: file changed"; [ "$(ls "$D/shared_prefs")" = settings.xml ] || fail "$1: files left"; }

mkdir -p "$T/user/0/other.app"; fit prefs || fail "no manager"; [ ! -e "$D" ] || fail "no manager: files made"
mkdir -p "$D"; fit prefs || fail "never opened"; is "never opened" check_update false; is "never opened" check_beta_update false
is "never opened" check_module_update true
[ "$(stat -c %a "$X")" = 660 ] || fail "mode"
cp "$X" "$T/before"; fit prefs; kept "second run"
put '<map />'; fit prefs; is "empty map" check_update false
put '<map>' '    <int name="app_dpi" value="400" />' '    <boolean name="check_module_update" value="false" />' '</map>'
fit prefs; is "existing user" check_update false; is "existing user" app_dpi 400; is "existing user" check_module_update false
put '<map>' '    <boolean name="check_update" value="true" />' '</map>'; fit prefs; kept "switched on by the user"
put '<map>' '    <boolean name="check_beta_update" value="true" />' '</map>'; fit prefs; is "beta chosen" check_beta_update true
put '<map>' '</map>'; : > "$T/open"; fit prefs; kept "manager open"; rm "$T/open"
put '<map>' '</map>'; : > "$X.bak"; fit prefs; cmp -s "$X" "$T/before" || fail "half-written settings changed"; rm "$X.bak"
put '<other>' '</other>'; ! fit prefs || fail "unknown format accepted"; kept "unknown format"
D="$T/user/10/com.resukisu.resukisu"; X="$D/shared_prefs/settings.xml"; mkdir -p "$D"; fit prefs || true; is "second user" check_update false
# Links in a folder the app owns: root follows none, writes and hands over nothing behind them
D="$T/user/0/com.resukisu.resukisu"; X="$D/shared_prefs/settings.xml"; V="$T/victim"; mkdir "$V"
printf '%s\n' "$HEAD" '<map>' '    <string name="secret">x</string>' '</map>' > "$V/settings.xml"; chmod 600 "$V/settings.xml"; cp "$V/settings.xml" "$T/secret"
safe() { cmp -s "$V/settings.xml" "$T/secret" && [ "$(stat -c %a "$V/settings.xml")" = 600 ] && [ "$(ls -A "$V")" = settings.xml ] || fail "$1: victim changed"; }
for l in settings.xml.ksu_fit settings.xml.ksu_fit.add; do
    put '<map>' '</map>'; ln -s "$V/settings.xml" "$D/shared_prefs/$l"; fit prefs || true; safe "link $l"; rm -f "$D/shared_prefs/$l"
    put '<map>' '</map>'; ln -s "$V/new" "$D/shared_prefs/$l"; fit prefs || true; safe "dangling link $l"; rm -f "$D/shared_prefs/$l"
done
rm "$X"; ln -s "$V/settings.xml" "$X"; fit prefs || true; safe "link settings.xml"
! grep -q secret "$X" || [ -L "$X" ] || fail "link settings.xml: another app's settings copied"; rm "$X"
rmdir "$D/shared_prefs"; ln -s "$V" "$D/shared_prefs"; fit prefs || true; safe "link shared_prefs"; rm "$D/shared_prefs"
grep -n 'chown\|chcon' "$HERE/ksu_fit" | grep -v -- ' -h ' && fail "chown or chcon follows links"
# ksud from the ROM's APK only runs from a folder root alone can write, made by this run
grep -q '^ADB=\${KSU_FIT_TMP:-/data/adb}$' "$HERE/ksu_fit" || fail "work folder is not below /data/adb"
printf '#!/bin/sh\necho "uapi_version: 5"\n' > "$T/apk/lib/arm64-v8a/libksud.so"; (cd "$T/apk" && zip -q "$T/rom.apk" lib/arm64-v8a/libksud.so); rm "$T/ksud"
ln -s "$V" "$T/tmp/.ksu_fit"; : > "$T/props"; fit uapi; safe "link work folder"
[ "$(cat "$T/props")" = "sys.k4.ksu_uapi=0" ] || fail "ran ksud from a foreign folder"; rm "$T/tmp/.ksu_fit"
grep -q 'allowlist' "$HERE/ksu_fit" && fail "touches the grants"

# The build step: script, labels, and init actions that can only run in KernelSU's domain
ROOT="$(cd "$HERE/../../../.." && pwd)"; SYS="$T/work/system/system"; mkdir -p "$SYS/bin" "$SYS/etc/init" "$SYS/etc/selinux"
PC="$SYS/etc/selinux/plat_property_contexts"; CIL="$SYS/etc/selinux/plat_sepolicy.cil"
echo '(typeattributeset system_internal_property_type (hma_config_prop ))' > "$CIL"; cat "$ROOT/target/a52sxq/patches/hma_prop/sepolicy/hma.cil" >> "$CIL"
echo 'sys. u:object_r:system_prop:s0' > "$PC"
build() { ( SRC_DIR="$ROOT" WORK_DIR="$T/work"; ABORT() { echo "ABORT $*"; exit 1; }; LOG() { :; }; EVAL() { eval "$1"; }
  SET_METADATA() { echo "$*" >> "$T/meta"; }; . "$HERE/customize.sh" ); }
build || fail "customize.sh"; cp "$PC" "$T/pc"; build || fail "customize.sh twice"; cmp -s "$PC" "$T/pc" || fail "labels added twice"
# Any app can list sys.* and persist.sys.* (system_prop): these would tell it that KernelSU is there
for p in sys.k4.ksu_uapi sys.k4.ksu_manager persist.sys.ksu_restored; do
    [ "$(grep -c "^$p u:object_r:hma_config_prop:s0 exact string$" "$PC")" = 1 ] || fail "$p is readable by every app"
done
cmp -s "$HERE/ksu_fit" "$SYS/bin/ksu_fit" || fail "script not installed"
grep -q -x -F "system system/bin/ksu_fit 0 2000 755 u:object_r:system_file:s0" "$T/meta" || fail "script metadata"
grep -q -x -F "system system/etc/init/ksu_fit.rc 0 0 644 u:object_r:system_file:s0" "$T/meta" || fail "rc metadata"
[ "$(grep -c 'u:r:ksu:s0 root root\|seclabel u:r:ksu:s0' "$SYS/etc/init/ksu_fit.rc")" = 2 ] || fail "rc domain"
for p in sys.k4.ksu_uapi sys.k4.ksu_manager; do
    grep -q -F "\"$p\"" "$ROOT/target/a52sxq/patches/first_boot_defaults/SecManagerRepair.smali" || fail "SecManagerRepair does not use $p"
done
echo "ksu_manager_fit: ok"
