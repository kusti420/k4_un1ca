#!/usr/bin/env bash
# Run the boot handler with a synthetic image and a recording mount consumer.
set -eu
# Optional real lowerdir test. Only use a fresh, private user/mount namespace.
if [[ ${2:-} == --overlay ]]; then
    exec unshare --user --map-root-user --mount --propagation private \
        bash "$0" "$1" --inside "$(readlink /proc/self/ns/mnt)"
fi
if [[ ${2:-} == --inside ]]; then
    [[ $(readlink /proc/self/ns/mnt) != "$3" && $(id -u) == 0 ]]
fi
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
export QA_ROOT=$tmp
cleanup() {
    for point in "$tmp/limited" "$tmp/writable" "$tmp/merged"; do
        if command mountpoint -q "$point"; then umount "$point" || return 1; fi
    done
    command rm -rf "$tmp"
}
trap cleanup EXIT
sed -e 's|/data/adb/modules|$MODDIR/modules|g' -e 's|/system/bin/gpudrv|$MODDIR/gpudrv|g' \
    -e 's|/dev/kmsg|$MODDIR/kmsg|g' meta-overlayfs-rom/metamount.sh > "$tmp/mount.sh"
cat > "$tmp/meta-overlayfs" <<'STUB'
#!/usr/bin/env bash
set -eu
for dir in "$MODULE_METADATA_DIR"/*; do
    id=${dir##*/}
    if [[ -f $dir/module.prop && ! -e $dir/disable && ! -e $dir/skip_mount && -d $MODULE_CONTENT_DIR/$id/vendor ]]; then
        echo "$id"
    fi
