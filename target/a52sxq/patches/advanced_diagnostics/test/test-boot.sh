#!/bin/bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
pkg=com.samsung.android.settings.extended.ui
sources=../src/settings
stub=../src/stubs/SemSystemProperties.java
javac -J-XX:ActiveProcessorCount=1 --release 11 -d "$tmp" K4BootTest.java "$sources/K4BootEvidence.java"
java -XX:ActiveProcessorCount=1 -cp "$tmp" "$pkg.K4BootTest" "$@"
sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
javac -J-XX:ActiveProcessorCount=1 --release 11 -cp "$tmp:${ANDROID_JAR:-$sdk/platforms/android-36/android.jar}" -d "$tmp" "$sources/K4Boot.java" "$sources"/K4*Facts.java "$sources/K4DeviceSchema.java" "$stub"
python3 test_boot_receiver.py
python3 -B test_reset_evidence.py
