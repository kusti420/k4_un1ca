#!/usr/bin/env bash
# Run with the staged system/etc/kernels directory. Only private 32 MiB tmpfs mounts are filled.
set -eu
helper=$(realpath "$(dirname "$0")/../twrp/rootfree-ota.sh")
packages=$(realpath "$1")
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
mkdir -p "$root"/{cache,tmp,dev/block/by-name}
# A build includes the 5.4-rootfree package only when asked to. Without it, make one from the staged
# 5.4 package: same partition sizes, other contents. The helper under test knows images only by size and hash.
if ! grep -qxF '[5.4-rootfree]' "$packages/kernels.conf"; then
    echo '5.4-rootfree is not in this build: using a test package made from kernel-5.4.zip'
    mkdir "$root/packages"
    python3 - "$packages" "$root/packages" <<'PACKAGE'
import hashlib
from pathlib import Path
import sys
import zipfile
staged, made = map(Path, sys.argv[1:])
(made/'kernel-5.4.zip').symlink_to(staged/'kernel-5.4.zip')
package = made/'kernel-5.4-rootfree.zip'
rows = ['', '[5.4-rootfree]', 'enabled=1', 'package='+package.name]
with zipfile.ZipFile(staged/'kernel-5.4.zip') as rooted, \
        zipfile.ZipFile(package, 'w', zipfile.ZIP_DEFLATED, compresslevel=1) as out:
    for part in ('boot', 'vendor_boot', 'dtbo'):
        image = bytearray(rooted.read(part+'.img'))
        image[-1] ^= 1
        out.writestr(part+'.img', image)
        rows += [f'{part}_sha256={hashlib.sha256(image).hexdigest()}', f'{part}_size={len(image)}']
rows.append('sha256='+hashlib.sha256(package.read_bytes()).hexdigest())
(made/'kernels.conf').write_text((staged/'kernels.conf').read_text()+'\n'.join(rows)+'\n')
PACKAGE
    packages=$root/packages
fi
export K4_KEEP_TEST_ROOT="$root" K4_KEEP_TESTMODE=1
unshare -Urmpf --propagation private bash -se -- "$helper" "$packages" <<'INNER'
helper=$1
packages=$2
cd "$K4_KEEP_TEST_ROOT"
export LC_ALL=C
printf '#!/bin/sh\nsync_bin=/usr/bin/sync\n"$sync_bin" -f cache && "$sync_bin" -f tmp\n' > sync
chmod +x sync
export PATH="$PWD:$PATH"
mount -t tmpfs -o size=32M tmpfs cache
test "$(stat -f -c %T cache)" = tmpfs
test "$(stat -f -c %b cache)" -le 8192
ln -s "$packages/kernel-5.4-rootfree.zip" tmp/k4-rootfree.zip
ln -s "$packages/kernel-5.4.zip" tmp/k4-rooted-restore.zip
# The interrupted copies below prove nothing unless 8 MiB of leftovers block a second copy.
test "$(stat -L -c %s tmp/k4-rooted-restore.zip)" -gt $((24 * 1048576))
conf=$packages/kernels.conf
parts=(/dev/block/by-name/{vendor_boot,dtbo,boot})
field() { awk -F= -v key="$1" '/^\[/ {on=($0=="[5.4-rootfree]")} on && $1==key {print $2}' "$conf"; }
for part in "${parts[@]}"; do truncate -s "$(field "${part##*/}_size")" ".$part"; done
run() { sh "$helper" "$1" "$conf" "${parts[@]}"; }
mkdir data
mount -t tmpfs -o size=32M tmpfs data
test "$(stat -f -c %T data)" = tmpfs
mkdir data/ota_package
dst=data/ota_package/kernel-5.4-restore.zip
echo previous > "$dst"
dd if=/dev/zero of=data/fill bs=1M count=32 2>error && exit 1
grep -F 'No space left on device' error
test "$(stat -f -c %a data)" = 0
sha256sum ./dev/block/by-name/* > original
if run prepare; then
    if ! run write; then echo 'late failure during write'; fi
    sha256sum -c original
    exit 1
fi
sha256sum -c original
test ! -e cache/recovery/k4-rootfree-ota.pending
test "$(cat "$dst")" = previous
rm data/fill
# Exit the installer in the middle of copying, before its error cleanup.
# The leftover 8 MiB prevents a second 28 MiB copy on this 32 MiB mount.
interrupt_copy() {
    INTERRUPT_TARGET=$1 sh -c '
        cp() {
            case "$2" in
                */"$INTERRUPT_TARGET"/*) ;;
                *) command cp "$@"; return;;
            esac
            dd if="$1" of="$2" bs=1048576 count=8 2>/dev/null || exit 78
            exit 77
        }
        . "$0"
    ' "$helper" prepare "$conf" "${parts[@]}"
}
# The previous full-data check already staged a cache copy. Reset only
# that fixture file to exercise the first copy on each mount.
rm cache/recovery/k4-rootfree-next-restore.zip
rc=0
interrupt_copy cache || rc=$?
test "$rc" = 77
test ! -e cache/recovery/k4-rootfree-ota.pending
rc=0
interrupt_copy data || rc=$?
test "$rc" = 77
test "$(cat "$dst")" = previous
test "$(stat -c %s "$dst.rootfree-next.part")" = 8388608
test ! -e cache/recovery/k4-rootfree-next-restore.zip.part
sha256sum -c original
run prepare
test ! -e "$dst.rootfree-next.part"
echo 'PASS interrupted cache and data copies recovered on retry'
test "$(cat "$dst")" = previous
dd if=/dev/zero of=data/fill bs=1M count=32 2>error && exit 1
test "$(stat -f -c %a data)" = 0
marker=cache/recovery/k4-rootfree-ota.pending
inode=$(stat -c %i "$marker")
dd if=/dev/zero of=cache/fill bs=1M count=32 2>error && exit 1
LC_ALL=C grep -F 'No space left on device' error
test "$(stat -f -c %a cache)" = 0
run prepare
test "$inode" = "$(stat -c %i "$marker")"
# Interrupt finalization after the verified package moved to its permanent name.
mv sync sync-ok
printf '#!/bin/sh\nexit 1\n' > sync
chmod +x sync
if run write; then exit 1; fi
mv sync-ok sync
published=cache/kernel-5.4-restore.zip
cmp tmp/k4-rooted-restore.zip "$published"
published_inode=$(stat -c %i "$published")
test -f "$marker"
test ! -e cache/recovery/k4-rootfree-next-restore.zip
test "$(stat -f -c %a cache)" = 0
run prepare
test "$inode" = "$(stat -c %i "$marker")"
run write
test "$published_inode" = "$(stat -c %i "$published")"
test ! -e "$marker"
cmp tmp/k4-rooted-restore.zip cache/kernel-5.4-restore.zip
cmp tmp/k4-rooted-restore.zip "$dst"
echo 'PASS full data rejected before writes, staged rollback published after data filled'
for part in "${parts[@]}"; do
    echo "$(field "${part##*/}_sha256")  .$part" | sha256sum -c -
done
echo 'PASS zero free cache blocks, existing marker and published ZIP reused, rollback and triplet verified'
INNER
