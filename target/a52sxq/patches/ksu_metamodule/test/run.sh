#!/usr/bin/env bash
# Host test of metamod (the KernelSU metamodule boot hook): every scenario runs the real script against a
# fake root (METAMOD_ROOT: /data/adb), properties in a file (METAMOD_PROPFILE) and a fake ksud that behaves like ksud
# 4.2's `module install` (modules_update/<id>, modules/<id>/module.prop + update, /data/adb/metamodule link for a
# metamodule) or fails half-way. Nothing here is shipped.
# Usage: run.sh [-v]   (-v: print the script's log of every run). METAMOD_TEST_SH=<shell> runs it with another
# shell (the phone runs /system/bin/sh = mksh).
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$HERE/../metamod"
REALZIP="$HERE/../meta-overlayfs-13105-1.3.1-r5.zip"
# the current build's versionCode and the ROM build shipped before it (9.3.89-9.3.119)
VC=13105
PREV_VC=13104
SH="${METAMOD_TEST_SH:-bash}"
VERBOSE=false
[ "${1:-}" = -v ] && VERBOSE=true
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0
FAIL=0

ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL [$CASE]: $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: expected '$3', got '$2'"; }
yes_() { [ -e "$2" ] || [ -L "$2" ] && ok || bad "$1: $2 missing"; }
no_() { [ -e "$2" ] || [ -L "$2" ] && bad "$1: $2 exists" || ok; }
prop() { awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2) } END { print v }' "$T/props"; }
calls() { [ -f "$T/ksud.calls" ] && wc -l < "$T/ksud.calls" | tr -d ' ' || echo 0; }
umountadds() { [ -f "$T/umountadd.calls" ] && wc -l < "$T/umountadd.calls" | tr -d ' ' || echo 0; }
notifies() { [ -f "$T/notify.calls" ] && wc -l < "$T/notify.calls" | tr -d ' ' || echo 0; }

# fake ksud: `module install <zip>` like ksud 4.2 (install_module_to_system). FAKE_KSUD_FAIL=1: dies after the
# extraction, before module.prop / the link (an installer script that aborted).
cat > "$T/ksud" << 'EOF'
#!/usr/bin/env bash
echo "$*" >> "$KT/ksud.calls"
[ "$1 $2" = "module install" ] || exit 2
ADB="$METAMOD_ROOT/data/adb"
id="$(unzip -p "$3" module.prop | sed -n 's/^id=//p')"
mkdir -p "$ADB/modules_update/$id" || exit 1
(cd "$ADB/modules_update/$id" && unzip -q -o "$3") || exit 1
[ -n "${FAKE_KSUD_FAIL:-}" ] && { echo "! Failed to install module script"; exit 1; }
# FAKE_KSUD_IMG=1: the metamodule's customize.sh made its modules image (not mounted: no mnt/, METAMOD_FAKEIMG)
[ -n "${FAKE_KSUD_IMG:-}" ] && : > "$ADB/modules_update/$id/modules.img"
mkdir -p "$ADB/modules/$id"
cp "$ADB/modules_update/$id/module.prop" "$ADB/modules/$id/module.prop"
touch "$ADB/modules/$id/update"
if grep -q -x 'metamodule=1' "$ADB/modules_update/$id/module.prop"; then
    rm -rf "$ADB/metamodule"
    ln -s "$ADB/modules/$id" "$ADB/metamodule"
fi
echo "- Module installed successfully!"
EOF
chmod 755 "$T/ksud"

# recorders for register_module_umounts' kernel actions (METAMOD_UMOUNT_ADD / METAMOD_NOTIFY_MOUNTED): each appends,
# so the test can see which mount points went on the per-app umount list and that the kernel was notified;
# METAMOD_UMOUNT_LIST prints $KT/umountlist (the kernel's list as JSON, none: [])
cat > "$T/umountadd-rec" << 'EOF'
#!/usr/bin/env bash
echo "$*" >> "$KT/umountadd.calls"
EOF
cat > "$T/notify-rec" << 'EOF'
#!/usr/bin/env bash
echo notified >> "$KT/notify.calls"
EOF
cat > "$T/umountlist-rec" << 'EOF'
#!/usr/bin/env bash
cat "$KT/umountlist" 2> /dev/null || echo '[]'
EOF
chmod 755 "$T/umountadd-rec" "$T/notify-rec" "$T/umountlist-rec"

# a fresh device: KernelSU (ksud), no modules, no metamodule
device() {
    rm -rf "$T/root" "$T/props" "$T/ksud.calls" "$T/kmsg" "$T/mountinfo" "$T/umountlist" "$T/mount.calls"
    R="$T/root"
    ADB="$R/data/adb"
    mkdir -p "$ADB/modules" "$ADB/modules_update" "$ADB/ksu/bin"
    cp "$T/ksud" "$ADB/ksud"
    : > "$T/props"
}

# a module: <dir modules|modules_update> <id> [metamodule value]
module() {
    mkdir -p "$ADB/$1/$2/system/etc"
    printf 'id=%s\nname=%s\nversion=1\nversionCode=1\n' "$2" "$2" > "$ADB/$1/$2/module.prop"
    [ -n "${3:-}" ] && echo "metamodule=$3" >> "$ADB/$1/$2/module.prop"
    echo "file of $2" > "$ADB/$1/$2/system/etc/$2.txt"
}

# an installed meta-overlayfs metamodule with versionCode <vc> (the unmodified 1.3.1 is 13100)
meta_installed() {
    mkdir -p "$ADB/modules/meta-overlayfs"
    printf 'id=meta-overlayfs\nmetamodule=1\nname=OverlayFS MetaModule\nversion=x\nversionCode=%s\n' "$1" \
        > "$ADB/modules/meta-overlayfs/module.prop"
    echo "old metamount" > "$ADB/modules/meta-overlayfs/metamount.sh"
    ln -s "$ADB/modules/meta-overlayfs" "$ADB/metamodule"
}

# the phone's next boot: ksud's post-fs-data moves modules_update/<id> over modules/<id> and prunes "remove"
next_boot() {
    for u in "$ADB"/modules_update/*; do
        [ -d "$u" ] || continue
        rm -rf "$ADB/modules/${u##*/}"
        mv "$u" "$ADB/modules/${u##*/}"
    done
    for m in "$ADB"/modules/*; do
        [ -f "$m/remove" ] || continue
        if grep -q -x 'metamodule=1' "$m/module.prop" && [ -L "$ADB/metamodule" ]; then rm -f "$ADB/metamodule"; fi
        rm -rf "$m"
    done
    rm -f "$ADB/modules/"*/update 2> /dev/null
    sed -i '/^sys\./d' "$T/props"
}

run() {
    : > "$T/kmsg"
    rm -f "$T/umountadd.calls" "$T/notify.calls"
    [ -f "$T/mountinfo" ] || : > "$T/mountinfo"
    env METAMOD_ROOT="$R" METAMOD_PROPFILE="$T/props" METAMOD_KMSG="$T/kmsg" METAMOD_ZIP="${ZIP:-$REALZIP}" \
        METAMOD_NOMAGISK="${NOMAGISK-1}" METAMOD_BUSYBOX="${BBOX-}" METAMOD_FAKEIMG=1 \
        METAMOD_GPU_DRIVER="${GPU:-$T/none/gpudrv}" KT="$T" PATH="${XPATH:-$PATH}" \
        METAMOD_UMOUNT_ADD="$T/umountadd-rec" METAMOD_NOTIFY_MOUNTED="$T/notify-rec" METAMOD_UMOUNT_LIST="$T/umountlist-rec" \
        METAMOD_MOUNTINFO="$T/mountinfo" \
        METAMOD_CONTEXT="${CONTEXT-u:r:ksu:s0}" \
        "$SH" "$SCRIPT" "$@"
    local rc=$?
    if $VERBOSE; then sed "s/^/    [$CASE] /" "$T/kmsg"; fi
    return $rc
}

