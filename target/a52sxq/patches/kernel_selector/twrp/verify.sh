#!/system/bin/sh
# Kernel package helper (target/a52sxq/patches/kernel_selector), run by the package's updater-script in TWRP:
#   verify.sh fits  <device> <size>...            every partition exists and holds at least <size> bytes
#   verify.sh check <device> <size> <sha256>...   the first <size> bytes of every partition hash to <sha256>
# remember-rootfree records a stand-alone switch so an interrupted flash can resume in the same mode.
# fits and check only read partitions. Exit 0 means success.
mode=$1
shift
rc=0
# Compare canonical decimal strings. Recovery mksh arithmetic can
# wrap large values and interpret nonnumeric input as expressions.
valid_bytes() {
	case "$1" in ''|0*|*[!0-9]*) return 1;; esac
	[ "${#1}" -lt 19 ] || { [ "${#1}" -eq 19 ] && [ "$1" \< 9223372036854775808 ]; }
}
# Verify pipeline support before fits permits any image writes.
case $mode in
fits|check)
	(set -o pipefail && ! (false | true)) || exit 1  # the updater-script stops with its own text for this check
	;;
esac
case $mode in
check-board)
    case "$1" in
        6.12|6.12-*)
            # board.sh is included by KSEL_PACK. A missing helper is a packaging error.
            command -v ksel_early_board >/dev/null 2>&1 || exit 1  # the updater-script stops with its own text for this check
            if ksel_early_board; then exit 1; fi  # the updater-script stops with its own text for this check
            ;;
    esac
    ;;
check-boot-flag|normal-boot)
    dev=/dev/block/by-name/param
    if [ "${K4_KSEL_TESTMODE:-0}" = 1 ]; then
        dev=${K4_KEEP_TEST_ROOT:?}/param
        [ -f "$dev" ] || exit 1  # the updater-script stops with its own text for this check
    else
        [ -b "$dev" ] || exit 1  # the updater-script stops with its own text for this check
    fi
    flag() {
        value=$(od -An -N1 -tu1 "$dev") || return 1  # the updater-script stops with its own text for this check
        printf '%s' "$value" | tr -d '[:space:]'
    }
    value=$(flag) || exit 1
    case "$value" in
        0|1|2) ;;
        *) exit 1 ;;
    esac
    [ "$mode" = check-boot-flag ] && exit 0
    # A previous attempt can leave 1 visible even after sync failed.
    if [ "$value" = 2 ]; then
        printf '\001' | dd of="$dev" bs=1 count=1 conv=notrunc || exit 1
        value=1
    fi
    # Preserve 0 on plain restarts and require 1 after a recovery reset.
    sync && observed=$(flag) && [ "$observed" = "$value" ] || exit 1  # the updater-script stops with its own text for this check
    ;;
check-intent|remember-rootfree|clear-intent)
	root=
	if [ "${K4_KSEL_TESTMODE:-0}" = 1 ]; then
		root=${K4_KEEP_TEST_ROOT:?}
	elif ! grep -q ' /cache ' /proc/mounts; then
		mount /cache || exit 1  # the updater-script stops with its own text for this check
	fi
	dir=$root/cache/recovery
	mkdir -p "$dir" || exit 1  # the updater-script stops with its own text for this check
	marker=$dir/k4-rootfree-ota.pending
	[ ! -L "$marker" ] && { [ ! -e "$marker" ] || [ -f "$marker" ]; } || exit 1  # the updater-script stops with its own text for this check
	case $mode in
	check-intent) exit 0 ;;
	clear-intent)
		[ -e "$marker" ] || exit 0
		rm -f "$marker" && sync && [ ! -e "$marker" ] && [ ! -L "$marker" ] || exit 1  # the updater-script stops with its own text for this check
		;;
	remember-rootfree)
		tmp=$(mktemp "$dir/k4-rootfree-intent.XXXXXX") || exit 1  # the updater-script stops with its own text for this check
		if printf '%s\n' 5.4-rootfree > "$tmp" && mv -f "$tmp" "$marker" &&
		   [ ! -e "$tmp" ] && [ -f "$marker" ] && sync &&
		   printf '%s\n' 5.4-rootfree | cmp -s - "$marker"; then exit 0; fi
		rm -f "$tmp"
		exit 1
		;;
	esac
	;;
fits)
	seen=,
	[ "$#" -gt 0 ] && [ $(( $# % 2 )) -eq 0 ] || exit 1  # the updater-script stops with its own text for this check
	while [ $# -ge 2 ]; do
		if [ "${K4_KSEL_TESTMODE:-0}" = 1 ] && [ -f "$1" ]; then
			identity=$(stat -L -c '%d:%i' "$1") || exit 1  # the updater-script stops with its own text for this check
			psz=$(stat -L -c %s "$1") || exit 1  # the updater-script stops with its own text for this check
		elif [ -b "$1" ]; then
			# Follow by-name links. Equal-sized images can target the same
			# partition even when the device paths differ.
			identity=$(stat -L -c '%t:%T' "$1") || exit 1  # the updater-script stops with its own text for this check
			psz=$(blockdev --getsize64 "$1") || exit 1  # the updater-script stops with its own text for this check
		else
			echo "missing partition: $1"
			exit 1
		fi
		case "$identity" in :*|*:|*[!0-9a-fA-F:]*) exit 1;; *:*) ;; *) exit 1;; esac
		case "$seen" in
			*,"$identity",*) echo "duplicate kernel partition: $1"; exit 1;;
		esac
		seen="$seen$identity,"
		if ! valid_bytes "$psz" || ! valid_bytes "$2" ||
		   [ "${#psz}" -lt "${#2}" ] ||
		   { [ "${#psz}" -eq "${#2}" ] && [ "$psz" \< "$2" ]; }; then
			echo "partition $1 is ${psz:-?} bytes, the image $2"
			exit 1
		fi
		echo "ok $1 ($psz bytes)"
		shift 2
	done
	;;
check)
	[ "$#" -gt 0 ] && [ $(( $# % 3 )) -eq 0 ] || exit 1  # the updater-script stops with its own text for this check
	set -o pipefail
	while [ $# -ge 3 ]; do
		valid_bytes "$2" && [ "${#3}" -eq 64 ] || exit 1  # the updater-script stops with its own text for this check
		got=$(head -c "$2" "$1" | sha256sum) || {
			echo "cannot verify $1: read or checksum failed"
			exit 1
		}
		got=${got%% *}
		if [ "$got" = "$3" ]; then
			echo "verified $1"
		else
			echo "MISMATCH $1: $got, expected $3"
			rc=1
		fi
		shift 3
	done
	;;
*)
	echo "usage: verify.sh fits|check ..."
	rc=2
	;;
esac
exit $rc
