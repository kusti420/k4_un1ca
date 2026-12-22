# [
BACKPORT_SF_PROPS()
{
    local FILE="$WORK_DIR/vendor/build.prop"
    if [ -f "$WORK_DIR/vendor/default.prop" ]; then
        FILE="$WORK_DIR/vendor/default.prop"
    fi

    if [ ! -f "$FILE" ]; then
        ABORT "File not found: ${FILE//$SRC_DIR\//}"
    fi

    local PROP
    local VALUE

    if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "34" ]; then
        PATCHED=true

        PROP="ro.surface_flinger.enable_frame_rate_override"
        VALUE="$(test "$TARGET_LCD_CONFIG_HFR_MODE" -gt "1" && echo "true" || echo "false")"

        if [ ! "$(GET_PROP "vendor" "$PROP")" ]; then
            LOG "- Adding \"$PROP\" prop with \"$VALUE\" in ${FILE//$WORK_DIR/}"
            EVAL "sed -i \"/persist.sys.usb.config/i $PROP=$VALUE\" \"$FILE\""
        fi
    fi

    if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
        PATCHED=true

        PROP="ro.surface_flinger.set_display_power_timer_ms"

        if [ "$(GET_PROP "vendor" "$PROP")" ]; then
            SET_PROP "vendor" "$PROP" --delete
        fi

        PROP="ro.surface_flinger.enable_frame_rate_override"
        if [ "$(GET_PROP "vendor" "ro.surface_flinger.set_idle_timer_ms")" ]; then
            PROP="ro.surface_flinger.set_idle_timer_ms"
        fi
        VALUE="$(GET_PROP "vendor" "ro.surface_flinger.use_content_detection_for_refresh_rate")"
        if [ ! "$VALUE" ]; then
            VALUE="$(test "$TARGET_LCD_CONFIG_HFR_MODE" -gt "1" && echo "true" || echo "false")"
        fi

        if [[ "$(sed -n "/$PROP/{x;p;d;}; x" "$FILE")" != *"use_content_detection_for_refresh_rate"* ]]; then
            if [ ! "$(GET_PROP "vendor" "ro.surface_flinger.use_content_detection_for_refresh_rate")" ]; then
                LOG "- Adding \"ro.surface_flinger.use_content_detection_for_refresh_rate\" prop with \"$VALUE\" in ${FILE//$WORK_DIR/}"
            else
                EVAL "sed -i \"/use_content_detection_for_refresh_rate/d\" \"$FILE\""
            fi
            EVAL "sed -i \"/$PROP/i ro.surface_flinger.use_content_detection_for_refresh_rate=$VALUE\" \"$FILE\""
        fi

        PROP="debug.sf.show_refresh_rate_overlay_render_rate"
        VALUE="true"
        if [ ! "$(GET_PROP "vendor" "$PROP")" ]; then
            LOG "- Adding \"$PROP\" prop with \"$VALUE\" in ${FILE//$WORK_DIR/}"
            EVAL "sed -i \"/ro.surface_flinger.use_content_detection_for_refresh_rate/i $PROP=$VALUE\" \"$FILE\""
        fi

        PROP="ro.surface_flinger.game_default_frame_rate_override"
        VALUE="60"
        if [ ! "$(GET_PROP "vendor" "$PROP")" ]; then
            LOG "- Adding \"$PROP\" prop with \"$VALUE\" in ${FILE//$WORK_DIR/}"
            EVAL "sed -i \"/debug.sf.show_refresh_rate_overlay_render_rate/a $PROP=$VALUE\" \"$FILE\""
        fi
    fi
}

EXTRACT_KERNEL_IMAGE() {
    if [ -d "$TMP_DIR" ]; then
        EVAL "rm -rf \"$TMP_DIR\""
    fi
    EVAL "mkdir -p \"$TMP_DIR\""
    EVAL "cp -a \"$WORK_DIR/kernel/boot.img\" \"$TMP_DIR/boot.img\""

    EVAL "unpack_bootimg --boot_img \"$TMP_DIR/boot.img\" --out \"$TMP_DIR/out\" 2>&1"

    EVAL "rm \"$TMP_DIR/boot.img\""

    if [[ "$(READ_BYTES_AT "$TMP_DIR/out/kernel" "0" "2")" == "8b1f" ]]; then
        EVAL "cat \"$TMP_DIR/out/kernel\" | gzip -d > \"$TMP_DIR/out/tmp\" && mv -f \"$TMP_DIR/out/tmp\" \"$TMP_DIR/out/kernel\""
    fi
}

