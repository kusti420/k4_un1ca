#!/usr/bin/env bash
# Host test (not shipped): ShoalHeaderTime localized seconds against native ICU reference patterns (needs libicu).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PKG=com/android/systemui/samsung/quicksetting/shoal
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
(cd "$TMP" && PYTHONDONTWRITEBYTECODE=1 PYTHONPATH="$HERE" python3 "$HERE/locale-data.py")
javac -nowarn -d "$TMP/cls" "$HERE/../../$PKG/ShoalClockFormat.java" "$HERE/../../$PKG/ShoalHeaderTime.java" "$HERE/LocaleTest.java"
java -cp "$TMP/cls" com.android.systemui.samsung.quicksetting.shoal.LocaleTest "$TMP/patterns.tsv" | tail -2
