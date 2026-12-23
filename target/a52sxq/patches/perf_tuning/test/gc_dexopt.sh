#!/usr/bin/env bash
# Host test of a52sxq_gc_dexopt (bash test/gc_dexopt.sh; run.sh calls it). The shipped script runs against stub getprop,
# setprop and cmd and fake preopted apps; with a built work dir also against its real odex, and with qemu-aarch64 under
# the ROM's own shell and toybox. SCRIPT = another version of the script.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TREE="$(cd "$HERE/../../../.." && pwd)"
SCRIPT="${SCRIPT:-$HERE/a52sxq_gc_dexopt}"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
pass=0; failn=0; n=0; MODE=
check() { local what="$1"; shift; if "$@"; then pass=$((pass + 1)); else failn=$((failn + 1)); echo "FAIL gc_dexopt${MODE:+ ($MODE)}: $what"; fi; }

WD="${WORK_DIR:-}"
MAIN="$(git -C "$TREE" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)"
for d in "$TREE/out/target/a52sxq/work_dir" "${MAIN%/.git}/out/target/a52sxq/work_dir"; do
    [ -z "$WD" ] && [ -d "$d/system/system" ] && WD="$d"
done

mkdir -p "$T/stub"
cat > "$T/stub/getprop" <<'STUB'
#!/bin/bash
[ "$1" = persist.a52sxq.gc_apps ] && cat "$S/state" 2>/dev/null
exit 0
STUB
cat > "$T/stub/setprop" <<'STUB'
#!/bin/bash
[ "$1" = persist.a52sxq.gc_apps ] || exit 1
[ ! -e "$S/deny_setprop" ] || exit 1
printf '%s\n' "$2" > "$S/state"
STUB
# cmd package list / compile. $S/answer/PKG replaces the answer; $S/kill_at=N kills the script during the Nth compile.
cat > "$T/stub/cmd" <<'STUB'
#!/bin/bash
echo "$*" >> "$S/calls"
[ "$1" = package ] || exit 1
case "$2 $3" in
    "list packages")
        [ "$4 $5" = "-f --factory-only" ] || exit 1
        [ ! -e "$S/list_fails" ] || { echo "cmd: Can't find service: package"; exit 20; }
        cat "$S/packages" ;;
    "compile -m")
        [ "$5 $6" = "-p PRIORITY_BACKGROUND" ] || { echo "Error: unexpected arguments"; exit 1; }
        nth=$(/usr/bin/grep -c '^package compile' "$S/calls")
        if [ -s "$S/kill_at" ] && [ "$nth" = "$(cat "$S/kill_at")" ]; then kill -9 "$(cat "$S/pid")"; exit 1; fi
        echo "$7 $4" >> "$S/compiled"
        if [ -e "$S/answer/$7" ]; then cat "$S/answer/$7"; else echo Success; fi ;;
    *) exit 1 ;;
