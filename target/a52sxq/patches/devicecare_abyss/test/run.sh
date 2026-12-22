#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 test/labels.py
python3 test/patch_test.py
python3 test/host.py
echo 'Device Care: one battery row hook, repeat unchanged, three changed anchors rejected'
