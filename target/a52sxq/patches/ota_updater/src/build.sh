#!/usr/bin/env bash
# Regenerates ../smali (the SystemUpdater app code) from the Java sources here: javac + d8 + baksmali.
# Run after editing the Java files and commit both.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
# The Java code looks resources up by name (no aapt R class): every res("type", "name"), str("name"), v("name") and
# every "STR_*" / "ota_*" literal must exist in ../res, or the app would only fail on the phone.
RES="$HERE/../res"
JAVA="$(find "$HERE/com" -name '*.java')"
MISSING=0
while IFS=$'\t' read -r TYPE NAME; do
    case "$TYPE" in
        string|color|dimen|bool) grep -q "<$TYPE name=\"$NAME\">" "$RES"/values*/*.xml ;;
        id) grep -q "\"@+id/$NAME\"" "$RES"/layout/*.xml ;;
        *) compgen -G "$RES/$TYPE*/$NAME.*" > /dev/null ;;
    esac || { echo "missing resource: $TYPE/$NAME"; MISSING=1; }
done < <( { grep -ho -E 'res\("[a-z]+", "[A-Za-z0-9_]+"' $JAVA | sed -E 's/^res\("([a-z]+)", "([^"]+)"/\1\t\2/'
            grep -ho -E '\bv\("[A-Za-z0-9_]+"' $JAVA | sed -E 's/^v\("([^"]+)"/id\t\1/'
            grep -ho -E '"(STR|ota)_[A-Za-z0-9_]+"' $JAVA | tr -d '"' | sed 's/^/string\t/'; } | sort -u)
[ "$MISSING" = 0 ] || { echo "resource check failed"; exit 1; }

TMP="$(mktemp -d "$HERE/../.smali-build.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/cls" "$TMP/dex"
javac -nowarn --release 11 -g:none -cp "$JAR" -d "$TMP/cls" $(find "$HERE/com" -name '*.java')
"$BT/d8" --release --min-api 34 --lib "$JAR" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
test -s "$TMP/smali/com/android/systemupdater/DownloadService.smali"
rm -rf "$HERE/../smali"
mv "$TMP/smali" "$HERE/../smali"
echo "smali: $(find "$HERE/../smali" -name '*.smali' | wc -l) classes"
