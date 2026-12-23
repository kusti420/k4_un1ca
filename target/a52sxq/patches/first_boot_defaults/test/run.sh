#!/usr/bin/env bash
# Host tests of the manager path rule and first-boot settings hook. No test code is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -d "$TMP" "$HERE/../src/com/samsung/android/server/util/SecManagerPathRule.java" $(find "$HERE/com" -name '*.java')
java -cp "$TMP" com.samsung.android.server.util.SecManagerPathRuleTest
python3 "$HERE/defaults.py"
python3 -B "$HERE/users.py"
