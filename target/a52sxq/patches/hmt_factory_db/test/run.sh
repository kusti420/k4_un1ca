#!/usr/bin/env bash
# bash target/a52sxq/patches/hmt_factory_db/test/run.sh
# FW_DIR (default <repo>/out/fw) holds the extracted donor and stock firmware.
set -eu
exec python3 "$(dirname "$0")/test_merge.py" "$@"