EXTRACT_KERNEL_MODULES() {
    if [ -d "$TMP_DIR" ]; then
        EVAL "rm -rf \"$TMP_DIR\""
    fi
    EVAL "mkdir -p \"$TMP_DIR\""
    EVAL "cp -a \"$WORK_DIR/kernel/vendor_boot.img\" \"$TMP_DIR/vendor_boot.img\""

    EVAL "unpack_bootimg --boot_img \"$TMP_DIR/vendor_boot.img\" --out \"$TMP_DIR/out\" 2>&1"

    EVAL "rm \"$TMP_DIR/vendor_boot.img\""

    while IFS= read -r f; do
        if [[ "$(READ_BYTES_AT "$f" "0" "4")" == "184c2102" ]]; then
            EVAL "cat \"$f\" | lz4 -d > \"$TMP_DIR/out/tmp\" && mv -f \"$TMP_DIR/out/tmp\" \"$f\""
        elif [[ "$(READ_BYTES_AT "$f" "0" "2")" == "8b1f" ]]; then
            EVAL "cat \"$f\" | gzip -d > \"$TMP_DIR/out/tmp\" && mv -f \"$TMP_DIR/out/tmp\" \"$f\""
        fi
    done < <(find "$TMP_DIR/out" -maxdepth 1 -type f -name "vendor_ramdisk*")
}

# Android 17 already carries the compatibility fallback removed by AOSP in
# 42e37234cee15c9f3fcfac0532110abfc8843b99.  Do not replay the Android 16
# patch against CP2A bytecode: verify the native implementation instead.
VERIFY_NATIVE_UICC_PHYSICAL_SLOT_COMPAT() {
    DECODE_APK "system" "system/framework/telephony-common.jar" || return 1

    local DECODED_JAR="$APKTOOL_DIR/system/framework/telephony-common.jar"
    local MATCHES=()
    local SMALI
    local CONSTRUCTOR
    local COMPAT_BLOCK
    local PREVIOUS_LINE=0
    local CURRENT_LINE
    local ANCHOR

    mapfile -t MATCHES < <(find "$DECODED_JAR" -type f \
        -path "*/com/android/internal/telephony/uicc/UiccController.smali")
    if [ "${#MATCHES[@]}" -ne "1" ]; then
        ABORT "Expected exactly one UiccController.smali in /system/system/framework/telephony-common.jar"
        return 1
    fi
    SMALI="${MATCHES[0]}"

    CONSTRUCTOR="$(awk '
        /^\.method .* constructor .*<init>\(Landroid\/content\/Context;.*FeatureFlags;\)V$/ {
            found = 1
        }
        found { print }
        found && /^\.end method$/ { exit }
    ' "$SMALI")"
    if [ -z "$CONSTRUCTOR" ]; then
        ABORT "Android 17 UiccController constructor anchor not found"
        return 1
    fi

    COMPAT_BLOCK="$(awk '
        index($0, "\"ro.vendor.api_level\"") { found = 1 }
        found { print }
        found && index($0, "->PROJECT_SIM_NUM:I") { exit }
    ' <<< "$CONSTRUCTOR")"
    if [ -z "$COMPAT_BLOCK" ]; then
        ABORT "Android 17 UiccController physical-slot compatibility block not found"
        return 1
    fi

    # Require the control-flow anchors in semantic order.  In particular, the
    # configured physical-slot count must be raised to mCis.length for legacy
    # vendor API levels before PROJECT_SIM_NUM is stored.
    for ANCHOR in \
        '"ro.vendor.api_level"' \
        'Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I' \
        '"current vendor api_level: "' \
        '0x316a4' \
        'if-gt ' \
        '"Adjusting numPhysicalSlots for firstApiLevel = "' \
        'Lcom/android/internal/telephony/uicc/UiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;' \
        'array-length ' \
        'if-ge p2, ' \
        'array-length p2, ' \
        'Lcom/android/internal/telephony/uicc/UiccController;->PROJECT_SIM_NUM:I'; do
        CURRENT_LINE="$(grep -n -m 1 -F -- "$ANCHOR" <<< "$COMPAT_BLOCK" | cut -d ":" -f 1)"
        if [ -z "$CURRENT_LINE" ] || [ "$CURRENT_LINE" -le "$PREVIOUS_LINE" ]; then
            ABORT "Android 17 UiccController compatibility anchor missing or out of order: $ANCHOR"
            return 1
        fi
        PREVIOUS_LINE="$CURRENT_LINE"
    done

    if [ "$(grep -F -c '"ro.vendor.api_level"' <<< "$CONSTRUCTOR")" -ne "1" ] || \
            [ "$(grep -F -c '"Adjusting numPhysicalSlots for firstApiLevel = "' <<< "$CONSTRUCTOR")" -ne "1" ]; then
        ABORT "Android 17 UiccController compatibility anchors are ambiguous"
        return 1
    fi

    LOG "- Verified native Android 17 UiccController physical-slot compatibility"
}
# ]