tree_sum() { (cd "$1" && find . -type f -exec sha1sum {} + | LC_ALL=C sort | sha1sum); }

# ---------------------------------------------------------------------------------------------------------------
# what the last import did, with the ids
imported() { [ -z "$(prop sys.metamod_import)" ] || cat "$ADB/.metamod_import"; }

CASE="gate: KernelSU"
device
run gate
eq gate "$(prop sys.metamod_gate)" ksu

# Settings may not list /data/adb/modules: the report's module count is what the gate counted. Unsure is unknown, not 0.
CASE="module count"
device
module modules one; module modules two
touch "$ADB/modules/two/disable"
mkdir -p "$ADB/modules/placeholder" "$ADB/modules/.rw"
module modules_update staged
run gate
eq count "$(prop sys.module_count)" 2
module modules three
run apply
eq "count after apply installed the metamodule" "$(prop sys.module_count)" 4
ln -s "$ADB/modules/one" "$ADB/modules/linked"
run gate
eq "a link in the directory" "$(prop sys.module_count)" unknown
device
rm -rf "$ADB/modules"
run gate
eq "no directory" "$(prop sys.module_count)" unknown
device
mkdir -p "$ADB/modules"
run gate
eq "no modules" "$(prop sys.module_count)" 0

CASE="gate: no ksud (Magisk / stock)"
device
rm -f "$ADB/ksud"
run gate
eq gate "$(prop sys.metamod_gate)" none
eq "count without KernelSU" "$(prop sys.module_count)" ""

CASE="gate: not in KernelSU's domain"
device
CONTEXT=u:r:metamod:s0 run gate
eq gate "$(prop sys.metamod_gate)" none

# 9.3.230: the gate ran in a confined domain that the SUSFS kernel does not let see /data/adb/ksud, so it said "none"
# on every boot of the default kernel. It must start in the domain whose existence is the proof, and reset first.
CASE="gate: init service"
rc="$(sed -n "/^cat > \"\$RC\" << 'EOF'/,/^EOF/p" "$HERE/../customize.sh")"
eq label "$(awk '/^service metamod_gate /{f=1} f&&/seclabel/{print $2; exit}' <<< "$rc")" u:r:ksu:s0
eq reset "$(awk '/^on property:sys.boot_completed=1$/{f=1} f&&/setprop sys.metamod_gate none/{print "reset"} f&&/start metamod_gate/{print "start"; exit}' <<< "$rc" | tr '\n' ' ')" "reset start "

CASE="gate: turned off (apply still runs: the metamodule part is off, the GPU driver guard script is not)"
device
echo "persist.sys.metamodule=0" >> "$T/props"
run gate
eq gate "$(prop sys.metamod_gate)" ksu

CASE="fresh KernelSU: installs, mounted from the next boot"
device
module modules plain_mod
before="$(tree_sum "$ADB/modules/plain_mod")"
run apply
eq status "$(prop sys.metamod)" installed
eq "ksud calls" "$(calls)" 1
eq "ksud args" "$(cat "$T/ksud.calls")" "module install $REALZIP"
yes_ link "$ADB/metamodule"
eq "link target" "$(readlink "$ADB/metamodule")" "$ADB/modules/meta-overlayfs"
# completed at once (nothing pending: ksud would block every other module install until a reboot)
yes_ "in place" "$ADB/modules/meta-overlayfs/metamount.sh"
no_ "nothing staged" "$ADB/modules_update/meta-overlayfs"
no_ "no update marker" "$ADB/modules/meta-overlayfs/update"
eq seen "$(cat "$ADB/.metamod_seen")" meta-overlayfs
no_ tries "$ADB/.metamod_tries"
no_ optout "$ADB/.metamod_optout"
eq "other module untouched" "$(tree_sum "$ADB/modules/plain_mod")" "$before"
grep -q "installed" "$ADB/.metamod.log" && ok || bad "log"
# same boot again (property retrigger): nothing new
run apply
eq "status again" "$(prop sys.metamod)" active
eq "no second install" "$(calls)" 1
next_boot
run apply
eq "next boot" "$(prop sys.metamod)" active
eq "still one install" "$(calls)" 1
yes_ moved "$ADB/modules/meta-overlayfs/metamount.sh"

CASE="user uninstalls our metamodule: opt-out, never again"
touch "$ADB/modules/meta-overlayfs/remove"
run apply
eq "pending removal still counts" "$(prop sys.metamod)" active
next_boot
no_ gone "$ADB/modules/meta-overlayfs"
run apply
eq status "$(prop sys.metamod)" optout
yes_ optout "$ADB/.metamod_optout"
eq "optout reason" "$(cat "$ADB/.metamod_optout")" "removed meta-overlayfs"
eq "no reinstall" "$(calls)" 1
next_boot
run apply
eq "later boot" "$(prop sys.metamod)" optout
eq "still no reinstall" "$(calls)" 1

CASE="re-arm with persist.sys.metamodule=1"
echo "persist.sys.metamodule=1" >> "$T/props"
run apply
eq status "$(prop sys.metamod)" installed
eq "installed again" "$(calls)" 2
eq "prop back to automatic (explicit auto, never empty)" "$(prop persist.sys.metamodule)" auto
no_ optout "$ADB/.metamod_optout"
# "auto" is not a re-arm: the next boot does not re-arm (markers kept) and leaves it as it is
next_boot
run apply
grep -q "re-armed" "$ADB/.metamod.log" && bad "auto re-armed again" || ok
yes_ "auto: seen marker kept" "$ADB/.metamod_seen"
eq "auto stays" "$(prop persist.sys.metamodule)" auto

CASE="user's own metamodule (link): never touched"
device
module modules mountify 1
ln -s "$ADB/modules/mountify" "$ADB/metamodule"
before="$(tree_sum "$ADB/modules/mountify")"
run apply
eq status "$(prop sys.metamod)" other:mountify
eq "no install" "$(calls)" 0
eq seen "$(cat "$ADB/.metamod_seen")" mountify
eq "untouched" "$(tree_sum "$ADB/modules/mountify")" "$before"
eq "link untouched" "$(readlink "$ADB/metamodule")" "$ADB/modules/mountify"

CASE="switching metamodules: the boot in between stands down"
touch "$ADB/modules/mountify/remove"
next_boot
run apply
eq status "$(prop sys.metamod)" optout
eq "optout reason" "$(cat "$ADB/.metamod_optout")" "removed mountify"
eq "no install" "$(calls)" 0
module modules_update meta-hybrid 1
ln -s "$ADB/modules/meta-hybrid" "$ADB/metamodule"
mkdir -p "$ADB/modules/meta-hybrid" && cp "$ADB/modules_update/meta-hybrid/module.prop" "$ADB/modules/meta-hybrid/"
run apply
eq "new one" "$(prop sys.metamod)" other:meta-hybrid
eq "no install" "$(calls)" 0

