#!/usr/bin/env bash
# Boots of the shipped script on a model phone, called by run.sh. A bwrap sandbox puts fake /apex, /dev and /sys at their
# real paths, so the script runs unchanged, in the ROM's own mksh and toybox under qemu-aarch64 when a built work dir is
# at hand. The model: "ls -Z" shows each node's label, and ueventd relabels a node whose uevent file got "add" once its
# /dev/block/mapper link exists. "sleep" only moves the model's clock and runs what is due then, so nothing really waits.
# SCRIPT / RC = another version of the script / the rc file (to see the test fail).
set -uo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPT="$(realpath "${SCRIPT:-$HERE/apex_dm_relabel}")"
RC="${RC:-$HERE/apex_dm_relabel.rc}"
command -v bwrap > /dev/null && bwrap --ro-bind / / true 2> /dev/null || { echo "SKIPPED PART: boot scenarios (need bwrap)"; exit 0; }
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
FAILS=0
NAME=""
bad() { echo "FAIL [$NAME] $*"; FAILS=$((FAILS + 1)); }

WD="${WORK_DIR:-${OUT:+$OUT/target/a52sxq/work_dir}}"
S="$WD/system/system"
BOX=(bwrap --unshare-all --die-with-parent --ro-bind /usr /usr --symlink usr/lib /lib --symlink usr/lib64 /lib64
    --symlink usr/bin /bin --proc /proc --dev /dev --tmpfs /tmp)
mkdir "$T/stubs" "$T/hoststubs"
stub() { printf '#!/bin/bash\n%s\n' "$2" > "$T/stubs/$1"; chmod +x "$T/stubs/$1"; }
if [ -n "$WD" ] && [ -x "$S/bin/toybox" ] && command -v qemu-aarch64 > /dev/null; then
    SHELLNAME="ROM mksh + toybox"
    BOX+=(--ro-bind "$S/bin/bootstrap/linker64" /aroot/system/bin/linker64 --ro-bind "$S/bin/sh" /aroot/system/bin/sh
        --ro-bind "$S/bin/toybox" /aroot/system/bin/toybox --ro-bind "$S/lib64" /aroot/system/lib64
        --ro-bind "$(command -v qemu-aarch64)" /qemu)
    Q="/qemu -L /aroot -E LD_LIBRARY_PATH=/aroot/system/lib64/bootstrap:/aroot/system/lib64"
    SH="$Q /aroot/system/bin/sh"
    real() { echo "$Q /aroot/system/bin/toybox $1"; }
else
    SHELLNAME="host bash"
    echo "SKIPPED PART: boot scenarios ran in host bash, not the ROM's shell (needs WORK_DIR or OUT, and qemu-aarch64)"
    SH=/usr/bin/bash
    real() { echo "/usr/bin/$1"; }
fi
# the bootstrap linker warns about the missing /linkerconfig in pieces; two tools in one pipe would interleave them, so
# every tool's stderr is filtered on its own
for t in grep sed sort readlink printf; do
    stub "$t" "echo $t >> /w/forks; $(real $t) \"\$@\" 2> /tmp/e.\$\$; rc=\$?