PATCHED=false

# Pre-API 34
# - Add ro.surface_flinger.enable_frame_rate_override if missing
#
# Pre-API 35
# - Place ro.surface_flinger.use_content_detection_for_refresh_rate correctly
# - Add debug.sf.show_refresh_rate_overlay_render_rate if missing
# - Add ro.surface_flinger.game_default_frame_rate_override if missing
BACKPORT_SF_PROPS

# Support legacy Face HAL (pre-API 34)
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "34" ]; then
    if [ ! -f "$WORK_DIR/vendor/bin/hw/vendor.samsung.hardware.biometrics.face@3.0-service" ]; then
        PATCHED=true
        APPLY_PATCH "system" "system/framework/services.jar" \
            "$MODPATH/face/services.jar/0001-Fallback-to-Face-HIDL-2.0.patch"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali/com/android/server/biometrics/sensors/face/hidl/HidlToAidlCallbackConverter.smali" "replaceall" \
            "V3_0" \
            "V2_0" \
            > /dev/null
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali/com/android/server/biometrics/sensors/face/hidl/TestHal.smali" "replaceall" \
            "V3_0" \
            "V2_0" \
            > /dev/null
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali/com/android/server/biometrics/sensors/face/aidl/SemFaceServiceExImpl\$\$ExternalSyntheticLambda6.smali" "remove"
        LOG "- Removing \"smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFace.smali\" from /system/system/framework/services.jar"
        EVAL "rm \"$APKTOOL_DIR/system/framework/services.jar/smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFace.smali\""
        LOG "- Removing \"smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFace\$Proxy.smali\" from /system/system/framework/services.jar"
        EVAL "rm \"$APKTOOL_DIR/system/framework/services.jar/smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFace\\\$Proxy.smali\""
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFace\$Stub\$1.smali" "remove"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFaceClientCallback\$Proxy.smali" "remove"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/vendor/samsung/hardware/biometrics/face/V3_0/ISehBiometricsFaceClientCallback.smali" "remove"
    fi
fi

# Support legacy SehLights HAL (pre-API 35)
# - Check for [lsr wD, wS, #0x18] to determine if the newer HAL is already in place
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    if [ -f "$WORK_DIR/vendor/bin/hw/vendor.samsung.hardware.light-service" ] && \
            ! xxd -p -c 4 "$WORK_DIR/vendor/bin/hw/vendor.samsung.hardware.light-service" | grep -q "1853$"; then
        PATCHED=true
        if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge "37" ]; then
            # One UI 9: the legacy SehLights HAL reads the brightness level from the trailing
            # int of setLightState(), which the framework now hardcodes to -1. Recover the
            # level the framework already computed (convertBrightnessFloatToInt) from the
            # color: raw value when the top byte is 0, low byte when it is ARGB-packed.
            DECODE_APK "system" "system/framework/services.jar"
            python3 - "$APKTOOL_DIR/system/framework/services.jar" <<'PYEOF' || ABORT "Failed to backport legacy SehLights HAL support"
