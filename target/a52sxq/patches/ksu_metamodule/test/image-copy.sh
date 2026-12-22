#!/usr/bin/env bash
# Exercise the installer with private directories, no mounts, root or device.
set -eu
cd "$(dirname "$0")/.."
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
img=$root/image
src=$root/src
mkdir -p "$src/system" "$src/vendor" "$img/example/system"
echo old > "$img/example/system/obsolete"
echo new > "$src/system/new"
echo vendor > "$src/vendor/file"
sed 's|^MNT_DIR=.*|MNT_DIR=$img|;s|^IMG_FILE=.*|IMG_FILE=$root/modules.img|' meta-overlayfs-rom/metainstall.sh > "$root/install"
run_install() (
    MODID=example
    MODPATH=$src
    ui_print() { :; }
    install_module() { [ "$mode" != failed-install ]; }
    mountpoint() { [ "$2" = "$img" ] && [ "$mode" != cold ] && [ "$mode" != unavailable ]; }
    mount() { [ "$mode" != unavailable ]; }
    chcon() { :; }
    set_perm() { :; }
    abort() { exit 42; }
    rm() {
        if [ "$mode" = partial ] || [ "$mode" = both ]; then
            for arg in "$@"; do
                if [ "$arg" = "$img/.previous.example" ] && [ -d "$arg" ]; then
                    command rm -f "$arg/system/stale"
                    return 1
                fi
                if [ "$arg" = "$img/.stage.example" ] && [ -d "$arg" ]; then
                    command rm -f "$arg/system/stale"
                    return 1
                fi
            done
        fi
        command rm "$@"
    }
    cp() {
        if [ "$1" = -af ] && [ "$2" = "$src/vendor" ] && [ "$mode" = copy ]; then return 1; fi
        command cp "$@"
    }
    mv() {
        if [ "$mode" = retire-fail ] && [ "$1" = "$img/.previous.example" ]; then return 1; fi
        if [ "$mode" = rename ] && [ "$2" = "$img/example" ]; then
            case "$1" in */.stage.*) return 1 ;; esac
        fi
        command mv "$@"
    }
    . "$root/install"
)
fail=0
for branch in overlay skip; do
    if [ "$branch" = skip ]; then touch "$src/skip_mount"; fi
    for mode in failed-install missing empty wrong duplicate; do
        mkdir -p "$img/example/system"
        echo old > "$img/example/system/obsolete"
        case "$mode" in
            failed-install) echo id=example > "$src/module.prop" ;;
            missing) rm -f "$src/module.prop" ;;
            empty) : > "$src/module.prop" ;;
            wrong) echo id=different > "$src/module.prop" ;;
            duplicate) printf 'id=example\nid=other\n' > "$src/module.prop" ;;
        esac
        rc=0
        run_install || rc=$?
        if [ "$rc" = 42 ] && [ -f "$img/example/system/obsolete" ] && [ ! -e "$img/example/system/new" ]; then
            echo "PASS $branch $mode"
        else
            echo "FAIL $branch $mode rc=$rc"
            fail=1
        fi
        rm -rf "$img/example"
    done
done
mkdir -p "$img/example/system"
echo old > "$img/example/system/obsolete"
rm -f "$src/skip_mount"
printf 'id=example\r\nname=Test\r\n' > "$src/module.prop"
for mode in copy rename success; do
    rc=0
    run_install || rc=$?
    if [ "$mode" = success ]; then
        if [ "$rc" = 0 ] && [ ! -e "$img/example/system/obsolete" ] &&
           cmp -s "$src/system/new" "$img/example/system/new" && cmp -s "$src/vendor/file" "$img/example/vendor/file"; then
            echo "PASS $mode"
            continue
        fi
    elif [ "$rc" = 42 ] && [ -f "$img/example/system/obsolete" ] && [ ! -e "$img/example/system/new" ]; then
        echo "PASS $mode"
        continue
    fi
    echo "FAIL $mode rc=$rc"
    fail=1
done
# Exercise the exact recovery block at both boundaries of the two renames.
sed -n '/^# ROM 13104:/,/^# ROM: copies of removed modules/p' meta-overlayfs-rom/metamount.sh > "$root/recover"
grep -q 'mv "$ROM_OLD"' "$root/recover"
MNT_DIR=$img
mv "$img/example" "$img/.previous.example"
mkdir "$img/.stage.example"
. "$root/recover"
cmp "$src/vendor/file" "$img/example/vendor/file"
[ ! -e "$img/.stage.example" ]
mkdir "$img/.previous.example"
touch "$img/.previous.example/stale"
. "$root/recover"
[ ! -e "$img/.previous.example" ]
cmp "$src/vendor/file" "$img/example/vendor/file"
echo "PASS interrupted before and after publication"
# An unexpected file or symlink is not a published replacement.
log() { :; }
# Abandoned staging can both occupy a retirement name and consume
# the space needed for a recovery rename. Inject the latter failure.
mkdir "$img/.stage.space" "$img/.previous.space"
echo original > "$img/.previous.space/data"
(
    mv() {
        if [[ $1 == "$img/.previous.space" && -d $img/.stage.space ]]; then
            echo "injected ENOSPC"
            return 1
        fi
        command mv "$@"
    }
    . "$root/recover"
)
if [[ -f $img/space/data && $(cat "$img/space/data") == original && ! -e $img/.stage.space ]]; then
    echo "PASS recovery after freeing staging space"
