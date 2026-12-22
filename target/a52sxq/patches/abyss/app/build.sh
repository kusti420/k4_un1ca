#!/usr/bin/env bash
# Regenerates ./smali (the Abyss entry app code, org.ichthys.abyss) from ./src: aapt2 (R.java) + javac + d8 + baksmali,
# the same way as ../../ota_updater/src/build.sh. Run after editing src/ or res/ and commit src, res and smali together.
#
# The app calls hidden framework APIs (SystemProperties, ServiceManager, ConnectivityManager.setAirplaneMode,
# WifiManager.getPrivilegedConfiguredNetworks, ...), which the SDK android.jar does not have, so javac also gets the
# full framework jars of an AOSP tree (AOSP=~/git/android, built once; only read). Nothing of those jars is shipped.
# check_oneui.py then checks every framework member the smali uses against the One UI framework of the ROM work dir.
#
#   ./build.sh            regenerate smali
#   ./build.sh --apk DIR  also assemble + sign a test APK into DIR (apktool b + signapk with the ROM platform key,
#                         what install.sh + scripts/apktool.sh do during make_rom)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
AOSP="${AOSP:-$HOME/git/android}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
APKTOOL_JAR="$SRC_DIR/out/tools/bin/apktool.jar"
I="$AOSP/out/soong/.intermediates"
HIDDEN=(
    "$I/frameworks/base/framework-minus-apex/android_common/combined/framework.jar"
    "$I/packages/modules/Wifi/framework/framework-wifi.impl/android_common_apex31/combined/framework-wifi.jar"
    "$I/packages/modules/Bluetooth/framework/framework-bluetooth.impl/android_common_apex36/combined/framework-bluetooth.jar"
    "$I/packages/modules/Connectivity/framework/framework-connectivity.impl/android_common_apex31/combined/framework-connectivity.jar"
    "$I/packages/modules/Telephony/telecom/framework/framework-telecom.impl/android_common/combined/framework-telecom.jar"
)
generate_resources() {
    # R.java (also proves that every resource resolves against the public SDK; make_rom links against Samsung framework-res)
    sed -e "s/@SDK@/36/g" -e "s/@RELEASE@/16/g" "$HERE/AndroidManifest.xml" > "$TMP/AndroidManifest.xml"
    "$BT/aapt2" compile --dir "$HERE/res" -o "$TMP/res.zip"
    "$BT/aapt2" link -I "$JAR" --manifest "$TMP/AndroidManifest.xml" --min-sdk-version 34 --target-sdk-version 36 \
        --java "$TMP/gen" -o "$TMP/res.apk" "$TMP/res.zip"
}
# Partial regenerations use compile-only signatures. Never package their stubs.
if [ "${1:-}" = --battery ] || [ "${1:-}" = --netlog ]; then
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    mkdir -p "$TMP/cls" "$TMP/dex"
    pkg=org/ichthys/abyss
    generate_resources
    if [ "$1" = --netlog ]; then
        names=(NetLog NetLogService NetLogActivity MarkTile R\$string)
        # getUnderlyingNetworks is a system API omitted from the public SDK.
        # Signature and inlined constants match One UI framework-connectivity.jar.
        cat > "$TMP/NetworkCapabilities.java" <<'JAVA'