import glob, re, sys
root = sys.argv[1]
pmu = glob.glob(root + "/smali*/com/android/server/power/PowerManagerUtil.smali")[0]
s = open(pmu).read()
s, n = re.subn(r"(\n(\s+)sput-boolean (v\d+), Lcom/android/server/power/PowerManagerUtil;->SEC_FEATURE_USE_LIGHTS_HAL_EXTENSION:Z)",
               r"\n\2const/4 \3, 0x1\n\1", s)
assert n == 1, "SEC_FEATURE_USE_LIGHTS_HAL_EXTENSION"
open(pmu, "w").write(s)
prx = glob.glob(root + "/smali*/vendor/samsung/hardware/light/ISehLights$Stub$Proxy.smali")[0]
s = open(prx).read()
old = """    const/4 p2, -0x1

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V"""
new = """    iget p2, p2, Landroid/hardware/light/HwLightState;->color:I

    ushr-int/lit8 v2, p2, 0x18

    if-eqz v2, :cond_sec_ext_legacy_level

    and-int/lit16 p2, p2, 0xff

    :cond_sec_ext_legacy_level
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V"""
assert s.count(old) == 1, "ISehLights proxy"
open(prx, "w").write(s.replace(old, new))
PYEOF
        else
            APPLY_PATCH "system" "system/framework/services.jar" \
                "$MODPATH/lights/services.jar/0001-Backport-legacy-SehLights-HAL-code.patch"
        fi
    fi
fi

# Ensure config_num_physical_slots is configured (pre-API 36)
# https://android.googlesource.com/platform/frameworks/opt/telephony/+/42e37234cee15c9f3fcfac0532110abfc8843b99%5E%21/#F0
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "36" ]; then
    if [ ! "$(GET_PROP "ro.telephony.sim_slots.count")" ] && \
            { [ ! -f "$WORK_DIR/vendor/bin/secril_config_svc" ] || \
                ! grep -a -q -F "ro.telephony.sim_slots.count" "$WORK_DIR/vendor/bin/secril_config_svc"; } && \
            { [ ! -d "$WORK_DIR/vendor/overlay" ] || \
                ! grep -a -q -r -F "config_num_physical_slots" "$WORK_DIR/vendor/overlay"; }; then
        PATCHED=true
        if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge "37" ]; then
            VERIFY_NATIVE_UICC_PHYSICAL_SLOT_COMPAT
        else
            APPLY_PATCH "system" "system/framework/telephony-common.jar" \
                "$MODPATH/ril/telephony-common.jar/0001-Backport-legacy-UiccController-code.patch"
        fi
    fi
fi

# Support legacy sdFAT kernel drivers (pre-API 35)
# https://android.googlesource.com/platform/system/vold/+/refs/tags/android-16.0.0_r2/fs/Vfat.cpp#150
# - Check for 'bogus directory:' to determine if newer sdFAT drivers are in place
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    EXTRACT_KERNEL_IMAGE
    if grep -q "SDFAT" "$TMP_DIR/out/kernel" && \
        ! grep -q "bogus directory:" "$TMP_DIR/out/kernel"; then
        PATCHED=true
        # ",time_offset=%d" -> "NUL"
        HEX_PATCH "$WORK_DIR/system/system/bin/vold" "2c74696d655f6f66667365743d2564" "000000000000000000000000000000"
    fi
fi

# Ensure IMAGE_CODEC_SAMSUNG support (pre-API 35)
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO")" ] && \
            [[ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO")" != *"image_codec.samsung"* ]]; then
        PATCHED=true
        SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO" \
            "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO"),image_codec.samsung.v1"
    fi
fi

# Ensure Knox Matrix support
# - Check if target firmware runs on One UI 5.1.1 or above
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
if [ "$(GET_PROP "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/build.prop" "ro.build.version.oneui")" -lt "50101" ]; then
    PATCHED=true
    DELETE_FROM_WORK_DIR "system" "system/bin/fabric_crypto"
    DELETE_FROM_WORK_DIR "system" "system/etc/init/fabric_crypto.rc"
    DELETE_FROM_WORK_DIR "system" "system/etc/permissions/FabricCryptoLib.xml"
    DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kmxservice.xml"
    DELETE_FROM_WORK_DIR "system" "system/etc/vintf/manifest/fabric_crypto_manifest.xml"
    DELETE_FROM_WORK_DIR "system" "system/framework/FabricCryptoLib.jar"
    DELETE_FROM_WORK_DIR "system" "system/lib64/com.samsung.security.fabric.cryptod-V1-cpp.so"
    DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.fkeymaster-V1-cpp.so"
    DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.fkeymaster-V1-ndk.so"
    DELETE_FROM_WORK_DIR "system" "system/priv-app/KmxService"
