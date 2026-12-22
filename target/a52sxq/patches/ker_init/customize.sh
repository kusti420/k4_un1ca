# A52s has no KER account. Guard the entire known donor stanza so a new
# command, account or vendor layout cannot silently lose initialization.
ker_init_target() {
    local rc="$WORK_DIR/system/system/etc/init/ker.init.rc" db count=0
    [ -f "$rc" ] || return 0
    for db in "$WORK_DIR/vendor/etc/passwd" "$WORK_DIR/vendor/etc/group"; do
        [ -s "$db" ] || ABORT "ker_init: missing vendor account database $db"
        if grep -q '^vendor_ker:' "$db"; then
            count=$((count + 1))
        else
            [ "$?" = 1 ] || ABORT "ker_init: cannot inspect $db"
        fi
    done
    [ "$count" = 2 ] && return 0
    [ "$count" = 0 ] || ABORT "ker_init: incomplete vendor_ker account"
    cmp -s "$rc" "$SRC_DIR/target/a52sxq/patches/ker_init/test/ker.rc.input" || \
        ABORT "ker_init: review changed donor KER commands"
    DELETE_FROM_WORK_DIR "system" "system/etc/init/ker.init.rc" || ABORT "ker_init: cannot remove unsupported donor commands"
}
ker_init_target
unset -f ker_init_target
