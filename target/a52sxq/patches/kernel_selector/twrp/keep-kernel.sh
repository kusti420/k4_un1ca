#!/system/bin/sh
# Kernel selector (target/a52sxq/patches/kernel_selector): "the selected kernel survives a ROM update".
# Shipped in the ROM zip as kernels/keep-kernel.sh next to kernels/kernels.conf (this build's installed manifest) and
# run by the ROM zip's updater-script in TWRP AFTER it wrote the system partitions and this build's own boot,
# vendor_boot and dtbo (lib.sh KSEL_KEEP_EDIFY writes those lines):
#   keep-kernel.sh probe   <conf> <rom>         what is to do, as /tmp/k4-keep-kernel.prop for the script's
#                                               file_getprop(): keep=<id> (Settings has <id> selected and this build
#                                               ships it; else empty), state=none | selected | missing (selected, but
#                                               not a kernel of this build: recorded) | locked (/data/ota_package
#                                               cannot be read in this recovery: its files are there but none opens,
#                                               the key is not loaded, so the selection cannot be told), result=
#   keep-kernel.sh install <conf> <id> <rom>    installs this build's <id> package over the new images and sets
#                                               result=kept or result=failed in the same file
# The updater trusts the answer only after a successful exit. No selection is
# a normal probe result. A failed install triggers the default image fallback.
#
# "Selected" is what Settings recorded in /data/ota_package/kernel-switch.state (KernelModel): the kernel of a switch
# that is still pending (pending=<id>: the user asked for it last), else the last kernel switched to (selected=<id>).
# No state file, no such line, or the default kernel: nothing is selected, nothing is done or written.
#
# install: 1. mounts the freshly written system image read-only (its own mount, never one TWRP already has) and checks
#             that its /system/etc/kernels/kernels.conf is byte for byte the one in the ROM zip;
#          2. copies this build's default package to /data/ota_package/kernel-<default>-restore.zip (sha256 from the
#             manifest): the way back must be the NEW build's before another kernel is written;
#          3. copies this build's <id> package to /data/ota_package (sha256 from the manifest) and runs its own
#             installer (META-INF/com/google/android/update-binary <api> <fd> <zip>, as a recovery does). It sees the
#             new build's images in the partitions, so a package that builds on them (6.12: an AnyKernel-style zip) and
#             backs them up first gets exactly the new build's;
#          4. checks the release in boot and the 6.12 variant in vendor_boot.
# The selected ID determines the exact package. Both 6.12 variants share a release,
# so verify the installed command line against the manifest before reporting success.
# While it runs, kernel-switch.state says keep=<id> keepResult=running keepRom=<rom>: a recovery that dies half-way
# leaves that, and Settings reads a leftover "running" as not kept (interrupted). Every failure is recorded as
# keepResult=failed keepWhy=<code> and ends with result=failed and exit 1: the updater-script then writes this build's
# boot, vendor_boot and dtbo again and says so. Success: keepResult=kept. Settings (KernelModel.status) shows the truth
# from the running kernel and these lines.
# Which kernel is installed on the phone is read from the device itself, BEFORE the ROM zip writes its images:
#   keep-kernel.sh identify <conf> <boot device> <vendor_boot device>
# reads the boot (and vendor_boot) partition as it is now and writes /tmp/k4-keep-kernel.ident (kernel=<id> or empty,
# kind=exact|family|none|unreadable, release=): "exact" = the partition is byte for byte this build's default boot.img
# (boot_sha256/boot_size of the manifest); "family" = the kernel release in the image matches a built-in kernel's uname
# pattern, told apart from a same-release sibling by its marker / marker_absent strings (androidboot.<name>=<value> in
# the boot image or the vendor_boot image, as KernelModel.running() does with the boot properties). An older prebuilt that
# is not byte-identical to the shipped one is therefore still recognised, and this build's package of that family is
# what gets installed. Only the image itself is read, as its Android header says (stale bytes behind a smaller image do not count).
# Decision order for probe/install: (0) this flash's installer menu answer (/tmp/k4-kernel-chosen, see menu_choose);
# (1) the Settings choice in /data/ota_package/kernel-switch.state, when it can be read
# and records a choice; (2) else the installed kernel from identify; (3) else (neither known) the default, with state=
# unknown / locked (the updater-script prints a loud warning). The choice never depends on /data being readable: a
# locked /data (FBE, TWRP without decryption) falls to (2). With /data locked the packages are staged in /tmp (the
# recovery's ramdisk) instead of /data/ota_package, the restore zip is not renewed and the state file is not touched
# (Settings sees the installed kernel after the restart anyway). A non-default answer from (2) adds from=installed to
# the probe's answer file.
# Never writes a partition itself. Log: /tmp/k4-keep-kernel.log, copied to /cache/recovery/k4-keep-kernel.log.
#
# K4_KEEP_TESTMODE=1 is only set by test/run.sh: K4_KEEP_TEST_ROOT then stands in for / (data/ota_package, cache, tmp,
# dev/boot as a file, system = the mounted system image) and K4_KEEP_TEST_OUTFD for the recovery's pipe.
umask 022
MODE=$1
# menu-plan <conf> <boot device> <vendor_boot device>: the preflight's menu decision without asking or recording
# anything: writes /tmp/k4-kernel-menu.plan (options=<ids in menu order>, preselect=<id>; options= empty when the
# menu would not run). The ROM zip's AROMA front end (META-INF/com/google/android/update-binary) shows exactly these
# and answers through /tmp/k4-kernel-choice, which preflight's menu_choose then validates as before.
PLANMODE=0
if [ "$MODE" = menu-plan ]; then MODE=preflight; PLANMODE=1; fi
CONF=$2
BOOTDEV=${3:-}
VBOOTDEV=${4:-}
R=""
TESTMODE=${K4_KEEP_TESTMODE:-0}
[ "$TESTMODE" = 1 ] && R=${K4_KEEP_TEST_ROOT:-}
OTA=$R/data/ota_package
STATE=$OTA/kernel-switch.state
CACHE=$R/cache
T=$R/tmp/k4-keep-kernel
LOG=$R/tmp/k4-keep-kernel.log
PROP=$R/tmp/k4-keep-kernel.prop
IDENT=$R/tmp/k4-keep-kernel.ident
# installer menu: HOOK = a graphical front end's answer (one id), read once; CHOSEN = this flash's decision
HOOK=$R/tmp/k4-kernel-choice
CHOSEN=$R/tmp/k4-kernel-chosen
PLAN=$R/tmp/k4-kernel-menu.plan
LOCKED=0
DID=""
DSRC=""
DST=none
MP=""
OWN_MP=0
OUTFD=""
ID=""
ROM=""

# ------------------------------------------------------------------------------ output
# The recovery's pipe: the updater was started as "<updater> <api> <fd> <zip>" and run_program's child inherits the fd.
find_outfd() {
	OUTFD=""
	if [ "$TESTMODE" = 1 ]; then
		OUTFD=${K4_KEEP_TEST_OUTFD:-}
		return 0
	fi
	api=$(tr '\0' '\n' < "/proc/$PPID/cmdline" 2>/dev/null | sed -n 2p)
	fd=$(tr '\0' '\n' < "/proc/$PPID/cmdline" 2>/dev/null | sed -n 3p)
	case $api in ''|*[!0-9]*) return 0;; esac
	case $fd in ''|*[!0-9]*) return 0;; esac
	case $(readlink "/proc/self/fd/$fd" 2>/dev/null) in pipe:*) OUTFD=$fd;; esac
	return 0
}
log() { printf '%s\n' "$*" >> "$LOG" 2>/dev/null; }
# note: detail for the recovery log only (stderr + our log), never the screen. Owner 2026-12-20: the installer screen
# shows the version, ROM name, device, the kernel menu, one line per phase and errors; the why goes here.
note() { printf '%s\n' "$*" >&2; log "$*"; }
ui_print() {
	if [ -n "$OUTFD" ] && [ -e "/proc/self/fd/$OUTFD" ]; then
		printf 'ui_print %s\nui_print\n' "$*" >> "/proc/self/fd/$OUTFD"
		# AOSP/LineageOS recovery shows a child's ui_print only on screen (PrintOnScreenOnly); its stderr goes to
		# the recovery log. TWRP logs both. Without this a refusal left no reason in a saved log (9.3.229).
		printf '%s\n' "$*" >&2
	else
		printf '%s\n' "$*"
	fi
	log "$*"
}