CASE="metamodule without the link (metamodule=TRUE in modules_update)"
device
module modules_update meta-x " TRUE"
run apply
eq status "$(prop sys.metamod)" other:meta-x
eq "no install" "$(calls)" 0

CASE="disabled metamodule still counts"
device
module modules meta-mm 1
touch "$ADB/modules/meta-mm/disable"
run apply
eq status "$(prop sys.metamod)" other:meta-mm
eq "no install" "$(calls)" 0

CASE="metamodule=0 is a regular module"
device
module modules notmeta 0
run apply
eq status "$(prop sys.metamod)" installed
eq "installed" "$(calls)" 1

CASE="dangling /data/adb/metamodule link (like ksud: no metamodule)"
device
ln -s "$ADB/modules/vanished" "$ADB/metamodule"
run apply
eq status "$(prop sys.metamod)" installed
eq "link replaced by ksud" "$(readlink "$ADB/metamodule")" "$ADB/modules/meta-overlayfs"

CASE="plain directory at /data/adb/metamodule"
device
mkdir -p "$ADB/metamodule"
run apply
eq status "$(prop sys.metamod)" other:metamodule
eq "no install" "$(calls)" 0

CASE="turned off"
device
echo "persist.sys.metamodule=0" >> "$T/props"
run apply
eq status "$(prop sys.metamod)" off
eq "no install" "$(calls)" 0
no_ seen "$ADB/.metamod_seen"

CASE="no KernelSU"
device
rm -f "$ADB/ksud"
run apply
eq status "$(prop sys.metamod)" none
eq "no install" "$(calls)" 0

CASE="unmodified meta-overlayfs 1.3.1 installed: updated in place to the ROM build, nothing pending"
device
meta_installed 13100
m="$ADB/modules/meta-overlayfs"
echo image > "$m/modules.img"; mkdir -p "$m/mnt/plain_mod"; echo f > "$m/mnt/plain_mod/f"
echo oldbin > "$m/meta-overlayfs"; chmod 755 "$m/meta-overlayfs" "$m/metamount.sh"
module modules plain_mod
before="$(tree_sum "$ADB/modules/plain_mod")"
run apply
eq status "$(prop sys.metamod)" updated
eq "no ksud install" "$(calls)" 0
for f in metainstall.sh metamount.sh module.prop CHANGES.txt metauninstall.sh post-mount.sh uninstall.sh; do
    unzip -p "$REALZIP" "$f" | cmp -s - "$m/$f" && ok || bad "$f is not the zip's"
done
unzip -p "$REALZIP" meta-overlayfs-aarch64 | cmp -s - "$m/meta-overlayfs" && ok || bad "binary not the zip's aarch64 one"
eq "binary mode" "$(stat -c %a "$m/meta-overlayfs")" 755
eq "script mode kept" "$(stat -c %a "$m/metamount.sh")" 755
no_ "no customize.sh" "$m/customize.sh"
no_ "no arch binaries" "$m/meta-overlayfs-aarch64"
eq "image untouched" "$(cat "$m/modules.img")" image
eq "image content untouched" "$(cat "$m/mnt/plain_mod/f")" f
no_ "nothing staged" "$ADB/modules_update/meta-overlayfs"
no_ "no update marker" "$m/update"
no_ "no temp" "$ADB/.metamod.tmp"
eq "link kept" "$(readlink "$ADB/metamodule")" "$m"
eq "other module untouched" "$(tree_sum "$ADB/modules/plain_mod")" "$before"
grep -q "updated from 13100 to $VC in place" "$ADB/.metamod.log" && ok || bad "log"
run apply
eq "same boot again" "$(prop sys.metamod)" active
next_boot
run apply
eq "next boot" "$(prop sys.metamod)" active
eq "ROM build in place" "$(sed -n 's/^versionCode=//p' "$ADB/modules/meta-overlayfs/module.prop")" "$VC"
eq "never a ksud install" "$(calls)" 0

CASE="previous ROM build (13104) installed: updated in place, post-mount.sh replaced, old change log removed"
device
meta_installed "$PREV_VC"
m="$ADB/modules/meta-overlayfs"
# the 13101 install: the current zip's files but its own module.prop and the upstream post-mount.sh
for f in metainstall.sh metamount.sh metauninstall.sh uninstall.sh; do unzip -p "$REALZIP" "$f" > "$m/$f"; done
printf '#!/system/bin/sh\n\nksud kernel nuke-ext4-sysfs /data/adb/modules/meta-overlayfs/mnt\n' > "$m/post-mount.sh"
echo "old change log" > "$m/K""4_CHANGES.txt"
unzip -p "$REALZIP" meta-overlayfs-aarch64 > "$m/meta-overlayfs"
chmod 755 "$m/meta-overlayfs" "$m/metamount.sh" "$m/metainstall.sh"
chmod 700 "$m/post-mount.sh"
echo image > "$m/modules.img"; mkdir -p "$m/mnt/plain_mod/system"; echo f > "$m/mnt/plain_mod/system/f"
mkdir -p "$ADB/modules/plain_mod/system" && printf 'id=plain_mod\n' > "$ADB/modules/plain_mod/module.prop"
before="$(tree_sum "$ADB/modules/plain_mod")"
untouched="$(cd "$m" && sha1sum metainstall.sh metamount.sh metauninstall.sh uninstall.sh meta-overlayfs)"
run apply
eq status "$(prop sys.metamod)" updated
eq "no ksud install" "$(calls)" 0
for f in metainstall.sh metamount.sh module.prop CHANGES.txt metauninstall.sh post-mount.sh uninstall.sh; do
    unzip -p "$REALZIP" "$f" | cmp -s - "$m/$f" && ok || bad "$f is not the zip's"
done
eq "unchanged files untouched" "$(cd "$m" && sha1sum metainstall.sh metamount.sh metauninstall.sh uninstall.sh meta-overlayfs)" "$untouched"
eq "post-mount.sh mode kept" "$(stat -c %a "$m/post-mount.sh")" 700
grep -q "notify-module-mounted" "$m/post-mount.sh" && ok || bad "new post-mount.sh not in place"
eq "image untouched" "$(cat "$m/modules.img")" image
eq "image content untouched" "$(cat "$m/mnt/plain_mod/system/f")" f
no_ "nothing staged" "$ADB/modules_update/meta-overlayfs"
no_ "no update marker" "$m/update"
no_ "no temp files" "$m/post-mount.sh.new"
no_ "old change log removed" "$m/K""4_CHANGES.txt"
no_ "no temp" "$ADB/.metamod.tmp"
eq "link kept" "$(readlink "$ADB/metamodule")" "$m"
eq "other module untouched" "$(tree_sum "$ADB/modules/plain_mod")" "$before"
grep -q "updated from $PREV_VC to $VC in place" "$ADB/.metamod.log" && ok || bad "log"
# this boot ran the old post-mount.sh: the boot_completed fallback registers the image
eq "fallback registers on the update boot" "$(umountadds)" 1
eq "fallback notifies" "$(notifies)" 1
next_boot
run apply
eq "next boot" "$(prop sys.metamod)" active
eq "versionCode" "$(sed -n 's/^versionCode=//p' "$ADB/modules/meta-overlayfs/module.prop")" "$VC"

