#!/usr/bin/env bash
# Host test of the Settings switch (ShoalQsStyleController): the values it writes to persist.sys.qs_panel_style and
# what it reads as on. The test stubs (test/stubs: an in-memory SemSystemProperties, a quiet Log) come before
# src/stubs and android.jar on the class path. Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP" $(find "$HERE/stubs" -name '*.java') \
    "$HERE/../stubs/com/android/settings/core/TogglePreferenceController.java" \
    "$HERE/../stubs/com/android/settingslib/core/AbstractPreferenceController.java" \
    "$HERE/../com/samsung/android/settings/extended/ui/ShoalQsStyleController.java" \
    "$HERE/com/samsung/android/settings/extended/ui/StyleSwitchTest.java"
java -cp "$TMP:$JAR" com.samsung.android.settings.extended.ui.StyleSwitchTest
