#!/usr/bin/env bash
# Host test of K4ReadGate (names, caller classes, list filter). Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP" "$HERE/../com/android/providers/settings/K4ReadGate.java" \
    "$HERE/com/android/providers/settings/GateTest.java"
java -cp "$TMP:$JAR" com.android.providers.settings.GateTest
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP" "$HERE/SettingsState.java" "$HERE/OwnerTest.java" \
    "$HERE/../com/android/providers/settings/K4EyeComfort.java"
java -cp "$TMP:$JAR" com.android.providers.settings.OwnerTest
