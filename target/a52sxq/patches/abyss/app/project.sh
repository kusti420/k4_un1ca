#!/usr/bin/env bash
# Lays out the apktool project of the Abyss entry app (smali + res + manifest + apktool.yml) in $APKTOOL_PROJECT, so
# "apktool b" (scripts/apktool.sh during make_rom, or build.sh --apk for a test APK) assembles and signs it.
# Used by install.sh and build.sh; needs APKTOOL_PROJECT, APP_SDK, APP_RELEASE, APP_TAG (apktool framework tag).
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${APKTOOL_PROJECT:?}" "${APP_SDK:?}" "${APP_RELEASE:?}" "${APP_TAG:?}"
[ -f "$HERE/smali/org/ichthys/abyss/EntryActivity.smali" ] || { echo "abyss app: smali missing, run app/build.sh" >&2; exit 1; }
rm -rf "$APKTOOL_PROJECT"
mkdir -p "$APKTOOL_PROJECT/original/META-INF"
cp -a "$HERE/smali" "$APKTOOL_PROJECT/smali"
cp -a "$HERE/res" "$APKTOOL_PROJECT/res"
sed -e "s/@SDK@/$APP_SDK/g" -e "s/@RELEASE@/$APP_RELEASE/g" "$HERE/AndroidManifest.xml" > "$APKTOOL_PROJECT/AndroidManifest.xml"
! grep -q "@SDK@\|@RELEASE@" "$APKTOOL_PROJECT/AndroidManifest.xml"
# targetSdkVersion = the platform SDK, like the IchthysOS build (platform_apis: true); minSdk as build.sh's d8 --min-api.
cat > "$APKTOOL_PROJECT/apktool.yml" << YML
version: v3.0.3-8-c0886b27-SNAPSHOT
apkFileName: AbyssEntry.apk
usesFramework:
  ids:
  - 1
  tag: $APP_TAG
sdkInfo:
  minSdkVersion: 34
  targetSdkVersion: $APP_SDK
versionInfo:
  versionCode: 1
  versionName: 1.0-oneui
resourcesInfo:
  packageId: 127
  compactEntries: false
  keepRawValues: false
doNotCompress:
- arsc
YML