[ ! -s /tmp/e.\$\$ ] || /usr/bin/grep -v 'linker.*ld.config' /tmp/e.\$\$ >&2; exit \$rc"
done
stub sleep 'echo sleep >> /w/forks
t=$(($(< /w/clock) + 1)); echo $t > /w/clock
[ ! -f /w/at/$t ] || . /w/at/$t'
stub ls 'echo ls >> /w/forks
[ "$1" = -Z ] || exit 2
shift; rc=0
for n; do
    d=${n#/dev/block/}
    [ -f /w/label/$d ] || { echo "ls: $n: No such file or directory" >&2; rc=1; continue; }
    if [ "$(/usr/bin/cat /sys/devices/virtual/block/$d/uevent)" = add ]; then
        echo $d >> /w/writes; : > /sys/devices/virtual/block/$d/uevent
        for l in /dev/block/mapper/*.apex; do [ "$(/usr/bin/readlink "$l")" != $n ] || echo apex_dm_device > /w/label/$d; done
    fi
    echo "u:object_r:$(< /w/label/$d):s0 $n"
done
exit $rc'
# A scenario that sits out the whole 5 s wait starts ~150 tools; under qemu that is ~15 s each. Those (slow_wait) use the
# host's grep and friends, still in the ROM's shell; the other scenarios run the ROM's toybox.
cp "$T"/stubs/{ls,sleep} "$T/hoststubs/"
for t in grep sed sort readlink printf; do
    printf '#!/bin/bash\necho %s >> /w/forks; exec /usr/bin/%s "$@"\n' "$t" "$t" > "$T/hoststubs/$t"
done
chmod +x "$T"/hoststubs/*

W=""
N=0
new() { # new <scenario>: an empty phone
    STUBS="$T/stubs"; NAME="$1"; N=$((N + 1)); W="$T/$N"
    mkdir -p "$W"/{apex,label,at,mapper,block}
    : > "$W/forks"; : > "$W/writes"; : > "$W/kmsg"; : > "$W/list"; echo 0 > "$W/clock"
}
node() { echo "$2" > "$W/label/$1"; mkdir -p "$W/block/$1"; : > "$W/block/$1/uevent"; } # node <dm-N> <label>
slow_wait() { STUBS="$T/hoststubs"; }
link() { ln -sfn "/dev/block/$1" "$W/mapper/com.android.$1.apex"; }                      # link <dm-N>
apex() { echo "  <apex-info moduleName=\"m\" modulePath=\"$1\" isActive=\"true\">" >> "$W/list"; }
dm() { apex "/dev/block/$1"; node "$1" "$2"; link "$1"; }                               # a settled APEX node
at() { echo "$2" >> "$W/at/$1"; }                                                       # at <tick> <shell>

# run <argument>...: one pass of the script. A node's sysfs directory exists only if the node does.
run() {
    [ ! -s "$W/list" ] || cp "$W/list" "$W/apex/apex-info-list.xml"
    : > "$W/forks"; : > "$W/writes"; echo 0 > "$W/clock"
    "${BOX[@]}" --bind "$W" /w --ro-bind "$STUBS" /stubs --ro-bind "$SCRIPT" /system/bin/apex_dm_relabel \
        --ro-bind "$W/apex" /apex --bind "$W/mapper" /dev/block/mapper --symlink /proc/self/fd/1 /dev/kmsg \
        --bind "$W/block" /sys/devices/virtual/block \
        --setenv PATH /stubs $SH /system/bin/apex_dm_relabel "$@" 2> "$W/err" | cat > "$W/kmsg"
    local rc="${PIPESTATUS[0]}"
    [ "$rc" = 0 ] || bad "exit $rc: $(head -n 3 "$W/err")"
    grep -v 'linker.*ld.config' "$W/err" > "$W/err2"; [ ! -s "$W/err2" ] || bad "stderr: $(head -c 600 "$W/err2")"
    [ -z "${KEEP_ERR:-}" ] || cat "$W/err2" >> "$KEEP_ERR"
}
label() { [ "$(cat "$W/label/$1")" = "$2" ] || bad "$1 is $(cat "$W/label/$1"), want $2"; }
wrote() { local got; got="$(sort -u "$W/writes" | tr '\n' ' ')"; [ "${got% }" = "$*" ] || bad "uevent written for '${got% }', want '$*'"; }
logged() { grep -q -- "$1" "$W/kmsg" || bad "kmsg lacks '$1': $(cat "$W/kmsg")"; }
quiet() { [ ! -s "$W/kmsg" ] || bad "should log nothing: $(cat "$W/kmsg")"; }
ticks() { [ "$(< "$W/clock")" -le "$1" ] || bad "waited $(< "$W/clock") x 0.1 s, want at most $1"; }

# boot <value of ro.boot.a52sxq.k612vb> <trigger>: what init does for that trigger. Only a blocking "exec" is done when
# init goes on to the next trigger, so for post-fs-data (before zygote-start) exec_background does not count.
boot() {
    local prop="$1" trigger="$2" kind args found=0
    local ref='${ro.boot.a52sxq.k612vb:-0}'
    while read -r kind args; do
        args="${args//"$ref"/${prop:-0}}"
        [[ "$args" != *'$'* ]] || { bad "init cannot expand '$args'"; continue; }
        found=1
        if [ "$trigger" = post-fs-data ] && [ "$kind" != exec ]; then continue; fi
        run $args
    done < <(awk -v on="$trigger" '$1 == "on" { a = ($2 == on); next }
        a && $1 ~ /^exec/ && / \/system\/bin\/apex_dm_relabel/ { k = $1; sub(/.* \/system\/bin\/apex_dm_relabel */, ""); print k, $0 }' "$RC")
    [ $found = 1 ] || bad "the rc file runs nothing on $trigger"
}
READY=property:apexd.status=ready
DONE=property:sys.boot_completed=1

