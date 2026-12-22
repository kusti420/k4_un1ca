#!/usr/bin/env bash
# States and events: StateTest.java. Here: that logic, the generated smali, and the patch on the built services.jar.
# Inputs (built tree, never written): $SERVICES decoded services.jar, $APKTOOL_JAR, $BT_APEX.
set -euo pipefail
cd "$(dirname "$0")/.."
SRC_DIR="${SRC_DIR:-$(cd ../../../.. && pwd)}"
OUT="${OUT_DIR:-$SRC_DIR/out}"
SERVICES="${SERVICES:-$OUT/target/a52sxq/apktool/system/framework/services.jar}"
export APKTOOL_JAR="${APKTOOL_JAR:-$OUT/tools/bin/apktool.jar}"
BT_APEX="${BT_APEX:-../bt_a2dp_offload/com.android.bt.apex}"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
H=com/samsung/android/server/audio/BtHeadSar.java

mkdir "$T/cls"
javac -nowarn --release 11 -d "$T/cls" $(find test/fakes -name '*.java') "src/$H" test/StateTest.java
java -ea -cp "$T/cls" StateTest

# each rule of the state machine is needed: without it a case above must fail
broken() {
    rm -rf "$T/bad"; mkdir "$T/bad"
    python3 - "src/$H" "$T/bad/BtHeadSar.java" "$2" "$3" << 'PY'
import sys
s = open(sys.argv[1]).read()
assert s.count(sys.argv[3]) == 1, sys.argv[3]
open(sys.argv[2], "w").write(s.replace(sys.argv[3], sys.argv[4]))
PY
    javac -nowarn --release 11 -d "$T/bad" $(find test/fakes -name '*.java') "$T/bad/BtHeadSar.java" test/StateTest.java
    if java -ea -cp "$T/bad" StateTest > "$T/bad/log" 2>&1; then echo "FAIL not noticed: $1"; exit 1; fi
    echo "ok   noticed: $1"
}
broken "state not sent when Bluetooth comes on" "if (on) send();" ""
broken "sent again for each profile" "if (on == mBtOn) return;" ""
broken "repeated ear event sent again" "if (ear == mEar) return;" ""
broken "called while Bluetooth is off" "if (mBtOn) send();" "send();"
broken "modes swapped" "mEar ? 1 : 0" "mEar ? 0 : 1"

python3 -B test/phone_log.py
bash apex_check.sh "$BT_APEX"
echo "ok   the shipped Bluetooth APEX has setBtSarBackOff"
mkdir -p "$T/fs/javalib" "$T/fs/lib64" "$T/x"
echo "no such method" > "$T/x/classes.dex"
echo setBtSarBackoffNative > "$T/fs/lib64/libbluetooth_jni.so"
(cd "$T/x" && python3 -m zipfile -c "$T/fs/javalib/framework-bluetooth.jar" classes.dex)
mke2fs -q -t ext4 -d "$T/fs" "$T/x/apex_payload.img" 4M
(cd "$T/x" && python3 -m zipfile -c "$T/old.apex" apex_payload.img)
if bash apex_check.sh "$T/old.apex" > "$T/log" 2>&1; then echo "FAIL an APEX without the call is accepted"; exit 1; fi
grep -qF 'framework-bluetooth.jar has no setBtSarBackOff' "$T/log"
echo "ok   an APEX without the call stops the build"

for f in "$APKTOOL_JAR" "$SERVICES/smali"; do
    [ -e "$f" ] || { echo "SKIPPED: $f missing, patch and smali not tested (needs a built tree)"; exit 0; }
done
mkdir "$T/gen"
bash src/build.sh "$T/gen" > /dev/null
for f in "$T"/gen/*.smali; do cmp "$f" "$(basename "$f")"; done
[ "$(ls "$T/gen" | wc -l)" = "$(ls BtHeadSar*.smali | wc -l)" ]
echo "ok   smali is generated from src/"

mkdir "$T/s"
cp -r "$SERVICES/smali" "$T/s/smali"
cp -r "$SERVICES/smali_classes2" "$T/s/smali_classes2"
python3 wired_check.py "$T/s" remove
if python3 wired_check.py "$T/s" check > "$T/log" 2>&1; then echo "FAIL the check passes without the patch"; exit 1; fi
echo "ok   red without the patch: $(tail -1 "$T/log")"
python3 -B patch.py "$T/s"
python3 wired_check.py "$T/s" check
A="$T/s/smali/com/android/server/audio"
cp "$A/AudioDeviceBroker.smali" "$A/AudioDeviceBroker\$BrokerThread.smali" "$T/"
python3 -B patch.py "$T/s" > /dev/null
cmp "$T/AudioDeviceBroker.smali" "$A/AudioDeviceBroker.smali"
cmp "$T/AudioDeviceBroker\$BrokerThread.smali" "$A/AudioDeviceBroker\$BrokerThread.smali"
echo "ok   a second run changes nothing"
# whole dex files, so a full method table (65536) shows here and not in the build
for d in smali smali_classes2; do
    java -Xmx2g -XX:ActiveProcessorCount=2 -cp "$APKTOOL_JAR" com.android.tools.smali.smali.Main a -j 2 -a 34 \
        -o "$T/$d.dex" "$T/s/$d"
    test -s "$T/$d.dex"
done
[ -z "${KEEP_DEX:-}" ] || cp "$T/smali.dex" "$T/smali_classes2.dex" "$KEEP_DEX/"
echo "ok   classes.dex and classes2.dex assemble"
python3 wired_check.py "$T/s" remove
sed -i 's/iput-boolean v3, p0, \(.*mCurRCVBackOffState\)/iput-boolean v2, p0, \1/' "$A/AudioDeviceBroker.smali"
if python3 -B patch.py "$T/s" > "$T/log" 2>&1; then echo "FAIL a changed AudioDeviceBroker is accepted"; exit 1; fi
grep -qF 'earpiece state store: 0 matches' "$T/log"
echo "ok   a changed AudioDeviceBroker stops the build"
