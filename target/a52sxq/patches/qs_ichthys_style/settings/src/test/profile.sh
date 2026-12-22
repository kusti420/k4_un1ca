#!/usr/bin/env bash
# Replay the real Settings controllers against separate profile stores and one device-wide style.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pkg=com/samsung/android/settings/extended/ui
javac -nowarn -source 11 -target 11 -d "$tmp" $(find stubs -name '*.java') $(find ../stubs/com -name '*.java' ! -name OwnerOnly.java) \
    "../$pkg"/ShoalQs{Style,Option}Controller.java "$pkg/StyleProfileTest.java"
java -cp "$tmp" com.samsung.android.settings.extended.ui.StyleProfileTest
