#!/usr/bin/env bash
# Host test: the root-hiding toggles are defaults, seeded once; an "off" saved by the user survives later boots.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/state/ksu/bin"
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
echo "susfs_defaults: defaults seeded once, retried while the save fails, the saved choice is kept"
