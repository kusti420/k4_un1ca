#!/usr/bin/env bash
# Host test of the Settings side: the Slim recents switch writes "slim" / the explicit "off" (never ""), and only
# "slim" reads as on; the settings page's keys, kinds, defaults and ranges. Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls"
STUBS=$(find "$HERE/../src/stubs" -name '*.java' ! -name SemSystemProperties.java ! -name OwnerOnly.java)
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $STUBS $(find "$HERE/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/stubs:$JAR" -d "$TMP/cls" \
    "$HERE/../src/com/samsung/android/settings/extended/ui/RecentsStyleController.java" \
    "$HERE/../src/com/samsung/android/settings/extended/ui/SlimRecentsSettingController.java" \
    "$HERE/../src/com/samsung/android/settings/extended/ui/SlimRecentsSettings.java" \
    "$HERE/com/samsung/android/settings/extended/ui/ControllerTest.java" \
    "$HERE/com/samsung/android/settings/extended/ui/SettingsTest.java"
java -cp "$TMP/stubs:$TMP/cls:$JAR" com.samsung.android.settings.extended.ui.ControllerTest
java -cp "$TMP/stubs:$TMP/cls:$JAR" com.samsung.android.settings.extended.ui.SettingsTest