# ------------------------------------------------------------------------------ manifest and state
re_id() { printf '%s' "$1" | sed 's/[.]/[.]/g'; }
ok_id() { case $1 in ''|*[!A-Za-z0-9._-]*) return 1;; esac; return 0; }
# cget <id> <key>: the value of key in block [id] of the manifest (empty if unset)
cget() {
	local values
	values=$(sed -n "/^\[$(re_id "$1")\]\$/,/^\[/{s/^$2=//p;}" "$CONF" 2>/dev/null) || return 1  # manifest not readable: every caller passes it on
	printf '%s\n' "$values" | head -n 1
}
cids() { sed -n 's/^\[\([A-Za-z0-9._-]*\)\]$/\1/p' "$CONF" 2>/dev/null; }
default_id() {
	# 1 means no default was declared, 2 means the list could not be read.
	local ids flag i
	ids=$(cids) || return 2  # 2 = manifest not readable: every caller passes it on
	for i in $ids; do
		flag=$(cget "$i" default) || return 2  # 2 = manifest not readable: every caller passes it on
		[ "$flag" = 1 ] && { printf '%s' "$i"; return 0; }
	done
	return 1
}
# sget <key>: the last value of key in the state file (as KernelModel.readState: later lines win)
# Hold the last match, including empty values. A pipeline hides read errors.
record_value() {
	sed -n -e "/^$1=/{
		s/^$1=//
		s/\r//g
		$3
		h
	}" -e '$ {
		g
		p
	}' "$2" 2>/dev/null || return $?
}
sget() { record_value "$1" "$STATE" 's/^[ 	]*//; s/[ 	]*$//'; }
# shipped <id>: this build has an installable package for it
# Return 1 only for a known unavailable package. Read errors return 2.
shipped() {
	local enabled package digest
	enabled=$(cget "$1" enabled) || return 2  # 2 = manifest not readable: every caller passes it on
	[ "$enabled" = 1 ] || return 1  # answer: not shipped
	package=$(cget "$1" package) || return 2  # 2 = manifest not readable: every caller passes it on
	case "$package" in ''|*/*) return 1;; *.zip) ;; *) return 1;; esac
	digest=$(cget "$1" sha256) || return 2  # 2 = manifest not readable: every caller passes it on
	[ -n "$digest" ]
}
selection_status() {
	if shipped "$1"; then
		DST=selected
	else
		[ "$?" = 1 ] || return 1  # decide passes it on, its caller names it
		DST=missing
	fi
}
# Match Settings' same-directory rename. Preserve the existing owner, group,
# mode and SELinux context before exposing a complete replacement.
publish_state() {
	local tmp owner mode label
	tmp=$1
	owner=$(stat -c '%u:%g' "$STATE") || return 1  # the caller logs it and keeps the old file
	mode=$(stat -c '%a' "$STATE") || return 1  # the caller logs it and keeps the old file
	cat "$T/state.new" > "$tmp" && cmp -s "$T/state.new" "$tmp" || return 1  # the caller logs it and keeps the old file
	chown "$owner" "$tmp" && chmod "$mode" "$tmp" || return 1  # the caller logs it and keeps the old file
	[ "$(stat -c '%u:%g:%a' "$tmp")" = "$owner:$mode" ] || return 1  # the caller logs it and keeps the old file
	if [ "$TESTMODE" != 1 ]; then
		label=$(stat -c '%C' "$STATE") || return 1  # the caller logs it and keeps the old file
		case "$label" in u:object_r:*:*) ;; *) return 1;; esac
		if [ "$(stat -c '%C' "$tmp")" != "$label" ]; then
			chcon "$label" "$tmp" && [ "$(stat -c '%C' "$tmp")" = "$label" ] || return 1  # the caller logs it and keeps the old file
		fi
	fi
	sync && [ ! -L "$STATE" ] && [ -f "$STATE" ] && cmp -s "$T/state.old" "$STATE" &&
		mv -f "$tmp" "$STATE" && sync
}
# state_put <key=value>...: replace only the recovery status lines.
state_put() {
	[ -f "$STATE" ] && [ "$LOCKED" != 1 ] || return 0
	mkdir -p "$T" 2>/dev/null || log "workspace: mkdir failed ($?)"
	# A failed filter must never turn a partial read into the saved selection.
	cat "$STATE" > "$T/state.old" || { log "state: cannot snapshot selection"; return 0; }
	grep -v -E '^(keep|keepResult|keepWhy|keepRom)=' "$T/state.old" > "$T/state.new"
	case $? in
		0) ;;
		1) [ ! -s "$T/state.new" ] || return 0;; # no non-keep lines
		*) log "state: cannot filter selection"; return 0;;
	esac
	printf '%s\n' "$@" >> "$T/state.new" || { log "state: cannot append status"; return 0; }
	local replacement
	replacement=$(mktemp "$STATE.XXXXXX") || { log "state: cannot stage status"; return 0; }
	if ! publish_state "$replacement"; then
		rm -f "$replacement"
		log "state: cannot publish status or selection changed"
		return 0
	fi
	log "state file: $*"
}

# Verify the complete recovery handoff before the next phase consumes it.
write_record() {
	local dest
	dest=$1
	shift
	[ ! -L "$dest" ] && { [ ! -e "$dest" ] || [ -f "$dest" ]; } || return 1  # a link or folder in the way: every caller passes it on
	printf '%s\n' "$@" > "$dest" && printf '%s\n' "$@" | cmp -s - "$dest"
}
prop_put() {
	write_record "$PROP" "$@"
}
# is_locked: /data/ota_package is there but cannot be read
is_locked() {
	[ -d "$OTA" ] || return 1  # answer: not locked
	if [ -e "$STATE" ]; then
		head -c 1 "$STATE" > /dev/null 2>&1 && return 1  # answer: not locked
		return 0
	fi
	# no state file by its name: either nothing was ever selected, or the names are encrypted too
	n=0
	for f in "$OTA"/* "$OTA"/.[!.]*; do
		[ -e "$f" ] || [ -L "$f" ] || continue
		n=$((n + 1))
		[ ! -L "$f" ] || continue
		if [ -d "$f" ]; then ls "$f" > /dev/null 2>&1 && return 1  # answer: not locked
		elif [ -f "$f" ]; then head -c 1 "$f" > /dev/null 2>&1 && return 1; fi  # answer: not locked
	done
	[ "$n" -gt 0 ]
}

# ------------------------------------------------------------------------------ which kernel is to be kept
# explicit_id: the kernel Settings recorded (pending first, else selected), even when it is the default; empty = none
# recorded or not readable
explicit_id() {
	[ -f "$STATE" ] && [ -r "$STATE" ] || return 0
	w=$(sget pending) || return 1  # state file not readable: decide and menu_choose pass it on
	[ -n "$w" ] || w=$(sget selected) || return 1  # state file not readable: decide and menu_choose pass it on
	ok_id "$w" || return 0
	printf '%s' "$w"
}
# err <what>: remembered by the function that failed, named by the caller that gives up
why=""
err() { why=$1; }
iget() { record_value "$1" "$IDENT" ""; }
# decide: sets DID (kernel id to keep, empty = the default stays), DSRC (settings | installed | empty) and DST
# (none | selected | missing | locked | unknown). Needs LOCKED.
decide() {
	DID=""
	DSRC=""
	DST=none
	# (0) the installer menu's answer for this flash (preflight, menu_choose): it wins over everything below
	if [ -f "$CHOSEN" ]; then
		e=$(sed -n 1p "$CHOSEN" 2>/dev/null) || { err "menu answer not readable"; return 1; }
		ok_id "$e" || { err "menu answer is no kernel id"; return 1; }
		DSRC=menu
		d=$(default_id) || { [ "$?" = 1 ] || { err "default kernel not readable in the manifest"; return 1; }; d=""; }
		if [ "$e" != "$d" ] && [ "$e" != 5.4-rootfree ]; then
			DID=$e
			selection_status "$e" || { err "menu kernel not in a readable manifest"; return 1; }
		fi
		return 0
	fi
	if [ "$LOCKED" != 1 ]; then
		e=$(explicit_id) || { err "selection file not readable"; return 1; }
		if [ -n "$e" ]; then
			DSRC=settings
			d=$(default_id) || { [ "$?" = 1 ] || { err "default kernel not readable in the manifest"; return 1; }; d=""; }
			if [ "$e" != "$d" ]; then
				DID=$e
				selection_status "$e" || { err "selected kernel not in a readable manifest"; return 1; }
			fi
			return 0
		fi
	fi
	# Settings' choice is not readable (locked /data) or none was ever recorded: the installed kernel decides
	if [ -f "$IDENT" ]; then
		k=$(iget kernel) || { err "installed kernel record not readable"; return 1; }
		kind=$(iget kind) || { err "installed kernel record not readable"; return 1; }
		# owner 2026-12-19: with no explicit choice the phone ends on the preferred kernel (6.12 + SUSFS), never
		# 5.4; an installed K4 kernel this build ships (not 5.4) stays
		DSRC=installed
		# the root-free 5.4 has its own path (rootfree-ota.sh); nothing is put over it here
		[ "$k" != 5.4-rootfree ] || return 0
		[ ! -e "$R/cache/recovery/k4-rootfree-ota.pending" ] || return 0
		if [ -n "$k" ] && [ "$k" != 5.4 ] && ok_id "$k"; then
			DID=$k
		else
			DID=$(preferred_id) || DID=""
		fi
		# the default kernel is what the ROM zip just wrote: nothing to install over it
		d=$(default_id) || { [ "$?" = 1 ] || { err "default kernel not readable in the manifest"; return 1; }; d=""; }
		[ "$DID" != "$d" ] || DID=""
		[ -z "$DID" ] || selection_status "$DID" || { err "installed kernel not in a readable manifest"; return 1; }
		[ -n "$DID" ] || case "$kind" in exact|family|none) ;; *) DST=unknown; DSRC="";; esac
		return 0
	fi
	[ "$LOCKED" = 1 ] && DST=locked
	return 0
}
# preferred_id: the manifest's preferred kernel when this build ships it (empty: none)
preferred_id() {
	local i
	for i in $(cids); do
		[ "$(cget "$i" preferred)" = 1 ] || continue
		shipped "$i" && { printf '%s' "$i"; return 0; }
		return 1
	done
	return 1
}
# Read four little-endian bytes. od -tu4 zero-pads a short final word.
u32() {
	local bytes
	bytes=$(od -An -v -tu1 -j "$2" -N 4 "$1" 2>/dev/null) || return 1  # short read: the caller says which image
	set -- $bytes
	[ "$#" = 4 ] || return 1  # short read: the caller says which image
	printf '%u' "$(( $1 + ($2 << 8) + ($3 << 16) + ($4 << 24) ))"
}
# A failed header probe must not enable the raw partition fallback.
image_magic() (
	set -o pipefail || exit 1  # the caller says which image
	head -c 8 "$1" 2>/dev/null | tr -d '\0'
)
image_capacity() {
	local capacity
	if [ -b "$1" ]; then
		capacity=$(blockdev --getsize64 "$1") || return 1  # the caller says which image
	else
		capacity=$(stat -L -c %s "$1") || return 1  # the caller says which image
	fi
	case $capacity in ''|*[!0-9]*) return 1;; esac
	printf '%s\n' "$capacity"
}
# bounded <device>: the image in the partition, not the stale bytes behind it. The Android boot / vendor_boot header says
# how long the image is (a repacked 6.12 boot written over the ROM's padded 5.4 one leaves the OLD AVB footer at the
# partition's end, so the footer cannot be trusted); only a partition without such a header falls back on its AVB footer
# (original_image_size) and, failing that, is read whole.
bounded() {
	local ram_size dtb_size table_size config_size capacity
	d=$1
	[ -r "$d" ] || return 1  # not a complete image: identify_kernel and verify_variant name it
	magic=$(image_magic "$d") || return 1  # not a complete image: identify_kernel and verify_variant name it
	case $magic in
	'ANDROID!') # boot image: header page + kernel (v0-v2 page size at 36, v3/v4 4096); the kernel is what carries the banner
		ver=$(u32 "$d" 40) || return 1  # not a complete image: identify_kernel and verify_variant name it
		case $ver in
			0|1|2) page=$(u32 "$d" 36) || return 1;;  # not a complete image: identify_kernel and verify_variant name it
			3|4) page=4096;;
			*) return 1;;
		esac
		ksz=$(u32 "$d" 8) || return 1  # not a complete image: identify_kernel and verify_variant name it
		# head succeeds at early EOF. Check the declared extent before
		# accepting a banner, subtracting first for recovery shell arithmetic.
		capacity=$(image_capacity "$d") || return 1  # not a complete image: identify_kernel and verify_variant name it
		[ "$page" -gt 0 ] && [ "$page" -lt "$capacity" ] &&
			[ "$ksz" -gt 0 ] && [ "$ksz" -le "$((capacity - page))" ] || return 1  # not a complete image: identify_kernel and verify_variant name it
		if [ "${2:-}" = kernel ]; then
			head -c $((page + ksz)) "$d" | tail -c +$((page + 1))
		else
			head -c $((page + ksz)) "$d"
		fi
		return;;
	VNDRBOOT) # vendor_boot v3/v4: header, vendor ramdisk, dtb (v4: ramdisk table, bootconfig); the command line is in the header
		ver=$(u32 "$d" 8) || return 1  # not a complete image: identify_kernel and verify_variant name it
		page=$(u32 "$d" 12) || return 1  # not a complete image: identify_kernel and verify_variant name it
		if [ "$page" -gt 0 ] && [ "$ver" -ge 3 ]; then
			hsz=$(u32 "$d" 2096) || return 1  # not a complete image: identify_kernel and verify_variant name it
			ram_size=$(u32 "$d" 24) || return 1  # not a complete image: identify_kernel and verify_variant name it
			dtb_size=$(u32 "$d" 2100) || return 1  # not a complete image: identify_kernel and verify_variant name it
			tot=$(( (hsz + page - 1) / page * page + (ram_size + page - 1) / page * page + (dtb_size + page - 1) / page * page ))
			if [ "$ver" -ge 4 ]; then
				table_size=$(u32 "$d" 2112) || return 1  # not a complete image: identify_kernel and verify_variant name it
				config_size=$(u32 "$d" 2124) || return 1  # not a complete image: identify_kernel and verify_variant name it
				tot=$(( tot + (table_size + page - 1) / page * page + (config_size + page - 1) / page * page ))
			fi
			# head accepts early EOF. A partial DTB can lose the marker
			# distinguishing two kernels with the same release.
			capacity=$(image_capacity "$d") || return 1  # not a complete image: identify_kernel and verify_variant name it
			[ "$hsz" -gt 0 ] && [ "$tot" -gt 0 ] && [ "$tot" -le "$capacity" ] || return 1  # not a complete image: identify_kernel and verify_variant name it
			head -c "$tot" "$d"
			return
		fi;;
	esac
	# Never extend a raw image scan into padding after a failed size or
	# footer read. Check the full footer even when its magic is absent.
	n=$(set -o pipefail && wc -c < "$d" 2>/dev/null | tr -d ' ') || return 1  # not a complete image: identify_kernel and verify_variant name it
	case $n in ''|*[!0-9]*) return 1;; esac
	len=$n
	if [ "$n" -ge 64 ]; then
		hex=$(set -o pipefail && tail -c 64 "$d" 2>/dev/null | od -An -v -tx1 | tr -d ' \n') || return 1  # not a complete image: identify_kernel and verify_variant name it
		[ "${#hex}" = 128 ] || return 1  # not a complete image: identify_kernel and verify_variant name it
		case $hex in
		41564266*) # AVBf original_image_size is big endian at bytes 12..19.
			v=$(printf '%s' "$hex" | cut -c 25-40) || return 1
			case $v in 00000000????????) ;; *) return 1;; esac
			v=$(printf '%d' "0x$v" 2>/dev/null) || return 1
			[ "$v" -gt 0 ] && [ "$v" -le "$((n - 64))" ] || return 1
			len=$v;;
		esac
	fi
	head -c "$len" "$d"
}
# Use the same image boundary before and after the install. A missing banner
# cannot be recovered by scanning old partition contents beyond the image.
boot_release() {
	local banner
	# No banner is a supported unknown image. A failed scan is not evidence
	# of an unknown image, even if grep already emitted a partial match.
	# Drain the whole stream so an early banner cannot hide a late read
	# failure or trigger SIGPIPE on a healthy image.
	banner=$(
		set -o pipefail || exit 1  # identify_kernel says it ($why)
		bounded "$1" kernel | {
			grep -a -o 'Linux version [0-9][^ ]*' || [ "$?" = 1 ]
		} | sed -n '1p'
	) || return 1  # identify_kernel says it ($why)
	printf '%s\n' "${banner#Linux version }"
}
# Only the fixed vendor_boot command line describes the newly installed 6.12 variant.
read_vendor_cmdline() {
	dd if="$1" of="$T/variant" bs=1 skip=28 count=2048 2>/dev/null || return 1  # refuse or fail verify says it
	[ "$(wc -c < "$T/variant")" -eq 2048 ] || return 1  # refuse or fail verify says it
	tr '\000' '\n' < "$T/variant" > "$T/variant.lines" || return 1  # refuse or fail verify says it
	head -n 1 "$T/variant.lines"
}
verify_variant() {
	local dev cmd required forbidden magic
	case "$1" in 6.12|6.12-susfs) ;; *) return 0;; esac
	dev=$R/dev/block/by-name/vendor_boot
	[ -e "$dev" ] || dev=$R/dev/block/bootdevice/by-name/vendor_boot
	magic=$(image_magic "$dev") || return 1  # refuse or fail verify says it
	[ "$magic" = VNDRBOOT ] || return 1  # refuse or fail verify says it
	case $(u32 "$dev" 8) in 3|4) ;; *) return 1;; esac
	cmd=$(read_vendor_cmdline "$dev") || return 1  # refuse or fail verify says it
	required=$(cget "$1" marker) || return 1  # refuse or fail verify says it
	forbidden=$(cget "$1" marker_absent) || return 1  # refuse or fail verify says it
	[ -n "$required" ] || return 1  # refuse or fail verify says it
	case " $cmd " in *" androidboot.${required#ro.boot.} "*) ;; *) return 1;; esac
	case " $cmd " in *" androidboot.a52sxq.rootfree=1 "*) return 1;; esac
	[ -n "$forbidden" ] || return 0
	case " $cmd " in *" androidboot.${forbidden#ro.boot.} "*) return 1;; esac
	return 0
}
# Root-free is an identity of the complete variant. Read its vendor_boot v3/v4 command-line field,
# never a marker-looking string in a kernel, DTB, ramdisk, or bytes after the NUL terminator.
# Cache one checked read for both root-free and 6.12 identification.
read_vendor_identity() {
	VENDOR_CMD=""
	VENDOR_HEADER=0
	[ -r "$1" ] || return 0
	magic=$(image_magic "$1") || return 1  # identify_kernel says it ($why)
	[ "$magic" = VNDRBOOT ] || return 0
	case $(u32 "$1" 8) in 3|4) ;; *) return 1;; esac
	VENDOR_CMD=$(read_vendor_cmdline "$1") || return 1  # identify_kernel says it ($why)
	VENDOR_HEADER=1
}
# Old packages can carry markers in the DTB. For vendor_boot v3/v4,
# keep that fallback but exclude the ramdisk and unused command-line bytes.
vendor_markers() {
	local page hsz ram start
	if [ "$VENDOR_HEADER" != 1 ]; then bounded "$1"; return; fi
	printf '%s\n' "$VENDOR_CMD" |
		tr ' ' '\n' | grep -x -E 'androidboot\.[A-Za-z0-9_.]+=[A-Za-z0-9_.:-]*'
	page=$(u32 "$1" 12) || return 1
	hsz=$(u32 "$1" 2096) || return 1
	ram=$(u32 "$1" 24) || return 1  # identify_kernel says it ($why)
	[ "$page" -gt 0 ] && [ "$hsz" -ge 2112 ] || return 1  # identify_kernel says it ($why)
	start=$(( ((hsz + page - 1) / page + (ram + page - 1) / page) * page ))
	bounded "$1" | tail -c +$((start + 1))
}
# identify_kernel <boot device> <vendor_boot device>: writes $IDENT (what is installed, from the partitions themselves)
identify_kernel() {
	why="Cannot clear the previous kernel identification in /tmp."
	rm -f "$IDENT" || return 1  # the caller refuses with $why
	bdev=$R$1
	vdev=$R$2
	kind=unreadable
	ik=""
	rel=""
	if [ -r "$bdev" ]; then
		why="Cannot read the kernel release from boot."
		rel=$(boot_release "$bdev") || return 1  # the caller refuses with $why
		log "identify: boot partition $bdev: release '${rel:-not readable}'"
	else
		log "identify: boot partition $bdev is not readable"
	fi
	ROOTFREE=0
	why="Cannot verify vendor_boot command line."
	read_vendor_identity "$vdev" || return 1  # the caller refuses with $why
	why="Cannot match the installed kernel against the package manifest."
	case " $VENDOR_CMD " in *" androidboot.a52sxq.rootfree=1 "*) ROOTFREE=1;; esac
	if [ "$ROOTFREE" = 1 ]; then
		case "$rel" in 5.4.*) kind=family; ik=5.4-rootfree;; *) kind=none;; esac
	elif [ -n "$rel" ]; then
		def=$(default_id) || { [ "$?" = 1 ] || return 1; def=""; }  # the caller refuses with $why
		kind=none
		bsz=$(cget "$def" boot_size) || return 1  # the caller refuses with $why
		bsh=$(cget "$def" boot_sha256) || return 1  # the caller refuses with $why
		case $bsz in ''|*[!0-9]*) bsz="";; esac
		# A failed reader can still feed a valid-looking digest to the matcher.
		boot_digest=""
		if [ -n "$bsz" ] && [ -n "$bsh" ]; then
			why="Cannot verify the boot image digest."
			boot_digest=$(set -o pipefail && head -c "$bsz" "$bdev" | sha256sum) || return 1  # the caller refuses with $why
			boot_digest=${boot_digest%% *}
			case "$boot_digest" in *[!0-9a-f]*) return 1;; esac
			[ "${#boot_digest}" = 64 ] || return 1  # the caller refuses with $why
		fi
		if [ -n "$boot_digest" ] && [ "$boot_digest" = "$bsh" ]; then
			kind=exact
			log "identify: the boot partition is this build's own boot.img"
		else
			why="Cannot read boot or vendor_boot kernel markers."
			# Only grep's no-match status is benign. A failed image read
			# can otherwise make SUSFS look like the plain 6.12 variant.
			(
				set -o pipefail || exit 1  # the caller refuses with $why
				{
					bounded "$bdev" &&
					printf '\n' &&
					{ [ ! -r "$vdev" ] || vendor_markers "$vdev"; }
				} 2>/dev/null | {
					grep -a -o -E 'androidboot\.[A-Za-z0-9_.]+=[A-Za-z0-9_.:-]*' ||
						[ "$?" = 1 ]
				} > "$T/ident.marks"
			) || return 1  # the caller refuses with $why
			why="Cannot match the installed kernel markers against the package manifest."
			best=99
			ids=$(cids) || return 1  # the caller refuses with $why
			for i in $ids; do
				# the default is known by its exact image above, except a prebuilt one (6.12-susfs: a former
				# build's images, or its zip applied by hand, are that kernel too)
				[ "$i" = "$def" ] && [ "$(cget "$i" source)" != prebuilt ] && continue
				[ "$i" = 5.4-rootfree ] && continue
				pat=$(cget "$i" uname) || return 1  # the caller refuses with $why
				[ -n "$pat" ] || continue
				printf '%s\n' "$rel" | grep -q -x -E -- "$pat" || {
					[ "$?" = 1 ] && continue
					return 1
				}
				ma=$(cget "$i" marker_absent) || return 1  # the caller refuses with $why
				if [ -n "$ma" ]; then
					if grep -x -F -- "androidboot.${ma#ro.boot.}" "$T/ident.marks" >/dev/null; then
						log "identify: $i ruled out ($ma is set)"
						continue
					else
						[ "$?" = 1 ] || return 1
					fi
				fi
				mk=$(cget "$i" marker) || return 1  # the caller refuses with $why
				if [ -z "$mk" ]; then score=2
				elif grep -x -F -- "androidboot.${mk#ro.boot.}" "$T/ident.marks" >/dev/null; then score=1
				else
					[ "$?" = 1 ] || return 1  # the caller refuses with $why
					# no marker either way (a SUSFS build whose vendor_boot carries none): the preferred
					# variant, 6.12 + SUSFS, not the plain one (owner 2026-12-19)
					# (its marker set to another value, e.g. susfs=0, says it is not this one)
					mkey=${mk#ro.boot.}; mkey=${mkey%%=*}
					if [ "$(cget "$i" preferred)" = 1 ] && ! grep -q -F -- "androidboot.$mkey=" "$T/ident.marks"; then
						score=3
					elif [ -n "$ma" ]; then score=4; else score=5; fi
				fi
				log "identify: $i matches release $rel (score $score)"
				if [ "$score" -lt "$best" ]; then best=$score; ik=$i; fi
			done
			[ -z "$ik" ] || kind=family
		fi
	fi
	why="Cannot record the installed kernel in /tmp."
	write_record "$IDENT" "kernel=$ik" "kind=$kind" "release=$rel" || return 1  # the caller refuses with $why
	log "identify: kernel='$ik' kind=$kind release='$rel'"
}

# ------------------------------------------------------------------------------ helpers
sha() {
	local result
	result=$(sha256sum "$1" 2>/dev/null) || return 1  # 2 = cannot tell: the caller names the file
	printf '%s' "${result%% *}"
}
matches_sha() {
	local digest
	[ -n "$2" ] || return 2  # 2 = cannot tell: the caller names the file
	digest=$(sha "$1") || return 2  # 2 = cannot tell: the caller names the file
	[ "$digest" = "$2" ]
}
avail_kb() {
	local report
	report=$(df -Pk "$1" 2>/dev/null) || return 1
	# Validate the columns so Used cannot be mistaken for Available on a shifted
	# row. Recovery mksh uses signed 32-bit arithmetic for KiB comparisons.
	printf '%s\n' "$report" | tail -n 1 | {
		read -r source total used free percent mountpoint || return 1
		[ -n "$mountpoint" ] || return 1
		case "$percent" in *%) ;; *) return 1;; esac
		for field in "$total" "$used" "$free" "${percent%\%}"; do
			case "$field" in ''|*[!0-9]*) return 1;; esac
		done
		case "$free" in 0?*) return 1;; esac
		[ "${#free}" -lt 10 ] || { [ "${#free}" -eq 10 ] && [ "$free" \< 2147483648 ]; } || return 1  # the caller stops with fail space
		printf '%s' "$free"
	}
}
system_close() {
	[ "$OWN_MP" = 1 ] || return 0
	umount "$MP" >> "$LOG" 2>&1 || umount -l "$MP" >> "$LOG" 2>&1 || {
		log "cannot detach $MP"
		return 1
	}
	OWN_MP=0
}
clear_work() {
	# A previous recovery process may have left its mount behind.
	# Only remove the tree after a successful check found no mount.
	if [ -d "$T/system" ]; then
		grep -F " $T/system " /proc/mounts >/dev/null
		[ "$?" = 1 ] || { log "cannot confirm $T/system is unmounted"; return 1; }
	fi
	rm -rf "$T"
}
finish() {
	system_close && clear_work || log "keeping recovery workspace $T"
	if [ -d "$CACHE/recovery" ]; then
		cp "$LOG" "$CACHE/recovery/k4-keep-kernel.log" 2>/dev/null || log "saved log: cp failed ($?)"
		chmod 0644 "$CACHE/recovery/k4-keep-kernel.log" 2>/dev/null || log "saved log: chmod failed ($?)"
	fi
}
# cause <step> <expected> <got>: one line for the recovery log that names what stopped the kernel step (format: cause_line/README.md)
cause() {
	log "K4CAUSE action=kernel_switch step=keep_kernel/$1 expected=$2 got=$(printf '%s' "$3" | tr -c 'A-Za-z0-9._:/@+,()#>$-' '_' | tr -s '_' | cut -c 1-120) waiting_on=none since=unknown last_good=unknown src=kernel_selector"
}
# fail <code> <message>: record it, leave the rest to the updater-script (it writes the default kernel again)
fail() {
	ui_print "ERROR: $2"
	cause "$1" kernel_kept "$2"
	state_put "keep=$ID" "keepResult=failed" "keepWhy=$1" "keepRom=$ROM"
	prop_put "keep=$ID" "state=selected" "result=failed"
	# Preflight failures must not discard an existing verified retry ZIP.
	if [ "${STAGING_STARTED:-0}" = 1 ]; then rm -f "$ZIP" "$ZIP.part"; fi
	finish
	exit 1  # cause and ui_print above say it
}
# system_open: the new system image, read-only, in a mount of our own (sets MP to the directory that holds etc/)
system_open() {
	if [ "$TESTMODE" = 1 ]; then
		MP=$R/system
	else
		dev=""
		for n in "system$(getprop ro.boot.slot_suffix 2>/dev/null)" system; do
			[ -e "/dev/block/mapper/$n" ] && { dev=/dev/block/mapper/$n; break; }
		done
		[ -n "$dev" ] || return 1  # the caller stops with fail system
		MP=$T/system
		mkdir -p "$MP" || return 1  # the caller stops with fail system
		mount -t erofs -o ro "$dev" "$MP" >> "$LOG" 2>&1 ||
			mount -t ext4 -o ro,noload "$dev" "$MP" >> "$LOG" 2>&1 ||
			mount -o ro "$dev" "$MP" >> "$LOG" 2>&1 || return 1
		OWN_MP=1
	fi
	for d in "$MP/system" "$MP"; do
		[ -f "$d/etc/kernels/kernels.conf" ] && { MP_ETC=$d/etc/kernels; return 0; }
	done
	return 1  # the caller stops with fail system
}
# stage <source> <destination> <sha256>: a verified copy in /data/ota_package (skipped when it is there already)
stage() {
	# mv into a directory can succeed without publishing the requested file.
	# A link to the mounted system image also stops working after system_close.
	[ ! -L "$2" ] && { [ ! -e "$2" ] || [ -f "$2" ]; } || return 1  # the caller stops with fail
	if [ -f "$2" ]; then
		if matches_sha "$2" "$3"; then
			log "stage: $2 is already this build's"
			return 0
		else
			[ "$?" = 1 ] || return 2
		fi
	fi
	matches_sha "$1" "$3" || { log "stage: $1 does not match the manifest"; return 2; }
	rm -f "$2.part" || return 1
	cp "$1" "$2.part" >> "$LOG" 2>&1 && sync && matches_sha "$2.part" "$3" && mv -f "$2.part" "$2" &&
		[ ! -L "$2" ] && [ -f "$2" ] && matches_sha "$2" "$3" && sync || {
		rm -f "$2.part"
		return 1
	}
	# as Settings would have left it: system:cache, the directory's SELinux type
	chown 1000:2001 "$2" 2>/dev/null || log "staged package: chown failed ($?)"
	chmod 0644 "$2" 2>/dev/null || log "staged package: chmod failed ($?)"
	chcon u:object_r:ota_package_file:s0 "$2" 2>/dev/null || log "staged package: chcon failed ($?)"
	log "stage: $2 <- $1"
	return 0
}
# share_backups <name>: the package installer writes its backup sets on internal storage as root (dirs 2750
# root:media_rw), so My Files lists them but cannot delete them. Give every set of this package the ownership and
# modes Android uses for user folders (owner of Download, group media_rw, dirs 2770, files 0660). Never deletes.
share_backups() {
	[ "$TESTMODE" = 1 ] && return 0
	case $1 in ''|*[!A-Za-z0-9._-]*) return 0;; esac
	for b in /data/media/0 /sdcard; do [ -d "$b/$1" ] && break; done
	[ -d "$b/$1" ] || return 0
	u=$(stat -c %u "$b/Download" 2>/dev/null); case $u in ''|0|*[!0-9]*) u=1023;; esac
	local shared=1
	chown -R "$u:1023" "$b/$1" 2>/dev/null || { log "backup permissions: chown failed ($?)"; shared=0; }
	find "$b/$1" -type d -exec chmod 2770 {} + 2>/dev/null || { log "backup permissions: find failed ($?)"; shared=0; }
	find "$b/$1" -type f -exec chmod 0660 {} + 2>/dev/null || { log "backup permissions: find failed ($?)"; shared=0; }
	[ "$shared" = 1 ] && log "shared the backup sets in $b/$1 with apps (owner $u, group media_rw)"
	return 0
}

# Samsung A52s recovery can leave byte 0 at 2 following reboot recovery.
# Only handle the documented 2 -> 1 transition. Never change an unknown mode.
boot_flag() {
    local value
    if [ "$TESTMODE" = 1 ]; then
        [ -n "$R" ] && [ -f "$PARAM" ] || return 1  # the callers name the boot flag
    else
        [ -b "$PARAM" ] || return 1  # the callers name the boot flag
    fi
    value=$(od -An -N1 -tu1 "$PARAM") || return 1  # the callers name the boot flag
    value=$(printf '%s' "$value" | tr -d '[:space:]') || return 1
    case "$value" in
        0|1|2) printf '%s' "$value" ;;
        *) return 1 ;;
    esac
}
PARAM=$R/dev/block/by-name/param

# ------------------------------------------------------------------------------ installer menu (preflight)
# Which kernel this flash installs, asked before anything is written. Options, in this order, each only when this build
# ships it: the preferred=1 entry (6.12-susfs), the other prebuilts (6.12), the default (when not the preferred one), the
# build's own 5.4 (source=rom, when not the default), 5.4-rootfree.
# A graphical front end may answer first by writing one id to /tmp/k4-kernel-choice (HOOK); a valid one skips the key
# menu (the file is renamed to .used so a later flash in the same recovery session asks again). Otherwise volume keys
# (getevent, as AnyKernel/Magisk installers): Vol- moves, Vol+ selects; no key for MENU_WAIT seconds selects the
# highlighted entry (at first the preselected one), so sideload and unattended flashes never wait longer.
# Preselected: the Settings choice (state file), else the installed kernel (identify), else the preferred entry.
# /data without proof it is readable (no /data/ota_package, or its files do not open) but not freshly formatted (has
# /data/system): Settings' choice cannot be read or recorded and no restore zip can be written, so only the ROM's own
# kernel and the kernel identify found installed (the existing locked keep path) are offered, preselected the latter.
# The answer goes to /tmp/k4-kernel-chosen (decide() step 0) and, with a readable /data, to kernel-switch.state as
# selected=<id> (what Settings writes after a switch), so Settings and the next update see it.
# (test mode: the menu runs only when K4_KEEP_TEST_MENU_WAIT is set, test/menu-choice.sh; the other tests exercise the
# keep path without it). On menu failure use that path only if 5.4 is safe.
MENU_WAIT=10
MENU=1
if [ "$TESTMODE" = 1 ]; then
	MENU_WAIT=${K4_KEEP_TEST_MENU_WAIT:-}
	[ -n "$MENU_WAIT" ] || MENU=0
fi
[ "$PLANMODE" = 1 ] && MENU=1
# an unattended flash (the Settings OTA, a recovery script): the menu never waits, the preselected entry is taken.
# The zip's update-binary (aroma/update-binary) decides that, for both recoveries, and clears the mark of an earlier run.
UNATTENDED=0
[ -e "$R/tmp/k4-unattended" ] && { UNATTENDED=1; MENU_WAIT=0; }
menu_label() {
	case $1 in
	5.4-rootfree) printf '%s' "5.4 no root (not recommended)";;
	*) cget "$1" label;;
	esac
}
# short_label <id>: the recovery screen's name (40 columns): the id, "-susfs" as " + SUSFS", "(recommended)" for the
# preferred=1 entry. menu_label (the Settings label) stays in the log.
short_label() {
	local l
	case $1 in
	5.4-rootfree) l="5.4 no root";;
	*-susfs) l="${1%-susfs} + SUSFS";;
	*) l=$1;;
	esac
	[ "$(cget "$1" preferred 2>/dev/null)" = 1 ] && l="$l (recommended)"
	printf '%s' "$l"
}
# read_key <seconds>: prints up | down, or nothing on timeout / no getevent
read_key() {
	command -v getevent >/dev/null 2>&1 || return 0
	end=$(( $(date +%s) + $1 ))
	while :; do
		left=$(( end - $(date +%s) ))
		[ "$left" -gt 0 ] || return 0
		ev=$(timeout "$left" getevent -lqc 1 2>/dev/null)
		krc=$?
		case $ev in
		*KEY_VOLUMEUP*DOWN*) echo up; return 0;;
		*KEY_VOLUMEDOWN*DOWN*) echo down; return 0;;
		esac
		# getevent failing at once (no input devices) must not spin until the deadline
		[ -n "$ev" ] || [ "$krc" = 124 ] || [ "$krc" = 143 ] || return 0
	done
}
# write_choice <id>: selected=<id> in kernel-switch.state, as KernelModel records a finished switch
write_choice() {
	if [ -f "$STATE" ]; then
		cat "$STATE" > "$T/state.old" || return 1  # the caller logs it and warns on the screen
		grep -v -E '^(pending|boot|from|result|resultId|selected|keep|keepResult|keepWhy|keepRom)=' "$T/state.old" > "$T/state.new"
		[ "$?" -le 1 ] || return 1  # the caller logs it and warns on the screen
		printf 'selected=%s\n' "$1" >> "$T/state.new" || return 1
		tmp=$(mktemp "$STATE.XXXXXX") || return 1
		publish_state "$tmp" || { rm -f "$tmp"; return 1; }
	else
		tmp=$STATE.k4new
		printf 'selected=%s\n' "$1" > "$tmp" && sync || { rm -f "$tmp"; return 1; }
		# as Settings (system_app, uid system, umask 077) leaves it
		chown 1000:1000 "$tmp" 2>/dev/null || log "state file: chown failed ($?)"
		chmod 0600 "$tmp" 2>/dev/null || log "state file: chmod failed ($?)"
		chcon u:object_r:ota_package_file:s0 "$tmp" 2>/dev/null || log "state file: chcon failed ($?)"
		mv -f "$tmp" "$STATE" && sync
	fi
}
# Android 17 pins Play APEXes. The active list identifies an image slot,
# never a version. Decode the length-delimited entries in apex_image_list.proto,
# byte extents in apex_storage_metadata.proto and name/version in apex_manifest.proto.
# Reject malformed/truncated records, ambiguous matches and oversized input.
# Plain sh, no awk: LineageOS-style recoveries (toybox) ship none, TWRP's busybox does (9.3.229 sideload
# through our recovery refused here). Arithmetic stays below 2^31 (mksh integers are 32-bit): varints are at most
# 5 bytes and < 2^31, extents are read as 512-byte sectors (< 2^31 sectors, offsets < 1 TiB).
apex_field() (
	set -f
	mode=$2
	wanted=$3
	bytes=$(od -An -v -tu1 -N 262145 "$1") || exit 1  # not the expected record: check_tethering says it cannot verify
	n=0
	for x in $bytes; do n=$((n + 1)); eval "a_$n=\$x"; done
	[ "$n" -le 262144 ] || exit 1  # not the expected record: check_tethering says it cannot verify
	p=1
	byte() { [ "$p" -le "$n" ] || exit 1; eval "B=\$a_$p"; p=$((p + 1)); }  # not the expected record: check_tethering says it cannot verify
	var() {
		V=0; m=1; k=0
		while :; do
			byte
			[ "$k" -lt 4 ] || [ "$B" -le 7 ] || exit 1  # not the expected record: check_tethering says it cannot verify
			V=$((V + (B % 128) * m))
			[ "$B" -ge 128 ] || return 0
			k=$((k + 1)); m=$((m * 128))
		done
	}
	field_end() { var; [ "$V" -le "$n" ] && [ $((p + V)) -le $((n + 1)) ] || exit 1; E=$((p + V)); }  # not the expected record: check_tethering says it cannot verify
	str() {
		field_end
		esc=""
		while [ "$p" -lt "$E" ]; do
			byte
			[ "$B" -ge 33 ] && [ "$B" -le 126 ] || exit 1  # not the expected record: check_tethering says it cannot verify
			esc="$esc\\$((B / 64))$((B / 8 % 8))$((B % 8))"
		done
		[ -n "$esc" ] || exit 1  # not the expected record: check_tethering says it cannot verify
		S=$(printf "$esc")
	}
	# fixed64 as a sector count: whole sectors only, below 2^31 sectors
	sectors() {
		byte; [ "$B" = 0 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		byte; [ $((B % 2)) = 0 ] || exit 1; X=$((B / 2))  # not the expected record: check_tethering says it cannot verify
		byte; X=$((X + B * 128))
		byte; X=$((X + B * 32768))
		byte; X=$((X + B * 8388608))
		for _ in 1 2 3; do byte; [ "$B" = 0 ] || exit 1; done  # not the expected record: check_tethering says it cannot verify
	}
	extent() {
		field_end; end=$E
		start=0
		# proto3 can omit a zero offset
		[ "$p" -le "$n" ] || exit 1  # not the expected record: check_tethering says it cannot verify
		eval "B=\$a_$p"
		if [ "$B" = 9 ]; then p=$((p + 1)); sectors; start=$X; fi
		byte; [ "$B" = 17 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		sectors; len=$X
		total=$((total + len)); count=$((count + 1))
		[ "$p" = "$end" ] && [ "$len" -gt 0 ] && [ "$total" -le 262144 ] && [ "$count" -le 1024 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		printf '%s %s\n' "$start" "$len"
	}
	total=0; count=0; matches=0
	if [ "$mode" = version ]; then
		var; [ "$V" = 10 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		str; [ "$S" = "$wanted" ] || exit 1  # not the expected record: check_tethering says it cannot verify
		var; [ "$V" = 16 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		var; [ "$V" -gt 0 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		printf '%s\n' "$V"
		exit 0
	fi
	while [ "$p" -le "$n" ]; do
		var
		# other top-level fields of apex.img.metadata are skipped by wire type (a real apex.img.metadata carries 2 = block size, fixed64,
		# and 4 = "/dev/block/by-name/userdata", a string; the field-4 string made every Tethering read fail)
		# (extents only: a skipped field in the active list could turn junk into "no update active" = factory)
		if [ "$V" != 10 ] && [ "$mode" = extents ]; then
			case $((V % 8)) in
			0) var;;
			1) p=$((p + 8));;
			2) field_end; p=$E;;
			*) exit 1;;
			esac
			[ "$p" -le $((n + 1)) ] || exit 1  # not the expected record: check_tethering says it cannot verify
			continue
		fi
		field_end; last=$E
		var; [ "$V" = 10 ] || exit 1  # not the expected record: check_tethering says it cannot verify
		str; image=$S
		if [ "$mode" = active ]; then
			var; [ "$V" = 18 ] || exit 1  # not the expected record: check_tethering says it cannot verify
			str
			if [ "$S" = "$wanted" ]; then matches=$((matches + 1)); printf '%s\n' "$image"; fi
		elif [ "$image" = "$wanted" ]; then
			matches=$((matches + 1))
			while [ "$p" -lt "$last" ]; do
				var
				if [ "$V" = 18 ]; then extent
				elif [ "$V" = 25 ]; then p=$((p + 8))
				else exit 1; fi  # not the expected record: check_tethering says it cannot verify
			done
		elif [ "$p" -le "$last" ]; then p=$last
		fi
		[ "$p" = "$last" ] && [ "$matches" -le 1 ] || exit 1  # not the expected record: check_tethering says it cannot verify
	done
	[ "$mode" != extents ] || [ "$count" -gt 0 ] || exit 1  # not the expected record: check_tethering says it cannot verify
	exit 0
)

# Reassemble only the active module in private temporary storage, exactly
# as apexd maps the pinned sectors of userdata. Never mount or modify it.
# module_check <active Tethering APEX>: a52_bpfcheck (from the ROM zip) on its BPF objects, against this zip's
# netd object. Leaves its exit code in $T/module.rc: 0 works on 5.4, 1 cannot, 2 or no file: cannot tell.
module_check() {
	local chk=${KSEL_BPFCHECK:-/tmp/k4-bpfcheck} netd=${KSEL_NETD:-/tmp/k4-netd.o} rc
	[ -f "$chk" ] && [ -f "$netd" ] || return 0
	chmod 755 "$chk" && mkdir -p "$T/module" || return 0
	if unzip -p "$1" apex_payload.img > "$T/payload.img" && mount -o ro,loop "$T/payload.img" "$T/module"; then
		rc=0; "$chk" "$T/module/etc/bpf/mainline" "$netd" >&2 || rc=$?
		echo "$rc" > "$T/module.rc"
		# The verdict is already written; a mount left behind is read-only and ends with the recovery session.
		umount "$T/module" || umount -l "$T/module" || ui_print "Note: Tethering image still mounted"
	fi
	rm -f "$T/payload.img"
}

tethering_version() (
	set -o pipefail || exit 1  # check_tethering says it cannot verify Tethering
	umask 077
	dir=$R/metadata/apex/images
	module=com.android.tethering
	if [ "$TESTMODE" != 1 ] && ! grep -q ' /metadata ' /proc/mounts; then exit 1; fi  # check_tethering says it cannot verify Tethering
	for d in "$R/metadata" "$R/metadata/apex" "$dir"; do
		[ ! -L "$d" ] || exit 1  # check_tethering says it cannot verify Tethering
		[ ! -e "$d" ] || { [ -d "$d" ] && [ -x "$d" ]; } || exit 1  # check_tethering says it cannot verify Tethering
	done
	if [ ! -e "$dir/active" ] && [ ! -L "$dir/active" ]; then echo factory; exit 0; fi
	[ -f "$dir/active" ] && [ ! -L "$dir/active" ] || exit 1
	image=$(apex_field "$dir/active" active "$module") || exit 1
	[ -n "$image" ] || { echo factory; exit 0; }
	[ -f "$dir/apex.img.metadata" ] && [ ! -L "$dir/apex.img.metadata" ] || exit 1
	apex_field "$dir/apex.img.metadata" extents "$image" > "$T/extents" || exit 1
	trap 'rm -f "$T/train.zip" "$T/train.cut" "$T/apex.pb"' EXIT
	total=0
	while read -r start count; do
		dd if="$R/dev/block/by-name/userdata" bs=512 skip="$start" count="$count" 2>/dev/null || exit 1  # check_tethering says it cannot verify Tethering
		total=$((total + count))
	done < "$T/extents" > "$T/train.zip"
	size=$(stat -c %s "$T/train.zip") || exit 1  # check_tethering says it cannot verify Tethering
	[ "$size" = "$((total * 512))" ] || exit 1  # check_tethering says it cannot verify Tethering
	# The extents end on a sector, the APEX need not: cut what follows its end-of-central-directory record.
	# libziparchive's unzip (toybox recoveries) rejects a zip with trailing bytes; TWRP's busybox unzip did not.
	tl=65557
	[ "$size" -ge "$tl" ] || tl=$size
	off=$(tail -c "$tl" "$T/train.zip" | LC_ALL=C grep -obaF "$(printf 'PK\005\006')" | tail -n 1) || exit 1
	off=$((size - tl + ${off%%:*}))
	clen=$(od -An -v -tu1 -j $((off + 20)) -N 2 "$T/train.zip") || exit 1
	set -- $clen
	[ $# = 2 ] || exit 1  # check_tethering says it cannot verify Tethering
	end=$((off + 22 + $1 + $2 * 256))
	[ "$end" -le "$size" ] || exit 1  # check_tethering says it cannot verify Tethering
	if [ "$end" -lt "$size" ]; then
		head -c "$end" "$T/train.zip" > "$T/train.cut" && mv -f "$T/train.cut" "$T/train.zip" || exit 1  # check_tethering says it cannot verify Tethering
	fi
	unzip -p "$T/train.zip" apex_manifest.pb | head -c 262145 > "$T/apex.pb" || exit 1  # check_tethering says it cannot verify Tethering
	v=$(apex_field "$T/apex.pb" version "$module") || exit 1  # check_tethering says it cannot verify Tethering
	# a version this update does not list: let the module's own objects decide
	grep -Fq "# Tethering $v (" "$CONF" || module_check "$T/train.zip"
	echo "$v"
)

# Match KernelModel.tetheringBlock: no transition on 5.4 itself unless a
# 6.12 marker contradicts the release. Use the verified list from the incoming build.
check_tethering() {
	local v mrc
	TETHER_BLOCK=""
	TETHER_FAILS=0
	rm -f "$T/module.rc"
	grep -q '^# Tethering ' "$CONF" || { [ "$?" = 1 ] && return 0; return 1; }  # the caller refuses by name
	case "$rel" in
	5.4.*)
		if [ -f "$T/ident.marks" ]; then
			grep -xE 'androidboot[.]a52sxq[.](k612vb|susfs)=1' "$T/ident.marks" >/dev/null ||
				{ [ "$?" = 1 ] && return 0; return 1; }  # the caller refuses by name
		else
			case " $VENDOR_CMD " in *" androidboot.a52sxq.k612vb=1 "*|*" androidboot.a52sxq.susfs=1 "*) ;; *) return 0;; esac
		fi;;
	esac
	if ! v=$(tethering_version); then
		TETHER_BLOCK="Cannot verify active Tethering. Switching to 5.4 is unsafe."
	elif [ "$v" != factory ] && ! grep -Fq "# Tethering $v (" "$CONF"; then
		mrc=$(cat "$T/module.rc" 2>/dev/null) || mrc=2
		case $mrc in
		0) ;;
		1) TETHER_FAILS=1; TETHER_BLOCK="Tethering $v cannot run on 5.4.";;
		*) TETHER_BLOCK="Tethering $v is not verified on 5.4.";;
		esac
	fi
}

# tether_warn <chosen id>: two short lines (<= 40 columns, a phone recovery's width) only when the chosen kernel is
# a 5.4 one and Tethering on 5.4 is not verified. 9.3.230 showed a 4-line 5.4 warning on a 6.12 install.
tether_warn() {
	[ -n "$TETHER_BLOCK" ] || return 0
	case $1 in 5.4|5.4-*) ;; *) return 0;; esac
	ui_print "WARNING: 5.4 may not start (boot loop)"
	ui_print "(Tethering update not verified)"
}

menu_choose() {
	local opts pre i n sel k e ik ikind dataok fresh hook
	rm -f "$CHOSEN" || { err "old menu answer not removable"; return 1; }
	dataok=0
	fresh=0
	if ! is_locked && [ -d "$OTA" ]; then dataok=1
	elif ! is_locked && [ ! -d "$R/data/system" ]; then fresh=1; fi
	ik=$(iget kernel) || { err "installed kernel record not readable"; return 1; }
	ikind=$(iget kind) || { err "installed kernel record not readable"; return 1; }
	rom=$(default_id) || { err "no default kernel in the manifest"; return 1; }
	pref=""
	for i in $(cids); do [ "$(cget "$i" preferred)" = 1 ] && { pref=$i; break; }; done
	opts=""
	if [ "$dataok" = 1 ] || [ "$fresh" = 1 ]; then
		if [ -n "$pref" ] && shipped "$pref"; then opts=$pref; fi
		for i in $(cids); do
			case $i in "$pref"|"$rom"|5.4-rootfree) continue;; esac
			[ "$(cget "$i" source)" = rom ] && continue
			shipped "$i" && opts="$opts $i"
		done
		opts="$opts $rom"
		# the build's own 5.4 when another kernel is the default: last but one, only when chosen
		for i in $(cids); do
			[ "$i" != "$rom" ] && [ "$(cget "$i" source)" = rom ] && shipped "$i" && opts="$opts $i"
		done
		[ "$dataok" = 1 ] && shipped 5.4-rootfree && opts="$opts 5.4-rootfree"
	else
		if [ -n "$ik" ] && [ "$ik" != "$rom" ] && [ "$ik" != 5.4-rootfree ] && shipped "$ik"; then opts=$ik; fi
		# and the preferred kernel (6.12 + SUSFS), which needs no /data either (owner 2026-12-19)
		if [ -n "$pref" ] && [ "$pref" != "$ik" ] && shipped "$pref"; then opts="$opts $pref"; fi
		opts="$opts $rom"
	fi
	# each once (the preferred kernel can be the default too), in this order
	e=""; for i in $opts; do case " $e " in *" $i "*) ;; *) e="$e $i";; esac; done; opts=$e
	if [ -n "$TETHER_BLOCK" ]; then
		# The 5.4 options stay in the menu with a warning (coordinator 2026-12-19); only the preselection, what an
		# unattended flash or no key takes, is never 5.4. With no other option, preflight keeps the installed kernel.
		local allowed=""
		for i in $opts; do
			case $i in 5.4|5.4-*) ;; *) allowed="$allowed $i";; esac
		done
		if [ -z "$allowed" ]; then
			kernel_note "$ikind" "$ik"
			[ "$dataok" = 1 ] || [ "$fresh" = 1 ] ||
				KNOTE2="Data is not decrypted in this recovery, so only the kernel installed now or this ROM's default kernel can be offered."
			refuse "$TETHER_BLOCK"
		fi
	fi
	opts=$(echo $opts)
	safe=$opts
	[ -z "$TETHER_BLOCK" ] || safe=$(echo $allowed)
	[ "${TETHER_FAILS:-0}" != 1 ] || opts=$safe
	# an explicit Settings choice may be 5.4 (it wins); only the default below never is
	exs=$safe
	# the default (no key, unattended) is never 5.4 when anything else is offered (owner 2026-12-19)
	nf=""; for i in $safe; do case $i in 5.4|5.4-*) ;; *) nf="$nf $i";; esac; done
	[ -z "$nf" ] || safe=$(echo $nf)
	# preselection (never 5.4 while Tethering is not verified)
	pre=""
	if [ "$dataok" = 1 ]; then e=$(explicit_id) || { err "selection file not readable"; return 1; }; pre=$e; fi
	case " $exs " in *" $pre "*) ;; *) pre="";; esac
	if [ -z "$pre" ] && [ -n "$ik" ]; then case " $safe " in *" $ik "*) pre=$ik;; esac; fi
	if [ -z "$pre" ]; then
		pre=${safe%% *}
		case " $safe " in *" $pre "*) ;; *) pre=${safe%% *};; esac
	fi
	if [ "$PLANMODE" = 1 ]; then
		write_record "$PLAN" "options=$opts" "preselect=$pre" || { err "menu plan not writable"; return 1; }
		log "menu-plan: options=[$opts] preselected=$pre data=$dataok fresh=$fresh"
		return 0
	fi
	find_outfd
	# the reason goes to the recovery log now; the screen warning only once a 5.4 kernel is chosen (tether_warn)
	[ -z "$TETHER_BLOCK" ] || printf '%s\n' "Tethering check: $TETHER_BLOCK" >&2
	[ -z "$TETHER_BLOCK" ] || log "Tethering check: $TETHER_BLOCK"
	sel=""
	if [ -f "$HOOK" ] && [ ! -L "$HOOK" ]; then
		hook=$(sed -n 1p "$HOOK" 2>/dev/null | tr -d ' \r\t')
		mv -f "$HOOK" "$HOOK.used" 2>/dev/null || rm -f "$HOOK"
		case " $opts " in
		*" $hook "*) [ -n "$hook" ] && sel=$hook && ui_print "Kernel: $(short_label "$sel")" && note "kernel chosen in the installer front end: $(menu_label "$sel")";;
		*) note "kernel choice '$hook' from the installer front end is not offered here; using the key menu";;
		esac
	fi
	if [ -z "$sel" ] && [ "$UNATTENDED" = 1 ]; then
		sel=$pre
		ui_print "Kernel: $(short_label "$sel")"
		note "unattended install: kernel $(menu_label "$sel")"
	fi
	if [ -z "$sel" ]; then
		ui_print "Kernel: Vol- = next, Vol+ = select"
		note "kernel menu: no key for $MENU_WAIT s = the highlighted one"
		n=0
		for i in $opts; do n=$((n + 1)); ui_print "$n) $(short_label "$i")"; done
		if [ "$dataok" != 1 ] && [ "$fresh" != 1 ]; then
			note "Data is locked/unreadable here: only the ROM's kernel and the kernel installed now can be kept."
		fi
		cur=$pre
		while :; do
			ui_print "> $(short_label "$cur")"
			k=$(read_key "$MENU_WAIT")
			case $k in
			up) break;;
			down)
				nxt=""; first=""; take=0
				for i in $opts; do
					[ -n "$first" ] || first=$i
					[ "$take" = 1 ] && { nxt=$i; break; }
					[ "$i" = "$cur" ] && take=1
				done
				cur=${nxt:-$first};;
			*) note "no key: keeping the highlighted entry"; break;;
			esac
		done
		sel=$cur
		note "kernel: $(menu_label "$sel")"
	fi
	tether_warn "$sel"
	write_record "$CHOSEN" "$sel" || { err "menu answer not writable"; return 1; }
	log "menu: options=[$opts] preselected=$pre chosen=$sel data=$dataok fresh=$fresh"
	if [ "$dataok" = 1 ]; then
		write_choice "$sel" || { log "menu: could not record selected=$sel"; ui_print "WARNING: choice not saved for Settings"; note "could not record the choice for Settings"; }
	fi
	return 0
}

# run_program's stderr only reaches the log. Put the failing check on the
# recovery pipe as well. Keep the existing status codes for preflight callers.
# Optional lines around the refusal: KNOTE (the cause, printed first), KNOTE2 (context), KFIX (what to do).
KNOTE=""
KNOTE2=""
KFIX=""
refuse() {
	local line
	cause "${MODE:-check}" selected_kernel_possible "${KNOTE:-$1}"
	if [ "$MODE" = preflight ] && [ "$PLANMODE" != 1 ] && [ "$FALLBACK" != 1 ] && [ "$HARD" != 1 ]; then
		# Owner 2026-12-19: the kernel check never stops a ROM install. Say why, then take the safest kernel.
		[ -n "$OUTFD" ] || find_outfd
		note "Kernel check: $1"
		[ -z "$KNOTE" ] || log "note: $KNOTE"
		[ -z "$KNOTE2" ] || log "note: $KNOTE2"
		fallback
	fi
	for line in "$KNOTE" "$KNOTE2" "$1" "$KFIX"; do
		[ -n "$line" ] || continue
		if [ "$MODE" = preflight ] && [ "$PLANMODE" != 1 ]; then
			[ -n "$OUTFD" ] || find_outfd
			ui_print "Kernel check: $line"
		else
			echo "$line" >&2
		fi
	done
	exit "${2:-2}"
}
# fallback: what preflight does instead of stopping. Never 5.4 over a kernel that is not 5.4 (Tethering may be
# unverified): keep the installed kernel when it is a real boot image (mode=own); with no usable kernel, the ROM's
# images plus this build's preferred 6.12 package (the keep step installs it after the ROM, nothing when it is the
# default the ROM zip writes); the ROM's own images when the installed kernel is 5.4 or no 6.12 package ships. Exits 0, or 2 when /tmp cannot be written.
FALLBACK=0
HARD=0
EARLY=0
# Packaged recovery scripts include board.sh before this file. Standalone
# source fixtures only have a simulated /data tree.
if [ "$MODE" = preflight ] && command -v ksel_early_board >/dev/null && ksel_early_board; then
    EARLY=1
    HARD=1  # a soft fallback can write the default 6.12 images
fi
fallback() {
	local rel pref def
	FALLBACK=1
	# a refusal before the installed kernel was read: read it now (best effort)
	if [ "${IDTRIED:-0}" != 1 ] && [ ! -s "$IDENT" ] && [ -n "$BOOTDEV" ]; then mkdir -p "$T" 2>/dev/null; identify_kernel "$BOOTDEV" "$VBOOTDEV" > /dev/null 2>&1; fi
	rel=$(iget release 2>/dev/null) || rel=""
	rm -f "$CHOSEN" "$HOOK" "$R/tmp/k4-kernel-mode.prop" || { cause fallback old_menu_files_removed "file in /tmp not removable"; exit 2; }  # cause says it
	case $rel in 5.4|5.4.*) is54=1;; *) is54=0;; esac
	if [ "$is54" = 0 ] && [ -n "$BOOTDEV" ] && [ "$(image_magic "$R$BOOTDEV")" = "ANDROID!" ] && updater_keeps_own; then
		write_record "$R/tmp/k4-kernel-mode.prop" "mode=own" || { cause fallback kernel_mode_recorded "/tmp not writable"; exit 2; }  # cause says it
		ui_print "Kernel: keeping the installed one"
		note "Kernel check: continuing. Keeping the kernel installed now (Linux ${rel:-unknown}): boot, vendor_boot and dtbo are not written."
		log "fallback: mode=own release=${rel:-unknown}"
		clear_work
		exit 0
	fi
	pref=""
	if [ "$is54" = 0 ]; then
		# the installed K4 kernel when this build ships it, else the preferred one
		pref=$(iget kernel 2>/dev/null) || pref=""
		case $pref in ''|5.4|5.4-*) pref="";; esac
		[ -n "$pref" ] && ok_id "$pref" && shipped "$pref" 2>/dev/null || pref=""
		[ -n "$pref" ] || for i in $(cids 2>/dev/null); do [ "$(cget "$i" preferred 2>/dev/null)" = 1 ] && { pref=$i; break; }; done
		[ -n "$pref" ] && shipped "$pref" 2>/dev/null || pref=""
	fi
	write_record "$R/tmp/k4-kernel-mode.prop" "mode=legacy" || { cause fallback kernel_mode_recorded "/tmp not writable"; exit 2; }  # cause says it
	save_installed || log "save_installed: could not clear $SAVED (no way back to the installed kernel)"
	def=$(default_id 2>/dev/null) || def=""
	if [ -n "$pref" ] && [ "$pref" = "$def" ]; then
		ui_print "Kernel: $(short_label "$pref")"
		note "Kernel check: continuing with this ROM's own kernel $(menu_label "$pref")."
	elif [ -n "$pref" ]; then
		write_record "$CHOSEN" "$pref" || { cause fallback kernel_choice_recorded "/tmp not writable"; exit 2; }
		ui_print "Kernel: $(short_label "$pref")"
		note "Kernel check: continuing. The kernel installed now cannot be kept as it is: this update installs $(menu_label "$pref") after the ROM, not 5.4."
	else
		ui_print "Kernel: this ROM's default"
		note "Kernel check: continuing with this ROM's own kernel."
	fi
	log "fallback: mode=legacy chosen=${pref:-default} release=${rel:-unknown}"
	clear_work
	exit 0
}

# kernel_note <kind> <kernel id>: when the installed kernel itself is why nothing safe is left, say so first.
# Text only; the decision is already made by the caller.
kernel_note() {
	local r
	r=$(iget release 2>/dev/null) || r=""
	case $1 in
	none)
		KNOTE="Your phone runs a custom or unknown kernel (Linux ${r:-unknown}), not one of the K4 kernels. This update cannot keep it."
		KFIX="What to do: flash a K4 kernel first (the 6.12 zip or the boot image from your previous K4 build), then install this update again. No partitions were changed.";;
	unreadable)
		KNOTE="The boot partition could not be read, so the installed kernel is unknown."
		KFIX="What to do: save the recovery log. No partitions were changed.";;
	family)
		if [ -n "$2" ] && ! shipped "$2"; then
			KNOTE="Your phone runs the K4 kernel $2 (Linux ${r:-unknown}), which this update does not include."
			KFIX="What to do: flash a kernel this update includes first, then install this update again. No partitions were changed."
		fi;;
	esac
	return 0
}

# own_kernel <pending> <selected> <boot device>: the installed kernel is one this build cannot install again (custom, unidentified, or
# a K4 kernel this build does not ship; not any 5.4 release) and nothing explicit asks for one of ours. Then the ROM leaves boot,
# vendor_boot and dtbo as they are (mode=own; owner 2026-12-19: do not stop the ROM install for the user's own kernel).
# A K4 kernel this build ships is reinstalled by its id as before. Explicit: Settings' pending switch; for a K4 kernel
# also the last selected one when this build ships it (a selected= next to a custom kernel is stale: the user left it).
# 0 = own, 1 = not own, 2 = cannot tell (manifest unreadable).
own_kernel() {
	local kind kid rc
	kind=$(iget kind) || return 2  # 2 = manifest not readable: the caller refuses by name
	kid=$(iget kernel) || return 2  # 2 = manifest not readable: the caller refuses by name
	case $kind in
	none|unreadable)
		# Any 5.4 release counts as the ROM's own 5.4 (builds before 12-06 carry no k54 marker, a spoofed 6.12 may
		# report 5.4): rewritten by this build as before.
		case $(iget release) in 5.4|5.4.*) return 1;; esac
		# no release readable: only an Android boot image counts as the user's (zeroes or a torn write do not)
		if [ "$kind" = unreadable ]; then [ "$(image_magic "$R$3")" = "ANDROID!" ] || return 1; fi
		[ -z "$1" ] && return 0; return 1;;  # answer: not a kernel of their own
	family)
		[ "$kid" != 5.4-rootfree ] || return 1  # answer: not a kernel of their own
		shipped "$kid"; rc=$?
		[ "$rc" = 0 ] && return 1  # answer: not a kernel of their own
		[ "$rc" = 1 ] || return 2  # 2 = manifest not readable: the caller refuses by name
		for w in "$1" "$2"; do
			[ -n "$w" ] || continue
			shipped "$w"; rc=$?
			[ "$rc" = 0 ] && return 1  # answer: not a kernel of their own
			[ "$rc" = 1 ] || return 2  # 2 = manifest not readable: the caller refuses by name
		done
		return 0;;
	esac
	return 1  # answer: not a kernel of their own
}
# own_line: the one line for that case
own_line() {
	local r kind kid
	r=$(iget release 2>/dev/null) || r=""
	kind=$(iget kind 2>/dev/null) || kind=""
	kid=$(iget kernel 2>/dev/null) || kid=""
	if [ "$kind" = family ] && [ -n "$kid" ]; then
		printf 'Kernel check: keeping your installed K4 kernel %s (Linux %s). K4 kernels stay available in Settings > Kernel.' "$kid" "${r:-unknown}"
	else
		printf 'Kernel check: keeping your own kernel (Linux %s). K4 kernels stay available in Settings > Kernel.' "${r:-unknown}"
	fi
}
# updater_keeps_own: the running ROM zip's updater-script skips its boot, vendor_boot and dtbo writes under mode=own.
# Without that (an older installer), mode=own would leave the ROM's 5.4 written over the user's kernel with no
# Tethering check, so the old decision stands. (test mode: K4_KEEP_TEST_UPDATER is the updater-script.)
OWN_GATE='file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own"'
updater_keeps_own() {
	local zip
	if [ "$TESTMODE" = 1 ]; then
		[ -n "${K4_KEEP_TEST_UPDATER:-}" ] && grep -qF -- "$OWN_GATE" "$K4_KEEP_TEST_UPDATER"
		return
	fi
	zip=$(tr '\0' '\n' < "/proc/$PPID/cmdline" 2>/dev/null | sed -n 4p)
	[ -n "$zip" ] && [ -f "$zip" ] || return 1  # answer: an older installer
	unzip -p "$zip" META-INF/com/google/android/updater-script 2>/dev/null | grep -qF -- "$OWN_GATE"
}
mode_own() { [ -f "$R/tmp/k4-kernel-mode.prop" ] && [ "$(sed -n 's/^mode=//p' "$R/tmp/k4-kernel-mode.prop" 2>/dev/null)" = own ]; }

# save_installed: before the ROM writes its images over a kernel that is not 5.4, keep a copy of boot,
# vendor_boot and dtbo in /tmp, so a failed install of the chosen kernel afterwards puts that kernel back instead
# of the ROM's 5.4 (restore-installed). Best effort: no copy (no room, unreadable) only means no such way back.
SAVED=$R/tmp/k4-installed
save_installed() {
	local rel name dev
	rm -rf "$SAVED" || return 1  # the caller logs that there is no way back
	rel=$(iget release 2>/dev/null) || rel=""
	# only a kernel whose release was read and is not 5.4 (zeroes or a torn image are no way back)
	case $rel in ''|5.4|5.4.*) return 0;; esac
	[ -n "$BOOTDEV" ] || return 0
	mkdir -p "$SAVED" || return 1  # the caller logs that there is no way back
	for name in boot vendor_boot dtbo; do
		case $name in
		boot) dev=$BOOTDEV;;
		vendor_boot) dev=$VBOOTDEV;;
		dtbo) dev=${BOOTDEV%/*}/dtbo;;
		esac
		if [ -z "$dev" ] || [ ! -r "$R$dev" ] || ! dd if="$R$dev" of="$SAVED/$name.img" bs=1048576 2>/dev/null ||
		   ! sha256sum "$SAVED/$name.img" > "$SAVED/$name.sha" 2>/dev/null; then
			log "save_installed: no copy of $name ($dev): no way back to the installed kernel"
			rm -rf "$SAVED"
			return 0
		fi
		printf '%s\n' "$dev" > "$SAVED/$name.dev" || { rm -rf "$SAVED"; return 0; }
	done
	printf '%s\n' "${rel:-unknown}" > "$SAVED/release"
	log "save_installed: boot, vendor_boot and dtbo of Linux ${rel:-unknown} saved in $SAVED"
	return 0
}
# restore_installed: write the saved images back and read them back. 0 = the installed kernel is back.
restore_installed() {
	local name dev size want got
	[ -f "$SAVED/release" ] || { err "no saved copy"; echo "keep-kernel: no saved copy of the installed kernel"; return 1; }
	for name in dtbo vendor_boot boot; do
		dev=$(cat "$SAVED/$name.dev" 2>/dev/null) && [ -n "$dev" ] || { err "$name: no device recorded"; return 1; }
		dd if="$SAVED/$name.img" of="$R$dev" bs=1048576 conv=notrunc 2>/dev/null || { err "$name: write failed"; return 1; }
	done
	sync
	for name in dtbo vendor_boot boot; do
		dev=$(cat "$SAVED/$name.dev") || { err "$name: no device recorded"; return 1; }
		size=$(stat -c %s "$SAVED/$name.img") || { err "$name: saved copy not readable"; return 1; }
		want=$(sed -n '1s/ .*//p' "$SAVED/$name.sha") || { err "$name: no checksum of the saved copy"; return 1; }
		got=$(set -o pipefail; head -c "$size" "$R$dev" | sha256sum) || { err "$name: readback failed"; return 1; }
		[ "${got%% *}" = "$want" ] || { err "$name: readback differs"; echo "keep-kernel: $name readback differs after restoring"; return 1; }
	done
	return 0
}

