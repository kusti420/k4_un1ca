#!/usr/bin/env bash
# Exercise the major/minor comparison with harmless character device stand-ins.
# Extract only the read-only validation functions, never the installer.
set -eu
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
sed -n '/^file_target() {/,/^}/p; /^check_targets() {/,/^}/p' \
    "$(dirname "$0")/../twrp/rootfree-ota.sh" | sed 's/\[ -b /[ -c /' >"$d/check"
cd "$d"
unset K4_KEEP_TESTMODE
cat >>check <<'SH'
set -eu
prefix=
parts='vendor_boot dtbo boot'
journal=journal
next=next
rollback=rollback
blockdev() { echo 4096; }
get() { echo 4096; }
check_targets vendor_boot dtbo boot
SH
ln -s /dev/null vendor_boot
ln -s /dev/zero dtbo
ln -s /dev/full boot
sh check
echo 'distinct PASS'
for other in vendor_boot dtbo; do
    ln -sfn "$other" boot
    if sh check >log 2>&1; then exit 1; fi
    grep -q 'duplicate kernel partition: boot' log
    echo "$other duplicate PASS"
done
