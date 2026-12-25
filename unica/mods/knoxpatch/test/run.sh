#!/usr/bin/env bash
set -eu
python3 "$(dirname "$0")/auto_blocker.py"
python3 "$(dirname "$0")/download_mode.py"
python3 "$(dirname "$0")/auto_blocker_text.py"
