#!/usr/bin/env bash
# cause_line/test/run.sh [DECODED_FRAMEWORK_DIR]: helpers (Java and shell, same table), hooks on copies of the real smali, assembled again.
set -uo pipefail
M="$(cd "$(dirname "$0")/.." && pwd)"; FW="${1:-$M/../../../../out/target/a52sxq/apktool/system/framework}"; bad=0
APKTOOL="${APKTOOL_JAR:-$M/../../../../out/tools/bin/apktool.jar}"; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "RED  $1: want [$2] got [$3]"; bad=1; fi; }
mkdir "$T/c"; javac -nowarn -d "$T/c" $(find "$M/test/stubs" "$M/src" "$M/test/T.java" -name '*.java') || exit 1
java -cp "$T/c" org.ichthys.cause.T "$M/test" > "$T/java.txt"; check "java helper" 0 $?; grep RED -A2 "$T/java.txt"
check "classes we call have no static initializer" "" "$(grep -lF '<clinit>' "$M/smali/Dump.smali" "$M/smali/Cause.smali" "$M/smali/RilCause.smali")"
check "low memory lines" 1 "$(grep -c '^K4CAUSE action=low_memory_kill' "$T/java.txt")"
for sh in bash dash mksh busybox; do
  command -v $sh > /dev/null || { echo "NOT TESTED shell helper with $sh: not installed"; continue; }
  run=("$sh"); [ $sh = busybox ] && run=(busybox ash)
  check "shell helper ($sh)" "OK" "$("${run[@]}" "$M/test/shell.sh" "$M")"; done
for c in "$M"/test/cases/*/; do n="$(basename "$c")"; [ -f "$c/expect.txt" ] || continue
  f="$c/record.txt"; [ -f "$c/tombstone_00" ] && f="$c/tombstone_00"; d=(); [ -f "$c/trace.txt" ] && d=("$c/trace.txt")
  check "case $n" "$(cat "$c/expect.txt")" "$(java -cp "$T/c" org.ichthys.cause.T "$(cat "$c/kind.txt")" "$f" "${d[@]}")"; done
python3 "$M/test/blind.py" > "$T/blind.txt"; check "blind test" 0 $?; tail -1 "$T/blind.txt"
python3 "$M/test/test_silent.py" > /dev/null; check "silent.py finds planted ones" 0 $?
python3 "$M/test/silent.py"; check "no new silent failure in our patches" 0 $?
if [ ! -d "$FW/services.jar" ]; then echo "NOT TESTED hooks: no decoded framework at $FW"; exit 2; fi
mkdir -p "$T/f/services.jar/smali_classes2"
cd "$FW" && cp --parents services.jar/smali*/com/android/server/am/AppExitInfoTracker.smali services.jar/smali*/com/android/server/os/NativeTombstoneManager.smali \
  services.jar/smali*/com/android/server/am/ActivityManagerService\$[0-9]*.smali telephony-common.jar/smali*/com/android/internal/telephony/RilMonitor.smali "$T/f/" || exit 1
cd "$T"; find f -name '*.smali' -exec sed -i -e '/org\/ichthys\/cause/d' -e '/^\.method .*logCause/,/^\.end method/d' -e '/^\.field .*mCause/d' -e '/logCause/d' {} +
has() { grep -rlE '(invoke-static.*org/ichthys/cause|invoke-static.*->logCause)' "$T/f/services.jar" "$T/f/telephony-common.jar" | grep -vc '/org/ichthys/cause/'; }
apply() { python3 "$M/apply.py" "$T/f/services.jar" "$T/f/telephony-common.jar"; }
sums() { find f -type f | sort | xargs -d '\n' sha256sum; }
check "before: no hook" 0 "$(has)"
apply > a1; check "apply" 0 $?; check "after: 4 files call it" 4 "$(has)"
check "no class of ours on the boot class path" "" "$(grep -rl 'org/ichthys' f/telephony-common.jar)"
sums > s1; apply > /dev/null; sums > s2; check "second run changes nothing" "" "$(diff s1 s2)"
for j in services telephony-common; do
  java -cp "$APKTOOL" com.android.tools.smali.smali.Main a --api 35 -o "$j.dex" "f/$j.jar" > as 2>&1; check "$j assembles" "" "$(head -3 as)"; [ -s "$j.dex" ] || check "$j.dex written" yes no; done   # smali ends with 0 on an error
R="$(echo f/telephony-common.jar/smali*/com/android/internal/telephony/RilMonitor.smali)"
sed -i -e '/^\.method .*logCause/,/^\.end method/d' -e '/^\.field .*mCause/d' -e '/logCause/d' -e 's/const\/4 v0, 0x1/const\/4 v0, 0x0/' "$R"; apply > /dev/null 2>&1; check "changed donor code is refused" 1 $?
[ $bad = 0 ] && echo PASS || echo FAIL; exit $bad