esac
STUB
chmod +x "$T"/stub/*

sed -e "s,> /dev/kmsg,>> \$S/kmsg,g" -e "s,</apex/apex-info-list.xml,<\$S/apexes.xml,g" "$SCRIPT" > "$T/script"
RUNNER=(bash)
STUBPATH="$T/stub:$PATH"

odex() { # odex <file> <filter>
    mkdir -p "${1%/*}"
    { printf '\177ELF'; head -c 4092 /dev/zero; printf 'compiler-filter\0%s\0concurrent-copying\0true\0' "$2"; head -c 64 /dev/zero; } > "$1"
}
# apexes [MODULE=UPDATE TIME ...]: apexd's list, the named ones updated from Play (their factory entry stays, inactive)
BCP=/apex/com.android.art/javalib/core-oj.jar:/apex/com.android.art/javalib/okhttp.jar:/system/framework/framework.jar:/apex/com.android.i18n/javalib/core-icu4j.jar:/apex/com.android.conscrypt/javalib/conscrypt.jar:/apex/com.android.wifi/javalib/framework-wifi.jar
apexes() {
    local m u at mods="com.android.adbd com.android.art com.android.conscrypt com.android.i18n com.android.wifi"
    {
        printf '<?xml version="1.0" encoding="utf-8"?>\n<apex-info-list>\n'
        for m in $mods; do
            at=; for u in "$@"; do [ "${u%=*}" != "$m" ] || at=${u#*=}; done
            [ -z "$at" ] || printf '    <apex-info moduleName="%s" modulePath="/data/apex/active/%s@373.apex" versionCode="373041800" versionName="" isFactory="false" isActive="true" lastUpdateMillis="%s" provideSharedApexLibs="false" partition="SYSTEM">\n    </apex-info>\n' "$m" "$m" "$at"
            printf '    <apex-info moduleName="%s" modulePath="/system/apex/%s.capex" preinstalledModulePath="/system/apex/%s.capex" versionCode="371000140" versionName="" isFactory="true" isActive="%s" lastUpdateMillis="0" provideSharedApexLibs="false" partition="SYSTEM">\n    </apex-info>\n' "$m" "$m" "$m" "$([ -z "$at" ] && echo true || echo false)"
        done
        printf '</apex-info-list>\n'
    } > "$S/apexes.xml"
}
# $S/packages: four preopted apps with code, one verify-only, one without odex, one whose files are gone (listed only)
fresh() {
    n=$((n + 1)); S="$T/s$n"; export S
    mkdir -p "$S/answer"; : > "$S/calls"; : > "$S/compiled"; : > "$S/kmsg"; : > "$S/packages"; apexes
    local a
    for a in SystemUI:speed Settings:speed-profile Home:speed-profile Phone:speed Tiny:verify NoCode: Gone:missing; do
        local name="${a%:*}" filter="${a#*:}"
        echo "package:$S/apps/$name/$name.apk=com.example.$name" >> "$S/packages"
        [ "$filter" != missing ] || continue
        mkdir -p "$S/apps/$name"
        [ -z "$filter" ] || odex "$S/apps/$name/oat/arm64/$name.odex" "$filter"
    done
    # never looked at: the domain may not search /vendor/overlay (code beside it would show a look)
    echo "package:$S/vendor/overlay/Frame/Frame.apk=com.example.Frame" >> "$S/packages"
    odex "$S/vendor/overlay/Frame/oat/arm64/Frame.odex" speed
}
# boot <ro.a52s.uffd_gc as init expands it> [ROM version, r1]
boot() {
    BOOTCLASSPATH="$BCP" PATH="$STUBPATH" "${RUNNER[@]}" -c 'echo $$ > "$S/pid"; . "$1" "$2" "$3"' sh "$T/script" "$1" "${2-r1}" > "$S/out" 2>&1
    rc=$?
}
state() { cat "$S/state" 2>/dev/null || echo unset; }
compiled() { sort "$S/compiled" | tr '\n' ';'; }
ALL="com.example.Home speed-profile;com.example.Phone speed;com.example.Settings speed-profile;com.example.SystemUI speed;"
quiet() { [ ! -s "$S/calls" ]; }
logged() { grep -q -e "$1" "$S/kmsg"; }

suite() {
    fresh; boot false
    check "no state, CC: exit 0" [ "$rc" = 0 ]; check "no state, CC: no ART call" quiet
    check "no state, CC: nothing stored" [ "$(state)" = unset ]
    fresh; echo cc:rom:r1 > "$S/state"; boot false; check "CC unchanged: no ART call" quiet
    fresh; echo cmc:rom:r1 > "$S/state"; boot true; check "CMC unchanged: no ART call" quiet

    fresh; echo cc:rom:r1 > "$S/state"; boot true
    check "5.4 -> 6.12: exit 0 ($(cat "$S/out"))" [ "$rc" = 0 ]
    check "5.4 -> 6.12: exactly the preopted apps ($(compiled))" [ "$(compiled)" = "$ALL" ]
    check "5.4 -> 6.12: state cmc" [ "$(state)" = cmc:rom:r1 ]
    check "5.4 -> 6.12: never forced" [ "$(grep compile "$S/calls" | grep -c -e ' -f ' -e ' --full')" = 0 ]
    : > "$S/calls"; boot true; check "next 6.12 boot: no ART call" quiet

    : > "$S/compiled"; boot false
    check "6.12 -> 5.4: exactly the preopted apps ($(compiled))" [ "$(compiled)" = "$ALL" ]
    check "6.12 -> 5.4: state cc" [ "$(state)" = cc:rom:r1 ]

    fresh; boot true
    check "no state on 6.12: compiles" [ "$(compiled)" = "$ALL" ]; check "no state on 6.12: state cmc" [ "$(state)" = cmc:rom:r1 ]

    # a ROM update without a wipe: the new /system code is CC again, whatever the old ROM left
    fresh; echo cmc:rom:r1 > "$S/state"; boot true r2
    check "same collector, new ROM on 6.12: compiles" [ "$(compiled)" = "$ALL" ]
    check "same collector, new ROM on 6.12: state cmc:rom:r2" [ "$(state)" = cmc:rom:r2 ]
    : > "$S/calls"; boot true r2; check "same collector, new ROM: once" quiet
    fresh; echo cc:rom:r1 > "$S/state"; boot false r2; check "new ROM on 5.4: no ART call" quiet
    fresh; echo cmc:rom:r1 > "$S/state"; boot false r2; check "new ROM and back to 5.4: no ART call" quiet
    boot true r2; check "then 6.12: compiles" [ "$(compiled)" = "$ALL" ]
    fresh; echo cmc:rom:r1 > "$S/state"; boot true unknown; check "ROM version unreadable: compiles" [ "$(compiled)" = "$ALL" ]
    : > "$S/calls"; boot true unknown; check "ROM version unreadable: once" quiet

    fresh; echo cc:rom:r1 > "$S/state"; echo 3 > "$S/kill_at"; boot true
    check "killed halfway: really interrupted ($(grep -c . "$S/compiled") done, rc $rc)" [ "$rc $(grep -c . "$S/compiled")" = "137 2" ]
    check "killed halfway: state not stored" [ "$(state)" = cc:rom:r1 ]
    : > "$S/kill_at"; : > "$S/compiled"; boot true
    check "next boot finishes" [ "$(compiled)" = "$ALL" ]; check "next boot stores the state" [ "$(state)" = cmc:rom:r1 ]

    fresh; echo cc:rom:r1 > "$S/state"; echo Failure > "$S/answer/com.example.Home"; boot true
    check "failing app: the others are compiled" [ "$(compiled)" = "$ALL" ]
    check "failing app: visible in the log" logged 'FAILED com.example.Home (speed-profile): Failure'
    check "failing app: state stored" [ "$(state)" = cmc:rom:r1 ]
    : > "$S/calls"; boot true; check "failing app: no run at the next boot" quiet

    fresh; echo 'Error: Package not found: com.example.Home' > "$S/answer/com.example.Home"; boot true
    check "ART error answer: state stored" [ "$(state)" = cmc:rom:r1 ]
    check "ART error answer: logged" logged 'FAILED com.example.Home'

    fresh; echo cc:rom:r1 > "$S/state"; echo 'cmd: Failure calling service package: Broken pipe (32)' > "$S/answer/com.example.Home"; boot true
    check "no answer from ART: state not stored" [ "$(state)" = cc:rom:r1 ]
    check "no answer from ART: exit 1" [ "$rc" = 1 ]
    check "no answer from ART: logged" logged 'no answer for com.example.Home'

    fresh; : > "$S/list_fails"; boot true
    check "package list fails: exit 1" [ "$rc" = 1 ]
    check "package list fails: nothing compiled, nothing stored" [ "$(state)$(compiled)" = unset ]
    fresh; grep -e NoCode -e Tiny "$S/packages" > "$S/p"; cat "$S/p" > "$S/packages"; boot true
    check "no preopted app found: exit 1, nothing stored" [ "$rc $(state)" = "1 unset" ]
    check "no preopted app found: logged" logged 'no preopted'
    fresh; : > "$S/deny_setprop"; boot true
    check "state cannot be stored: exit 1" [ "$rc" = 1 ]
    check "state cannot be stored: logged" logged 'cannot store'

    # Play updates of ART and other boot classpath APEXes
    local art=com.android.art=1797000000000 art2=com.android.art=1799000000000 tls=com.android.conscrypt=1797000000001 st
    fresh; apexes $art; boot false r2
    check "ART from Play, ROM just updated, CC: compiles ($(compiled))" [ "$(compiled)" = "$ALL" ]
    st=$(state); check "ART from Play, ROM just updated, CC: state ($st)" grep -q -x -E 'cc:[0-9a-f]{32}:r2' <<< "$st"
    : > "$S/calls"; boot false r2; check "ART from Play: once" quiet; check "ART from Play: ordinary boot keeps the state" [ "$(state)" = "$st" ]
    # apexd's order is not promised
    { sed -n 1,2p "$S/apexes.xml"; grep -A1 '<apex-info ' "$S/apexes.xml" | grep -v '^--' | paste -d '\t' - - | tac | tr '\t' '\n'; echo '</apex-info-list>'; } > "$S/x"; mv "$S/x" "$S/apexes.xml"
    boot false r2; check "same APEXes in another order: no ART call" quiet
    apexes $art com.android.adbd=1797000000005; boot false r2; check "update of an APEX outside the boot classpath: no ART call" quiet
    : > "$S/compiled"; apexes $art $tls; boot false r2
    check "then conscrypt from Play: compiles" [ "$(compiled)" = "$ALL" ]; check "then conscrypt from Play: another state" [ "$(state)" != "$st" ]
    : > "$S/compiled"; st=$(state); apexes $art2 $tls; boot false r2
    check "next ART from Play: compiles" [ "$(compiled)" = "$ALL" ]; check "next ART from Play: another state" [ "$(state)" != "$st" ]
    : > "$S/calls"; boot false r2; check "next ART from Play: once" quiet
    : > "$S/compiled"; boot false r3; check "ROM update over an ART from Play: compiles" [ "$(compiled)" = "$ALL" ]
    : > "$S/calls"; apexes; boot false r4; check "ROM update that brings the newer ART itself, CC: no ART call" quiet

    fresh; echo cmc:rom:r1 > "$S/state"; apexes $art; boot true
    check "ART from Play on 6.12, same ROM: compiles" [ "$(compiled)" = "$ALL" ]
    : > "$S/calls"; boot true; check "ART from Play on 6.12: once" quiet
    : > "$S/compiled"; boot false; check "ART from Play, 6.12 -> 5.4: compiles" [ "$(compiled)" = "$ALL" ]
    check "ART from Play, 6.12 -> 5.4: state cc" grep -q -x -E 'cc:[0-9a-f]{32}:r1' <<< "$(state)"

    fresh; apexes $art; echo 3 > "$S/kill_at"; boot false r2
    check "ART from Play, killed halfway: state not stored (rc $rc)" [ "$rc $(state)" = "137 unset" ]
    : > "$S/kill_at"; : > "$S/compiled"; boot false r2; check "ART from Play, next boot finishes" [ "$(compiled)" = "$ALL" ]
    fresh; apexes $art; echo Failure > "$S/answer/com.example.Home"; boot false
    : > "$S/calls"; boot false; check "ART from Play, failing app: no run at the next boot" quiet

    # versions not readable: the collector alone decides, nothing repeats
    fresh; echo cc:rom:r1 > "$S/state"; rm "$S/apexes.xml"; boot false
    check "no APEX list, same collector: exit 0, no ART call" [ "$rc $(cat "$S/calls")" = "0 " ]
    boot true; check "no APEX list, collector changed: compiles" [ "$(compiled)" = "$ALL" ]; check "no APEX list: state says so" [ "$(state)" = cmc:unknown:r1 ]
    : > "$S/calls"; boot true; check "no APEX list, collector changed: once" quiet
    apexes $art; boot true; : > "$S/calls"; boot true; check "APEX list back: at most one run" quiet
    st=$(state); rm "$S/apexes.xml"; boot true; check "APEX list lost again: no ART call, state kept" [ "$(state)$(cat "$S/calls")" = "$st" ]
    fresh; apexes $art; sed -i '$d' "$S/apexes.xml"; boot false; check "cut off APEX list: no ART call" quiet
    fresh; apexes $art; grep -v '"com.android.art"' "$S/apexes.xml" > "$S/x"; mv "$S/x" "$S/apexes.xml"; boot false; check "APEX list without ART: no ART call" quiet
    fresh; apexes $art; local bcp=$BCP; BCP=; boot false; BCP=$bcp; check "no BOOTCLASSPATH: no ART call" quiet
    fresh; apexes $art; sed -i 's/ lastUpdateMillis="[0-9]*"//' "$S/apexes.xml"; boot false; st=$(state)
    check "list without update times: compiles" [ "$(compiled)" = "$ALL" ]
    sed -i 's/373041800/374000000/' "$S/apexes.xml"; boot false; check "list without update times: the version counts" [ "$(state)" != "$st" ]
    check "every state fits a property (91)" [ "$(state | tr -d '\n' | wc -c)" -lt 72 ]
}
suite

# rc: started once at boot_completed, never waited for, with init's own expansion of the collector property
RC="$HERE/a52sxq_gc_dexopt.rc"
check "rc: started at boot_completed" [ "$(grep -A1 -x 'on property:sys.boot_completed=1' "$RC" | tail -1)" = '    start a52sxq_gc_dexopt' ]
check "rc: no empty default (init would not start the service)" [ "$(grep -v "^ *#" "$RC" | grep -c -e ":-}" -e "[$]{[^:}]*}")" = 0 ]
check "rc: one trigger only, no exec" [ "$(grep -c -e '^on ' -e '^ *exec' "$RC")" = 1 ]
check "rc: oneshot and disabled" [ "$(grep -c -x -e '    oneshot' -e '    disabled' "$RC")" = 2 ]
check "rc: arguments are the flag init writes and the ROM" grep -q -x -F 'service a52sxq_gc_dexopt /system/bin/sh /system/bin/a52sxq_gc_dexopt ${ro.a52s.uffd_gc:-false} ${ro.build.version.rom:-unknown}' "$RC"

check "sepolicy.cil: no other domain gets the state" [ "$(grep -c '^(allow [a-z_0-9]* a52sxq_gc_dexopt_prop ' "$HERE/sepolicy.cil")" = "$(grep -c '^(allow a52sxq_gc_dexopt a52sxq_gc_dexopt_prop ' "$HERE/sepolicy.cil")" ]
if [ -z "$WD" ]; then
    echo "SKIPPED PART: odex of a built work dir (set WORK_DIR)"
else
    # the script's own selection from the real headers must equal an independent scan of the same odex
    S="$T/real"; export S; mkdir -p "$S/answer"; : > "$S/calls"; : > "$S/compiled"; : > "$S/kmsg"; apexes
    python3 -I - "$WD" "$S" <<'PY'
import glob, os, re, sys
wd, s = sys.argv[1], sys.argv[2]
want, listed = [], []
apks = glob.glob(wd + "/system/system/**/*.apk", recursive=True) + glob.glob(wd + "/product/**/*.apk", recursive=True)
for apk in sorted(apks):
    d = os.path.dirname(apk)
    if not re.search(r"/(app|priv-app)/[^/]+$", d):
        continue
    name = os.path.basename(d)
    listed.append("package:%s=%s" % (apk, name))
    odex = sorted(glob.glob(d + "/oat/*/*.odex"))
    if odex:
        m = re.search(rb"compiler-filter\0([^\0]*)\0", open(odex[0], "rb").read())
        if not m:
            sys.exit("no compiler-filter in " + odex[0])
        if m.group(1) in (b"speed", b"speed-profile"):
            want.append("%s %s" % (name, m.group(1).decode()))
