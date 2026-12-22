#!/usr/bin/env bash
# HEX_PATCH_ONCE runs on the left of || in customize.sh, where errexit does not propagate.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$(cd "$here/../../../../.." && pwd)"
source "$SRC_DIR/scripts/utils/module_utils.sh"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
mkdir -p "$WORK_DIR/vendor/bin"
file="$WORK_DIR/vendor/bin/secril_config_svc"
original="$WORK_DIR/original"
printf '\x00\x40\x00\x80\x52\xff' > "$original"
printf '\x00\x20\x00\x80\x52\xff' > "$WORK_DIR/patched"
failures=0
for fault in rename encoder decoder short normal duplicate absent; do
    rm -f -- "$file.tmp"
    cp "$original" "$file"
    case "$fault" in
        duplicate) cat "$original" >> "$file" ;;
        absent) cp "$WORK_DIR/patched" "$file" ;;
    esac
    cp "$file" "$WORK_DIR/before"
    status=0
    (
        mv() { if [[ "$fault" == rename ]]; then return 1; fi; command mv "$@"; }
        xxd() {
            if [[ "$1" == -r ]]; then
                if [[ "$fault" == decoder ]]; then return 1; fi
                if [[ "$fault" == short ]]; then cat >/dev/null; printf x; return 0; fi
            fi
            command xxd "$@" || return 1
            if [[ "$fault" == encoder && "$1" == -p ]]; then return 1; fi
            return 0
        }
        source "$here/../customize.sh"
    ) >"$WORK_DIR/log" 2>&1 || status=$?
    if [[ "$fault" == normal ]]; then
        if [[ $status == 0 ]] && cmp -s "$file" "$WORK_DIR/patched"; then continue; fi
    elif [[ $status != 0 ]] && cmp -s "$file" "$WORK_DIR/before" &&
         [[ -z "$(find "$WORK_DIR/vendor/bin" -mindepth 1 ! -name secril_config_svc -print -quit)" ]]; then
        continue
    fi
    echo "single SIM patch failed control $fault (status $status)" >&2
    failures=$((failures+1))
done
[[ $failures == 0 ]]
echo 'single SIM patch: 7 replacement controls passed'
