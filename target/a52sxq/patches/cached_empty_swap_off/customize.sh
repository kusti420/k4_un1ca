# PerProcessNandswap action 14 (S26 framework, 2026-12-24): each cached process (adj 900-999, process state 16-19) that is
# at least about a minute old is pushed to zram, again after 10 min if it grew. The switch defaults to on for policy
# version 3, which any kernel with a working /proc/PID/reclaim "prefetch" gets. Stock A52s has no action for adj >= 900.
# Logs of a busy 6 GB phone, three days: 427-707 passes in 10-21 h, 53-64 % of the thread's elapsed time in passes. After
# 89-91 % of the passes the process was ended (half of those within 15 min), mostly by "empty #25": a limit on the number
# of such processes, not on memory.
# Phones with 12 GB or more ignore the switch (none of ours).
CES_PROP="ro.sys.kernelmemory.nandswap.pageout_cached_empty"
DECODE_APK "system" "system/framework/services.jar" || ABORT "cached_empty_swap_off: failed to decode services.jar"
[ "$(cat "$APKTOOL_DIR/system/framework/services.jar"/smali*/com/android/server/chimera/ppn/PerProcessNandswap.smali \
    | grep -c "\"$CES_PROP\"")" = "1" ] \
    || ABORT "cached_empty_swap_off: PerProcessNandswap does not read $CES_PROP once any more, review this patch"
[ -z "$(GET_PROP "system" "$CES_PROP")$(GET_PROP "vendor" "$CES_PROP")" ] \
    || [ "$(GET_PROP "vendor" "$CES_PROP")" = "false" ] \
    || ABORT "cached_empty_swap_off: the source firmware sets $CES_PROP itself now, review this patch"
SET_PROP "vendor" "$CES_PROP" "false"
[ "$(GET_PROP "vendor" "$CES_PROP")" = "false" ] || ABORT "cached_empty_swap_off: $CES_PROP was not set"
unset CES_PROP