# ------------------------------------------------------------------------------ main
# Validate before any soft fallback can allow the ROM to write partitions.
if [ "$MODE" = preflight ]; then
    boot_flag >/dev/null || { HARD=1; refuse "Cannot verify Samsung boot flag before install (param partition). Nothing was changed."; }
fi
[ -f "$CONF" ] || refuse "Kernel manifest is missing."
# A pipe blocks the recovery reader, and a link redirects state reads.
# Missing files and locked regular files still use installed-kernel detection.
case $MODE in
preflight|probe|install)
	if [ -L "$STATE" ] || { [ -e "$STATE" ] && [ ! -f "$STATE" ]; }; then
		if [ "$MODE" != preflight ]; then prop_put "keep=" "state=unknown" "result=failed"; fi
		refuse "Invalid kernel selection file in /data/ota_package. Save the recovery log."
	fi;;
esac
case $MODE in
restore-installed)
	# a failed install of the chosen kernel: put back the kernel that was installed before this update
	find_outfd
	if restore_installed; then
		ui_print "Kept the previous kernel."
		note "Kept the kernel that was installed before this update (Linux $(cat "$SAVED/release")): the chosen kernel could not be installed."
		rm -rf "$SAVED"
		exit 0
	fi
	ui_print "WARNING: previous kernel not restored."
	cause restore previous_kernel_back "${why:-unknown}"
	note "The kernel installed before this update could not be put back (no saved copy or a write/readback error)."
	exit 1;;
