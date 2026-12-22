#!/bin/bash
# Test only shell functions. No Android package commands run on the host.
set -eu
guard="$(dirname "$0")/../appcloud_guard"
pkg=com.aura.oobe.samsung.gl
pm() {
    case "$*" in
        "path --user 0 $pkg")
            if [ "$attempted" = 0 ]; then
                echo package:/data/app/test/base.apk
                return 0
            fi
            case "$state" in
                restored) echo package:/prism/app/test.apk ;;
                split) printf '%s\n' package:/system/app/test.apk package:/system/app/split.apk ;;
                unchanged) echo package:/data/app/test/base.apk ;;
                changed) echo package:/data/app/other/base.apk ;;
                failed) echo package:/prism/app/test.apk; return 1 ;;
                empty) return 0 ;;
                malformed) echo package:unknown ;;
                unknown) echo package:/mnt/other/test.apk ;;
            esac ;;
        "path --user 0 com.instagram.android") echo package:/data/app/instagram/base.apk ;;
        "path --user 0 "*|"list packages -s -f -u --user 0") return 0 ;;
        "uninstall-system-updates $pkg") attempted=1; return "$rc" ;;
        "uninstall --user 0 $pkg") [ "$attempted" = 1 ] || exit 91 ;;
        *) exit 92 ;;
    esac
}
log() { echo "$*"; }
bad=0
for rc in 0 1; do
    for state in restored split unchanged changed failed empty malformed unknown; do
        attempted=0
        # The boot script handles nonzero command statuses itself.
        output="$(set +e; source "$guard")"
        case "$state" in restored|split) expect=yes ;; *) expect=no ;; esac
        actual=no
        [[ "$output" == *"dropped the /data update of $pkg "* ]] && actual=yes
        if [[ "$actual" != "$expect" || "$output" != *"removed $pkg for the user "* ||
              "$output" != *"done: 1 package(s) removed for the user"* ]]; then
            echo "FAIL rc=$rc $state expected rollback=$expect observed=$actual"
            bad=$((bad + 1))
        fi
    done
done
echo "appcloud_guard 16 cases, $bad failures"
[ "$bad" = 0 ]