CASE="in-place update: each file is on the storage before it replaces the old one (power loss)"
device
meta_installed "$PREV_VC"
mkdir -p "$T/rec"
printf '#!/bin/bash\necho "fsync $1" >> "%s"\n' "$T/order" > "$T/rec/fsync"
printf '#!/bin/bash\necho "mv ${*: -2:1}" >> "%s"\nexec /usr/bin/mv "$@"\n' "$T/order" > "$T/rec/mv"
chmod 755 "$T/rec/fsync" "$T/rec/mv"
: > "$T/order"
XPATH="$T/rec:$PATH" run apply
eq "status" "$(prop sys.metamod)" updated
renamed="$(grep -c '^mv .*[.]new$' "$T/order")"
[ "$renamed" -gt 1 ] && ok || bad "only $renamed files replaced"
eq "replaced without fsync" "$(awk '$1 == "fsync" { s[$2] = 1 } $1 == "mv" && $2 ~ /[.]new$/ && !s[$2]' "$T/order")" ""

CASE="newer meta-overlayfs (the user's own update): left alone"
device
meta_installed 13200
run apply
eq status "$(prop sys.metamod)" active
eq "no install" "$(calls)" 0

CASE="old meta-overlayfs disabled / marked for removal / update pending: not updated"
for mark in disable remove pending; do
    device
    meta_installed 13100
    if [ $mark = pending ]; then mkdir -p "$ADB/modules_update/meta-overlayfs"; else touch "$ADB/modules/meta-overlayfs/$mark"; fi
    run apply
    eq "$mark status" "$(prop sys.metamod)" active
    eq "$mark no install" "$(calls)" 0
done

CASE="in-place update fails (module directory not writable): the installed one stays, at most 3 tries"
device
meta_installed 13100
chmod 555 "$ADB/modules/meta-overlayfs"
before="$(tree_sum "$ADB/modules/meta-overlayfs")"
for i in 1 2 3; do
    run apply
    eq "status $i" "$(prop sys.metamod)" active
    eq "tries $i" "$(cat "$ADB/.metamod_tries")" "$i"
    eq "installed untouched $i" "$(tree_sum "$ADB/modules/meta-overlayfs")" "$before"
    no_ "no temp $i" "$ADB/.metamod.tmp"
    next_boot
done
run apply
eq "4th boot" "$(prop sys.metamod)" active
grep -q "failed 3 times" "$ADB/.metamod.log" && ok || bad "not tried a 4th time"
chmod 755 "$ADB/modules/meta-overlayfs"

CASE="update: zip not the pinned build"
device
meta_installed 13100
cp "$REALZIP" "$T/other.zip" && printf 'x' >> "$T/other.zip"
ZIP="$T/other.zip" run apply
eq status "$(prop sys.metamod)" active
eq "no install" "$(calls)" 0

CASE="Magisk in PATH"
device
mkdir -p "$T/mbin" && printf '#!/bin/sh\n' > "$T/mbin/magisk" && chmod 755 "$T/mbin/magisk"
NOMAGISK="" XPATH="$T/mbin:$PATH" run apply
eq status "$(prop sys.metamod)" magisk
eq "no install" "$(calls)" 0

CASE="safe mode"
device
echo "persist.sys.safemode=1" >> "$T/props"
run apply
eq status "$(prop sys.metamod)" safemode
eq "no install" "$(calls)" 0

CASE="zip not the pinned build"
device
cp "$REALZIP" "$T/other.zip" && printf 'x' >> "$T/other.zip"
ZIP="$T/other.zip" run apply
eq status "$(prop sys.metamod)" failed
eq "no install" "$(calls)" 0
ZIP="$T/missing.zip" run apply
eq "missing zip" "$(prop sys.metamod)" failed
eq "no install" "$(calls)" 0

CASE="a non-metamodule module named meta-overlayfs"
device
module modules meta-overlayfs
run apply
eq status "$(prop sys.metamod)" conflict
eq "no install" "$(calls)" 0

CASE="ksud install fails: cleaned up, at most 3 tries"
device
module modules plain_mod
before="$(tree_sum "$ADB/modules")"
for i in 1 2 3; do
    FAKE_KSUD_FAIL=1 run apply
    eq "status $i" "$(prop sys.metamod)" failed
    eq "calls $i" "$(calls)" "$i"
    no_ "staged $i" "$ADB/modules_update/meta-overlayfs"
    no_ "link $i" "$ADB/metamodule"
    eq "tries $i" "$(cat "$ADB/.metamod_tries")" "$i"
    next_boot
done
eq "modules untouched" "$(tree_sum "$ADB/modules")" "$before"
FAKE_KSUD_FAIL=1 run apply
eq "4th boot" "$(prop sys.metamod)" failed
eq "not tried a 4th time" "$(calls)" 3
echo "persist.sys.metamodule=1" >> "$T/props"
run apply
eq "re-armed retry" "$(prop sys.metamod)" installed
eq "retried" "$(calls)" 4
no_ tries "$ADB/.metamod_tries"

# --- modules installed before the metamodule: imported into the image ------------------------------------------
# an installed ROM meta-overlayfs with its image (a directory here, METAMOD_FAKEIMG) and the mount script
meta_with_image() {
    meta_installed "${1:-$VC}"
    if [ "${1:-$VC}" = "$VC" ]; then
        for f in metainstall.sh metamount.sh module.prop CHANGES.txt metauninstall.sh post-mount.sh uninstall.sh; do
            unzip -p "$REALZIP" "$f" > "$ADB/modules/meta-overlayfs/$f"
        done
        unzip -p "$REALZIP" meta-overlayfs-aarch64 > "$ADB/modules/meta-overlayfs/meta-overlayfs"
    fi
    : > "$ADB/modules/meta-overlayfs/modules.img"
    mkdir -p "$ADB/modules/meta-overlayfs/mnt"
    MNT="$ADB/modules/meta-overlayfs/mnt"
}
# an Adreno driver module (<lib dir under the module>, e.g. vendor/lib64)
gpu_mod() {
    mkdir -p "$ADB/modules/$1/$2/egl"
    printf 'id=%s\nname=%s\nversionCode=1\n' "$1" "$1" > "$ADB/modules/$1/module.prop"
    echo gles > "$ADB/modules/$1/$2/egl/libGLESv2_adreno.so"
    mkdir -p "$ADB/modules/$1/system"
}

CASE="import: a module installed before the metamodule is copied into the image"
device
meta_with_image
module modules plain_mod
mkdir -p "$ADB/modules/plain_mod/vendor/etc" "$ADB/modules/plain_mod/product/app"
echo v > "$ADB/modules/plain_mod/vendor/etc/v.conf"; echo p > "$ADB/modules/plain_mod/product/app/p.apk"
ln -s ../vendor "$ADB/modules/plain_mod/system/vendor"
echo "#!/system/bin/sh" > "$ADB/modules/plain_mod/service.sh"
before="$(tree_sum "$ADB/modules/plain_mod")"
run apply
eq status "$(prop sys.metamod)" active
eq import "$(imported)" plain_mod
eq "system copied" "$(cat "$MNT/plain_mod/system/etc/plain_mod.txt")" "file of plain_mod"
eq "vendor copied" "$(cat "$MNT/plain_mod/vendor/etc/v.conf")" v
eq "product copied" "$(cat "$MNT/plain_mod/product/app/p.apk")" p
eq "system/vendor link kept" "$(readlink "$MNT/plain_mod/system/vendor")" ../vendor
no_ "only partition directories" "$MNT/plain_mod/service.sh"
no_ "no module.prop in the image" "$MNT/plain_mod/module.prop"
no_ "no temp" "$MNT/.import.plain_mod"
eq "module untouched" "$(tree_sum "$ADB/modules/plain_mod")" "$before"
eq "no ksud call" "$(calls)" 0
grep -q "import: plain_mod (installed before the metamodule) copied" "$ADB/.metamod.log" && ok || bad "log"
img="$(tree_sum "$MNT")"
run apply
eq "idempotent: nothing more" "$(imported)" none
eq "idempotent: image unchanged" "$(tree_sum "$MNT")" "$img"
next_boot
run apply
eq "next boot: nothing more" "$(imported)" none