done > "$QA_ROOT/mounted"
STUB
# Optional host-only check against the pinned upstream ID collector.
# Stub the mount call, logging and error context. Record the vendor lower directories.
if [[ $# -gt 0 ]]; then
    upstream=$1
    test "$(git -C "$upstream" rev-parse HEAD)" = 7143eb79cc14d68f070081beed60ecf8344da3a8
    cat > "$tmp/collector.rs" <<'RS'
use std::path::Path;
use std::collections::HashMap;
use std::io::Result;
macro_rules! info { ($($t:tt)*) => {} }
macro_rules! warn { ($($t:tt)*) => { let _ = format!($($t)*); } }
trait Context<T> {
    fn with_context(self, _: impl FnOnce() -> String) -> Result<T>;
}
impl<T> Context<T> for Result<T> {
    fn with_context(self, _: impl FnOnce() -> String) -> Result<T> { self }
}
RS
    git -C "$upstream" show HEAD:src/defs.rs >> "$tmp/collector.rs"
    git -C "$upstream" show HEAD:src/mount.rs | sed -n '/^fn collect_enabled_modules(/,/^}/p; /^pub fn mount_modules_systemlessly(/,/^}/p' >> "$tmp/collector.rs"
    cat >> "$tmp/collector.rs" <<'RS'
fn mount_partition(part: &str, paths: &[String]) -> Result<()> {
    if part != "vendor" { return Ok(()); }
    let mut output = String::new();
    let mut winner = None;
    for path in paths {
        let dir = Path::new(path);
        output.push_str(dir.parent().unwrap().file_name().unwrap().to_str().unwrap());
        output.push('\n');
        if winner.is_none() {
            winner = std::fs::read_to_string(dir.join("shared.conf")).ok();
        }
    }
    if let Some(value) = winner {
        std::fs::write(Path::new(&std::env::var("QA_ROOT").unwrap()).join("winner"), value)?;
    }
    std::fs::write(Path::new(&std::env::var("QA_ROOT").unwrap()).join("mounted"), output)
}
fn main() -> Result<()> {
    mount_modules_systemlessly(&std::env::var("MODULE_METADATA_DIR").unwrap(),
                               &std::env::var("MODULE_CONTENT_DIR").unwrap())
}
RS
    rustc --edition 2024 "$tmp/collector.rs" -o "$tmp/meta-overlayfs"
fi
if [[ ${2:-} == --inside ]]; then
    mkdir "$tmp/merged" "$tmp/stock" "$tmp/writable" "$tmp/upper" "$tmp/work"
    echo stock > "$tmp/stock/base.conf"
    mv "$tmp/meta-overlayfs" "$tmp/collector"
    cat > "$tmp/meta-overlayfs" <<'REAL'
#!/usr/bin/env bash
set -eu
root=${0%/*}
"$root/collector"
if [[ ( $mode == blocked-order || $mode == linked || $mode == linked-conflict ) && ( $MODULE_CONTENT_DIR != "$root/mnt" || $MODULE_METADATA_DIR != "$root/modules" ) ]]; then
    dirs=""
    while read -r id; do dirs+="$MODULE_CONTENT_DIR/$id/vendor:"; done < "$root/mounted"
    command mount -t overlay overlay -o "ro,lowerdir=${dirs}$root/stock" "$root/merged"
    command mount -t overlay overlay -o "lowerdir=${dirs}$root/stock,upperdir=$root/upper,workdir=$root/work" "$root/writable"
fi
REAL
fi
chmod +x "$tmp/meta-overlayfs"
mountpoint() { return 0; }
mount() { exit 88; }
rm() {
    if [[ $mode == partial && ${!#} == */*gpu ]]; then
        command rm -f "${!#}/vendor/lib64/egl/libGLESv2_adreno.so"
        return 1
    fi
    command rm "$@"
}
mv() {
    if [[ $mode == blocked* && $1 == */gpu* ]]; then return 1; fi
    command mv "$@"
}
mktemp() {
    if [[ $mode == blocked-space && ${!#} == "$QA_ROOT"/.content-* ]]; then return 1; fi
    command mktemp "$@"
}
ln() {
    if [[ $mode == blocked-order && ${!#} == "$QA_ROOT"/.content-*/healthy ]]; then return 1; fi
    if [[ $mode == blocked-link && ${!#} == */healthy ]]; then return 1; fi
    if [[ $mode == blocked-order || $mode == blocked-unused ]]; then
        case ${!#} in */gpu*|*/disabled|*/skipped|*/incomplete) return 1 ;; esac
    fi
    command ln "$@"
}
export -f mountpoint mount rm mv ln mktemp
fail=0
for mode in normal partial blocked blocked-multi blocked-unused blocked-order blocked-space blocked-link linked linked-conflict linked-stock no-selector; do
    export mode
    command rm -rf "$tmp/mnt" "$tmp/mounted" "$tmp/modules"
    mkdir -p "$tmp"/modules/{gpu,healthy} "$tmp/mnt/gpu/vendor/lib64/egl" "$tmp/mnt/healthy/vendor"
    touch "$tmp"/modules/{gpu,healthy}/module.prop "$tmp/gpudrv" "$tmp/mnt/gpu/vendor/remaining"
    touch "$tmp/mnt/gpu/vendor/lib64/egl/libGLESv2_adreno.so"
    if [[ $mode == linked* ]]; then
        command mv "$tmp/mnt/gpu" "$tmp/mnt/.driver"
        ln -s .driver "$tmp/mnt/gpu"
        mkdir -p "$tmp/mnt/.companion/vendor" "$tmp/modules/companion"
        touch "$tmp/modules/companion/module.prop"
        echo preserved > "$tmp/mnt/.companion/vendor/companion.conf"
        ln -s .companion "$tmp/mnt/companion"
        mkdir -p "$tmp/modules/off" "$tmp/modules/dangling"
        touch "$tmp/modules/off/module.prop" "$tmp/modules/off/disable" "$tmp/modules/dangling/module.prop"
        ln -s .companion "$tmp/mnt/off"
        ln -s .missing "$tmp/mnt/dangling"
        if [[ $mode == linked-conflict ]]; then
            mkdir "$tmp/mnt/.previous.gpu"
            echo backup > "$tmp/mnt/.previous.gpu/data"
            echo occupied > "$tmp/mnt/.conflict.gpu"
        fi
    fi
    if [[ $mode == no-selector || $mode == linked-stock ]]; then command rm "$tmp/gpudrv"; fi
    if [[ $mode == blocked* ]]; then
        for id in disabled skipped; do
            mkdir -p "$tmp/modules/$id" "$tmp/mnt/$id/vendor"
            touch "$tmp/modules/$id/module.prop"
        done
        touch "$tmp/modules/disabled/disable" "$tmp/modules/skipped/skip_mount"
        mkdir -p "$tmp/modules/incomplete" "$tmp/mnt/incomplete/vendor"
        if [[ $mode == blocked-multi || $mode == blocked-unused || $mode == blocked-order ]]; then
            cp -a "$tmp/modules/gpu" "$tmp/modules/gpu2"
            cp -a "$tmp/mnt/gpu" "$tmp/mnt/gpu2"
            touch "$tmp/mnt/gpu2/vendor/second-driver"
            mkdir -p "$tmp/modules/gpu2/system/vendor/lib/egl"
            command mv "$tmp/mnt/gpu2/vendor/lib64/egl/libGLESv2_adreno.so" "$tmp/modules/gpu2/system/vendor/lib/egl/"
        fi
    fi
    if [[ $mode == blocked-order ]]; then
        for id in zebra alpha; do
            mkdir -p "$tmp/modules/$id" "$tmp/mnt/$id/vendor"
            touch "$tmp/modules/$id/module.prop"
            echo "$id" > "$tmp/mnt/$id/vendor/shared.conf"
        done
        touch "$tmp/mnt/disabled/vendor/disabled" "$tmp/mnt/skipped/vendor/skipped"
        echo healthy > "$tmp/mnt/healthy/vendor/healthy"
        MODULE_METADATA_DIR="$tmp/modules" MODULE_CONTENT_DIR="$tmp/mnt" "$tmp/meta-overlayfs"
        grep -vE '^gpu2?$' "$tmp/mounted" > "$tmp/expected"
        if [[ $# -gt 0 ]]; then command mv "$tmp/winner" "$tmp/expected-winner"; fi
        command rm "$tmp/mounted"
    fi
    rc=0
    bash "$tmp/mount.sh" > "$tmp/log" 2>&1 || rc=$?
    ! compgen -G "$tmp/mnt/.content-*" >/dev/null || exit 1
    if [[ $mode == linked* ]]; then
        [[ -L $tmp/mnt/gpu && -f $tmp/mnt/.driver/vendor/remaining && -f $tmp/modules/gpu/module.prop ]]
        if [[ $mode == linked-conflict ]]; then
            [[ $(cat "$tmp/mnt/.previous.gpu/data") == backup && $(cat "$tmp/mnt/.conflict.gpu") == occupied ]]
        fi
        if [[ ${2:-} == --inside && $mode != linked-stock ]]; then
            command mountpoint -q "$tmp/merged"
            cmp "$tmp/stock/base.conf" "$tmp/merged/base.conf"
            cmp "$tmp/mnt/.companion/vendor/companion.conf" "$tmp/merged/companion.conf"
            cmp "$tmp/mnt/.companion/vendor/companion.conf" "$tmp/writable/companion.conf"
            [[ ! -e $tmp/merged/remaining && ! -e $tmp/writable/remaining ]]
            [[ ! -e $tmp/merged/lib64/egl/libGLESv2_adreno.so && ! -e $tmp/writable/lib64/egl/libGLESv2_adreno.so ]]
            umount "$tmp/writable"
            umount "$tmp/merged"
        fi
        [[ -L $tmp/mnt/companion && $(cat "$tmp/mnt/companion/vendor/companion.conf") == preserved ]]
        expected=$'companion\nhealthy'
        if [[ $mode == linked-stock ]]; then expected=$'companion\ngpu\nhealthy'; fi
        if [[ $rc == 0 && $(sort "$tmp/mounted") == "$expected" ]]; then echo "PASS $mode"; continue; fi
    elif [[ $mode == no-selector ]]; then
        if [[ $rc == 0 && $(sort "$tmp/mounted") == $'gpu\nhealthy' ]]; then echo "PASS $mode"; continue; fi
    elif [[ $mode == blocked-order ]]; then
        if [[ $rc != 0 ]]; then echo "FAIL $mode rc=$rc"; fail=1; continue; fi
        ! compgen -G "$tmp/.content-*" >/dev/null || exit 1
        if [[ $# -gt 0 ]]; then
            if [[ ${2:-} == --inside ]]; then
                echo "expected $(cat "$tmp/expected-winner") mounted $(cat "$tmp/merged/shared.conf")"
                cmp "$tmp/expected-winner" "$tmp/merged/shared.conf"
            fi
            cmp "$tmp/expected-winner" "$tmp/winner"
            echo "first shared.conf from $(cat "$tmp/winner")"
        fi
        if [[ ${2:-} == --inside ]]; then
            command mountpoint -q "$tmp/merged" || { cat "$tmp/log"; exit 1; }
            cmp "$tmp/expected-winner" "$tmp/merged/shared.conf"
            cmp "$tmp/stock/base.conf" "$tmp/merged/base.conf"
            cmp "$tmp/mnt/healthy/vendor/healthy" "$tmp/merged/healthy"
            [[ ! -e $tmp/merged/second-driver && ! -e $tmp/merged/remaining && ! -e $tmp/merged/disabled && ! -e $tmp/merged/skipped ]]
            command mountpoint -q "$tmp/writable" || { cat "$tmp/log"; exit 1; }
            cmp "$tmp/expected-winner" "$tmp/writable/shared.conf"
            echo changed > "$tmp/writable/shared.conf"
            [[ $(cat "$tmp/upper/shared.conf") == changed ]]
            cmp "$tmp/expected-winner" "$tmp/merged/shared.conf"
            [[ ! -e $tmp/writable/second-driver && ! -e $tmp/writable/remaining && ! -e $tmp/writable/disabled && ! -e $tmp/writable/skipped ]]
            umount "$tmp/writable"
            echo "PASS writable OverlayFS copy-up preserves original lower file"
            umount "$tmp/merged"
            echo "PASS real OverlayFS after temporary content links removed"
        fi
        echo "baseline $(xargs < "$tmp/expected") fallback $(xargs < "$tmp/mounted")"
        if [[ $rc == 0 ]] && cmp -s "$tmp/expected" "$tmp/mounted"; then
            echo "PASS $mode"; continue
        fi
    elif [[ $mode == blocked-link ]]; then
        if [[ $rc != 0 && ! -e $tmp/mounted && -f $tmp/modules/healthy/module.prop ]]; then
            ! compgen -G "$tmp/.content-*" >/dev/null || exit 1
            echo "PASS $mode"
            continue
        fi
    elif [[ $mode == blocked* ]]; then
        if [[ $rc == 0 && $(cat "$tmp/mounted") == healthy && -f $tmp/mnt/gpu/vendor/remaining &&
              -f $tmp/modules/disabled/disable && -f $tmp/modules/skipped/skip_mount &&
              -f $tmp/modules/gpu/module.prop && ! -e $tmp/modules/gpu/disable ]]; then
            ! compgen -G "$tmp/.content-*" >/dev/null || exit 1
            echo "PASS $mode"
            continue
        fi
    elif [[ $rc == 0 && $(cat "$tmp/mounted") == healthy && ! -e $tmp/mnt/gpu && -f $tmp/modules/gpu/module.prop ]]; then
        if [[ $mode == partial ]]; then
            test -f "$tmp/mnt/.stage.gpu/vendor/remaining"
            mode=retry bash "$tmp/mount.sh" > "$tmp/log" 2>&1
            test ! -e "$tmp/mnt/.stage.gpu"
            test "$(cat "$tmp/mounted")" = healthy
            echo "PASS next boot cleanup"
        fi
        echo "PASS $mode"; continue
    fi
    echo "FAIL $mode rc=$rc mounted=$(cat "$tmp/mounted" 2>/dev/null || true)"
    fail=1
done
if [[ ${2:-} == --inside ]]; then
    # Root plus one temporary directory leaves no inode for the first link.
    mkdir "$tmp/limited"
    command mount -t tmpfs -o size=1m,nr_inodes=2 tmpfs "$tmp/limited"
    sed -n '/^rom_is_gpu() {/,/^for ROM_C in /{ /^for ROM_C in /!p; }' \
        meta-overlayfs-rom/metamount.sh > "$tmp/helpers"
    (
        export LC_ALL=C
        unset -f ln mktemp rm
        MODDIR=$tmp/limited
        MODULE_DIR_ROM=$tmp/modules
        MNT_DIR=$tmp/mnt
        source "$tmp/helpers"
        ROM_ID=gpu
        ROM_C=$MNT_DIR/gpu
        log() { echo "$*"; }
        rom_exclude_gpu
        [[ $ROM_VIEW == "$MNT_DIR"/.content-* && -d $ROM_VIEW/healthy/vendor && ! -e $ROM_VIEW/gpu ]]
    ) 2>"$tmp/enospc"
    ! compgen -G "$tmp/limited/.content-*" >/dev/null || exit 1
    ! compgen -G "$tmp/mnt/.content-*" >/dev/null || exit 1
    grep -q 'No space left on device' "$tmp/enospc"
    umount "$tmp/limited"
    echo "PASS real inode exhaustion, complete retry and cleanup"
fi
exit "$fail"