normal-boot)
    flag=$(boot_flag) || { cause boot_flag flag_readable "param partition not readable"; exit 1; }
    # A previous attempt may have changed the cached byte before sync failed.
    if [ "$flag" = 2 ]; then
        printf '\001' | dd of="$PARAM" bs=1 count=1 conv=notrunc || { cause boot_flag flag_written "param partition not writable"; exit 1; }
        flag=1
    fi
    # Plain restarts can leave 0. Verify the exact byte we kept or wrote.
    sync && [ "$(boot_flag)" = "$flag" ] || { cause boot_flag flag_kept_after_sync "other value read back"; exit 1; }  # cause says it
    exit 0;;
probe)
	ROM=$3
	if mode_own; then
		mkdir -p "$T" || log "keep-kernel probe: cannot create $T"
		log "keep-kernel probe: the installed kernel stays (mode=own)"
		prop_put "keep=" "state=own" "result=" "from=installed" || { cause probe result_recorded "/tmp not writable"; exit 2; }
		exit 0
	fi
	is_locked && LOCKED=1
	decide || { cause decide kernel_choice_known "${why:-unknown}"; prop_put "keep=" "state=unknown" "result=failed"; exit 2; }  # cause says it
	KEEP=""
	ID=$DID
	[ "$DST" != selected ] || KEEP=$DID
	# (a phone on the default kernel with a readable /data leaves no trace: the log only for the other cases)
	if [ "$DSRC" = installed ] || [ "$LOCKED" = 1 ]; then
		mkdir -p "$T" 2>/dev/null || log "workspace: mkdir failed ($?)"
		log "keep-kernel probe: locked=$LOCKED source=${DSRC:-none} kernel=${DID:-default} state=$DST"
	fi
	if [ "$DST" = missing ]; then
		mkdir -p "$T" 2>/dev/null || log "workspace: mkdir failed ($?)"
		log "keep-kernel probe: $ID ($DSRC) is wanted, this build ($ROM) does not ship it"
		[ "$DSRC" = installed ] || state_put "keep=$ID" "keepResult=failed" "keepWhy=unavailable" "keepRom=$ROM"
		finish
	fi
	if [ "$DSRC" = installed ]; then
		prop_put "keep=$KEEP" "state=$DST" "result=" "from=installed" || { cause probe result_recorded "/tmp not writable"; exit 2; }  # cause says it
	elif [ "$DSRC" = menu ]; then
		prop_put "keep=$KEEP" "state=$DST" "result=" "from=menu" || { cause probe result_recorded "/tmp not writable"; exit 2; }  # cause says it
	else
		prop_put "keep=$KEEP" "state=$DST" "result=" || { cause probe result_recorded "/tmp not writable"; exit 2; }  # cause says it
	fi
	exit 0;;