CASE="import: a module already in the image is never touched"
device
meta_with_image
module modules plain_mod
mkdir -p "$MNT/plain_mod/system/etc" && echo "metainstall copy" > "$MNT/plain_mod/system/etc/plain_mod.txt"
run apply
eq import "$(imported)" none
eq "copy untouched" "$(cat "$MNT/plain_mod/system/etc/plain_mod.txt")" "metainstall copy"

CASE="import: modules metainstall.sh would not copy are skipped"
device
meta_with_image
for x in disabled removed skipmount pending; do module modules "m_$x"; done
touch "$ADB/modules/m_disabled/disable" "$ADB/modules/m_removed/remove" "$ADB/modules/m_skipmount/skip_mount"
touch "$ADB/modules/m_pending/update"; module modules_update m_pending
module modules nosys && rm -rf "$ADB/modules/nosys/system" && mkdir -p "$ADB/modules/nosys/vendor/etc"
module modules otherid && mv "$ADB/modules/otherid" "$ADB/modules/_bad"
module modules noprop && rm -f "$ADB/modules/noprop/module.prop"
gpu_mod gpu64 vendor/lib64
gpu_mod gpu32sys system/vendor/lib
module modules keep
run apply
eq "only the plain one" "$(imported)" keep
for x in m_disabled m_removed m_skipmount m_pending nosys _bad noprop gpu64 gpu32sys meta-overlayfs; do
    no_ "$x not imported" "$MNT/$x"
done
yes_ "keep imported" "$MNT/keep/system/etc/keep.txt"
# enabled later: imported on that boot, mounted from the next
rm -f "$ADB/modules/m_disabled/disable"
run apply
eq "re-enabled module" "$(imported)" m_disabled

CASE="import: system/vendor left inside system/ (Mountify / Magic Mount layout) is moved out like KernelSU's installer"
device
meta_with_image
mkdir -p "$R/vendor/etc" "$R/system"
ln -s ../product "$R/system_ext"   # a partition that is a link: left inside system/
module modules mfy_mod
mkdir -p "$ADB/modules/mfy_mod/system/vendor/etc" "$ADB/modules/mfy_mod/system/system_ext/etc"
ln -s ./system/vendor "$ADB/modules/mfy_mod/vendor"   # what Mountify's metainstall.sh adds
echo x > "$ADB/modules/mfy_mod/system/vendor/etc/x.conf"
echo y > "$ADB/modules/mfy_mod/system/system_ext/etc/y.conf"
before="$(tree_sum "$ADB/modules/mfy_mod")"
run apply
eq import "$(imported)" mfy_mod
eq "moved to vendor/" "$(cat "$MNT/mfy_mod/vendor/etc/x.conf")" x
eq "link left in system/" "$(readlink "$MNT/mfy_mod/system/vendor")" ../vendor
[ -d "$MNT/mfy_mod/vendor" ] && [ ! -L "$MNT/mfy_mod/vendor" ] && ok || bad "Mountify's vendor link not replaced by the directory"
eq "system_ext (a link on the device) stays" "$(cat "$MNT/mfy_mod/system/system_ext/etc/y.conf")" y
eq "module untouched" "$(tree_sum "$ADB/modules/mfy_mod")" "$before"

CASE="import: failed copy - nothing half-done, not retried until reinstalled"
device
meta_with_image
mkdir -p "$R/vendor"
module modules both_mod
mkdir -p "$ADB/modules/both_mod/system/vendor/etc" "$ADB/modules/both_mod/vendor/etc"
module modules ok_mod
run apply
eq import "$(imported)" "ok_mod; failed: both_mod"
no_ "not imported" "$MNT/both_mod"
no_ "no temp" "$MNT/.import.both_mod"
yes_ "the other one is" "$MNT/ok_mod/system"
run apply
eq "not retried" "$(imported)" "failed: both_mod"
grep -c "both_mod" "$ADB/.metamod_import_failed" | grep -q -x 1 && ok || bad "recorded once"
rm -rf "$ADB/modules/both_mod/vendor"
cp -a "$ADB/modules/both_mod" "$ADB/modules/both_mod.new" && rm -rf "$ADB/modules/both_mod" && mv "$ADB/modules/both_mod.new" "$ADB/modules/both_mod"
run apply
eq "reinstalled: retried" "$(imported)" both_mod
if [ "$(id -u)" != 0 ]; then
    module modules unreadable && chmod 000 "$ADB/modules/unreadable/system/etc/unreadable.txt"
    run apply 2> /dev/null
    eq "unreadable file" "$(imported)" "failed: unreadable"
    no_ "no temp" "$MNT/.import.unreadable"
    no_ "not imported" "$MNT/unreadable"
    chmod 644 "$ADB/modules/unreadable/system/etc/unreadable.txt"
fi

CASE="import: a leftover temp copy of an interrupted run is removed and redone"
device
meta_with_image
module modules plain_mod
mkdir -p "$MNT/.import.plain_mod/system" && echo half > "$MNT/.import.plain_mod/system/half"
run apply
eq import "$(imported)" plain_mod
no_ "temp gone" "$MNT/.import.plain_mod"
no_ "half file not in the copy" "$MNT/plain_mod/system/half"

CASE="import: not while meta-overlayfs is disabled / marked for removal / pending, or without its image"
for mark in disable remove pending noimage; do
    device
    meta_with_image
    module modules plain_mod
    case $mark in
        pending) mkdir -p "$ADB/modules_update/meta-overlayfs" ;;
        noimage) rm -f "$ADB/modules/meta-overlayfs/modules.img" ;;
        *) touch "$ADB/modules/meta-overlayfs/$mark" ;;
    esac
    run apply
    no_ "$mark: not imported" "$MNT/plain_mod"
done

# causes <n> <text>: the helper of cause_line wrote exactly n lines, and the text is in one of them
helper() { mkdir -p "$T/root/system/etc"; cp "$HERE/../../cause_line/k4cause.sh" "$T/root/system/etc/"; : > "$T/causes"; export K4CAUSE_OUT="$T/causes"; }
causes() { eq "cause lines" "$(grep -c -E '^K4CAUSE action=metamodule step=metamod/\S+ expected=\S+ got=\S+ waiting_on=none since=unknown last_good=unknown src=ksu_metamodule$' "$T/causes")" "$1"
    [ -z "$2" ] || { grep -q -F -- "$2" "$T/causes" && ok || bad "cause: $(cat "$T/causes")"; }; }
