#!/usr/bin/env bash
# Stop two real builders at extraction, before any partition work.
set -eu
export SRC_DIR=$(realpath "$(dirname "$0")/../../../../..")
root=$(mktemp -d)
trap 'rm -rf -- "$root"' EXIT
export OUT_DIR=$root TARGET_CODENAME=a52sxq ROM_IS_OFFICIAL=false
mkdir -p "$root/src/external"
ln -s "$SRC_DIR/scripts" "$SRC_DIR/prebuilts" "$root/src/"
ln -s /bin/true "$root/src/external/make.sh"
SRC_DIR=$root/src
parent=$root/target/a52sxq
mkdir -p "$parent/zip" "$root/bin"
echo existing > "$parent/zip/owner"
cat > "$root/bin/unzip" <<'SH'
#!/usr/bin/env bash
if [[ $1 == -l ]]; then echo build_info.txt; exit 0; fi
if [[ $1 == -o ]]; then
    echo "$4" > "$OUT_DIR/$CASE.path"
    for ((i=0;i<200;i++)); do
        [[ ! -f $OUT_DIR/$CASE.release ]] || exit 1
        sleep 0.05
    done
fi
exit 2
SH
chmod +x "$root/bin/unzip"
export PATH="$root/bin:$PATH"
for kind in full incremental; do
    builder=$SRC_DIR/scripts/internal/build_${kind}_ota_zip.sh
    if bash "$builder" > /dev/null 2>&1; then exit 1; fi
    test -f "$parent/zip/owner" || { echo "FAIL $kind removed existing workspace"; exit 1; }
    echo "PASS $kind invalid invocation preserved existing workspace"
done
CASE=full bash "$SRC_DIR/scripts/internal/build_full_ota_zip.sh" target.zip full.zip &
full=$!
CASE=delta bash "$SRC_DIR/scripts/internal/build_incremental_ota_zip.sh" source.zip target.zip delta.zip &
delta=$!
for ((i=0;i<100;i++)); do
    [[ ! -s $root/full.path || ! -s $root/delta.path ]] || break
    sleep 0.05
done
first=$(cat "$root/full.path")
second=$(dirname "$(cat "$root/delta.path")")
test "$first" != "$second"
test -d "$first"
touch "$root/full.release"
if wait "$full"; then exit 1; fi
test ! -e "$first"
test -f "$second/META-INF/com/google/android/update-binary"
touch "$root/delta.release"
if wait "$delta"; then exit 1; fi
test ! -e "$second"
test -f "$parent/zip/owner"
echo "PASS simultaneous full and incremental extraction and independent cleanup"