else
    echo "FAIL recovery deferred despite reclaimable staging space"
    fail=1
fi
mkdir "$img/.stage.busy" "$img/.previous.busy" "$img/busy"
echo obsolete > "$img/.previous.busy/data"
echo current > "$img/busy/data"
. "$root/recover"
if [[ $(cat "$img/busy/data") == current && ! -e $img/.stage.busy && ! -e $img/.previous.busy ]]; then
    echo "PASS stale stage and previous cleared in one boot"
else
    echo "FAIL stale stage blocked previous cleanup"
    fail=1
fi
# A failed cleanup must never turn mv into a nested directory move.
mkdir "$img/.stage.held" "$img/.previous.held" "$img/held"
echo backup > "$img/.previous.held/data"
(
    rm() { [[ ${!#} != "$img/.stage.held" ]] && command rm "$@"; }
    . "$root/recover"
)
[[ -f $img/.previous.held/data && ! -e $img/.stage.held/.previous.held ]]
echo "PASS blocked staging cleanup preserved backup"
mkdir "$root/foreign"
echo keep > "$root/foreign/sentinel"
for kind in file dangling linked occupied; do
    mkdir "$img/.previous.repair"
    echo original > "$img/.previous.repair/data"
    case $kind in
        file) echo conflict > "$img/repair" ;;
        dangling) ln -s "$root/missing" "$img/repair" ;;
        linked) ln -s "$root/foreign" "$img/repair" ;;
        occupied) echo conflict > "$img/repair"; echo keep > "$img/.conflict.repair" ;;
    esac
    . "$root/recover"
    if [[ $kind == occupied ]]; then
        if [[ -f $img/.previous.repair/data && $(cat "$img/.conflict.repair") == keep && $(cat "$img/repair") == conflict ]]; then
            echo "PASS recovery occupied"
        else
            echo "FAIL recovery occupied"
            fail=1
        fi
    elif [[ ! -L $img/repair && -f $img/repair/data && $(cat "$img/repair/data") == original ]] &&
        [[ -L $img/.conflict.repair || -f $img/.conflict.repair ]]; then
        echo "PASS recovery $kind"
    else
        echo "FAIL recovery $kind"
        fail=1
    fi
    [[ $(cat "$root/foreign/sentinel") == keep ]]
    rm -rf "$img/repair" "$img/.previous.repair" "$img/.conflict.repair"
done
# Kill cleanup after one deletion, then simulate loss of the live
# directory before recovery. Never promote the partially deleted tree.
for phase in publish boot skip; do
    rm -rf "$img/example" "$img/.previous.example" "$img/.stage.example"
    mkdir -p "$img/example/system"
    touch "$img/example/system/stale" "$img/example/system/remnant"
    if [[ $phase == publish ]]; then
        mode=partial
        run_install
        cmp "$src/system/new" "$img/example/system/new"
    else
        cp -a "$img/example" "$img/.previous.example"
        if [[ $phase == boot ]]; then
            (
                rm() { command rm -f "${!#}/system/stale"; return 1; }
                . "$root/recover"
            ) || true
        else
            touch "$src/skip_mount"
            mode=both
            rc=0
            run_install || rc=$?
            [[ $rc == 42 && -f $img/example/system/stale ]]
        fi
    fi
    [[ -f $img/.stage.example/system/remnant && ! -e $img/.stage.example/system/stale ]]
    [[ ! -e $img/.previous.example ]]
    rm -rf "$img/example"
    . "$root/recover"
    if [[ -e $img/example || -e $img/.stage.example ]]; then
        echo "FAIL $phase recovered retired content"
        fail=1
    else
        echo "PASS $phase retired content stayed retired"
    fi
done
touch "$src/skip_mount" "$root/modules.img"
for mode in unavailable cold interrupted partial both retire-fail; do
    mkdir -p "$img/example/system"
    touch "$img/example/system/stale"
    case "$mode" in
        both) mkdir -p "$img/.previous.example/system"; touch "$img/.previous.example/system/stale" ;;
        interrupted|partial|retire-fail) mv "$img/example" "$img/.previous.example" ;;
    esac
    rc=0
    run_install || rc=$?
    if [ "$mode" = partial ]; then
        [ -d "$img/.stage.example" ] && [ ! -e "$img/.previous.example" ] || fail=1
    fi
    . "$root/recover"
    if [ "$mode" = unavailable ] || [ "$mode" = both ] || [ "$mode" = retire-fail ]; then
        if [ "$rc" = 42 ] && [ -f "$img/example/system/stale" ]; then echo "PASS $mode"; continue; fi
    elif [ "$rc" = 0 ] && [ ! -e "$img/example" ]; then
        echo "PASS $mode"
        continue
    fi
    echo "FAIL $mode rc=$rc"
    fail=1
done
mode=conflict
rm -rf "$img/example"
mkdir -p "$img/.previous.example/system"
echo keep > "$img/.previous.example/system/original"
ln -s "$root/foreign" "$img/example"
rc=0
run_install || rc=$?
if [[ $rc == 42 && -L $img/example && -f $img/.previous.example/system/original ]]; then
    echo "PASS skip conflict"
else
    echo "FAIL skip conflict"
    fail=1
fi
exit "$fail"
