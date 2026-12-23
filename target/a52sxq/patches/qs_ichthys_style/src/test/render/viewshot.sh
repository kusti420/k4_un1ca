#!/usr/bin/env bash
# viewshot: pictures of a module's REAL Java views, made on this PC by Android 17's own layout, text and drawing code
# (Robolectric, native graphics). Nothing is redrawn by hand; only the data the views read is a stand-in.
#
#   viewshot.sh OUT_DIR [CASE_REGEX]          the quick panel: OUT_DIR/NAME.png + NAME.tree (views, texts), report.tsv
#   env:  SHOT_PNG=no       only check, no pictures (about 3 times faster)
#         SHOT_PLANT=name   put a fault in on purpose (PanelCheck.plant), the check must go red
#         SHOT_SRC=dir      the module's Java instead of ../../com (a changed copy, for before/after)
#   exit: 0 all cases clean, 1 faults (listed), 2 the renderer itself did not run
#
# Another module's view: write a class that implements k4.shot.Scene (cases(), build(), check(); PanelScene.java is the
# example), then set
#         SHOT_SCENE=its.class.Name  SHOT_SRC=module/java  SHOT_STUBS=module/stubs  SHOT_EXTRA=dir/with/the/scene
#         SHOT_APK=app.apk  SHOT_PKG=its.package     strings, colours and icons come from this built APK
# A Case is a screen (width, height, dpi), text size, language, light/dark and free options.
#         SHOT_SHEETS=dir   also make contact sheets there, one per name prefix
#
# Needs: network once for Robolectric (Maven Central, 300 MB, kept in VIEWSHOT_CACHE), the last build's work_dir
# (K4_TREE) for the ROM's fonts and SystemUI's resources. Not real: Samsung's framework (AOSP's framework instead), the
# blur behind the shade, GPU drawing, touch, and animations (each picture is taken when they have ended).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MODULE="$(cd "$HERE/../.." && pwd)"
OUT="${1:?output directory}"; ONLY="${2:-}"
CACHE="${VIEWSHOT_CACHE:-$HOME/.cache/viewshot}"
TREE="${K4_TREE:-$HOME/agents/claude-handoff/oneui9-205-private}"
ROM="$TREE/out/target/a52sxq/work_dir/system/system"
APK="${SHOT_APK:-$ROM/system_ext/priv-app/SystemUI/SystemUI.apk}"
PKG="${SHOT_PKG:-com.android.systemui}"
SCENE="${SHOT_SCENE:-com.android.systemui.samsung.quicksetting.shoal.PanelScene}"
SRC="${SHOT_SRC:-$MODULE/com}"; STUBS="${SHOT_STUBS:-$MODULE/stubs}"; EXTRA="${SHOT_EXTRA:-$HERE/panel}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT" "$CACHE" "$TMP/cls" "$TMP/res/com/android/tools"
python3 "$HERE/prepare.py" "$CACHE" "$ROM" "$APK" "$PKG" "$SDK" > "$TMP/paths" || exit 2
. "$TMP/paths"      # LIBS FW_DIR RES_APK MANIFEST
printf 'android_resource_apk=%s\nandroid_merged_manifest=%s\nandroid_custom_package=%s\n' \
    "$RES_APK" "$MANIFEST" "$PKG" > "$TMP/res/com/android/tools/test_config.properties"
# our stand-ins win over the module's empty compile stubs of the same name
( cd "$HERE/stubs" && find . -name '*.java' ) | sort > "$TMP/ours"
( cd "$STUBS" && find . -name '*.java' -not -path './android/*' ) | sort | comm -13 "$TMP/ours" - > "$TMP/theirs"
sed "s|^\.|$HERE/stubs|" "$TMP/ours" > "$TMP/files"
sed "s|^\.|$STUBS|" "$TMP/theirs" >> "$TMP/files"
find "$SRC" "$EXTRA" "$HERE/engine" -name '*.java' >> "$TMP/files"
# hidden framework classes: only to compile against, the pictures use Android's own
AJAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
mkdir -p "$TMP/hidden"
find "$STUBS/android" -name '*.java' > "$TMP/hiddenfiles" 2>/dev/null || true
[ ! -s "$TMP/hiddenfiles" ] || javac -nowarn -proc:none --release 21 -cp "$AJAR" -d "$TMP/hidden" "@$TMP/hiddenfiles" || exit 2
javac -nowarn -proc:none -g --release 21 -encoding UTF-8 -cp "$TMP/hidden:$AJAR:$LIBS" -d "$TMP/cls" "@$TMP/files" > "$TMP/javac" 2>&1 \
    || { cat "$TMP/javac"; exit 2; }
JAVA="${SHOT_JAVA:-java}"
set +e
"$JAVA" -Xmx3g -XX:ActiveProcessorCount=4 --enable-native-access=ALL-UNNAMED \
    --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.util=ALL-UNNAMED \
    --add-opens=java.base/java.io=ALL-UNNAMED --add-opens=java.base/java.net=ALL-UNNAMED \
    --add-opens=java.base/java.lang.reflect=ALL-UNNAMED --add-opens=java.base/java.nio=ALL-UNNAMED \
    --add-opens=java.base/jdk.internal.access=ALL-UNNAMED \
    -Drobolectric.offline=true -Drobolectric.dependency.dir="$FW_DIR" -Djava.io.tmpdir="$TMP" \
    -Dshot.scene="$SCENE" -Dshot.out="$OUT" -Dshot.only="$ONLY" -Dshot.png="${SHOT_PNG:-yes}" -Dshot.plant="${SHOT_PLANT:-}" \
    -cp "$TMP/res:$TMP/cls:$LIBS:$AJAR" org.junit.runner.JUnitCore k4.shot.Shot > "$OUT/run.log" 2>&1
code=$?
set -e
grep -q '^#end' "$OUT/report.tsv" 2>/dev/null && [ $code = 0 ] || { echo "viewshot did not finish, see $OUT/run.log"; tail -25 "$OUT/run.log"; exit 2; }
[ -z "${SHOT_SHEETS:-}" ] || python3 "$HERE/sheets.py" "$OUT" "$SHOT_SHEETS"
awk -F'\t' '$2 == "FAULT" {print $1 ": " $4}' "$OUT/report.tsv"
tail -1 "$OUT/report.tsv"
! grep -q -P '\tFAULT\t' "$OUT/report.tsv"
