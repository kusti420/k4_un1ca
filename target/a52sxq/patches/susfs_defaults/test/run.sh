#!/usr/bin/env bash
# Host test: the root-hiding toggles are defaults, seeded once; an "off" saved by the user survives later boots.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/state/ksu/bin" "$TMP/bin"
printf '#!/bin/sh\n' > "$TMP/bin/getprop"   # 5.4: none of the 6.x marker properties
printf '#!/bin/sh\necho 5.4.302-bone-machine-qgki\n' > "$TMP/bin/uname"
chmod +x "$TMP/bin/getprop" "$TMP/bin/uname"
export PATH="$TMP/bin:$PATH"
cat > "$TMP/state/ksu/bin/ksud" <<EOF
#!/bin/sh
echo "\$*" >> "$TMP/calls"
case "\$*" in
    "susfs config "*|"feature save") [ ! -e "$TMP/fail" ];;
    "feature set selinux_hide 1") [ ! -e "$TMP/refuse" ] && : > "$TMP/hide";;
    "feature get selinux_hide") [ ! -e "$TMP/hide" ] || echo "Value: 1";;
esac
EOF
chmod +x "$TMP/state/ksu/bin/ksud"
sed -e "s|/data/adb|$TMP/state|g" -e "s|^guard=.*|guard=true|" "$HERE/susfs_defaults" > "$TMP/script"
toggles='^(susfs (hide_sus_mnts_for_non_su_procs 1|enable_avc_log_spoofing 1|config (enable|.* add))|feature set)'
boot() { : > "$TMP/calls"; sh "$TMP/script"; }
feature=("feature set selinux_hide 1" "feature save")
live=("susfs hide_sus_mnts_for_non_su_procs 1" "susfs enable_avc_log_spoofing 1")
saved=("susfs config enable" "susfs config hide_sus_mnts_for_non_su_procs add" "susfs config avc_log_spoofing add")
has() { for want; do grep -qx "$want" "$TMP/calls" || { echo "$step: missing $want"; exit 1; }; done; }

# A phone upgraded with the old marker, whose saved config cannot be written: hidden on every boot, retried.
: > "$TMP/state/.susfs_defaults_seeded"; : > "$TMP/state/.susfs_defaults_v3"; : > "$TMP/fail"
for step in "old marker, failing config, boot 1" "old marker, failing config, boot 2"; do
    boot; has "${live[@]}" "${saved[@]}" "feature save"; [ -e "$TMP/hide" ] || { echo "$step: feature off"; exit 1; }
    rm "$TMP/hide"   # nothing was saved: off again after the restart
    [ ! -e "$TMP/state/.susfs_defaults_v5" ] || { echo "$step: marker written although the feature save failed"; exit 1; }
    [ ! -e "$TMP/state/.susfs_defaults_v4" ] || { echo "$step: marker written although the config failed"; exit 1; }
done
rm "$TMP/fail"
# The enable is refused and not even recorded: a save then stores "off", which settles nothing.
: > "$TMP/refuse"
step="enable refused"; boot; has "${feature[@]}"
[ ! -e "$TMP/state/.susfs_defaults_v5" ] || { echo "$step: marker written although the feature is off"; exit 1; }
rm "$TMP/refuse"
step="config succeeds"; boot; has "${feature[@]}"
[ -e "$TMP/state/.susfs_defaults_v5" ] || { echo "$step: no feature marker"; exit 1; }
[ -e "$TMP/state/.susfs_defaults_v4" ] || { echo "$step: no marker"; exit 1; }
# From here on the saved config is the user's.
boot
if grep -E "$toggles" "$TMP/calls"; then echo "a later boot turned a toggle back on"; exit 1; fi
rm -r "$TMP/state/.susfs_defaults_"* "$TMP/hide"
step="clean install"; boot; has "${live[@]}" "${saved[@]}" "${feature[@]}"
# The one-time cleanup removes the saved uname spoof of a test build; it never names a kernel itself, whatever runs.
grep -qx "susfs config uname remove" "$TMP/calls" || { echo "$step: saved uname spoof not removed"; exit 1; }
for release in 5.4.302-bone-machine-qgki 5.4.302-another-build 5.4.233 6.12.123-4k; do
    printf '#!/bin/sh\necho %s\n' "$release" > "$TMP/bin/uname"
    rm "$TMP/state/.susfs_defaults_v2"; boot
    if grep "set_uname" "$TMP/calls"; then echo "kernel $release: its name was overwritten"; exit 1; fi
    [ -e "$TMP/state/.susfs_defaults_v2" ] || { echo "kernel $release: cleanup not recorded"; exit 1; }
done
# Storage full: neither the log nor a marker can be created (dangling links fail the same way). The phone's mksh ends a
# script on a failed redirection of ":", like bash in POSIX mode and unlike plain bash; everything still has to be set.
rm -f "$TMP/state/.susfs_defaults"* "$TMP/hide"
for f in .log _v2 _v4 _v5; do ln -s "$TMP/none/$f" "$TMP/state/.susfs_defaults$f"; done
step="log and markers cannot be created"; : > "$TMP/calls"
bash --posix "$TMP/script" 2> /dev/null || { echo "$step: exit $?"; exit 1; }
has "${live[@]}" "${saved[@]}" "${feature[@]}"
echo "susfs_defaults: the kernel's name is left alone, defaults seeded once, retried while the save fails, the saved choice is kept"
