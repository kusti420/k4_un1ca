#!/usr/bin/env bash
# The fingerprint light layer closes its buffer on every path, and only after apply().
set -euo pipefail
python3 "$(cd "$(dirname "$0")" && pwd)/fod_buffer.py"