identify|preflight)
	# identify <conf> <boot device> <vendor_boot device>: before the ROM zip writes anything
	clear_work || refuse "Cannot clear the kernel workspace in /tmp."
	mkdir -p "$T" 2>/dev/null || refuse "Cannot create the kernel workspace in /tmp."
	IDTRIED=1
	identify_kernel "$3" "$4" || refuse "$why"
	if [ "$MODE" = preflight ]; then
		[ -r "$R$3" ] || refuse "Cannot read the boot partition."
		[ -r "$R$4" ] || refuse "Cannot read the vendor_boot partition."
		choice=legacy
		# Preserve a protected transaction across recovery restarts, including an incomplete triplet.
		if [ "$TESTMODE" != 1 ] && ! grep -q ' /cache ' /proc/mounts; then mount /cache || refuse "Cannot mount /cache to check pending kernel changes."; fi
		intent=$R/cache/recovery/k4-rootfree-ota.pending
		if [ -e "$intent" ] || [ -L "$intent" ]; then
			if [ -L "$intent" ] || [ ! -f "$intent" ] || ! printf '%s\n' 5.4-rootfree | cmp -s - "$intent"; then
				refuse "Cannot verify the pending kernel choice on /cache. Save the recovery log."
			fi
		fi
		# the installer menu; never while a root-free kernel or transaction is in place (that path stays as it was:
		# change it in Settings after the restart)
		rm -f "$CHOSEN" || refuse "Cannot clear the previous kernel choice in /tmp."
		[ "$PLANMODE" = 1 ] && { rm -f "$PLAN" || exit 2; }
		pending=""
		selected=""
		if [ -f "$STATE" ] && ! is_locked; then
			pending=$(sget pending) || refuse "Cannot read the pending kernel from /data/ota_package."
			selected=$(sget selected) || refuse "Cannot read the selected kernel from /data/ota_package."
		fi
		check_tethering || refuse "Cannot verify the Tethering compatibility list or kernel markers."
		# The user's own kernel stays untouched: no menu, no Tethering gate (nothing switches to 5.4). A root-free
		# transaction on /cache or a pending switch is an explicit request and goes the usual way.
		if [ "$ROOTFREE" != 1 ] && [ ! -f "$intent" ] && updater_keeps_own; then
			# a front end's answer naming one of ours is an explicit request too
			hookid=""
			if [ -f "$HOOK" ] && [ ! -L "$HOOK" ]; then
				hookid=$(sed -n 1p "$HOOK" 2>/dev/null | tr -d ' \r\t')
				ok_id "$hookid" && shipped "$hookid" || hookid=""
			fi
			own_kernel "${pending:-$hookid}" "$selected" "$3"
			case $? in
			0)
				if [ "$PLANMODE" = 1 ]; then write_record "$PLAN" "options=" "preselect=" || exit 2; clear_work; exit 0; fi  # no plan file: the front end shows no menu
				rm -f "$HOOK" || refuse "Cannot clear the installer front end's kernel choice in /tmp."
				write_record "$R/tmp/k4-kernel-mode.prop" "mode=own" || refuse "Cannot record the kernel mode in /tmp."
				log "preflight: kind=$(iget kind) kernel=$(iget kernel) release=$(iget release): kept as installed (mode=own)"
				find_outfd
				ui_print "Kernel: keeping the installed one"
				note "$(own_line)"
				clear_work || refuse "Cannot clear the kernel workspace in /tmp."
				exit 0;;
			1) ;;
			*) refuse "Cannot read the kernel manifest to tell whether the installed kernel can be kept.";;
			esac
		fi
		# Settings' request: pending wins over an older selected= (a phone switched from 5.4-rootfree to 6.12 keeps
		# selected=5.4-rootfree next to pending=6.12-susfs; reading selected= alone wanted 5.4 there, 9.3.229)
		want=${pending:-$selected}
		if [ "$EARLY" = 0 ] && [ "$MENU" = 1 ] && [ "$ROOTFREE" != 1 ] && [ ! -f "$intent" ] && [ "$want" != 5.4-rootfree ]; then
			why=""
			menu_choose || {
				[ -z "$TETHER_BLOCK" ] || refuse "$TETHER_BLOCK Cannot record a safe kernel choice."
				log "menu: failed, no menu answer (the keep step decides as without the menu)"
				cause menu kernel_choice_recorded "${why:-unknown}"
				rm -f "$CHOSEN"
			}
			if [ "$PLANMODE" = 1 ]; then clear_work; [ -f "$PLAN" ] && exit 0; exit 2; fi  # no plan: the front end shows no menu, the cause line above says why
			if [ -f "$STATE" ] && ! is_locked; then
				pending=$(sget pending) || refuse "Cannot read the pending kernel from /data/ota_package."
				selected=$(sget selected) || refuse "Cannot read the selected kernel from /data/ota_package."
			fi
		fi
		# menu-plan: the menu would not run here (root-free path): the front end stays out
		if [ "$PLANMODE" = 1 ]; then write_record "$PLAN" "options=" "preselect=" || exit 2; clear_work; exit 0; fi  # no plan file: the front end shows no menu
		want=${pending:-$selected}
		if [ "$ROOTFREE" = 1 ] || [ "$want" = 5.4-rootfree ] || [ -f "$intent" ]; then
			choice=rootfree
			shipped 5.4-rootfree || {
				[ "$?" = 1 ] || refuse "Cannot read the 5.4-rootfree package details in the kernel manifest."
				refuse "This update is missing the 5.4-rootfree package required to keep root-free mode." 1
			}
			[ -z "$TETHER_BLOCK" ] || { kernel_note "$(iget kind)" "$(iget kernel)"; refuse "$TETHER_BLOCK"; }
		elif [ "$EARLY" = 1 ]; then
			shipped 5.4 || refuse "This board needs the 5.4 kernel. Package unavailable."
			[ -z "$TETHER_BLOCK" ] || refuse "$TETHER_BLOCK"
			choice=board54
			find_outfd
			ui_print "This board requires kernel 5.4. Keeping 5.4."
		fi
		write_record "$R/tmp/k4-kernel-mode.prop" "mode=$choice" || refuse "Cannot record the kernel mode in /tmp."
		[ "$choice" != legacy ] || save_installed || log "save_installed: could not clear $SAVED"
	fi
	clear_work || refuse "Cannot clear the kernel workspace in /tmp."
	exit 0;;