fi

# Ensure Heatmap support
# - GKI: check for samsung,sec_auth_sle956681/samsung,sec_auth_ds28e30 kernel drivers
# - Non-GKI: unsupported
if [ -f "$WORK_DIR/kernel/vendor_boot.img" ]; then
    EXTRACT_KERNEL_MODULES
    if ! grep -q "samsung,sec_auth" "$TMP_DIR/out/vendor_ramdisk"*; then
        PATCHED=true
        DELETE_FROM_WORK_DIR "system" "system/bin/heatmap"
        DELETE_FROM_WORK_DIR "system" "system/etc/init/init.sec-heatmap.rc"
        DELETE_FROM_WORK_DIR "system" "system/lib64/libectcore.so"
        DELETE_FROM_WORK_DIR "system" "system/lib64/libparam_A55_250328.so"
    fi
else
    PATCHED=true
    DELETE_FROM_WORK_DIR "system" "system/bin/heatmap"
    DELETE_FROM_WORK_DIR "system" "system/etc/init/init.sec-heatmap.rc"
    DELETE_FROM_WORK_DIR "system" "system/lib64/libectcore.so"
    DELETE_FROM_WORK_DIR "system" "system/lib64/libparam_A55_250328.so"
fi

# Ensure KSMBD support in kernel
# - 4.19.x and below: unsupported
# - 5.4.x-5.10.x: backport (https://github.com/namjaejeon/ksmbd.git)
# - 5.15.x and above: supported
if [ -f "$WORK_DIR/system/system/priv-app/StorageShare/StorageShare.apk" ]; then
    EXTRACT_KERNEL_IMAGE
    if ! grep -q "ksmbd" "$TMP_DIR/out/kernel"; then
        PATCHED=true
        DELETE_FROM_WORK_DIR "system" "system/bin/ksmbd.addshare"
        DELETE_FROM_WORK_DIR "system" "system/bin/ksmbd.adduser"
        DELETE_FROM_WORK_DIR "system" "system/bin/ksmbd.control"
        DELETE_FROM_WORK_DIR "system" "system/bin/ksmbd.mountd"
        DELETE_FROM_WORK_DIR "system" "system/bin/ksmbd.tools"
        DELETE_FROM_WORK_DIR "system" "system/etc/default-permissions/default-permissions-com.samsung.android.hwresourceshare.storage.xml"
        DELETE_FROM_WORK_DIR "system" "system/etc/init/ksmbd.rc"
        DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.hwresourceshare.storage.xml"
        DELETE_FROM_WORK_DIR "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.hwresourceshare.storage.xml"
        DELETE_FROM_WORK_DIR "system" "system/etc/ksmbd.conf"
        DELETE_FROM_WORK_DIR "system" "system/priv-app/StorageShare"
    fi
fi

# Ensure Sem eBPF Smart Hotspot functionality (pre-API 35)
# - Check for TARGET_PLATFORM_SDK_VERSION < 35 as 4.14 kernel support has been deprecated in Android V
# - Disable "ro.kernel.version" == "4.14" leftover checks, 4.14 needs eBPF kernel backports anyway
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    EXTRACT_KERNEL_IMAGE
    if grep -q "Linux version 4.14" "$TMP_DIR/out/kernel"; then
        PATCHED=true
        # [b.eq #0xXXXXXX] -> [nop]
        # - android::net::MobileBBController::hotspotOn(const std::string)
        HEX_PATCH "$WORK_DIR/system/system/bin/netd" "1f01096be0010054" "1f01096b1f2003d5"
        # - android::net::MobileBBController::isMBBPathsPresent()
        HEX_PATCH "$WORK_DIR/system/system/bin/netd" "1f01096b20010054" "1f01096b1f2003d5"
    fi
