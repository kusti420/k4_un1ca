MISCS_MODULE_ROOT="$MODPATH"
MISCS_PLATFORM_SDK="${SOURCE_PLATFORM_SDK_VERSION:-$(GET_PROP "system" "ro.build.version.sdk")}"

# Hide the OEM unlocking toggle in Developer options while keeping the stock ro.oem_unlock_supported=1. Switching it
# off on an unlocked phone running custom binaries makes the bootloader refuse to boot them ("Custom Binary Blocked
# By OEM Lock"), and the bootloader passes no androidboot.flash.locked, so Settings would offer the toggle as
# switchable instead of "Bootloader is already unlocked". The controller only gets an OemLockManager when the prop is
# "1"; hiding it here keeps Developer options exactly as with the old ro.oem_unlock_supported=0.
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali/com/android/settings/development/OemUnlockPreferenceController.smali" "return" \
    'isAvailable()Z' \
    'false'

# Better device/model detection in CoreRune
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.device' \
    'ro.product.vendor.device'

# shellcheck disable=SC2016
# Disable RescueParty
if [ "$MISCS_PLATFORM_SDK" -ge "37" ]; then
    # Samsung replaced AOSP RescueParty with SecRescueParty in API 37. Its
    # SystemServer entry point only registers the package-health observer, so
    # nullifying that exact void method prevents destructive recovery actions
    # without fabricating a class or patching unrelated boot reporting code.
    SMALI_PATCH "system" "system/framework/services.jar" \
        "smali/com/android/server/SecRescueParty.smali" "null" \
        'secRescuePartyRegisterHealthObserver(Landroid/content/Context;)V'
else
    SMALI_PATCH "system" "system/framework/services.jar" \
        "smali/com/android/server/RescueParty.smali" "return" \
        '-$$Nest$smisDisabled()Z' \
        'true'
fi

# Better model detection in FreecessController
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/am/FreecessController.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'

