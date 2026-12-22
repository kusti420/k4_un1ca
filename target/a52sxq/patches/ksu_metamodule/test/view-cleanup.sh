#!/usr/bin/env bash
# Simulate loss of the EXIT trap immediately before mount, on each filesystem.
set -eu
cd "$(dirname "$0")/.."
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
sed -e 's|/data/adb/modules|$MODDIR/modules|g' -e 's|/system/bin/gpudrv|$MODDIR/gpudrv|g' \
    -e 's|/dev/kmsg|$MODDIR/kmsg|g' meta-overlayfs-rom/metamount.sh > "$root/mount.sh"
sed '/^# Execute the mount binary/a trap - EXIT; exit 97' "$root/mount.sh" > "$root/interrupted.sh"
printf '#!/usr/bin/env bash\nexit 0\n' > "$root/meta-overlayfs"
chmod +x "$root/meta-overlayfs"
mountpoint() { return 0; }
mount() { exit 88; }
mv() { return 1; }
mktemp() {
    if [[ $where == image && ${!#} == "$MODDIR"/.content-* ]]; then return 1; fi
    command mktemp "$@"
}
export -f mountpoint mount mv mktemp
mkdir -p "$root"/modules/{gpu,healthy} "$root/mnt/gpu/vendor/lib64/egl" "$root/mnt/healthy/vendor"
touch "$root"/modules/{gpu,healthy}/module.prop "$root/gpudrv" "$root/mnt/gpu/vendor/lib64/egl/libGLESv2_adreno.so"
echo keep > "$root/mnt/healthy/vendor/file"
failed=0
for where in data image; do
    export where
    parent=$root
    if [[ $where == image ]]; then parent=$root/mnt; fi
    rc=0
    bash "$root/interrupted.sh" > "$root/log" || rc=$?
    test "$rc" = 97
    view=$(sed -n 's/.*Content directory: //p' "$root/log")
    [[ $view == "$parent"/.content-* && -L $view/healthy ]]
    bash "$root/mount.sh" > "$root/log"
    if [[ -d $view ]]; then echo "FAIL $where leftover"; failed=1; else echo "PASS $where reclaimed"; fi
    test "$(cat "$root/mnt/healthy/vendor/file")" = keep
done
active=$root/.content-k4-$$-aaaaaaaa
other=$root/.content-k4-99999999-bbbbbbbb
mkdir "$active" "$other"
ln -s "$root/mnt/healthy" "$active/healthy"
ln -s "$root/modules/healthy" "$other/healthy"
touch "$other/unrelated"
ln -s "$root/mnt/healthy" "$root/.content-k4-99999999-cccccccc"
bash "$root/mount.sh" > "$root/log"
test -L "$active/healthy"
test -L "$other/healthy"
test -f "$other/unrelated"
test -L "$root/.content-k4-99999999-cccccccc"
test "$(cat "$root/mnt/healthy/vendor/file")" = keep
echo "PASS active view, unrelated files, symlinks and module content preserved"
exit "$failed"
