#!/usr/bin/env bash
# Run against staged A52s inputs in a disposable, isolated ART cache.
set -eu
src=$(realpath "$(dirname "$0")")
WORK_DIR=$(realpath "$1")
export WORK_DIR
TMP_DIR=$(mktemp -d)
export TMP_DIR
trap 'rm -rf -- "$TMP_DIR"' EXIT
apk="$WORK_DIR/system/system/priv-app/SecSettings/SecSettings.apk"
for mode in cold linker64 dex2oat64; do
    if [[ $mode != cold ]]; then
        roots=("$TMP_DIR"/art_profman/*)
        test "${#roots[@]}" = 1
        case "$mode" in
            linker64) unlink "${roots[0]}/apex/com.android.runtime/bin/linker64" ;;
            dex2oat64) unlink "${roots[0]}/apex/com.android.art/bin/dex2oat64" ;;
        esac
    fi
    jobs=()
    for i in 1 2 3; do
        "$src/art_profman.sh" --dump-only --profile-file="$apk.prof" --apk="$apk" > "$TMP_DIR/$i" &
        jobs+=("$!")
    done
    failed=0
    for pid in "${jobs[@]}"; do wait "$pid" || failed=1; done
    test "$failed" = 0
    grep -q 'Dex files' "$TMP_DIR/1"
    cmp "$TMP_DIR/1" "$TMP_DIR/2"
    cmp "$TMP_DIR/1" "$TMP_DIR/3"
    echo "PASS $mode 3 matching SecSettings profiles"
done
