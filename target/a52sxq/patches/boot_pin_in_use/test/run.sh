#!/usr/bin/env bash
# run.sh [DECODED services.jar] [WORK_DIR]: which boot files get pinned before and after the patch, the vendor list, the log check.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; P="$HERE/.."
MAIN="$(git -C "$HERE" rev-parse --path-format=absolute --git-common-dir)"; OUT="${MAIN%/.git}/out/target/a52sxq"
JAR="${1:-$OUT/apktool/system/framework/services.jar}"; WORK="${2:-$OUT/work_dir}"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
fail() { echo "FAIL $*"; exit 1; }
cat > "$T/Ask.java" <<'J'
package com.samsung.android.server.util;
public class Ask { public static void main(String[] a) { System.out.println(SecPinInUse.inUse(a[0], a[1])); } }
J
mkdir "$T/cls"; javac -d "$T/cls" "$P/src/com/samsung/android/server/util/SecPinInUse.java" "$T/Ask.java"
# vendor list as Samsung ships it
cp "$WORK/vendor/etc/vramdiskd.xml" "$T/list.xml"
grep -q '/system/lib/libhwui.so' "$T/list.xml" || sed -i 's|^<boot_file>/system/bin/surfaceflinger.*|<boot_file>/system/lib/libhwui.so</boot_file>\n&|' "$T/list.xml"
python3 "$HERE/loop.py" "$P/patch.py" "$P/SecPinInUse.smali" "$JAR" "$T/list.xml" "$T/cls"
cp "$T/list.xml" "$T/a.xml"; cp "$T/list.xml" "$T/b.xml"; touch "$T/app_process32"
python3 "$P/patch.py" xml "$T/a.xml" "$T/nope"; python3 "$P/patch.py" xml "$T/a.xml" "$T/nope"
[ "$(diff "$T/list.xml" "$T/a.xml" | grep '^[<>]')" = "< <boot_file>/system/lib/libhwui.so</boot_file>" ] || fail "64-bit ROM: list"
python3 -c 'import sys,xml.dom.minidom as m; m.parse(sys.argv[1])' "$T/a.xml"
python3 "$P/patch.py" xml "$T/b.xml" "$T/app_process32"; cmp "$T/list.xml" "$T/b.xml" || fail "ROM with 32-bit apps: list changed"
echo "ok   vendor list"
# the log check: red on a CMC phone's log, quiet on CC
mkdir "$T/cmc" "$T/cc"
echo 'I Pageboost: successfully pinned /system/framework/oat/arm64/services.odex' | tee "$T/cmc/logcat.txt" > "$T/cc/logcat.txt"
echo 'I odrefresh: Boot images on /data OK (arm64)' >> "$T/cmc/logcat.txt"
echo '[ro.zygote]: [zygote64]' | tee "$T/cmc/getprop.txt" > "$T/cc/getprop.txt"
rc=0; python3 "$HERE/pin_ghosts.py" "$T/cmc" >/dev/null || rc=$?; [ $rc = 1 ] || fail "pin_ghosts misses the ghost ($rc)"
python3 "$HERE/pin_ghosts.py" "$T/cc" >/dev/null || fail "pin_ghosts: false alarm"
echo "ok   log check"
