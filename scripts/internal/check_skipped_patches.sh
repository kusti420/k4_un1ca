#!/usr/bin/env bash
# check_skipped_patches.sh <skipped_patches.txt>: what the modules of this build recorded as not applied.
# Only work put off on purpose, marked "(deferred)" by its module, may be missing from a ROM.
source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1
[ -s "$1" ] || exit 0
UNPLANNED="$(grep -v ' (deferred)$' "$1")"
if [ -n "$UNPLANNED" ]; then
    LOGE "Changes that did not go into this ROM:"
    echo "$UNPLANNED" >&2
    exit 1
fi
LOGW "$(wc -l < "$1") change(s) deferred on purpose:"
cat "$1"