fi

# Ensure sbauth support in target firmware
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
if [ -f "$WORK_DIR/system/system/bin/sbauth" ] && \
        [ ! -f "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/bin/sbauth" ]; then
    PATCHED=true
    DELETE_FROM_WORK_DIR "system" "system/bin/sbauth"
    DELETE_FROM_WORK_DIR "system" "system/etc/init/sbauth.rc"
fi

# Ensure PASS support (pre-API 35)
# PASS (SemPassStorageManager -> StorageManagerService -> vold) backs Gallery's Private album and the keep storage
# of AASA/Moments. It needs the sec_pass_data_file label for /data/sec_pass: older bases expect it from the vendor
# policy, One UI 9 ships it in the system_ext policy itself.
# vold keeps the PASS secret in a keystore2 key of the StrongBox security level (every key dir with "secret" in
# its path is "type 2"). Without a StrongBox KeyMint in the target vendor, createPassStorage() fails with -11
# ("keystore2 ... No such security level", HARDWARE_TYPE_UNAVAILABLE), so there the type helper is made to answer
# 1 (TEE, the level vold already uses for the FBE keys): [mov w0, #2] -> [mov w0, #1].
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    if ! grep -q "sec_pass_data_file" "$WORK_DIR/vendor/etc/selinux/vendor_file_contexts" && \
            ! grep -qs "sec_pass_data_file" \
                "$WORK_DIR/system_ext/etc/selinux/system_ext_file_contexts" \
                "$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_file_contexts"; then
        PATCHED=true
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali/com/android/server/StorageManagerService.smali" "return" \
            'isPassSupport()Z' 'false'
    elif ! grep -rqsi "strongbox" "$WORK_DIR/vendor/etc/vintf"; then
        PATCHED=true
        HEX_PATCH_ONCE "$WORK_DIR/system/system/bin/vold" \
            "1f0500b160000054400080520200001420008052" "1f0500b160000054200080520200001420008052" || \
            ABORT "vold: PASS secret security level anchor not found"
    fi
fi

# Support legacy usb_notify kernel drivers (pre-API 36)
# https://github.com/salvogiangri/UN1CA/discussions/519
# - Check for 'SKY_DEFAULT' to determine if newer usb_notify drivers are in place
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "36" ]; then
    VBOOT_MISSING=true
    KERNEL_MISSING=true

    if [ -f "$WORK_DIR/kernel/vendor_boot.img" ]; then
        # Check for GKI devices
        EXTRACT_KERNEL_MODULES
        if grep -q "SKY_DEFAULT" "$TMP_DIR/out/vendor_ramdisk"*; then
            VBOOT_MISSING=false
        fi
    fi

    # Check for legacy devices
    EXTRACT_KERNEL_IMAGE
    if grep -q "SKY_DEFAULT" "$TMP_DIR/out/kernel"; then
        KERNEL_MISSING=false
    fi

    if $VBOOT_MISSING && $KERNEL_MISSING; then
        PATCHED=true
        # The handler's anonymous class index shifts between releases ($8 in One UI 8, $10 in One UI 9)
        DECODE_APK "system" "system/framework/services.jar"
        USB_HANDLER="$(grep -l -F "SUNNY_WORK_MODE" "$APKTOOL_DIR/system/framework/services.jar/smali_classes2/com/android/server/usb/UsbHostRestrictor\$"*.smali | \
            xargs grep -l "handleMessage(Landroid/os/Message;)V" | head -n 1 | xargs -r basename)"
        [ "$USB_HANDLER" ] || ABORT "UsbHostRestrictor handler class not found"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/UsbHostRestrictor.smali" "replace" \
            "isFinishLockTimer()Z" \
            "RAINY_RESTRICT_MODE" \
            "2"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/UsbHostRestrictor.smali" "replace" \
            "onKeyguardStateChanged(Z)V" \
            "CLOUDY_WORK_MODE" \
            "1"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/UsbHostRestrictor\$1.smali" "replace" \
            "onChange(Z)V" \
            "CLOUDY_WORK_MODE" \
            "1"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/$USB_HANDLER" "replace" \
            "handleMessage(Landroid/os/Message;)V" \
            "SUNNY_WORK_MODE" \
            "0"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/$USB_HANDLER" "replace" \
            "handleMessage(Landroid/os/Message;)V" \
            "RAINY_RESTRICT_MODE" \
            "2"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/UsbService\$Lifecycle.smali" "replace" \
            "onBootPhase(I)V" \
            "RAINY_RESTRICT_MODE" \
            "2"
        SMALI_PATCH "system" "system/framework/services.jar" \
            "smali_classes2/com/android/server/usb/UsbService\$Lifecycle.smali" "replace" \
            "onBootPhase(I)V" \
            "CLOUDY_WORK_MODE" \
            "1"
    fi

    unset VBOOT_MISSING KERNEL_MISSING USB_HANDLER