install)
	ID=$3
	ROM=$4
	ok_id "$ID" || exit 2  # only a wrong call of our own updater-script
	if mode_own; then echo "keep-kernel: this flash keeps the user's own kernel (mode=own): $ID is not installed"; exit 2; fi;;
*)
	echo "usage: keep-kernel.sh identify|probe|install <kernels.conf> ..."
	exit 2;;
esac

# only ever for the selected kernel: called for anything else, nothing is touched
is_locked && LOCKED=1
decide || { cause decide kernel_choice_known "${why:-unknown}"; prop_put "keep=" "state=unknown" "result=failed"; exit 2; }  # cause says it
[ "$DST" = selected ] && [ "$DID" = "$ID" ] || { echo "keep-kernel: $ID is not selected or not shipped"; exit 2; }
DEF=$(default_id) || { echo "keep-kernel: no default kernel in the manifest"; exit 2; }
clear_work || { cause workspace old_workspace_removed "still mounted or not removable"; exit 2; }
mkdir -p "$T" || { cause workspace workspace_created "/tmp not writable"; exit 1; }
find_outfd
log "keep-kernel install: id=$ID rom=$ROM source=$DSRC locked=$LOCKED outfd=${OUTFD:-none} testmode=$TESTMODE"
# in progress until the end says kept or failed: Settings reads a leftover "running" as an interrupted install
log "marking the install as in progress"
prop_put "keep=$ID" "state=selected" "result=" || { cause install progress_recorded "/tmp not writable"; finish; exit 1; }
state_put "keep=$ID" "keepResult=running" "keepRom=$ROM"

