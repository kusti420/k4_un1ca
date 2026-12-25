#!/usr/bin/env bash
# Host test (no phone, no build). 1 the stock call leaks and the helper does not; 2 customize.sh on Samsung's own SystemUI
# classes, twice, and they assemble; 3 the shipped AODService has the shape the helper looks for.
# OUT: out folder of the tree with fw/ and tools/.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; MOD="$(dirname "$HERE")"; SRC_DIR="$(cd "$MOD/../../../.." && pwd)"
OUT="${OUT:-$SRC_DIR/out}"; export SMALI_JAR="${SMALI_JAR:-$OUT/tools/bin/apktool.jar}" PYTHONDONTWRITEBYTECODE=1
FW="$OUT/fw/SM-S948B_EUX"; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
fail() { echo "FAIL $*"; exit 1; }
bash "$MOD/build.sh" --check || fail "smali/ is not what src/ builds"
mkdir "$T/c"; javac -nowarn -d "$T/c" $(find "$HERE/java" "$MOD/src" "$MOD/stubs" -name '*.java')
if java -cp "$T/c" Switches stock > "$T/stock"; then fail "the stock call no longer leaks in the model"; fi
grep -q 'one plugin: 1496 ' "$T/stock" || fail "model differs from the phone (1495 rows and one foreign)"
java -cp "$T/c" Switches patched || fail "patched"

bak() { java -Xmx1200m -cp "$SMALI_JAR" com.android.tools.smali.baksmali.Main d --di false -l --sl -j 1 --classes "$2" -o "$3" "$1"; }
S="$T/apktool/system_ext/priv-app/SystemUI/SystemUI.apk"; mkdir -p "$T/dex" "$S/smali_classes8"
SUI="$(find "$FW" -path '*priv-app/SystemUI/SystemUI.apk' | head -1)"; unzip -q "$SUI" 'classes*.dex' -d "$T/dex"
X6='Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager$6;'; OH='Lcom/android/wm/shell/onehanded/OneHandedController;'
for n in 2 4; do bak "$T/dex/classes$n.dex" "$X6,$OH" "$S/smali_classes$n"; done
one="$(find "$S" -name OneHandedController.smali)"; six="$(find "$S" -name 'PluginFaceWidgetManager$6.smali')"
unreg() { awk '/^\.method public final onUserChanged/{m=1} m&&/unregisterContentObserver/{n++} /^\.end method/{m=0} END{print n+0}' "$one"; }
[ "$(unreg)" = 3 ] || fail "stock OneHandedController changed"
apply() { ( APKTOOL_DIR="$T/apktool"; DECODE_APK() { :; }; ABORT() { echo "ABORT $*"; exit 1; }; source "$MOD/customize.sh" ); }
apply; cp -r "$S" "$T/first"; apply > /dev/null; diff -r "$S" "$T/first" || fail "a second run changes something"
[ "$(unreg)" = 4 ] || fail "OneHandedController still leaves an observer"
[ "$(grep -c 'K4FaceWidgetObservers;->connect(' "$six")" = 1 ] && ! grep -q -- '->setPluginFaceWidgetCallback(' "$six" || fail "plugin manager"
java -cp "$SMALI_JAR" com.android.tools.smali.smali.Main a -a 34 -o "$T/out.dex" $(find "$S" -name '*.smali') || fail "does not assemble"
echo "ok   patched classes assemble"

AOD="$(find "$FW" -name 'AODService*.apk' | head -1)"; mkdir "$T/aod"; unzip -q "$AOD" 'classes*.dex' -d "$T/aod"
P=Lcom/samsung/android/app; H="$P/aodservice/common/utils/settings/SettingsHelper;"
for d in "$T"/aod/*.dex; do bak "$d" "$H,$P/facewidget/FaceWidgetViewModel;,$P/facewidget/plugin/PluginKeyguardStatusViewImpl;" "$T/plug"; done
h="$(find "$T/plug" -name SettingsHelper.smali)"
[ "$(grep -cE "^\.field [a-z ]*(final )[A-Za-z]+:Landroid/content/ContentResolver;" "$h")" = 1 ] || fail "resolver field"
grep -qF ":$H" "$(find "$T/plug" -name FaceWidgetViewModel.smali)" || fail "view model"
grep -qE '^\.field .*:Lcom/samsung/android/app/facewidget/KeyguardStatusViewPluginCallback;' "$(find "$T/plug" -name PluginKeyguardStatusViewImpl.smali)" || fail "plugin"
n=0; for t in $(sed -nE 's/^\.field [a-z ]*final [A-Za-z]+:(Laod\/[a-z0-9]+;)$/\1/p' "$h"); do
    for d in "$T"/aod/*.dex; do bak "$d" "$t" "$T/f" 2>/dev/null || true; done
    ! grep -qx '.super Landroid/database/ContentObserver;' "$T/f/${t:1:-1}.smali" || n=$((n + 1)); done
[ "$n" = 1 ] || fail "observer fields: $n"
echo "ok   shipped AODService has the expected shape"