fi

# Support legacy LED Cover level
# - Replace deprecated 'android.nfc.NfcAdapter' APIs with 'com.samsung.android.nfc.adapter.ISamsungNfcAdapter'
if [ -f "$WORK_DIR/system/system/priv-app/LedCoverService/LedCoverService.apk" ]; then
    if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NFC_LED_COVER_LEVEL")" -ge "30" ] && \
            [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NFC_LED_COVER_LEVEL")" -lt "100" ]; then
        PATCHED=true
        APPLY_PATCH "system" "system/priv-app/LedCoverService/LedCoverService.apk" \
            "$MODPATH/ledcover/LedCoverService.apk/0001-Switch-to-ISamsungNfcAdapter-interface.patch"
    fi
fi

# Upgrade Segmentation models (pre-API 34)
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "34" ]; then
    if grep -q "default_lowtier" "$WORK_DIR/system/system/cameradata/portrait_data/single_bokeh_feature.json" &&
            [ -f "$WORK_DIR/system/system/cameradata/portrait_data/SRIB_HumanInsSeg_FP16_V008.snf" ]; then
        PATCHED=true
        DELETE_FROM_WORK_DIR "system" "system/cameradata/portrait_data/SRIB_HumanInsSeg_FP16_V008.snf"
        ADD_TO_WORK_DIR "a17xxx" "system" \
            "system/cameradata/portrait_data/SRIB_BanetLite_FP16_V400.snf" 0 0 644 "u:object_r:system_file:s0"
        LOG "- Patching /system/system/cameradata/portrait_data/single_bokeh_feature.json"
        EVAL "sed -i \"0,/HumanInsSeg_FP16_V008/s//BanetLite_FP16_V400/\" \"$WORK_DIR/system/system/cameradata/portrait_data/single_bokeh_feature.json\""
        EVAL "sed -i \"0,/008/s//400/\" \"$WORK_DIR/system/system/cameradata/portrait_data/single_bokeh_feature.json\""
        EVAL "sed -i \"0,/QASYMM8/s//FLOAT16/\" \"$WORK_DIR/system/system/cameradata/portrait_data/single_bokeh_feature.json\""
    fi
fi

# Pre-API 35
# - Upgrade MIDAS models
#
# Pre-API 36
# - Update midas_config.json
if ! grep -q "\"version\": \"4\." "$WORK_DIR/vendor/etc/midas/midas_config.json"; then
    if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
        PATCHED=true
        DELETE_FROM_WORK_DIR "vendor" "etc/midas"
        ADD_TO_WORK_DIR "a73xqxx" "vendor" \
            "etc/midas" 0 2000 755 "u:object_r:vendor_configs_file:s0"
    fi
    if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "36" ]; then
        PATCHED=true
        ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" \
            "etc/midas/midas_config.json" 0 0 644 "u:object_r:vendor_configs_file:s0"
    fi
fi

