#!/bin/bash
# Test only shell functions. No Android package commands run on the host.
set -eu
guard="$(dirname "$0")/../appcloud_guard"
pkg=com.aura.oobe.samsung.gl
calls="$(mktemp)"; trap 'rm -f "$calls"' EXIT
base="package:/system/app/Clock/Clock.apk=com.sec.android.app.clockpackage"
insta="package:/data/app/instagram/base.apk=com.instagram.android"
pm() {
    echo "$*" >> "$calls"
    case "$*" in
        "list packages -f --user 0") printf '%s\n' "$base" "$insta" "package:/data/app/~~a==/$pkg-b==/base.apk=$pkg" ;;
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

# Whole phones: what is asked and what is removed. The answers fit both ways of asking (one list, or one path per name).
phone() { # phone <name> <most pm calls> <packages removed> <installed line>...   sys="names that are system apps"
    name="$1"; most="$2"; want="$3"; shift 3; list="$(printf '%s\n' "$base" "$@")"
    pm() {
        echo "$*" >> "$calls"
        case "$*" in
            "list packages -f --user 0") [ -n "$list_rc" ] && return "$list_rc"; echo "$list" ;;
            "list packages -s -f -u --user 0")
                while read -r l; do case " $sys " in *" ${l##*=} "*) echo "$l" ;; esac; done <<< "$list" ;;
            "list packages -s --user 0 "*)      # a filter matches any part of a name
                for l in $sys; do case "$l" in *"${!#}"*) echo "package:$l" ;; esac; done ;;
            "path --user 0 "*)
                while read -r l; do [ "${l##*=}" != "$4" ] || echo "${l%=*}"; done <<< "$list" ;;
            "uninstall --user 0 "*) return 0 ;;
            "uninstall-system-updates "*) return 0 ;;
            *) exit 92 ;;
        esac
    }
    : > "$calls"
    output="$(set +e; source "$guard")"
    got="$(sed -n 's/^uninstall --user 0 //p' "$calls" | sort | tr '\n' ' ')"
    n="$(wc -l < "$calls")"
    if [ "${got% }" != "$want" ] || [ "$n" -gt "$most" ]; then
        echo "FAIL $name: removed '${got% }' want '$want', $n package manager calls, at most $most"
        bad=$((bad + 1))
    fi
}
sys=""; list_rc=""
phone "clean" 1 ""
phone "real Instagram and Facebook" 1 "" "$insta" "package:/data/app/~~x==/com.facebook.katana-y==/base.apk=com.facebook.katana"
phone "similar names" 1 "" "package:/data/app/a/base.apk=com.dti" "package:/data/app/b/base.apk=com.orange.update2" \
    "package:/data/app/c/base.apk=xcom.dti.tim" "package:/data/app/d/base.apk=com.facebook"
phone "/prism stub" 2 "com.instagram.android" "package:/prism/app/i/instagram-stub.apk=com.instagram.android"
phone "pusher in /prism" 2 "de.telekom.tsc" "package:/prism/app/x/x.apk=de.telekom.tsc"
phone "pusher in /data" 4 "com.dti.tim" "package:/data/app/~~x==/com.dti.tim-y==/base.apk=com.dti.tim"
sys="com.dti.newname"
phone "unnamed system variant" 3 "com.dti.newname" "package:/prism/app/n/n.apk=com.dti.newname"
sys="com.dti.newname.more"
phone "unnamed, installed by the user" 2 "" "package:/data/app/n/base.apk=com.dti.newname"
sys=""; list_rc=1
phone "no package list" 1 ""
[[ "$output" == *"no package list"* ]] || { echo "FAIL no package list: not reported"; bad=$((bad + 1)); }
echo "appcloud_guard 16 rollback cases, 9 phones, $bad failures"
[ "$bad" = 0 ]
