# Called only on success by the kernel installer. The only provable successor
# is the cache set this invocation wrote. Never rank timestamps across boots.
commit_cache_backup() {
	local root fresh old p want
	root=/cache/a52s-k612-backup
	fresh=${NEW_CACHE_SET:-}
	[ "$MODE" = ak ] && [ "$BK_OK" = 1 ] && [ "$fresh" = "$BK_DIR" ] || return 0
	[ -d "$root" ] && [ ! -L "$root" ] && [ "${fresh%/*}" = "$root" ] || return 0
	[ -d "$fresh" ] && [ ! -L "$fresh" ] && [ -f "$fresh/info.txt" ] || return 0
	[ "$(set_info "$fresh" format)" = pack ] && set_is_rom "$fresh" || return 0
	# Read back both the restore metadata and packed bytes before discarding anything.
	for p in boot vendor_boot dtbo; do
		eval "want=\$CUR_$p"
		[ -n "$want" ] && [ "$(set_sha "$fresh" "$p")" = "$want" ] || return 0
		ak unpack "$fresh/$p.img.a52pack" - > "$W/cache-check" 2>> "$LOG" &&
			[ "$(kv sha256 "$W/cache-check")" = "$want" ] || return 0
	done
	(
		set +f
		for old in "$root"/*; do
			[ "$old" != "$fresh" ] && [ -d "$old" ] && [ ! -L "$old" ] || continue
			case ${old##*/} in backup|backup-[0-9]*|[0-9]*-[0-9]*) ;; *) continue;; esac
			[ -f "$old/info.txt" ] && [ -f "$old/SHA256SUMS" ] &&
				[ "$(set_info "$old" format)" = pack ] || continue
			rm -rf "$old" || log "backup: could not prune $old"
		done
	)
	return 0
}
