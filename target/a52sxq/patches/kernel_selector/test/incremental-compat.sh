#!/usr/bin/env bash
# Evaluate the builder's compatibility check without creating an OTA.
set -eu
builder=$(realpath "$(dirname "$0")/../../../../../scripts/internal/build_incremental_ota_zip.sh")
source <(sed -n '/^INCREMENTAL_FIELD()/,/^}/p; /^VERIFY_SOURCE_COMPATIBILITY()/,/^}/p' "$builder")
LOGE() { echo "$*" >&2; }
fail=0
check() {
    SOURCE_BUILD_INFO=$(printf 'device=%s\nsecurity_patch=%s' "$1" "$2")
    TARGET_BUILD_INFO=$(printf 'device=%s\nsecurity_patch=%s' "$3" "$4")
    rc=0
    (VERIFY_SOURCE_COMPATIBILITY) 2>/dev/null || rc=$?
    echo "$5 expected=$6 actual=$rc"
    if [ "$rc" != "$6" ]; then fail=1; fi
}
day=2026-10-05
check a52sxq "$day" a52sxq "$day" equal 0
check a52sxq "$day" a52sxq 2026-09-05 older 1
check a52sxq "$day" other "$day" mismatch 1
check '' "$day" '' "$day" absent-device 1
check a52sxq "$day" a52sxq '' absent-target 1
check a52sxq 2026-02-31 a52sxq "$day" impossible-source 1
check a52sxq "$day" a52sxq invalid malformed-target 1
check a52sxq "$day" a52sxq "$day"$'\nsecurity_patch=2026-09-05' duplicate 1
check a52sxq "$day" a52sxq "$day"$'\nsecurity_patch=' empty-duplicate 1
check a52sxq "$day" a52sxq "$day=invalid" extra-separator 1
check a52sxq "$day" a52sxq "$day"$'\nsecurity_patch_label=unknown' unrelated-field 0
exit "$fail"
