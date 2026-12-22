#!/usr/bin/env bash
# Host fixture. No real devices or recovery mounts.
set -euo pipefail
helper=$(realpath "$(dirname "$0")/../twrp/rootfree-ota.sh")
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$root
cd "$root"
mkdir -p tmp dev cache/recovery data/ota_package bin
echo old > cache/kernel-5.4-restore.zip
echo old > data/ota_package/kernel-5.4-restore.zip
journal=cache/recovery/k4-rootfree-ota.pending
pkg=tmp/k4-rooted-restore.zip
parts=(vendor_boot dtbo boot)
digest() { sha256sum "$1" | cut -d' ' -f1; }
for p in "${parts[@]}"; do
    printf 'rooted54' > "$p.img"
    printf 'original' > "dev/$p"
done
zip -q "$pkg" ./*.img
{
    echo '[5.4]'
    echo "sha256=$(digest "$pkg")"
    for p in "${parts[@]}"; do
        echo "${p}_size=8"
        echo "${p}_sha256=$(digest "$p.img")"
    done
} > manifest
run() { sh "$helper" "$1" manifest /dev/vendor_boot /dev/dtbo /dev/boot; }
refuse() { if run "$1" >log 2>&1; then echo "unexpected success: $1" >&2; exit 1; fi; }
snapshot() { find cache data -type f -exec sha256sum {} + | sort; }
before=$(snapshot)
run prepare54
[[ ! -e $journal ]]
echo 5.4-rootfree > "$journal"
refuse prepare54
refuse write54
printf '5.4-rootfree\n' | cmp - "$journal"
mv "$journal" saved
ln -s missing "$journal"
refuse prepare54
refuse write54
mv "$journal" broken-link
cp "$pkg" good
echo corruption >> "$pkg"
refuse prepare54
refuse write54
mv good "$pkg"
echo bad >> dev/boot
refuse prepare54
refuse write54
printf original > dev/boot
mv dev/boot separate
ln dev/vendor_boot dev/boot
refuse write54
mv -f separate dev/boot
printf tampered > tmp/k4-rooted54/boot.img
refuse write54
run prepare54
sed 's/^boot_sha256=./boot_sha256=x/' manifest > wrong
mv manifest good
mv wrong manifest
refuse prepare54
refuse write54
mv good manifest
for p in "${parts[@]}"; do printf original | cmp - "dev/$p"; done
run prepare54
# Simulate a successful dd with no actual write. Readback must catch it.
printf '#!/bin/sh\nexit 0\n' > bin/dd
chmod +x bin/dd
PATH="$root/bin:$PATH" refuse write54
run write54
for p in "${parts[@]}"; do cmp "$p.img" "dev/$p"; done
[[ $(snapshot) = "$before" && ! -e $journal && ! -L $journal ]]
echo 'PASS rooted 5.4 prepare, geometry, journal exclusion, digests, readback and rollback isolation'
