#!/bin/bash
# The de-Googled /data cleanup (target/a52sxq/installer/customize.sh) deletes only what a replaced Google system
# leaves behind. Generates the real updater-script and runs its commands against plain directories. No phone.
# K4_SRC=<checkout> tests another tree.
exec python3 "$(dirname "$(readlink -f "$0")")/cleanup.py"
