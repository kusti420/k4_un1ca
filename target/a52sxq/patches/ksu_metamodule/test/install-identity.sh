#!/usr/bin/env bash
# Real pinned install_module body, synthetic ZIP and private trees only.
set -eu
cd "$(dirname "$0")/.."
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
git -C "$1" show 5b76b884c75f729a220bb317aa4a4fc78f0e0e9c:userspace/ksud/src/android/module/installer.sh |
    sed -n '/^install_module() {/,/^}/p; /^mktouch() {/,/^}/p; /^grep_prop() {/,/^}/p' > "$root/upstream"
test -s "$root/upstream"
sed 's|^MNT_DIR=.*|MNT_DIR=$root/image|;s|^IMG_FILE=.*|IMG_FILE=$root/modules.img|' \
    "${2:-meta-overlayfs-rom/metainstall.sh}" > "$root/install"
NVBASE=$root/adb
TMPDIR=$root/work
ZIPFILE=$root/sample.zip
BOOTMODE=true
KSU_MODULE=example
REPLACE=
REMOVE=
mkdir -p "$NVBASE/modules/example" "$root/image/example/system" "$root/source/system"
echo new > "$root/source/system/file"
printf 'id=example\nname=Test\nauthor=fixture\n' > "$root/source/module.prop"
if [[ -n ${INSTALL_TEST_BUSYBOX:-} ]]; then
    # qemu-user cannot reliably re-exec Android applets via /proc/self/exe.
    mkdir "$root/bin"
    cat > "$root/bin/unzip" <<'APPLET'
#!/bin/sh
exec qemu-aarch64 "$INSTALL_TEST_BUSYBOX" unzip "$@"
APPLET
    sed 's/ unzip / cmp /' "$root/bin/unzip" > "$root/bin/cmp"
    sed 's/ unzip / sha256sum /' "$root/bin/unzip" > "$root/bin/sha256sum"
    chmod +x "$root/bin/unzip" "$root/bin/cmp" "$root/bin/sha256sum"
fi
# Inject a short write after ksud pre-extraction, before install_module
# selects the destination from the temporary module.prop.
mkdir "$root/fault"
cat > "$root/fault/unzip" <<'FAULT'
#!/bin/sh
if [ "$mode" = custom-short ]; then
    if [ "$3" = customize.sh ]; then : > "$5/customize.sh"; exit 0; fi
elif [ "$mode" = custom-overwrite ]; then
    if [ "$3" = -x ]; then
        PATH=$original_path unzip "$@" || exit 1
        : > "$6/customize.sh"
        exit 0
    fi
elif [ "$mode" = custom-error ] || [ "$mode" = custom-missing ]; then
    if [ "$3" = customize.sh ]; then
        [ "$mode" = custom-missing ] && exit 0
        exit 1
    fi
elif [ "$3" = module.prop ] && [ "$5" = "$TMPDIR" ]; then
    echo id=exam > "$TMPDIR/module.prop"
    [ "$mode" = wrong-prop ] && exit 0
    exit 1
fi
PATH=$original_path exec unzip "$@"
FAULT
chmod +x "$root/fault/unzip"
export root NVBASE TMPDIR ZIPFILE BOOTMODE KSU_MODULE REPLACE REMOVE mode
cat > "$root/runner" <<'RUN'
    . "$root/upstream"
    set +e
    for func in mount_partitions api_level_arch_detect boot_actions chcon check_managed_features \
        print_title set_perm_recursive handle_partition ui_print set_perm; do
        eval "$func() { :; }"
    done
    if [ "$mode" = extract ]; then print_title() { echo collision > "$MODPATH/system"; }; fi
    is_legacy_script() { return 1; }
    # All fixture properties are plain text. Supply the missing host applet.
    dos2unix() { tr -d '\r'; }
    mountpoint() { return 0; }
    mount() { exit 88; }
    abort() { [ -z "$MODPATH" ] || rm -rf "$MODPATH"; exit 42; }
    if [ "$mode" = allocation ]; then mktemp() { return 1; }; fi
    if [ "$mode" = pending ]; then touch() { return 1; }; fi
    if [ "$mode" = live-update ]; then
        mktouch() { return 1; }
    fi
    if [ "$mode" = valid-retry ]; then
        touch() {
            if [ "$1" = "$NVBASE/modules/example/update" ]; then return 1; fi
            command touch "$@"
        }
    fi
    rm() {
        case $mode in
            live-remove|live-disable)
                if [ "$1" = -rf ] && [ "$2" = "$NVBASE/modules/example/${mode#live-}" ]; then return 1; fi ;;
        esac
        command rm "$@"
    }
    cp() {
        case $mode in
            live-prop) if [ "$3" = "$NVBASE/modules/example/module.prop" ]; then return 1; fi ;;
            snapshot) if [ "$1" = -p ]; then return 1; fi ;;
            copy*) if [ "$1" = -af ] && [ "$2" = "$NVBASE/modules_update/example/system" ]; then return 1; fi ;;
        esac
        command cp "$@"
    }
    . "$root/install"
    exit 0
