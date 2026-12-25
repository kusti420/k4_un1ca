#!/usr/bin/env bash
# Host tests of the manager path rule and first-boot settings hook. No test code is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -d "$TMP" "$HERE/../src/com/samsung/android/server/util/"SecManager{Path,Fit}Rule.java $(find "$HERE/com" -name '*.java')
java -cp "$TMP" com.samsung.android.server.util.SecManagerPathRuleTest
java -cp "$TMP" com.samsung.android.server.util.SecManagerFitRuleTest "$HERE/../../../../../prebuilts/kernel/bone-machine/ReSukiSU_v4.2.0-rc3_35222-arm64-v8a-release.apk"
python3 "$HERE/defaults.py"
python3 -B "$HERE/users.py"
python3 -B "$HERE/switch.py"
python3 -B "$HERE/manager.py"