CASE="cause: a copy into the image that fails is named once, a good one not"
device; helper
meta_with_image
module modules plain_mod
run apply
causes 0 ""
module modules both_mod
mkdir -p "$ADB/modules/both_mod/vendor/etc" "$ADB/modules/both_mod/system/vendor/etc" "$T/root/vendor"
run apply
causes 1 "step=metamod/import expected=module_copied_into_the_image got=module_has_both_vendor_and_system/vendor"
grep -q both_mod "$T/causes" && bad "module id in the line" || ok
run apply
causes 1 ""
unset K4CAUSE_OUT

CASE="import: many modules with long ids - setprop takes at most 91 bytes"
device
meta_with_image
for i in 1 2 3 4 5; do module modules "a_module_with_quite_a_long_identifier_$i"; done
run apply
eq "numbers in the property" "$(prop sys.metamod_import)" "copied:5 failed:0"
eq "all ids in the list" "$(wc -w < "$ADB/.metamod_import")" 5
eq "list only for root" "$(stat -c %a "$ADB/.metamod_import")" 600
eq "no value over 91 bytes" "$(LC_ALL=C awk '{ v = substr($0, index($0, "=") + 1) } length(v) > 91' "$T/props")" ""

CASE="import: another metamodule (Mountify) - nothing imported"
device
module modules mountify 1
ln -s "$ADB/modules/mountify" "$ADB/metamodule"
module modules plain_mod
run apply
eq status "$(prop sys.metamod)" other:mountify
eq import "$(imported)" ""

# a `mount` that only records (the hook must never mount the image itself, see do_import)
mkdir -p "$T/mntbin"
printf '#!/usr/bin/env bash\necho "$*" >> "%s/mount.calls"\nexit 1\n' "$T" > "$T/mntbin/mount"
chmod 755 "$T/mntbin/mount"
mounts() { [ -f "$T/mount.calls" ] && wc -l < "$T/mount.calls" | tr -d ' ' || echo 0; }

CASE="import: right after a fresh install of the metamodule - waits for the boot that mounts the image, never mounts it"
device
module modules plain_mod
FAKE_KSUD_IMG=1 XPATH="$T/mntbin:$PATH" run apply
eq status "$(prop sys.metamod)" installed
eq import "$(imported)" "deferred: image not mounted"
eq "never mounted here" "$(mounts)" 0
no_ "no mount point made" "$ADB/modules/meta-overlayfs/mnt"
eq "nothing registered (nothing mounted)" "$(umountadds)" 0
grep -q "image is not mounted on this boot, plain_mod imported on the next boot that mounts it" "$ADB/.metamod.log" \
    && ok || bad "no deferral log"
# next boot: metamount.sh mounted the (still empty) image at post-fs-data, the import copies into it
next_boot
mkdir -p "$ADB/modules/meta-overlayfs/mnt"
XPATH="$T/mntbin:$PATH" run apply
eq "2nd boot status" "$(prop sys.metamod)" active
eq "2nd boot import" "$(imported)" plain_mod
yes_ "in the image" "$ADB/modules/meta-overlayfs/mnt/plain_mod/system/etc/plain_mod.txt"
eq "still never mounted here" "$(mounts)" 0

CASE="import: image not mounted at post-fs-data (metamount.sh failed) - not mounted from here either"
device
meta_with_image
module modules plain_mod
rmdir "$MNT"
XPATH="$T/mntbin:$PATH" run apply
eq status "$(prop sys.metamod)" active
eq import "$(imported)" "deferred: image not mounted"
eq "never mounted" "$(mounts)" 0
no_ "no mount point made" "$MNT"
no_ "not marked failed" "$ADB/.metamod_import_failed"

CASE="import: after the in-place update of the unmodified 1.3.1"
device
meta_with_image 13100
echo "old metamount" > "$ADB/modules/meta-overlayfs/metamount.sh"
module modules plain_mod
run apply
eq status "$(prop sys.metamod)" updated
eq import "$(imported)" plain_mod

CASE="import: runs under ksud's busybox when there is one"
device
meta_with_image
module modules plain_mod
printf '#!/usr/bin/env bash\necho "$*" >> "%s/bb.calls"\n[ "$1" = sh ] && shift\nexec bash "$@"\n' "$T" > "$T/busybox"
chmod 755 "$T/busybox"
BBOX="$T/busybox" run apply
eq import "$(imported)" plain_mod
grep -q -x "sh $SCRIPT import" "$T/bb.calls" && ok || bad "busybox not used: $(cat "$T/bb.calls" 2> /dev/null)"
rm -f "$T/bb.calls"

CASE="import: label functions identical to meta-overlayfs-rom/metainstall.sh"
for fn in copy_selinux_contexts rom_dir_labels; do
    a="$(sed -n "/^$fn() {/,/^}/p" "$SCRIPT")"
    b="$(sed -n "/^$fn() {/,/^}/p" "$HERE/../meta-overlayfs-rom/metainstall.sh")"
    [ -n "$a" ] && [ "$a" = "$b" ] && ok || bad "$fn differs from metainstall.sh"
done

# --- hide the module mounts from apps (register_module_umounts, runs at the end of every apply) -------------------
CASE="hide: image mount + live KSU overlays go on the per-app umount list, kernel notified, after the import"
device
meta_with_image
module modules plain_mod
cat > "$T/mountinfo" << 'EOF'
38 37 253:0 / / ro,relatime shared:1 - erofs /dev/block/dm-0 ro,seclabel
287 38 0:38 / /system rw,relatime shared:48 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/plain_mod/system:/system
290 38 0:40 / /vendor rw,relatime shared:49 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/plain_mod/vendor:/vendor
301 38 0:41 / /data/x rw,relatime shared:50 - overlay other ro,seclabel,lowerdir=/foo
EOF
run apply
eq status "$(prop sys.metamod)" active
eq import "$(imported)" plain_mod
# the image mount and both KSU overlays, not the non-KSU overlay
eq "image + 2 overlays added" "$(umountadds)" 3
grep -q -x -F "$ADB/modules/meta-overlayfs/mnt" "$T/umountadd.calls" && ok || bad "image mount not added: $(cat "$T/umountadd.calls" 2> /dev/null)"
grep -q -x -F /system "$T/umountadd.calls" && ok || bad "/system not added"
grep -q -x -F /vendor "$T/umountadd.calls" && ok || bad "/vendor not added"
grep -q -x -F /data/x "$T/umountadd.calls" && bad "non-KSU overlay added" || ok
eq "kernel notified once" "$(notifies)" 1
grep -q "registered 3 module mount point" "$ADB/.metamod.log" && ok || bad "no register log line"
# the import must have run before the register (one superblock: the image is loop-mounted only once a boot)
awk '/import: plain_mod/ { i = NR } /registered 3 module mount point/ { d = NR } END { exit !(i && d && i < d) }' \
    "$ADB/.metamod.log" && ok || bad "register ran before the import"

CASE="hide: nothing registered when our image is not mounted"
device
meta_installed "$VC"
printf '287 38 0:38 / /system rw,relatime shared:48 - overlay KSU ro,seclabel,lowerdir=/x:/system\n' > "$T/mountinfo"
run apply
eq status "$(prop sys.metamod)" active
eq "no umount-add" "$(umountadds)" 0
eq "no notify" "$(notifies)" 0

