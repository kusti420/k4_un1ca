#!/usr/bin/env bash
# Retain fault injection for the shared helper independently of SIM policy.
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
        HEX_PATCH_ONCE "$file" 40008052 20008052 || exit 1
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

# A successful edit to the error path was itself the regression. Exercise
# customize.sh with the reviewed digest and verify that no bytes change.
check_config() (
    sha256sum() {
        [[ $1 == "$file" && -f $file ]] || return 1
        printf '%s  %s\n' "$digest" "$file"
    }
    ABORT() { return 1; }
    source "$here/../customize.sh"
)
cp "$original" "$file"
digest=2199574eaa4e0347f5b2966ada273039683b033333839d043828edc6226ad3d4
check_config
cmp "$original" "$file"
digest=ee5dac1f5a8ffebf2fedebb591e580bb7e559d4a33453c1a24ab6d376d8f24ae
if check_config; then echo 'accepted 230 slot fallback' >&2; exit 1; fi
rm "$file"
if check_config; then echo 'accepted missing service' >&2; exit 1; fi
echo 'single SIM patch: 7 replacement controls passed'
