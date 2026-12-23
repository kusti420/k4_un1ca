#!/usr/bin/env bash
# Package the real edify and verifier around tiny host fixtures. No device I/O.
set -euo pipefail
k=$(realpath "$(dirname "$0")/..")
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
cd "$t"
KSEL_TMP=$t
KSEL_OUT=$t
SRC_DIR=$t
KSEL_DIR=$t
KSEL_DEVICE=a52sxq
KSEL_ROM_VERSION=test
KSEL_CONF=$k/kernels.conf
KSEL_DEF=6.12-susfs
KSEL_SPL=2026-01-01
KSEL_PARTS='boot vendor_boot dtbo'
DEBUG=true
ROM_IS_OFFICIAL=false
mkdir -p prebuilts/bootable/deprecated-ota twrp proc
touch prebuilts/bootable/deprecated-ota/updater
cp "$k"/twrp/{verify.sh,README.txt.in,updater-script.in} twrp/
cp "${1:-$k/twrp/board.sh}" twrp/board.sh
KSEL_GET() { echo "$2"; }
source <(sed -n '/^KSEL_PACK()$/,/^}$/p' "$k/package.sh")
source <(sed -n '/^KSEL_SIGN()$/,/^}$/p' "$k/package.sh")
KSEL_KEY=$k/../../../../security/aosp_testkey
for p in $KSEL_PARTS; do printf '%s' "$p" > "$p.img"; done
KSEL_DEVS=$(for p in $KSEL_PARTS; do echo "$p=/dev/block/by-name/$p"; done)
cat >getprop <<'SH'
#!/bin/sh
[ "$1" = ro.boot.revision ] && echo "$REV"
SH
chmod +x getprop
export PATH="$t:$PATH" K4_KSEL_TESTMODE=1 K4_KEEP_TEST_ROOT="$t"
for id in 6.12-susfs 6.12 5.4; do
    KSEL_PACK "$id" "$t" "${id%%-*}.0-test"
    unzip -q "kernel-$id.zip" -d "$id"
    (
        cd "$id"
        sha256sum --quiet -c SHA256SUMS
        script=META-INF/com/google/android/updater-script
        awk -v id="$id" '
          /package_extract_file\("verify.sh"/ { extracted=NR }
          /"check-board"/ {
              if (!extracted || !index($0, "\"" id "\") == \"0\" || abort(")) exit 1
              guard++
          }
          /run_program|package_extract_file\(".*\.img"/ { if (guard != 1) exit 1 }
          END { if (guard != 1) exit 1 }
        ' "$script" || { echo "$id lacks a board guard before the first operation" >&2; exit 1; }
        for rev in 0 1 2 10 '' unknown; do
            want=0
            case "$id:$rev" in 6.12*:0|6.12*:1) want=1;; esac
            got=0
            REV="$rev" sh verify.sh check-board "$id" || got=$?
            [ "$got" = "$want" ] || { echo "$id rev=$rev expected $want got $got"; exit 1; }
        done
    )
done
echo 'F042 standalone package guard passed 18 cases'
# The 5.4 fallback reads the signed lengths of all three images.
(
    KSEL_ROM=5.4
    KSEL_RIMG=$t
    WORK_DIR=$t
    mkdir kernel
    for p in $KSEL_PARTS; do printf 'default-%s' "$p" > "kernel/$p.img"; done
    package=$k/package.sh
    source <(sed -n '/^# the image hashes/,/^done$/p' "$k/package.sh")
    for id in "$KSEL_ROM" "$KSEL_DEF"; do
        sed -n '/^        if \[ "\$id" = "\$KSEL_ROM" \] || /,/^        fi$/p' "$package" > emit.sh
        source emit.sh > fields
        dir=$t
        if [ "$id" = "$KSEL_DEF" ]; then dir=$t/kernel; fi
        for p in $KSEL_PARTS; do
            grep -Fxq "${p}_size=$(stat -c %s "$dir/$p.img")" fields ||
                { echo "$id lacks the correct ${p}_size"; exit 1; }
        done
    done
)
echo 'F042 manifest contains all six image lengths'
