#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root="$(cd ../../../.. && pwd)"
sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
jar="$sdk/platforms/android-36/android.jar"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
unset PYTHONOPTIMIZE
trap 'cat "$tmp/geometry.log" >&2' ERR
{
javac --release 11 -cp "$jar" -d "$tmp" src/VolumePosition.java test/VolumeTest.java
java -cp "$tmp:$jar" android.app.VolumeTest
python3 -B test/bars.py "$root"
python3 -B test/power_geometry.py "$root"
python3 -B test/slim.py "$root/target/a52sxq/patches"
python3 -B ../home_depth_clock/src/test/resolution.py
python3 -B ../volume_ichthys/test/ichthys_geometry.py
python3 -B ../volume_ichthys/test/resolution_capture_test.py
python3 -B ../qs_ichthys_style/src/test/resolution.py
} > "$tmp/geometry.log"
cat "$tmp/geometry.log"
python3 -B test/render.py "$tmp/geometry.log" "${GEOMETRY_OUT:-$tmp/render}"
