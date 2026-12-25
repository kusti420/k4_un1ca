#!/bin/sh
# keep-kernel.sh's Tethering decision with a52_bpfcheck's three answers (mount, unzip and the APEX are stand-ins).
# test_zip.sh [keep-kernel.sh]
K=${1:-$(dirname "$0")/../../kernel_selector/twrp/keep-kernel.sh}
tmp=$(mktemp -d) && mkdir "$tmp/t" || exit 1  # host test
awk '/^(module_check|check_tethering)\(\) \{/ { p = 1 } p { print } p && /^}/ { p = 0 }' "$K" > "$tmp/fn.sh"
printf '# Tethering 373511120 (train)\n' > "$tmp/conf"
printf 'netd\n' > "$tmp/netd"
fails=0
eq() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got <$2>, want <$3>"; fails=1; fi; }
T=$tmp/t CONF=$tmp/conf rel=6.12.1 KSEL_BPFCHECK=$tmp/chk KSEL_NETD=$tmp/netd
. "$tmp/fn.sh"
unzip() { echo payload; }
mount() { return "${MOUNT_RC:-0}"; }
umount() { return 0; }
tethering_version() ( grep -Fq "# Tethering $V (" "$CONF" || { command -v module_check >/dev/null && module_check apex; }; echo "$V"; )
run() { # <version> <checker exit>
	V=$1; printf '#!/bin/sh\nexit %s\n' "$2" > "$tmp/chk"; check_tethering; echo "${TETHER_FAILS:-0}|$TETHER_BLOCK"
}
eq "listed version: no checker needed" "$(run 373511120 1)" "0|"
eq "unlisted, module works" "$(run 374252000 0)" "0|"
eq "unlisted, module cannot run" "$(run 374252000 1)" "1|Tethering 374252000 cannot run on 5.4."
eq "unlisted, cannot tell" "$(run 374252000 2)" "0|Tethering 374252000 is not verified on 5.4."
eq "checker crashed" "$(run 374252000 139)" "0|Tethering 374252000 is not verified on 5.4."
MOUNT_RC=1
eq "APEX cannot be mounted" "$(run 374252000 0)" "0|Tethering 374252000 is not verified on 5.4."
MOUNT_RC=0; KSEL_BPFCHECK=$tmp/absent
eq "zip without the checker" "$(run 374252000 0)" "0|Tethering 374252000 is not verified on 5.4."
rm -f "$tmp/fn.sh" "$tmp/conf" "$tmp/netd" "$tmp/chk" "$tmp/t/module.rc"
if [ -d "$tmp/t/module" ]; then rmdir "$tmp/t/module"; fi
rmdir "$tmp/t" "$tmp"
exit $fails