CASE="hide: mount points already on the list (post-mount.sh ran) are not added again"
device
meta_with_image
cat > "$T/mountinfo" << 'EOF'
287 38 0:38 / /system rw,relatime shared:48 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/a/system:/system
290 38 0:40 / /vendor rw,relatime shared:49 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/a/vendor:/vendor
EOF
printf '[{"path":"%s","flags":0},{"path":"/system","flags":0}]\n' "$MNT" > "$T/umountlist"
run apply
eq "only /vendor added" "$(umountadds)" 1
eq "it is /vendor" "$(cat "$T/umountadd.calls")" /vendor
eq "kernel notified" "$(notifies)" 1
grep -q "registered 1 module mount point(s) (image + overlays) at boot_completed, 2 already registered" "$ADB/.metamod.log" \
    && ok || bad "log: $(cat "$ADB/.metamod.log")"
printf '[{"path":"/vendor","flags":0},{"path":"%s","flags":0},{"path":"/system","flags":0}]\n' "$MNT" > "$T/umountlist"
run apply
eq "all listed: nothing added" "$(umountadds)" 0
eq "still notified" "$(notifies)" 1
grep -q "all 3 module mount point(s) were already on the list" "$ADB/.metamod.log" \
    && ok || bad "log: $(cat "$ADB/.metamod.log")"
# a prefix of a listed path does not count as listed
printf '[{"path":"/system_ext","flags":0}]\n' > "$T/umountlist"
run apply
eq "prefix not a match" "$(umountadds)" 3

CASE="hide: image mounted but no overlays yet - only the image is registered, kernel still notified"
device
meta_with_image
run apply
eq "only the image" "$(umountadds)" 1
grep -q -x -F "$ADB/modules/meta-overlayfs/mnt" "$T/umountadd.calls" && ok || bad "image mount not added"
eq "kernel notified" "$(notifies)" 1

CASE="hide: another metamodule (Mountify) - we register nothing (our image is not mounted)"
device
module modules mountify 1
ln -s "$ADB/modules/mountify" "$ADB/metamodule"
run apply
eq status "$(prop sys.metamod)" other:mountify
eq "no umount-add" "$(umountadds)" 0
eq "no notify" "$(notifies)" 0

CASE="hide: also with persist.sys.metamodule=0 (the module still mounts itself, so still hidden)"
device
meta_with_image
echo "persist.sys.metamodule=0" >> "$T/props"
run apply
eq status "$(prop sys.metamod)" off
eq "image still registered" "$(umountadds)" 1
eq "kernel still notified" "$(notifies)" 1

# --- meta-overlayfs-rom/post-mount.sh (ROM change 5: per-app umount before zygote) ---------------------------------
PM="$HERE/../meta-overlayfs-rom/post-mount.sh"
CASE="post-mount.sh: the shipped zip carries it"
unzip -p "$REALZIP" post-mount.sh | cmp -s - "$PM" && ok || bad "zip's post-mount.sh differs"
head -n 1 "$PM" | grep -q -x '#!/system/bin/sh' && ok || bad "shebang"
eq "upstream line kept" "$(grep -c -x -F 'ksud kernel nuke-ext4-sysfs /data/adb/modules/meta-overlayfs/mnt' "$PM")" 1
# a copy with the device paths pointed into the test dir (only these three strings change), run with a fake ksud and
# mountpoint (a directory counts as mounted)
mkdir -p "$T/pmbin"
printf '#!/usr/bin/env bash\necho "$*" >> "%s/pm.calls"\n[ "$1 $2 $3" = "kernel umount add" ] && grep -q -x -F "$4" "%s/pm.dupes" 2> /dev/null && exit 1\nexit 0\n' "$T" "$T" > "$T/pmbin/ksud"
printf '#!/usr/bin/env bash\n[ "$1" = -q ] && shift\n[ -d "$1" ]\n' > "$T/pmbin/mountpoint"
chmod 755 "$T/pmbin/ksud" "$T/pmbin/mountpoint"
pm_run() {
    rm -f "$T/pm.calls" "$T/pm.kmsg"
    sed -e "s|/data/adb/modules/meta-overlayfs/mnt|$T/pmimg/mnt|g" -e "s|/proc/self/mountinfo|$T/pm.mountinfo|g" \
        -e "s|/dev/kmsg|$T/pm.kmsg|g" "$PM" > "$T/pm.sh"
    PATH="$T/pmbin:$PATH" "$SH" "$T/pm.sh"
}
pmcalls() { cat "$T/pm.calls" 2> /dev/null | grep -c -F -- "$1"; }
eq "only the three paths rewritten" "$(sed -e "s|/data/adb/modules/meta-overlayfs/mnt|X|g" -e "s|/proc/self/mountinfo|Y|g" \
    -e "s|/dev/kmsg|Z|g" -e "s|/dev/null|N|g" "$PM" | grep -v '^#' | grep -c -E '/data/|/proc/|/dev/|/sys/')" 0

CASE="post-mount.sh: image + KSU overlays registered, kernel notified, before zygote"
rm -rf "$T/pmimg" "$T/pm.dupes"; mkdir -p "$T/pmimg/mnt"
cat > "$T/pm.mountinfo" << 'EOF'
38 37 253:0 / / ro,relatime shared:1 - erofs /dev/block/dm-0 ro,seclabel
2000000287 38 0:38 / /system rw,relatime shared:48 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/a/system:/system
2000000290 38 0:40 / /vendor rw,relatime shared:49 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/a/vendor:/vendor
2000000291 38 0:40 / /vendor rw,relatime shared:49 - overlay KSU ro,seclabel,lowerdir=/data/adb/modules/meta-overlayfs/mnt/a/vendor:/vendor
301 38 0:41 / /data/x rw,relatime shared:50 - overlay other ro,seclabel,lowerdir=/foo
EOF
pm_run
eq "exit" "$?" 0
eq "nuke first (upstream)" "$(head -n 1 "$T/pm.calls")" "kernel nuke-ext4-sysfs $T/pmimg/mnt"
eq "image, /system, /vendor added once each" "$(grep '^kernel umount add ' "$T/pm.calls" | cut -d ' ' -f 4- | tr '\n' ' ')" \
    "$T/pmimg/mnt /system /vendor "
eq "non-KSU overlay not added" "$(pmcalls /data/x)" 0
eq "notified once, last" "$(tail -n 1 "$T/pm.calls")" "kernel notify-module-mounted"
eq "notify count" "$(pmcalls notify-module-mounted)" 1
grep -q "per-app umount: 3 module mount point(s) registered at post-mount" "$T/pm.kmsg" && ok || bad "kmsg line"

CASE="post-mount.sh: an entry already on the list (the kernel refuses it) is not counted, still notified"
printf '/system\n' > "$T/pm.dupes"
pm_run
eq "notify" "$(pmcalls notify-module-mounted)" 1
grep -q "per-app umount: 2 module mount point(s)" "$T/pm.kmsg" && ok || bad "count: $(cat "$T/pm.kmsg")"
rm -f "$T/pm.dupes"

CASE="post-mount.sh: image not mounted - only the upstream line runs"
rm -rf "$T/pmimg"
pm_run
eq "exit" "$?" 0
eq "only nuke" "$(cat "$T/pm.calls")" "kernel nuke-ext4-sysfs $T/pmimg/mnt"
no_ "no kmsg line" "$T/pm.kmsg"

