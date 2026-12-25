#!/system/bin/sh
# A52sxq ABL needs a board-id no newer than the hardware. Our 6.12
# overlay starts at r02. The r17 packages also carry an r01 overlay, but no r01
# phone has booted it, so nothing here moves one off 5.4. Unknown revisions
# retain the existing selection.
ksel_early_board() (
    base=
    if [ "${K4_KEEP_TESTMODE:-0}" = 1 ] || [ "${K4_KSEL_TESTMODE:-0}" = 1 ]; then
        base=${K4_KEEP_TEST_ROOT:?}
    fi
    rev=$(getprop ro.boot.revision 2>/dev/null) || rev=
    if [ -z "$rev" ] && [ -r "$base/proc/bootconfig" ]; then
        rev=$(sed -n 's/^[[:space:]]*androidboot\.revision[[:space:]]*=[[:space:]]*//p' "$base/proc/bootconfig" |
            sed 's/[[:space:]]*$//;s/^"\([^"]*\)"$/\1/')
    fi
    if [ -z "$rev" ] && [ -r "$base/proc/cmdline" ]; then
        rev=$(tr ' ' '\n' < "$base/proc/cmdline" | sed -n 's/^androidboot\.revision=//p')
    fi
    case "$rev" in
        0x*|0X*) rev=${rev#??};;
    esac
    [ -n "$rev" ] || exit 1  # no revision readable: treated as a normal board
    while [ "${rev#0}" != "$rev" ]; do rev=${rev#0}; done
    case "$rev" in ''|1) exit 0;; *) exit 1;; esac
)
