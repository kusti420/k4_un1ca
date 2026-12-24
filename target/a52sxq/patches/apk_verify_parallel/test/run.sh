#!/usr/bin/env bash
# run.sh [DECODED framework.jar] [APK]: helper against reference and real APK, broken helpers must fail, patch on the real class.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; P="$HERE/.."
MAIN="$(git -C "$HERE" rev-parse --path-format=absolute --git-common-dir)"; OUT="${MAIN%/.git}/out"
FW="${1:-$OUT/target/a52sxq/apktool/system/framework/framework.jar}"; APK="${2:-}"; TOOL="$OUT/tools/bin/apktool.jar"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
fail() { echo "FAIL $*"; exit 1; }
SRC="$P/src/android/util/apk/ParallelChunkDigests.java"
host() { mkdir -p "$T/$1"; javac -nowarn -d "$T/$1" $(find "$HERE/stubs" -name '*.java') "$2" "$HERE/HostTest.java"; java -Xmx2g -cp "$T/$1" android.util.apk.HostTest "${@:3}"; }
host good "$SRC" ${APK:+"$APK"} || fail "helper"
broken() { # name, text, replacement
    mkdir -p "$T/src-$1"; python3 - "$SRC" "$T/src-$1/ParallelChunkDigests.java" "$2" "$3" <<'PY'
import sys
s = open(sys.argv[1]).read(); assert s.count(sys.argv[3]) == 1, sys.argv[3]
open(sys.argv[2], "w").write(s.replace(sys.argv[3], sys.argv[4]))
PY
    if host "$1" "$T/src-$1/ParallelChunkDigests.java" > "$T/$1.log" 2>&1; then fail "broken helper ($1) passes"; fi; echo "ok   broken helper is caught: $1"; }
broken wrong-slot "5 + chunk * want, want" "5, want"
broken swallowed-error "mJob.failure = t;" ""
broken no-prefix "md.update(prefix);" ""

mkdir -p "$T/smali"; APKTOOL_JAR="$TOOL" OUT="$T/smali" bash "$P/src/build.sh" > /dev/null
for f in 'ParallelChunkDigests.smali' 'ParallelChunkDigests$Job.smali'; do cmp "$T/smali/$f" "$P/$f" || fail "$f is not built from the source here"; done

C="$(ls "$FW"/smali*/android/util/apk/ApkSigningBlockUtils.smali)"; D="$(basename "$(dirname "$(dirname "$(dirname "$(dirname "$C")")")")")"
mkdir -p "$T/fw/$D/android/util/apk" "$T/fw/smali_classes9"; cp "$C" "$T/fw/$D/android/util/apk/"; N="$T/fw/$D/android/util/apk/ApkSigningBlockUtils.smali"
if ! grep -q ParallelChunkDigests "$C"; then
    python3 "$P/patch.py" "$T/fw" "$P"
    [ "$(diff "$C" "$N" | grep -c '^<')" = 1 ] && [ "$(diff "$C" "$N" | grep -c '^>')" = 10 ] || fail "patch changed more than the call and one modifier"
fi
cp "$N" "$T/once"; python3 "$P/patch.py" "$T/fw" "$P"; cmp "$T/once" "$N" || fail "second run changes the class"
java -cp "$TOOL" com.android.tools.smali.smali.Main a --api 34 -o "$T/a.dex" "$T/fw" || fail "patched classes do not assemble"
sed 's/computeContentDigestsPer1MbChunk(\[I\[L/other([I[L/' "$C" > "$N"
if python3 "$P/patch.py" "$T/fw" "$P" 2> /dev/null; then fail "a base without the method passes silently"; fi
echo "PASS apk_verify_parallel"
