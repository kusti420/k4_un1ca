#!/bin/bash
# Static: the rc gives night_dim to system with 0660, and the install skips when the vendor rc already does it.
set -e; D=$(cd "$(dirname "$0")/.." && pwd)
grep -q '^on boot' $D/night_dim_access.rc
for p in panel panel1; do grep -qx "    chown system system /sys/class/lcd/$p/night_dim" $D/night_dim_access.rc; grep -qx "    chmod 0660 /sys/class/lcd/$p/night_dim" $D/night_dim_access.rc; done
grep -q 'grep -q "night_dim" "$VRC"' $D/customize.sh
# No A52s kernel drives night_dim: the module must not claim the dimming works.
grep -q '^description=Log noise only, no panel effect' $D/module.prop
if grep -qi '^name=.*night dim works' $D/module.prop; then echo "night_dim_access: name claims night dim works" >&2; exit 1; fi
echo "night_dim_access test: passed"