package android.net;
public final class NetworkCapabilities {
    public static final int TRANSPORT_CELLULAR = 0, TRANSPORT_WIFI = 1, TRANSPORT_VPN = 4;
    public static final int NET_CAPABILITY_INTERNET = 12;
    public native boolean hasTransport(int transport);
    public native boolean hasCapability(int capability);
    public native java.util.List<Network> getUnderlyingNetworks();
}
JAVA
        javac --release 17 -g:none -cp "$JAR" -d "$TMP/cls" "$TMP/gen/$pkg/R.java" "$TMP/NetworkCapabilities.java" \
            "$HERE/src/$pkg"/{NetLog,NetLogService,NetLogActivity,NetLogProvider,MarkTile}.java
        "$BT/d8" --release --thread-count 1 --min-api 34 --lib "$JAR" --classpath "$TMP/cls" --output "$TMP/dex" \
            "$TMP/cls/$pkg"/{NetLog,NetLogService,NetLogActivity,MarkTile}.class "$TMP/cls/$pkg"/R*.class
    else
        names=(BatteryActivity BatterySession BatteryProvider BatteryPeriod R\$string)
        # Enter uses hidden APIs. Link its existing state accessor without packaging a stub.
        grep -Fxq '.method static state()Ljava/lang/String;' "$HERE/smali/$pkg/Enter.smali"
        echo 'package org.ichthys.abyss; final class Enter { static native String state(); }' > "$TMP/Enter.java"
        javac --release 17 -g:none -cp "$JAR" -d "$TMP/cls" "$TMP/gen/$pkg/R.java" "$TMP/Enter.java" \
            "$HERE/src/$pkg"/{ModJson,BatteryActivity,BatterySession,BatteryPeriod,BatteryProvider}.java
        "$BT/d8" --release --min-api 34 --lib "$JAR" --output "$TMP/dex" "$TMP/cls/$pkg"/Battery*.class "$TMP/cls/$pkg"/R*.class
    fi
    java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
    python3 "$HERE/check_oneui.py" "$TMP/smali"
    for name in "${names[@]}"; do
        test -s "$TMP/smali/$pkg/$name.smali"
    done
    # Inlined IDs outside the selected classes must stay valid.
    for table in "$HERE/smali/$pkg"/R\$*.smali; do
        generated="$TMP/smali/$pkg/${table##*/}"
        test -s "$generated"
        grep '^\.field public static final ' "$table" > "$TMP/old-ids"
        grep -Fxvf "$generated" "$TMP/old-ids" > "$TMP/drift" || test "$?" = 1
        test ! -s "$TMP/drift" || { cat "$TMP/drift"; exit 1; }
    done
    for name in "${names[@]}"; do
        rm -f "$HERE/smali/$pkg/$name.smali" "$HERE/smali/$pkg/$name"\$*.smali
        for file in "$TMP/smali/$pkg/$name.smali" "$TMP/smali/$pkg/$name"\$*.smali; do
            [ -f "$file" ] || continue
            dest="$HERE/smali/$pkg/${file##*/}"
            test ! -e "$dest"
            cp "$file" "$dest"
        done
    done
    exit 0
fi
for f in "$BT/aapt2" "$BT/d8" "$JAR" "$APKTOOL_JAR" "${HIDDEN[@]}"; do [ -e "$f" ] || { echo "missing: $f" >&2; exit 1; }; done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/gen" "$TMP/cls" "$TMP/dex"

generate_resources

CP="$(IFS=:; echo "${HIDDEN[*]}"):$JAR"
javac -nowarn --release 17 -encoding UTF-8 -g:none -cp "$CP" -d "$TMP/cls" \
    $(find "$HERE/src" "$TMP/gen" -name '*.java') 2>&1 | sed -E '/^(warning|Note|[0-9]+ warning)/d'
[ -n "$(find "$TMP/cls" -name 'EntryActivity.class')" ] || { echo "javac failed"; exit 1; }
LIBS=(); for f in "${HIDDEN[@]}" "$JAR"; do LIBS+=(--lib "$f"); done
"$BT/d8" --release --min-api 34 "${LIBS[@]}" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
rm -rf "$HERE/smali"
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$HERE/smali" "$TMP/dex/classes.dex"
echo "smali: $(find "$HERE/smali" -name '*.smali' | wc -l) classes"

python3 "$HERE/check_oneui.py" "$HERE/smali" || { echo "check_oneui.py: the app uses framework members this One UI build lacks" >&2; exit 1; }

if [ "${1:-}" = "--apk" ]; then
    OUT="$(mkdir -p "$2" && cd "$2" && pwd)"
    P="$TMP/AbyssEntry.apk"
    FW="$SRC_DIR/out/tools/apktool/framework"
    # shellcheck disable=SC1091
    TAG="$(sed -n 's/^ro.build.version.incremental=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" 2>/dev/null | head -1)"
    [ -n "$TAG" ] && [ -f "$FW/1-$TAG.apk" ] || { echo "no apktool framework for the work dir (tag '$TAG') in $FW" >&2; exit 1; }
    SDKV="$(sed -n 's/^ro.build.version.sdk=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" | head -1)"
    RELV="$(sed -n 's/^ro.build.version.release=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" | head -1)"
    APKTOOL_PROJECT="$P" APP_SDK="$SDKV" APP_RELEASE="$RELV" APP_TAG="$TAG" bash "$HERE/project.sh"
    PATH="$SRC_DIR/out/tools/bin:$PATH" apktool b -p "$FW" -srp "$P" > "$TMP/apktool.log" 2>&1 || { cat "$TMP/apktool.log"; exit 1; }
    PATH="$SRC_DIR/out/tools/bin:$PATH" signapk "$SRC_DIR/security/aosp_platform.x509.pem" "$SRC_DIR/security/aosp_platform.pk8" \
        "$P/dist/AbyssEntry.apk" "$OUT/AbyssEntry.apk"
    cp "$HERE/privapp-permissions-org.ichthys.abyss.xml" "$OUT/"
    echo "apk: $OUT/AbyssEntry.apk ($(stat -c %s "$OUT/AbyssEntry.apk") bytes, sdk $SDKV, framework $TAG)"
fi
