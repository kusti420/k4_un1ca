#!/usr/bin/env bash
# All SystemUpdater checks, on the host: the production classes with Android doubles, and the shipped smali.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
python3 "$HERE/download_timeout.py"
python3 "$HERE/recovery_queue.py"
python3 "$HERE/battery_ui.py"
python3 "$HERE/failed_update.py"
python3 "$HERE/check_failure.py"
python3 "$HERE/result_notice.py"
bash "$HERE/notification_grant.sh"
python3 "$HERE/layout.py"