new "normal boot: every label right"
dm dm-7 apex_dm_device; dm dm-8 apex_dm_device; apex /system/apex/com.android.art.apex; node dm-3 dm_device
boot "" post-fs-data; wrote; quiet; ticks 1; label dm-3 dm_device
boot "" "$READY"; wrote; quiet
boot "" "$DONE"; wrote; quiet

new "clean install: no APEX on a dm device"
apex /system/apex/com.android.art.apex; node dm-3 dm_device
boot "" post-fs-data; wrote; quiet; ticks 0
! grep -qx ls "$W/forks" || bad "looked at labels although there is nothing to check"

new "no apex-info-list.xml"
node dm-3 dm_device
boot "" post-fs-data; wrote; logged "no /apex/apex-info-list.xml"

new "update, 5.4: the Play-updated APEX lost its label"
dm dm-7 dm_device; dm dm-8 apex_dm_device; apex /data/apex/active/x.apex; node dm-3 dm_device
boot "" post-fs-data; label dm-7 apex_dm_device; wrote dm-7; logged "post-fs-data): relabelled by ueventd: dm-7"
label dm-3 dm_device; ticks 5
boot "" "$READY"; wrote; quiet

new "update, 6.12: same phone state, nothing runs"
dm dm-7 dm_device
boot 1 post-fs-data; boot 1 "$READY"; boot 1 "$DONE"; wrote; quiet; label dm-7 dm_device
[ ! -s "$W/forks" ] || bad "ran commands on 6.12: $(sort "$W/forks" | uniq -c | tr -s ' \n' ' ')"

new "two nodes lost their label"
dm dm-7 dm_device; dm dm-12 dm_device
boot "" post-fs-data; label dm-7 apex_dm_device; label dm-12 apex_dm_device; wrote dm-12 dm-7

new "dm device appears late, within the wait"
apex /dev/block/dm-7; node dm-7 dm_device; at 3 "/usr/bin/ln -sfn /dev/block/dm-7 /w/mapper/com.android.dm-7.apex"
boot "" post-fs-data; label dm-7 apex_dm_device; wrote dm-7
! grep -q WARNING "$W/kmsg" || bad "warned although the link came in time"

new "label goes wrong after the first clean check"
dm dm-7 apex_dm_device; at 1 "echo dm_device > /w/label/dm-7"
boot "" post-fs-data; label dm-7 apex_dm_device; wrote dm-7

new "ueventd too late for the first pass: the apexd-ready pass repairs"
slow_wait
apex /dev/block/dm-7; node dm-7 dm_device
boot "" post-fs-data; label dm-7 dm_device; logged "WARNING: no /dev/block/mapper link.* for:/dev/block/dm-7 "
logged "still not apex_dm_device:/dev/block/dm-7"; ticks 75
link dm-7
boot "" "$READY"; label dm-7 apex_dm_device; logged "apexd-ready): relabelled by ueventd: dm-7"

new "relabelled late: the boot-completed pass repairs"
dm dm-7 dm_device
boot "" "$DONE"; label dm-7 apex_dm_device; logged "boot-completed): relabelled by ueventd: dm-7"

new "device missing, next to a broken one"
slow_wait
apex /dev/block/dm-9; dm dm-7 dm_device
boot "" post-fs-data; label dm-7 apex_dm_device; wrote dm-7; logged "WARNING: no /dev/block/mapper link.* for:/dev/block/dm-9 "; ticks 75

new "dm-1 has no link; the link of dm-12 is not its link"
slow_wait
apex /dev/block/dm-1; node dm-1 apex_dm_device; dm dm-12 apex_dm_device
boot "" post-fs-data; wrote; logged "WARNING: no /dev/block/mapper link after .* for:/dev/block/dm-1 -"

[ "$FAILS" = 0 ] || { echo "apex_dm_relabel boot: $FAILS FAILED ($SHELLNAME)"; exit 1; }
echo "apex_dm_relabel boot: $N scenarios ok ($SHELLNAME)"