RUN
failed=0
live=$NVBASE/modules/example
mkdir -p "$NVBASE/modules_update/neighbor"
echo keep > "$NVBASE/modules_update/neighbor/sentinel"
for mode in missing copy copy-disabled copy-removed copy-enabled copy-first copy-fresh copy-extra vanished partial-loss allocation pending snapshot early cleanup-fail copy-trap valid-trap valid-probe valid-retry valid-preference valid dir link parent-link extract live-prop live-update live-disable live-remove alias staged-link live-link live-dir short-prop wrong-prop custom-error custom-missing custom-short custom-overwrite valid-empty valid-optional valid-skip occupied; do
    mkdir -p "$root/image/example/system"
    echo old > "$root/image/example/system/file"
    printf 'id=example\nname=Original\n' > "$live/module.prop"
    touch "$live/disable" "$live/remove"
    rm -f "$live/update"
    case $mode in
        copy-disabled) rm "$live/remove" ;;
        copy-removed) rm "$live/disable" ;;
        copy-enabled) rm "$live/disable" "$live/remove" ;;
        copy-first) rm "$live/disable" "$live/remove" "$live/module.prop" ;;
    esac
    mkdir "$root/saved"
    cp -a "$live/." "$root/saved/"
    case $mode in copy-fresh|copy-extra) rm -rf "$live" ;; esac
    rm -f "$root/cleanup"
    case $mode in
        partial-loss) echo keep > "$live/.other"; echo "rm -rf '$live'; exit 1" ;;
        vanished) echo "rm -rf '$live'; exit 1" ;;
        copy-extra) echo "mkdir '$live'; echo keep > '$live/extra'" ;;
        missing) echo SKIPUNZIP=1 ;;
        valid-empty) : ;;
        custom-overwrite) echo 'exit 1' ;;
        custom-error|custom-missing|custom-short|valid-skip)
            echo SKIPUNZIP=1
            echo 'unzip -o "$ZIPFILE" module.prop -d "$MODPATH"'
            echo 'mkdir -p "$MODPATH/system"'
            echo 'echo new > "$MODPATH/system/file"'
            echo 'echo ran > "$root/custom-ran"' ;;
        parent-link)
            echo "mv '$live' '$root/original'"
            echo "ln -s '$NVBASE/modules_update/neighbor' '$live'"
            echo 'exit 1' ;;
        dir|link|occupied)
            echo "rm '$live/module.prop'"
            if [[ $mode == link ]]; then
                echo "ln -s '$NVBASE/modules_update/neighbor' '$live/module.prop'"
            else
                echo "mkdir '$live/module.prop'"
                if [[ $mode == occupied ]]; then echo "echo keep > '$live/module.prop/data'"; fi
            fi
            echo 'exit 1' ;;
        alias) echo "trap 'ln -f $live/module.prop $NVBASE/modules_update/example/module.prop' EXIT" ;;
        staged-link) echo "trap 'ln -sf $live/module.prop $NVBASE/modules_update/example/module.prop' EXIT" ;;
        live-link) echo "trap 'ln -sf $NVBASE/modules_update/example/module.prop $live/module.prop' EXIT" ;;
        live-dir) echo "trap 'rm $live/module.prop && mkdir $live/module.prop' EXIT" ;;
        valid-preference) echo "trap 'touch $live/disable' EXIT" ;;
        valid-probe) echo 'unzip -o "$ZIPFILE" optional.txt -d "$MODPATH" || true' ;;
        early) echo 'exit 0' ;;
        cleanup-fail) echo "trap 'exit 23' EXIT" ;;
        *-trap) echo "trap 'echo cleaned >> $root/cleanup' EXIT" ;;
        *) echo ':' ;;
    esac > "$root/source/customize.sh"
    rm -f "$root/custom-ran" "$ZIPFILE" "$root/source/system/unrequested"
    case $mode in custom-*|valid-skip|valid-optional) touch "$root/source/system/unrequested" ;; esac
    if [[ $mode == valid-optional ]]; then
        (cd "$root/source"; zip -qr "$ZIPFILE" module.prop system)
    else
        (cd "$root/source"; zip -qr "$ZIPFILE" module.prop customize.sh system)
    fi
    rc=0
    # ksud extracts the archive before invoking the installer.
    rm -rf "$NVBASE/modules_update/example"
    unzip -oq "$ZIPFILE" -d "$NVBASE/modules_update/example"
    runner_path=$PATH
    if [[ -n ${INSTALL_TEST_BUSYBOX:-} ]]; then runner_path="$root/bin:$PATH"; fi
    if [[ $mode == short-prop || $mode == wrong-prop || $mode == custom-* ]]; then
        mkdir -p "$NVBASE/modules_update/exam"
        echo untouched > "$NVBASE/modules_update/exam/sentinel"
        export original_path=$runner_path
        runner_path="$root/fault:$runner_path"
    fi
    if [[ -n ${INSTALL_TEST_BUSYBOX:-} ]]; then
        PATH="$runner_path" ASH_STANDALONE=1 qemu-aarch64 "$INSTALL_TEST_BUSYBOX" sh "$root/runner" >"$root/log" 2>&1 &
        wait "$!" || rc=$?
    else
        PATH="$runner_path" bash "$root/runner" >"$root/log" 2>&1 || rc=$?
    fi
    if [[ $mode == short-prop || $mode == wrong-prop ]]; then
        if [[ $(cat "$NVBASE/modules_update/exam/sentinel" 2>/dev/null || true) != untouched ]]; then
            echo "FAIL $mode changed neighboring update"
            failed=1
        fi
    fi
    [[ $(cat "$NVBASE/modules_update/neighbor/sentinel") == keep ]]
    if [[ $mode == custom-* && -e $root/custom-ran ]]; then
        echo "FAIL $mode ran customization after unwanted extraction"
        failed=1
    fi
    if [[ $mode == valid-skip ]]; then
        [[ -f $root/custom-ran && ! -e $root/image/example/system/unrequested ]]
        [[ ! -e $NVBASE/modules_update/example/system/unrequested ]]
    elif [[ $mode == valid-optional ]]; then
        [[ -f $root/image/example/system/unrequested ]]
    fi
    value=$(cat "$root/image/example/system/file" 2>/dev/null || echo absent)
    echo "$mode rc=$rc overlay=$value"
    if [[ $mode != valid* && -e $NVBASE/modules_update/example ]]; then
        echo "FAIL $mode left pending update"
        failed=1
    fi
    if [[ $mode == copy-fresh || $mode == copy-extra ]]; then
        [[ $rc == 42 && $value == old ]]
        if [[ $mode == copy-fresh && -e $live ]]; then
            echo "FAIL fresh install left metadata directory"
            failed=1
        elif [[ $mode == copy-extra ]]; then
            [[ $(ls -A "$live") == extra && $(cat "$live/extra") == keep ]]
        fi
        rm -rf "$live"
        mv "$root/saved" "$live"
        continue
    fi
    if [[ $mode == partial-loss ]]; then
        [[ $rc == 1 && $value == old && -d $live && -z $(ls -A "$live") ]]
        diff -r "$root/saved" "$NVBASE"/.module-state-*
        rm -rf "$root/saved" "$NVBASE"/.module-state-*
        echo "PASS partial-loss backup retained"
        continue
    fi
    if [[ $mode == parent-link ]]; then
        [[ $rc == 1 && $value == old && -L $live ]]
        [[ $(ls -A "$NVBASE/modules_update/neighbor") == sentinel ]]
        diff -r "$root/saved" "$NVBASE"/.module-state-*
        rm "$live"
        mv "$root/original" "$live"
        rm -rf "$root/saved" "$NVBASE"/.module-state-*
        echo "PASS parent-link backup retained"
        continue
    fi
    if [[ $mode == occupied ]]; then
        [[ $rc == 1 && $value == old && $(cat "$live/module.prop/data") == keep ]]
        cmp "$root/saved/module.prop" "$NVBASE"/.module-state-*/module.prop
        [[ ! -e $live/module.prop/module.prop ]]
        echo "PASS occupied backup retained"
        continue
    fi
    if [[ $mode == *-trap ]]; then
        if [[ $(cat "$root/cleanup" 2>/dev/null || true) != cleaned ]]; then
            echo "FAIL $mode module cleanup"
            failed=1
        else
            echo "PASS $mode module cleanup"
        fi
    fi
    if [[ $mode != valid* ]]; then
        expected=42
        case $mode in
            allocation|pending|snapshot|early|dir|link|vanished) expected=1 ;;
            cleanup-fail) expected=23 ;;
        esac
        if [[ $rc == "$expected" && $value == old ]] && diff -r "$root/saved" "$live"; then
            echo "PASS $mode metadata restored"
        else
            echo "FAIL $mode metadata or status"
            tail -6 "$root/log"
            failed=1
        fi
    else
        [[ $rc == 0 && $value == new && ! -e $live/remove && -f $live/update ]]
        if [[ $mode == valid-preference ]]; then
            [[ -f $live/disable ]]
        else
            [[ ! -e $live/disable ]]
        fi
        cmp "$root/source/module.prop" "$live/module.prop"
        cmp "$root/source/module.prop" "$NVBASE/modules_update/example/module.prop"
    fi
    if [[ $mode == live-dir || $mode == live-link ]]; then
        rm -rf "$live/module.prop"
    fi
    if [[ $mode == dir || $mode == link ]]; then
        [[ ! -e $NVBASE/modules_update/neighbor/module.prop ]] || failed=1
        rm -rf "$live/module.prop"
    fi
    mkdir -p "$live"
    rm -rf "$root/saved"
    if compgen -G "$NVBASE/.module-state-*" >/dev/null; then
        echo "FAIL $mode leaked snapshot"
        failed=1
        rm -rf "$NVBASE"/.module-state-*
    fi
done
exit "$failed"