# Upgrade Single Take models (pre-API 35)
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ]; then
    if [ ! -d "$WORK_DIR/vendor/etc/singletake/ClarityScorer" ]; then
        PATCHED=true
        if [ -d "$WORK_DIR/vendor/etc/singletake/aifilter" ]; then
            DELETE_FROM_WORK_DIR "vendor" "etc/singletake/aifilter"
        fi
        if [ -d "$WORK_DIR/vendor/etc/singletake/bestmoment" ]; then
            DELETE_FROM_WORK_DIR "vendor" "etc/singletake/bestmoment"
        fi
        SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
        if [ -f "$FW_DIR/$SOURCE_FIRMWARE_PATH/vendor/etc/singletake/ClarityScorer/ClarityScorer.tflite" ]; then
            ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" \
                "etc/singletake/ClarityScorer" 0 2000 755 "u:object_r:vendor_configs_file:s0"
        else
            # One UI 9 (S26U) ships the clarity model only as a QNN .dlc
            # (08-15_SingleTake_ClarityScorer_v1.0.0.dlc), read by its own service through
            # vendor libs a legacy vendor does not have. The One UI 6.1 Single Take service
            # these targets run (stp1 flavor, prebuilts/samsung/a73xqxx) hard-codes
            # /vendor/etc/singletake/ClarityScorer/ClarityScorer.tflite, loaded by the vendor
            # snap HAL; without it blurEngineInit fails, frees its engine but keeps the stale
            # pointer, and blurEngineDeinit then crashes the service (SIGSEGV on unbind).
            # Ship the tflite model: the p3sxxx copy is byte-identical to the one stock
            # A736B (GZE2) firmware shipped next to this service.
            CLARITY_MODEL="$SRC_DIR/prebuilts/samsung/p3sxxx/vendor/etc/singletake/ClarityScorer/ClarityScorer.tflite"
            CLARITY_MODEL_SHA256="38d451bbec758d47a0836a3e4f9c0b161939709b658177a1d0ec00197a8ff4db"
            if [[ "$(sha256sum "$CLARITY_MODEL" 2> /dev/null | cut -d " " -f 1)" != "$CLARITY_MODEL_SHA256" ]]; then
                ABORT "Single Take ClarityScorer.tflite prebuilt missing or changed (expected sha256 $CLARITY_MODEL_SHA256)"
            fi
            ADD_TO_WORK_DIR "p3sxxx" "vendor" \
                "etc/singletake/ClarityScorer/ClarityScorer.tflite" 0 0 644 "u:object_r:vendor_configs_file:s0"
            unset CLARITY_MODEL CLARITY_MODEL_SHA256
        fi
        unset SOURCE_FIRMWARE_PATH
    fi
fi

# Every model path the Single Take service's native engines hard-code for ClarityScorer must
# exist as a TFLite model, or the service crashes on unbind (see above).
SINGLETAKE_APK="$WORK_DIR/system/system/priv-app/SingleTakeService/SingleTakeService.apk"
CLARITY_PATH="/vendor/etc/singletake/ClarityScorer/ClarityScorer.tflite"
if [ -f "$SINGLETAKE_APK" ] && \
        unzip -p "$SINGLETAKE_APK" "lib/arm64-v8a/*.so" 2> /dev/null | grep -a -q -F "$CLARITY_PATH"; then
    if [ ! -s "$WORK_DIR$CLARITY_PATH" ] || \
            [[ "$(dd if="$WORK_DIR$CLARITY_PATH" bs=1 skip=4 count=4 2> /dev/null)" != "TFL3" ]]; then
        ABORT "SingleTakeService loads $CLARITY_PATH but the build does not ship it as a TFLite model"
    fi
    if ! grep -q -F "${CLARITY_PATH:1} " "$WORK_DIR/configs/fs_config-vendor" || \
            ! grep -q -F "/$(_HANDLE_SPECIAL_CHARS "${CLARITY_PATH:1}") u:object_r:vendor_configs_file:s0" "$WORK_DIR/configs/file_context-vendor"; then
        ABORT "$CLARITY_PATH has no fs_config/vendor_configs_file entry"
    fi
fi
unset SINGLETAKE_APK CLARITY_PATH

if ! $PATCHED; then
    LOG "\033[0;33m! Nothing to do\033[0m"
fi

if [ -d "$TMP_DIR" ]; then
    EVAL "rm -rf \"$TMP_DIR\""
fi

unset PATCHED TARGET_FIRMWARE_PATH
unset -f BACKPORT_SF_PROPS EXTRACT_KERNEL_IMAGE EXTRACT_KERNEL_MODULES
unset -f VERIFY_NATIVE_UICC_PHYSICAL_SLOT_COMPAT
