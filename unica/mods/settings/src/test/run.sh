#!/usr/bin/env bash
# Host test of the GPU driver selector's plain-Java parts (GpuDriverModel: entries, selection, removal;
# GpuDriverPackage: zip layouts, checks, version strings) and of Spoof settings > Keybox health (KeyboxHealth: verdicts,
# warnings, PIF switch state): the real classes from ../com, a test in the same package.
# They use no Android classes, so no stubs or fakes are needed. Nothing here is shipped.
#   kernel selector:     KernelModel (manifest, choices, running kernel, switch files, state, TWRP script)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
python3 "$HERE/../../check_homepage.py" "$HERE/../../SecSettings.apk/res/xml/sec_top_level_settings.xml"
python3 "$HERE/photos_switch.py"
python3 "$HERE/gpu_label.py"
JDK="${JDK:-$HOME/jdk17}"
JAVAC="$JDK/bin/javac"; [ -x "$JAVAC" ] || JAVAC=javac
JAVA="$JDK/bin/java"; [ -x "$JAVA" ] || JAVA=java
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
U="$HERE/../com/samsung/android/settings/display/gpudriver"
K="$HERE/../com/samsung/android/settings/extended/integrity"
KS="$HERE/../com/samsung/android/settings/extended/kernel"
python3 "$HERE/gpu_import.py" "$U/GpuDriverActivity.java" "$TMP/GpuDriverActivity.java"
"$JAVAC" --release 11 -nowarn -encoding UTF-8 -d "$TMP" "$TMP/GpuDriverActivity.java" "$U/GpuDriverModel.java" "$U/GpuDriverPackage.java" \
    "$K/KeyboxHealth.java" "$KS/KernelModel.java" $(find "$HERE/com" -name "*.java")
"$JAVA" -cp "$TMP" com.samsung.android.settings.display.gpudriver.GpuDriverHostTest
"$JAVA" -cp "$TMP" com.samsung.android.settings.display.gpudriver.GpuDriverActivity "$TMP"
"$JAVA" -cp "$TMP" com.samsung.android.settings.extended.integrity.KeyboxHealthHostTest
"$JAVA" -cp "$TMP" com.samsung.android.settings.extended.kernel.KernelHostTest
python3 "$HERE/ui.py" "$HERE/.." "$TMP" "$JAVAC" "$JAVA"
python3 "$HERE/kernel_confirm.py" "$HERE/.." "$TMP" "$JAVAC" "$JAVA"

# Exercise picker callbacks and mirrored SettingsProvider failures in isolation.
python3 "$HERE/selection_ui.py"
SEL="$HERE/../selection"
"$JAVAC" --release 11 -d "$TMP/selection" "$SEL/SelectionSave.java" "$SEL/OwnerOnly.java" $(find "$SEL/test" -name '*.java')
"$JAVA" -cp "$TMP/selection" SelectionSaveTest

# The ROM-built app lists wrap long app names (PickerTitles), against fake views.
python3 "$HERE/picker_titles.py"
"$JAVAC" --release 11 -nowarn -d "$TMP/picker" "$HERE/../com/samsung/android/settings/extended/picker/PickerTitles.java" \
    $(find "$HERE/picker" -name '*.java')
"$JAVA" -cp "$TMP/picker" PickerTitlesTest rows
"$JAVA" -cp "$TMP/picker" PickerTitlesTest noid
