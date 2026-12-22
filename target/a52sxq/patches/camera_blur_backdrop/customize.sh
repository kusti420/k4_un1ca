# See module.prop. Nothing is patched at this stage, for the same reason as camera_stability: device patches run BEFORE
# unica/patches (scripts/make_rom.sh) and the camera this fix is for (the r9qxxx SamsungCamera 16.0.00.74 "hal3_mass"
# prebuilt) is only copied over the source firmware's camera and decoded by unica/patches/camera. apply.sh does the work
# from target/a52sxq/post_mods.sh. This step only fails early if the prebuilt the fix expects is gone.
if $TARGET_CAMERA_SUPPORT_MASS_APP_FLAVOR && ! $SOURCE_CAMERA_SUPPORT_MASS_APP_FLAVOR; then
    [ -f "$SRC_DIR/prebuilts/samsung/r9qxxx/system/priv-app/SamsungCamera/SamsungCamera.apk.00" ] || \
        ABORT "camera_blur_backdrop: prebuilts/samsung/r9qxxx SamsungCamera not found"
else
    LOG "- camera_blur_backdrop: this build does not use the hal3_mass camera, nothing to patch"
fi
