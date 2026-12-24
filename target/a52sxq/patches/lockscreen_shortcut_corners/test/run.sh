#!/usr/bin/env bash
# Host test of lockscreen_shortcut_corners (no phone, no build): position.py, the generated smali, the Settings switch,
# and that the patched classes assemble. SUI: smali_classes2/3 of an unpatched SystemUI.apk decoded as apktool does;
# without it they are decoded from FW_APK. CUSTOMIZE=<file> tests another customize.sh (an old one must fail).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; MOD="$(dirname "$HERE")"; SRC_DIR="$(cd "$MOD/../../../.." && pwd)"
OUT="${OUT:-$SRC_DIR/out}"; export SMALI_JAR="${SMALI_JAR:-$OUT/tools/bin/apktool.jar}" PYTHONDONTWRITEBYTECODE=1
FW_APK="${FW_APK:-$OUT/fw/SM-S948B_EUX/system_ext/priv-app/SystemUI/SystemUI.apk}"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
if [ -z "${SUI:-}" ]; then
    SUI="$T/sui"; mkdir -p "$T/dex"; unzip -q "$FW_APK" classes2.dex classes3.dex -d "$T/dex"
    for n in 2 3; do java -cp "$SMALI_JAR" com.android.tools.smali.baksmali.Main d --di false -l --sl -o "$SUI/smali_classes$n" "$T/dex/classes$n.dex"; done
fi
python3 "$HERE/position.py" "$SUI" "$T/work" "${CUSTOMIZE:-$MOD/customize.sh}"
# stock runs updateLayout() when a user switch is complete
cb="$(ls "$SUI"/smali*/com/android/systemui/statusbar/phone/KeyguardSecBottomAreaViewController\$keyguardUpdateMonitorCallbackForShortcuts\$1.smali)"
awk '/^\.method public final onUserSwitchComplete\(I\)V/{p=1} p; /^\.end method/{p=0}' "$cb" | grep -q 'KeyguardSecBottomAreaView;->updateLayout()V'
java -cp "$SMALI_JAR" com.android.tools.smali.smali.Main a --api 34 -o "$T/a.dex" "$T"/work/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes*
echo "patched classes assemble: ok"
"$MOD/build.sh" --check
echo "generated smali matches the sources: ok"
# the switch: controller, row, strings; twice the same; its place on the page
A="$T/set/system/priv-app/SecSettings/SecSettings.apk"; R="$SRC_DIR/unica/mods/settings/SecSettings.apk"; X=com/samsung/android/settings/extended
mkdir -p "$A/res/xml" "$A/res/values" "$A/smali_classes3/com/android/settings/core" "$A/smali_classes3/com/android/settingslib/core" "$A/smali_classes3/$X"
cp "$R/res/xml/sec_ext_ui_settings.xml" "$A/res/xml/"; cp "$R/res/values/strings.xml" "$A/res/values/"
cp "$R/smali_classes3/$X/ProfileSwitch.smali" "$R/smali_classes3/$X/OwnerOnly.smali" "$A/smali_classes3/$X/"
printf '.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V\n.end method\n.method public abstract isChecked()Z\n.end method\n.method public abstract setChecked(Z)Z\n.end method\n' \
    | sed '1i .class public abstract Lcom/android/settings/core/TogglePreferenceController;\n' > "$A/smali_classes3/com/android/settings/core/TogglePreferenceController.smali"
printf '.class public abstract Lcom/android/settingslib/core/AbstractPreferenceController;\n.field protected final mContext:Landroid/content/Context;\n' \
    > "$A/smali_classes3/com/android/settingslib/core/AbstractPreferenceController.smali"
(
    export APKTOOL_DIR="$T/set" SRC_DIR
    LOG() { :; }; ABORT() { echo "ABORT $*" >&2; exit 1; }
    source "$MOD/settings.sh"; source "$SRC_DIR/target/a52sxq/settings_layout.sh"
    cp -r "$A" "$T/first"
    source "$MOD/settings.sh"; source "$SRC_DIR/target/a52sxq/settings_layout.sh"
    diff -r "$A" "$T/first"
) > /dev/null
grep -q 'android:key="sec_ext_lock_shortcut_corners".*ui.LockShortcutCornersController' "$A/res/xml/sec_ext_ui_settings.xml"
grep -q 'lockscreen_shortcut_corners/settings.sh' "$SRC_DIR/target/a52sxq/post_mods.sh"
c="$A/smali_classes3/$X/ui/LockShortcutCornersController.smali"
[ "$(grep -c '"sec_ext_lock_shortcut_corners"' "$c")" = 2 ] && grep -q 'ProfileSwitch;->write(' "$c" && [ "$(grep -c 'OwnerOnly;->isOwner(' "$c")" = 2 ]
echo "switch in Settings: ok"