PKG=$(cget "$ID" package)
PKG_SHA=$(cget "$ID" sha256)
DEF_PKG=$(cget "$DEF" package)
DEF_SHA=$(cget "$DEF" sha256)
# /data locked (or gone): its /data/ota_package takes no files, so the package is staged in the recovery's /tmp and the
# restore zip is not renewed (the installer of the package puts its own backups in /cache)
STAGE=$OTA
if [ "$LOCKED" = 1 ] || [ ! -d "$OTA" ]; then
	STAGE=$T/stage
	LOCKED=1
	log "/data/ota_package is locked or missing: staging in $STAGE, no restore zip, state file untouched"
fi
RESTORE=$OTA/kernel-$DEF-restore.zip
ZIP=$STAGE/kernel-$ID.zip
if [ "$STAGE" != "$OTA" ]; then
	mkdir -p "$STAGE" || fail space "no room to stage the $ID package in /tmp"
fi

note "  reading this build's kernel packages from the new system image..."
system_open || fail system "the new system image cannot be mounted or has no /system/etc/kernels"
cmp -s "$MP_ETC/kernels.conf" "$CONF" || fail system "the system image's kernel list is not this zip's (old system still mounted?)"
[ -f "$MP_ETC/$PKG" ] && [ -f "$MP_ETC/$DEF_PKG" ] || fail package "this build's kernel packages are missing in the system image"

