#!/system/bin/sh
# Called only from the signed Edify program. Both paths verify all three
# hashes and partition geometry. Only root-free installs own the retry
# journal and rollback copies. Rooted 5.4 uses the signed restore ZIP directly.
set -eu
mode=$1
conf=$2
shift 2
prefix=
if [ "${K4_KEEP_TESTMODE:-0}" = 1 ]; then prefix=${K4_KEEP_TEST_ROOT:?}; fi
work=$prefix/tmp/k4-rootfree
candidate=$prefix/tmp/k4-rootfree.zip
restore=$prefix/tmp/k4-rooted-restore.zip
section=5.4-rootfree
case "$mode" in
    prepare54|write54)
        section=5.4
        candidate=$restore
        work=$prefix/tmp/k4-rooted54
        ;;
esac
cache=$prefix/cache/recovery
journal=$cache/k4-rootfree-ota.pending
next=$cache/k4-rootfree-next-restore.zip
# RecoverySystem.handleAftermath removes ordinary files in /cache/recovery
# on first boot. Keep the published ZIP on the same filesystem but outside
# that sweep, even if /data is locked and Settings has never been opened.
rollback=$prefix/cache/kernel-5.4-restore.zip
legacy=$cache/kernel-5.4-restore.zip
parts="vendor_boot dtbo boot"  # boot last. A retry must always stay in the same mode.
# sed, not awk: toybox recoveries have no awk
get() { sed -n "/^\\[$(printf '%s' "$1" | sed 's/[.]/[.]/g')\\]\$/,/^\\[/{s/^$2=//p;}" "$conf" | head -n 1; }
# set -e ends this script without a word. at <step> says where it is, the trap names it in the recovery log.
STEP=start
at() { STEP=$1; }
trap 'rc=$?; [ "$rc" = 0 ] || printf "K4CAUSE action=kernel_switch step=rootfree_ota/%s expected=done got=exit:%s waiting_on=none since=unknown last_good=unknown src=kernel_selector\n" "$STEP" "$rc" >&2' EXIT
# Only a completed comparison can establish that a replacement is needed.
check() {
    local result
    [ -n "$2" ] || return 2  # the EXIT trap names the step
    result=$(sha256sum "$1") || return 2  # the EXIT trap names the step
    [ "${result%% *}" = "$2" ]
}
# mv treats an existing directory as a container, not the requested filename.
file_target() {
    [ ! -L "$1" ] && { [ ! -e "$1" ] || [ -f "$1" ]; }
}
# Recovery may have restarted or remapped devices between prepare and write.
# Check the complete ordered triplet before touching even the first device.
check_targets() {
    local seen="" identity
    if [ "${section:-5.4-rootfree}" = 5.4 ]; then
        [ ! -e "$journal" ] && [ ! -L "$journal" ] || return 1  # the EXIT trap names the step
    else
        file_target "$journal"
        file_target "$next"
        file_target "$rollback"
    fi
    for part in $parts; do
        [ "${1##*/}" = "$part" ]
        device=$prefix$1
        shift
        if [ "${K4_KEEP_TESTMODE:-0}" = 1 ]; then
            [ -f "$device" ]
            identity=$(stat -L -c '%d:%i' "$device")
            size=$(stat -L -c %s "$device")
        else
            [ -b "$device" ]
            # Compare the resolved block major/minor, not the by-name
            # path or inode. Two device nodes may name one partition.
            identity=$(stat -L -c '%t:%T' "$device")
            size=$(blockdev --getsize64 "$device")
        fi
        case "$identity" in ''|:*|*:|*[!0-9a-fA-F:]*) return 1;; esac
        case " $seen " in
            *" $identity "*) echo "duplicate kernel partition: $part" >&2; return 1;;
        esac
        seen="$seen $identity"
        [ -n "$size" ] && [ "$size" = "$(get "${section:-5.4-rootfree}" "${part}_size")" ] || return 1
    done
}
save_restore() {
    dest=$1
    file_target "$dest" || return 1  # the EXIT trap names the step
    # A retry may have enough space for the existing verified copy only.
    digest=$(get 5.4 sha256)
    if [ -f "$dest" ] && check "$dest" "$digest"; then return 0; fi
    # Only this private partial is disposable. A new random name per retry
    # would strand a large incomplete ZIP after a recovery restart.
    staged=$dest.part
    file_target "$staged" || return 1  # the EXIT trap names the step
    rm -f "$staged" || return 1  # the EXIT trap names the step
    (umask 077; set -C; : > "$staged") || return 1  # the EXIT trap names the step
    if cp "$restore" "$staged" && check "$staged" "$digest" && mv -f "$staged" "$dest" && check "$dest" "$digest"; then return 0; fi
    rm -f "$staged"
    return 1  # the EXIT trap names the step
}
# Match the exact record accepted by keep-kernel.sh preflight, including its newline.
check_journal() {
    [ ! -L "$journal" ] && [ -f "$journal" ] &&
        printf '%s\n' 5.4-rootfree | cmp -s - "$journal"
}
# Leave the previous ROM's readable rollback intact until all writes verify.
# Locked /data continues to rely on the persistent cache copy.
dst=$prefix/data/ota_package/kernel-5.4-restore.zip
data_next=$dst.rootfree-next
stage_data_restore() {
    data_source=
    file_target "$dst"
    if [ -f "$dst" ] && head -c 1 "$dst" >/dev/null 2>&1; then
        data_source=$dst
        if ! check "$dst" "$(get 5.4 sha256)"; then
            save_restore "$data_next"
            data_source=$data_next
        fi
    fi
}
prepare() {
    at verify_package
    check "$candidate" "$(get "$section" sha256)"
    if [ "$section" = 5.4-rootfree ]; then check "$restore" "$(get 5.4 sha256)"; fi
    mkdir -p "$work"
    for part in $parts; do
        at "unpack_$part"
        unzip -p "$candidate" "$part.img" > "$work/$part.img"
        check "$work/$part.img" "$(get "$section" "${part}_sha256")"
        want=$(get "$section" "${part}_size")
        [ "$(wc -c < "$work/$part.img" | tr -d ' ')" = "$want" ]
    done
    if [ "$section" = 5.4 ]; then
        check_targets "$@"
        return
    fi
    # Keep a version-matched recovery package on /cache even when TWRP cannot decrypt /data.
    mkdir -p "$cache"
    # Do not replace the previous ROM's rollback while that ROM may still be installed.
    check_targets "$@"
    # A completed install retires its journal but leaves a verified ZIP.
    # A same-build reinstall can reuse it too. Pending replacements take
    # precedence, and write_images verifies the chosen copy again.
    if [ -e "$journal" ]; then check_journal; fi
    # Reuse an older installer's verified copy without consuming another
    # ZIP's worth of space. Leave its old path intact until Android cleanup.
    if [ ! -e "$next" ] && [ ! -e "$rollback" ] && [ ! -L "$legacy" ] &&
       [ -f "$legacy" ] && check "$legacy" "$(get 5.4 sha256)"; then
        ln "$legacy" "$next" || save_restore "$next"
    fi
    if [ -e "$next" ] || [ ! -f "$rollback" ] ||
       ! check "$rollback" "$(get 5.4 sha256)"; then
        save_restore "$next"
    fi
    stage_data_restore
    # A retry may have zero cache blocks left. Preserve the existing
    # verified marker, and refuse a malformed record as preflight does.
    if [ ! -e "$journal" ]; then
        file_target "$journal.part"
        printf '%s\n' 5.4-rootfree > "$journal.part"
        mv -f "$journal.part" "$journal"
    fi
    sync
    check_journal
}
select_hash() {
    case "$1" in
        vendor_boot) want=$vendor_hash ;;
        dtbo) want=$dtbo_hash ;;
        boot) want=$boot_hash ;;
        *) return 1 ;;
    esac
}
write_images() {
    at check_partitions
    check_targets "$@"
    if [ "$section" = 5.4 ]; then
        check "$restore" "$(get 5.4 sha256)"
    else
        at verify_way_back
        check_journal
        source_zip=$next
        if [ ! -e "$next" ]; then source_zip=$rollback; fi
        [ -f "$source_zip" ]
        # Pin the rollback and image digests before touching any partition.
        # Readback must use the exact values that verified the staged files.
        restore_hash=$(get 5.4 sha256)
        check "$source_zip" "$restore_hash"
        stage_data_restore
    fi
    # Re-check all staged content before the first partition write, including on retries.
    at verify_images
    vendor_hash=$(get "$section" vendor_boot_sha256)
    dtbo_hash=$(get "$section" dtbo_sha256)
    boot_hash=$(get "$section" boot_sha256)
    check "$work/vendor_boot.img" "$vendor_hash"
    check "$work/dtbo.img" "$dtbo_hash"
    check "$work/boot.img" "$boot_hash"
    # Read all destinations before changing any of them. A failed read of
    # boot must not leave the first two partitions on a different revision.
    at read_partitions
    changed=""
    for target in "$@"; do
        part=${target##*/}
        select_hash "$part"
        if check "$prefix$target" "$want"; then
            continue
        else
            [ "$?" = 1 ] || return 1  # the EXIT trap names the step
            changed="$changed $part"
        fi
    done
    for target in "$@"; do
        part=${target##*/}
        case " $changed " in *" $part "*) ;; *) continue;; esac
        select_hash "$part"
        at "write_$part"
        dd if="$work/$part.img" of="$prefix$target" bs=1048576 conv=notrunc,fsync || return 1  # the EXIT trap names the step
        check "$prefix$target" "$want" || return 1  # the EXIT trap names the step
    done
    if [ "$section" = 5.4 ]; then return 0; fi
    at keep_way_back
    file_target "$source_zip"
    check "$source_zip" "$restore_hash"
    if [ "$source_zip" = "$next" ]; then mv -f "$next" "$rollback"; fi
    check "$rollback" "$restore_hash"
    if [ -n "$data_source" ]; then
        file_target "$dst"
        file_target "$data_source"
        check "$data_source" "$restore_hash"
        if [ "$data_source" = "$data_next" ]; then mv -f "$data_next" "$dst"; fi
        check "$dst" "$restore_hash"
        if [ "${K4_KEEP_TESTMODE:-0}" != 1 ]; then
            chown 1000:2001 "$dst"
            chmod 0644 "$dst"
            chcon u:object_r:ota_package_file:s0 "$dst"
        fi
    fi
    # Persist the new rollback before retiring the retry record.
    sync
    check_journal
    rm -f "$journal"
    sync
    [ ! -e "$journal" ] && [ ! -L "$journal" ]
}
[ "$#" = 3 ]
case "$mode" in
prepare|prepare54) prepare "$@";;
write|write54) write_images "$@";;
*) exit 2;;
esac
