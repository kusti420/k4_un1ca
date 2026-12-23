#!/usr/bin/env bash
# Runs the shipped script the way init does, with the arguments of the rc file, its /apex, /dev and /sys paths moved into a
# temp dir and PATH stubs that count every external command: with the 6.12 marker it must exit at once, with anything else,
# whatever uname says, it must do the full repair. SCRIPT = another version of the script, RC = of the rc file. The ROM's own
# shell is used too when a built work dir and qemu-aarch64 are at hand.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPT="${SCRIPT:-$HERE/apex_dm_relabel}"
RC="${RC:-$HERE/apex_dm_relabel.rc}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
FAILS=0
bad() { echo "FAIL $*"; FAILS=$((FAILS + 1)); }

mkdir -p "$TMP"/{bin,apex,dev/block/mapper,sys/dm-7}
for t in grep sed sort readlink; do
    printf '#!/bin/bash\necho %s >> "%s/forks"\nexec %s "$@"\n' "$t" "$TMP" "$(command -v "$t")" > "$TMP/bin/$t"
done
printf '#!/bin/bash\necho sleep >> "%s/forks"\n' "$TMP" > "$TMP/bin/sleep"
# a SUSFS user's fake: uname always claims 6.12
printf '#!/bin/bash\necho uname >> "%s/unames"\necho 6.12.97-4k\n' "$TMP" > "$TMP/bin/uname"
# ls -Z: the label is wrong until the script has written "add" to the uevent file
cat > "$TMP/bin/ls" <<STUB
#!/bin/bash
echo ls >> "$TMP/forks"
if [ "\$(cat "$TMP/sys/dm-7/uevent")" = add ]; then l=apex_dm_device; else l=dm_device; fi
echo "u:object_r:\$l:s0 /dev/block/dm-7"
STUB
chmod +x "$TMP"/bin/*
echo '<apex-info modulePath="/dev/block/dm-7">' > "$TMP/apex/list.xml"
ln -s /dev/block/dm-7 "$TMP/dev/block/mapper/x.apex"
sed -e "s,/apex/apex-info-list.xml,$TMP/apex/list.xml,; \
s,/dev/block/mapper/,$TMP/dev/block/mapper/,; s,/dev/kmsg,$TMP/kmsg,; s,/sys/devices/virtual/block/,$TMP/sys/," \
    "$SCRIPT" > "$TMP/script"

run() { # run <fast|full> <name> <argument>...
    local want="$1" name="$2"; shift 2
    : > "$TMP/forks"; : > "$TMP/unames"; : > "$TMP/kmsg"; echo none > "$TMP/sys/dm-7/uevent"
    PATH="$TMP/bin:$PATH" bash "$TMP/script" "$@" 2> "$TMP/err" || bad "$name: exit code"
    [ ! -s "$TMP/err" ] || bad "$name: stderr: $(head -n 1 "$TMP/err")"
    [ ! -s "$TMP/unames" ] || bad "$name: asks uname, which SUSFS can fake"
    if [ "$want" = fast ]; then
        [ ! -s "$TMP/forks" ] || bad "$name: expected the immediate exit, ran: $(sort "$TMP/forks" | uniq -c | tr -s ' \n' ' ')"
        [ "$(cat "$TMP/sys/dm-7/uevent")" = none ] || bad "$name: uevent written"
    else
        [ "$(cat "$TMP/sys/dm-7/uevent")" = add ] || bad "$name: the node was not repaired"
        grep -q 'relabelled by ueventd: dm-7' "$TMP/kmsg" || bad "$name: no repair logged"
    fi
}
# init_args <arguments in the rc> <value of ro.boot.a52sxq.k612vb>: ARGS as init expands them. Like init it refuses a
# property that is not set and has no default, or an empty one: the command is then not run at all.
init_args() {
    local a d; ARGS=()
    for a in $1; do
        if [[ "$a" =~ ^\$\{ro\.boot\.a52sxq\.k612vb(:-(.*))?\}$ ]]; then
            d="${2:-${BASH_REMATCH[2]}}"
            [ -n "$d" ] || return 1
            a="$d"
        fi
        [[ "$a" != *'$'* ]] || return 1
        ARGS+=("$a")
    done
}
mapfile -t PASSES < <(sed -n 's,^ *exec[_a-z]* u:r:apex_dm_relabel:s0 root root -- /system/bin/sh /system/bin/apex_dm_relabel *,p:,p' "$RC")
[ "${#PASSES[@]}" = 3 ] || bad "expected 3 passes in the rc file, found ${#PASSES[@]}"
FULL=("" 0 2 11 true 01 -1 "1x")
for p in "${PASSES[@]}"; do
    if init_args "${p#p:}" 1; then run fast "6.12 marker, pass '${p#p:}'" "${ARGS[@]}"; else bad "init cannot expand '${p#p:}' on 6.12"; fi
    for v in "${FULL[@]}"; do
        if init_args "${p#p:}" "$v"; then run full "marker '$v', pass '${p#p:}'" "${ARGS[@]}"
        else bad "init cannot expand '${p#p:}' when the marker is '$v': the repair would not run"; fi
    done
done
run full "no argument"
run full "empty argument" "" boot-completed

# the ROM's shell decides the same way
WD="${WORK_DIR:-}"
if [ -n "$WD" ] && [ -x "$WD/system/system/bin/sh" ] && command -v qemu-aarch64 > /dev/null; then
    S="$WD/system/system"; R="$TMP/root/system"
    mkdir -p "$R/bin/bootstrap" "$R/lib64"
    cp -L "$S/bin/bootstrap/linker64" "$R/bin/bootstrap/"; cp -L "$S/bin/linker64" "$R/bin/" 2> /dev/null || cp -L "$S/bin/bootstrap/linker64" "$R/bin/"
    cp -L "$S"/lib64/bootstrap/*.so "$R/lib64/"
    sed '/^LIST=/,$d' "$SCRIPT" > "$TMP/head"; echo 'echo full' >> "$TMP/head"
    for v in 1 "${FULL[@]}"; do
        want="full 0"; [ "$v" != 1 ] || want=" 0"
        got="$(qemu-aarch64 -L "$TMP/root" -E LD_LIBRARY_PATH=/system/lib64 "$S/bin/sh" "$TMP/head" "$v" 2> /dev/null && echo " 0" || echo " failed")"; got="${got//$'\n'/}"
        [ "$got" = "$want" ] || bad "ROM shell: marker '$v' gives '$got', want '$want'"
    done
    echo "ROM shell checked"
else
    echo "SKIPPED PART: the ROM's own shell (needs WORK_DIR and qemu-aarch64)"
fi

# SELinux: a platform domain may not open files labelled proc, so neither the script nor its rules may go there.
! grep -vE '^ *#' "$SCRIPT" | grep -q /proc/ || bad "the script opens a file in /proc"
! grep -qE '^\(allow apex_dm_relabel proc ' "$HERE/sepolicy.cil" || bad "sepolicy.cil: a rule for proc breaks a platform neverallow"

# whole boots on a model phone, and the build step
SCRIPT="$SCRIPT" RC="$RC" bash "$HERE/test/boot.sh" || FAILS=$((FAILS + 1))
bash "$HERE/test/install.sh" || FAILS=$((FAILS + 1))
[ "$FAILS" = 0 ] || { echo "apex_dm_relabel: $FAILS FAILED"; exit 1; }
echo "apex_dm_relabel: all ok"