# Reserve the bytes cp will actually read, even with stale manifest sizes.
S_PKG=$(stat -L -c %s "$MP_ETC/$PKG") || fail space "cannot measure $ID package"
case $S_PKG in ''|0|*[!0-9]*) fail space "invalid $ID package size";; esac
if [ "$STAGE" = "$OTA" ]; then
	S_DEF=$(stat -L -c %s "$MP_ETC/$DEF_PKG") || fail space "cannot measure $DEF package"
	case $S_DEF in ''|0|*[!0-9]*) fail space "invalid $DEF package size";; esac
fi
# A power loss during cp can strand a partial copy. stage() never reuses
# these scratch files. Reclaim them before df, even on a verified retry.
if [ "$STAGE" = "$OTA" ]; then
	for partial in "$ZIP.part" "$RESTORE.part"; do
		if [ ! -L "$partial" ] && [ -f "$partial" ]; then
			rm -f "$partial" || fail space "cannot remove incomplete copy $partial"
		fi
	done
fi
have=$(avail_kb "$STAGE") || fail space "cannot verify free space in $STAGE"
need=$(( (S_PKG + 1023) / 1024 + 8192 ))
if [ "$STAGE" = "$OTA" ]; then
	need=$(( need + 8192 ))
	# An interrupted install can leave either verified ZIP in place.
	# Count only copies stage() must make, retaining both safety reserves.
	restore_kb=$(( (S_DEF + 1023) / 1024 ))
	if [ "$have" -lt "$((need + restore_kb))" ] && [ ! -L "$ZIP" ] &&
	   [ -f "$ZIP" ]; then
		if matches_sha "$ZIP" "$PKG_SHA"; then
			need=16384
		elif [ "$?" = 1 ]; then
			# Only the selected package is replaceable. Keep the restore
			# ZIP and confirm the replacement source before reclaiming space.
			matches_sha "$MP_ETC/$PKG" "$PKG_SHA" || fail space "cannot verify replacement package"
			rm -f "$ZIP" || fail space "cannot reclaim old selection"
			have=$(avail_kb "$STAGE") || fail space "cannot recheck free space in $STAGE"
		else
			fail space "cannot read cached selection"
		fi
	fi
	with_restore=$(( need + restore_kb ))
	if [ "$have" -ge "$with_restore" ] || [ -L "$RESTORE" ] || [ ! -f "$RESTORE" ] ||
	   ! matches_sha "$RESTORE" "$DEF_SHA"; then
		need=$with_restore
	fi
fi
[ "$have" -ge "$need" ] || fail space "not enough free space in $([ "$STAGE" = "$OTA" ] && echo /data || echo /tmp): $((have / 1024)) MB free, $((need / 1024)) MB needed"

# the way back first: /data/ota_package/kernel-<default>-restore.zip must be THIS build's before another kernel goes in
if [ "$STAGE" = "$OTA" ]; then
	stage "$MP_ETC/$DEF_PKG" "$RESTORE" "$DEF_SHA" ||
		fail restore "this build's $DEF package could not be copied to $RESTORE (the way back): not installing $ID without it"
	note "  way back: $RESTORE (this build's $DEF kernel, verified)"
else
	note "  /data is locked here: the way back (restore zip) is not renewed; Settings installs this build's $DEF package from /system/etc/kernels"
fi
STAGING_STARTED=1
stage "$MP_ETC/$PKG" "$ZIP" "$PKG_SHA"
case $? in
0) ;;
2) fail package "the $ID package in the system image does not match its checksum";;
*) fail space "the $ID package could not be copied to $ZIP";;
esac
system_close || fail system "cannot detach the system image before kernel installation"

if [ "$TESTMODE" != 1 ] && ! grep -q " $CACHE " /proc/mounts 2>/dev/null; then
	mount "$CACHE" >> "$LOG" 2>&1 || log "/cache is not mounted and could not be mounted"
fi
# Only the package writing a new backup can identify its predecessor safely.

UB=META-INF/com/google/android/update-binary
unzip -o -q "$ZIP" "$UB" -d "$T/pkg" >> "$LOG" 2>&1 && [ -s "$T/pkg/$UB" ] ||
	fail package "the $ID package has no installer ($UB)"
chmod 0755 "$T/pkg/$UB"
note "  running the $ID package's own installer on the new images:"
if [ "$(head -c 2 "$T/pkg/$UB")" = "#!" ]; then
	SH=/system/bin/sh
	[ -x "$SH" ] || SH=sh
	# The full updater checks param before writes and finalizes it after kernel selection.
	K4_ROM_BOOT_TARGET=outer "$SH" "$T/pkg/$UB" 3 "$OUTFD" "$ZIP"
else
	"$T/pkg/$UB" 3 "${OUTFD:-2}" "$ZIP"
fi
rc=$?
log "the $ID installer returned $rc"
share_backups "$(cget "$ID" backups)"
[ "$rc" = 0 ] || fail installer "the $ID package's installer failed (exit $rc), see its lines above"

# Verify both installed partitions before publishing result=kept.
BOOT=""
for d in "$R/dev/block/by-name/boot" "$R/dev/block/bootdevice/by-name/boot"; do
	[ -e "$d" ] && { BOOT=$d; break; }
done
PAT=$(cget "$ID" uname)
REL=""
[ -n "$BOOT" ] && REL=$(boot_release "$BOOT")
log "boot partition ($BOOT): kernel release '${REL:-not readable}', pattern '$PAT'"
[ -n "$REL" ] || fail verify "cannot read the installed kernel release from boot"
[ -n "$PAT" ] || fail verify "no kernel release pattern for $ID"
printf '%s\n' "$REL" | grep -q -x -E -- "$PAT" ||
	fail verify "the boot partition holds Linux $REL after the install, not a $ID kernel"
verify_variant "$ID" || fail verify "vendor_boot does not confirm the requested $ID kernel"
note "  boot partition: Linux $REL"

rm -f "$ZIP"
prop_put "keep=$ID" "state=selected" "result=kept" ||
	fail verify "cannot publish the verified kernel result"
state_put "keep=$ID" "keepResult=kept" "keepRom=$ROM"
finish
exit 0