# --- GPU driver guard script in ksud's post-fs-data.d -------------------------------------------------------------
GSH() { echo "$ADB/post-fs-data.d/gpudrv_guard.sh"; }
: > "$T/gpudrv"

CASE="guard script: written on a ROM with the GPU driver selector, runs its guard"
device
GPU="$T/gpudrv" run apply
eq status "$(prop sys.metamod)" installed
yes_ "written" "$(GSH)"
eq "mode" "$(stat -c %a "$(GSH)")" 755
eq "dir mode" "$(stat -c %a "$ADB/post-fs-data.d")" 755
eq "runs the guard" "$(tail -n 1 "$(GSH)")" "exec /system/bin/sh \"$T/gpudrv\" guard"
grep -q -x -F "[ -f \"$T/gpudrv\" ] || exit 0" "$(GSH)" && ok || bad "no ROM check"
head -n 1 "$(GSH)" | grep -q -x '#!/system/bin/sh' && ok || bad "shebang"
grep -q "GPU driver guard written" "$ADB/.metamod.log" && ok || bad "log"
no_ "no temp" "$(GSH).new"
touch -d @1000000000 "$(GSH)"
GPU="$T/gpudrv" run apply
eq "unchanged: not rewritten" "$(stat -c %Y "$(GSH)")" 1000000000
grep -q "GPU driver guard written" "$ADB/.metamod.log" && bad "rewritten" || ok
echo "# changed" >> "$(GSH)"
GPU="$T/gpudrv" run apply
grep -q "# changed" "$(GSH)" && bad "not restored" || ok
chmod 644 "$(GSH)"
GPU="$T/gpudrv" run apply
eq "not executable: restored" "$(stat -c %a "$(GSH)")" 755

CASE="guard script: other scripts in post-fs-data.d and the directory's mode are left alone"
device
mkdir -p "$ADB/post-fs-data.d" && chmod 700 "$ADB/post-fs-data.d" && echo mine > "$ADB/post-fs-data.d/user.sh"
GPU="$T/gpudrv" run apply
yes_ "written" "$(GSH)"
eq "dir mode kept" "$(stat -c %a "$ADB/post-fs-data.d")" 700
eq "user script kept" "$(cat "$ADB/post-fs-data.d/user.sh")" mine

CASE="guard script: never through a link"
device
mkdir -p "$T/elsewhere" && ln -s "$T/elsewhere" "$ADB/post-fs-data.d"
GPU="$T/gpudrv" run apply
no_ "nothing written through the link" "$T/elsewhere/gpudrv_guard.sh"
rm -f "$ADB/post-fs-data.d" && mkdir -p "$ADB/post-fs-data.d" && ln -s "$T/elsewhere/x" "$(GSH)"
GPU="$T/gpudrv" run apply
no_ "link target not created" "$T/elsewhere/x"

CASE="guard script: also with persist.sys.metamodule=0 (metamodule part off) and an opt-out"
device
echo "persist.sys.metamodule=0" >> "$T/props"
GPU="$T/gpudrv" run apply
eq status "$(prop sys.metamod)" off
yes_ "written" "$(GSH)"
eq "no install" "$(calls)" 0
device
echo "removed meta-overlayfs" > "$ADB/.metamod_optout"
GPU="$T/gpudrv" run apply
eq status "$(prop sys.metamod)" optout
yes_ "written" "$(GSH)"

CASE="guard script: not without the selector, KernelSU, in safe mode or with Magisk"
device
GPU="$T/no-such-gpudrv" run apply
no_ "no selector" "$(GSH)"
device; rm -f "$ADB/ksud"
GPU="$T/gpudrv" run apply
no_ "no KernelSU" "$(GSH)"
device; echo "persist.sys.safemode=1" >> "$T/props"
GPU="$T/gpudrv" run apply
no_ "safe mode" "$(GSH)"
device
mkdir -p "$T/mbin" && printf '#!/bin/sh\n' > "$T/mbin/magisk" && chmod 755 "$T/mbin/magisk"
GPU="$T/gpudrv" NOMAGISK="" XPATH="$T/mbin:$PATH" run apply
no_ "Magisk" "$(GSH)"

CASE="state of builds up to 9.3.119 moves to the current names (opt-out kept), their guard script is removed"
device
O="$ADB/.k""4_metamodule"
echo "removed meta-overlayfs" > "${O}_optout"
echo "meta-overlayfs" > "${O}_seen"
echo 2 > "${O}_tries"
echo "x 1" > "${O}_import_failed"
echo "old log" > "$O.log"
echo "older log" > "$O.log.prev"
mkdir -p "$O.tmp" && echo t > "$O.tmp/f"
mkdir -p "$ADB/post-fs-data.d"
printf '#!/system/bin/sh\n# K4_UN1CA ROM (GPU driver selector, target/a52sxq/patches/adreno_driver), written by /system/bin/k''4-metamodule\n' > "$ADB/post-fs-data.d/k""4_gpu_driver_guard.sh"
printf '#!/system/bin/sh\necho mine\n' > "$ADB/post-fs-data.d/k""4_other.sh"
GPU="$T/gpudrv" run apply
eq status "$(prop sys.metamod)" optout
eq "opt-out moved" "$(cat "$ADB/.metamod_optout")" "removed meta-overlayfs"
eq "import_failed moved" "$(cat "$ADB/.metamod_import_failed")" "x 1"
no_ "old seen gone (opt-out branch clears seen)" "${O}_seen"
for n in _optout _seen _tries _import_failed .log .log.prev .tmp; do no_ "old $n gone" "$O$n"; done
eq "old log became the previous log" "$(cat "$ADB/.metamod.log.prev")" "old log"
grep -q "state of builds up to 9.3.119 moved to the current names: optout seen tries import_failed log" "$ADB/.metamod.log" && ok || bad "migration log: $(cat "$ADB/.metamod.log")"
no_ "old guard script removed" "$ADB/post-fs-data.d/k""4_gpu_driver_guard.sh"
yes_ "the user's own script kept" "$ADB/post-fs-data.d/k""4_other.sh"
yes_ "current guard script written" "$(GSH)"
# a current marker wins over an old one
device
echo "removed mountify" > "$ADB/.metamod_optout"
echo "removed meta-overlayfs" > "$ADB/.k""4_metamodule_optout"
run apply
eq "current opt-out kept" "$(cat "$ADB/.metamod_optout")" "removed mountify"
no_ "old one dropped" "$ADB/.k""4_metamodule_optout"
# idempotent: nothing old left, nothing logged
run apply
grep -q "state of builds up to" "$ADB/.metamod.log" && bad "migration logged without old state" || ok

# the phone's mksh ends the function on a failed redirection of ":" (a special builtin); bash does so in POSIX mode only
printf '#!/bin/bash\nexec bash --posix "$@"\n' > "$T/posixsh"
chmod 755 "$T/posixsh"
CASE="the log cannot be created (storage full): updated all the same"
device
meta_installed "$PREV_VC"
ln -s "$T/none/log" "$ADB/.metamod.log"
SH="$T/posixsh" run apply 2> /dev/null
eq "exit" "$?" 0
eq "status" "$(prop sys.metamod)" updated

CASE="usage"
device
run bogus 2> /dev/null
eq "exit" "$?" 2

echo "metamod host test ($SH): $PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