open(s + "/packages", "w").write("".join(l + "\n" for l in listed))
open(s + "/want", "w").write("".join(l + "\n" for l in sorted(set(want))))
PY
    boot true
    check "work dir: the scan finds preopted apps" [ -s "$S/want" ]
    check "work dir: script's list equals the odex headers" cmp -s <(LC_ALL=C sort "$S/compiled") <(LC_ALL=C sort "$S/want")
    cmp -s <(LC_ALL=C sort "$S/compiled") <(LC_ALL=C sort "$S/want") || diff <(LC_ALL=C sort "$S/compiled") <(LC_ALL=C sort "$S/want") | head -10
    echo "work dir: $(grep -c . "$S/want") preopted apps with compiled code"
fi

R="$WD/system/system"
if [ -n "$WD" ] && [ -x "$R/bin/sh" ] && command -v qemu-aarch64 > /dev/null; then
    mkdir -p "$T/root/system/bin/bootstrap" "$T/root/system/lib64" "$T/rom"
    cp -L "$R/bin/bootstrap/linker64" "$T/root/system/bin/bootstrap/"; cp -L "$R/bin/bootstrap/linker64" "$T/root/system/bin/linker64"
    cp -L "$R"/lib64/bootstrap/*.so "$T/root/system/lib64/"
    Q="qemu-aarch64 -L $T/root -E LD_LIBRARY_PATH=$R/lib64/bootstrap:$R/lib64"
    cp "$T"/stub/* "$T/rom/"
    for t in head tr grep md5sum; do printf '#!/bin/bash\nexec %s -0 %s %s "$@"\n' "$Q" "$t" "$R/bin/toybox" > "$T/rom/$t"; done
    chmod +x "$T"/rom/*
    RUNNER=($Q "$R/bin/sh"); STUBPATH="$T/rom:$PATH"; MODE="ROM shell"
    check "ROM toybox runs" [ "$(PATH="$T/rom:$PATH" head -c 3 <<< abcdef)" = abc ]
    suite
    echo "ROM shell and toybox checked"
else
    echo "SKIPPED PART: the ROM's own shell (needs WORK_DIR and qemu-aarch64)"
fi

echo "gc_dexopt: $pass passed, $failn failed"
[ "$failn" = 0 ]
