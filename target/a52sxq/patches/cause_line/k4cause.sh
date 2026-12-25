#!/system/bin/sh
# k4cause ACTION STEP EXPECTED GOT WAITING_ON SINCE LAST_GOOD SRC: one line that names the cause of a failure (K4CAUSE version 1, README.md).
# Source this file. It writes to the log; with K4CAUSE_KMSG=1 to the kernel log (before logd runs). It never fails its caller.
k4cause_clean()
{
    [ -n "$1" ] || { echo unknown; return 0; }
    k4c_v="$(printf '%s' "$1" | tr '\n\t' '  ' | cut -c 1-1000 | sed -E \
        -e "s/\"[^\"]*\"|'[^']*'/#/g" \
        -e 's,(/sdcard|/storage|/data/media|/mnt/user)/[^ :)]*,/storage/#,g' \
        -e 's/[A-Za-z0-9_.+-]+@[A-Za-z][A-Za-z0-9_-]*\.[A-Za-z][A-Za-z0-9_]*/#mail/g' \
        -e 's/(^|[^0-9A-Fa-f:])([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}($|[^0-9A-Fa-f:])/\1#mac\3/g' \
        -e 's/(^|[^0-9.])[0-9]{1,3}(\.[0-9]{1,3}){3}($|[^0-9.])/\1#ip\3/g')"
    [ "$2" = time ] || k4c_v="$(printf '%s' "$k4c_v" | sed -E 's/\+?[0-9][0-9 ()-]{5,}[0-9]/#/g')"
    k4c_v="$(printf '%s' "$k4c_v" | sed -E -e 's/^ +| +$//g' -e 's/[^]A-Za-z0-9._:/@+,()#>$-]+/_/g; s/\]+/_/g')"
    [ "${#k4c_v}" -le 120 ] || k4c_v="$(printf '%s' "$k4c_v" | cut -c 1-117)..."
    echo "${k4c_v:-unknown}"
}
k4cause()
{
    case "$6" in ''|*[!0-9]*) k4c_ms=unknown ;; *) k4c_ms="$6" ;; esac
    k4c_line="K4CAUSE action=$(k4cause_clean "$1") step=$(k4cause_clean "$2") expected=$(k4cause_clean "$3") got=$(k4cause_clean "$4") waiting_on=$(k4cause_clean "$5") since=$k4c_ms last_good=$(k4cause_clean "$7" time) src=$(k4cause_clean "$8")"
    case "$K4CAUSE_SAID" in *"|$1 $2 $8|"*) return 0 ;; esac
    K4CAUSE_SAID="$K4CAUSE_SAID|$1 $2 $8|"
    if [ -n "$K4CAUSE_OUT" ]; then echo "$k4c_line" >> "$K4CAUSE_OUT"
    elif [ -n "$K4CAUSE_KMSG" ]; then echo "<4>$k4c_line" > /dev/kmsg   # only for a script that may write there
    else log -p w -t K4CAUSE "$k4c_line"; fi   # an error stays visible on the caller's stderr
    return 0
}
