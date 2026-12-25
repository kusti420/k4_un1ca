# k4: upstream also sets the ROM codename prop to this mod's directory name ("Miracle", the flagship's codename) for
# the Settings "ROM version" row; this fork leaves it unset (no ROM name in any property value), the row then shows
# "<rom name> (<commit>)" only.

LOG_STEP_IN "- Enabling portable Miracle floating features"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_ACCESSIBILITY_SUPPORT_AI_CORE_IMAGE_DESCRIPTION" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_CONFIG_MULTISOURCE_SEPARATOR" "{FastScanning_6, SourceSeparator_4, Version_1.3.0}"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CLOCK_CONFIG_PACKAGE_NAME" "com.sec.android.app.clockpackage"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_AI_VERSION" "20271"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_WAKEUP_MULTIAGENT_VERSION" "1"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_SUPPORT_WEARABLE_GLASSES" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME" "SupportLightNavigationBar|SupportCustomBgColor|SupportNaviBarRemoteView|SupportMovablePosition"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NOW_NUDGE_VERSION" "2"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_COMPUTER_CONTROL" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GALLERY_CONFIG_AI_EXPANSION" "AI_Timelapse,singletake.hidt.support.on,singletake.capture.support.off,singletake.video_res.config.fhd,singletake.video.previous_record"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GALLERY_SUPPORT_LOG_CORRECT_COLOR" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_CONFIG_FOUNDATION_MODEL" "3B"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_CONFIG_LLM_VERSION" "2.81"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_OFFLINE_LANGUAGEMODEL" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_TIME_WEATHER_WALLPAPER" "V7"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_TOUCH_FAST_RESPONSE" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_LONGEXPOSURE_EFFECT" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_LONGEXPOSURE_EFFECT_10BIT" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_PHOTOHDR" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SAMSUNG_SEARCH_SEMANTIC_SEARCH_VERSION" "510"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_SUPPORT_TOUCH_SENSTIVITY_MATERIAL" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SYSTEM_SUPPORT_LOW_HEAT_MODE" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_VISION_CONFIG_STORYGEN" "RECAP"

# Mic mode (Voice focus, All sound) in the quick panel during calls: the choice is only a parameter for the vendor's audio
# HAL. A HAL without the call key ignores it. On SM7325 internet calls get no further either: the HAL and the kernel pass
# the mode to the NXP voice module (0x1000b500), which neither the DSP firmware nor the calibration contains, so stock
# does not offer mic modes. Without the key the framework goes by the target's own AUDIO_CONFIG_EFFECTS_VIDEOCALL.
if grep -qsF "l_mic_input_control_mode_call" "$WORK_DIR/vendor/lib/hw/"*audio*.so "$WORK_DIR/vendor/lib64/hw/"*audio*.so; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_MICMODE_QUICK_PANEL" "TRUE"
else
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_MICMODE_QUICK_PANEL" --delete
fi

# Video context analysis, the image clipper (lock screen depth effect / clock behind subject) and the foundational
# segmentation backend (Gallery/Photo Editor Lasso, object selection for the Object eraser) only ship SNPE 2.x / HTP
# DLC models. On a vendor without an SNPE 2 HTP runtime (e.g. SM7325, SNPE 1.x + V68) the apps pick these engines
# anyway and fail with no fallback; without the keys they use their TFLite/ArcSoft paths (as stock).
if ls "$WORK_DIR/vendor/lib64/"libSnpeHtpV*Stub.so &> /dev/null; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_CONFIG_MEDIA_CONTEXT_ANALYZER_CORE" "NPU"
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER" "TRUE"
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_TARGET_TRACKING" "TRUE"
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_VIDEOSERACH" "TRUE"
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_VIDEO_SEARCH" "TRUE"
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_VIDEO_CONFIG_VIDEO_CLIPPING_MODE" "NPU,unifiedclipper,foundational_segmentation"
else
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_CONFIG_MEDIA_CONTEXT_ANALYZER_CORE" --delete
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER" --delete
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_TARGET_TRACKING" --delete
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_VIDEOSERACH" --delete
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_VIDEO_SEARCH" --delete
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_VIDEO_CONFIG_VIDEO_CLIPPING_MODE" --delete
fi
LOG_STEP_OUT

# Pet detection for Galaxy AI Portrait studio (Photo Editor, Contacts), Sketch to image (SketchBook) and VisualCloudCore:
# they read /vendor/etc/petdetector/studio_pd, a CPU TFLite model (studio_pd_cnn.info: model_type cpu, float16). It lives
# in the source vendor, so a target vendor without it (e.g. SM7325) loses pet support. Upstream UN1CA's paradigm mod
# imports the same three files (from pa2qxxx); take them from the source firmware.
if [ ! -d "$WORK_DIR/vendor/etc/petdetector/studio_pd" ] && \
        [ -f "$FW_DIR/$SOURCE_FIRMWARE_PATH/vendor/etc/petdetector/studio_pd/studio_pd_cnn.tflite" ]; then
    LOG_STEP_IN "- Adding Pet Detector support in Galaxy AI features"
    ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" "etc/petdetector" 0 2000 755 "u:object_r:vendor_configs_file:s0"
    SET_METADATA "vendor" "etc/petdetector/studio_pd" 0 2000 755 "u:object_r:vendor_configs_file:s0"
    for f in config_thresholds.json studio_pd_cnn.info studio_pd_cnn.tflite; do
        SET_METADATA "vendor" "etc/petdetector/studio_pd/$f" 0 0 644 "u:object_r:vendor_configs_file:s0"
    done
    unset f
    LOG_STEP_OUT
fi

if ! $TARGET_AUDIO_SUPPORT_ACH_RINGTONE; then
    LOG_STEP_IN "- Adding non-ACH audio fallback"
    # Newer sources (e.g. Galaxy S26 Ultra) only ship the ACH_ variants of these sounds; a prop naming a missing file
    # leaves the default ringtone/notification/alarm unset (silent) after a data wipe. Use the name that exists.
    for p in \
        "ro.config.ringtone:Galaxy_Bells.ogg" \
        "ro.config.notification_sound:Brightline.ogg" \
        "ro.config.alarm_alert:Morning_Xylophone.ogg" \
        "ro.config.media_sound:Media_preview_Over_the_horizon.ogg" \
        "ro.config.ringtone_2:Atomic_Bell.ogg" \
        "ro.config.notification_sound_2:Three_Star.ogg"; do
        SOUND="${p#*:}"
        if [ ! "$(find "$WORK_DIR/system/system/media/audio" -name "$SOUND" -print -quit)" ] && \
                [ "$(find "$WORK_DIR/system/system/media/audio" -name "ACH_$SOUND" -print -quit)" ]; then
            SOUND="ACH_$SOUND"
        fi
        SET_PROP "vendor" "${p%%:*}" "$SOUND"
    done
    unset p SOUND
    LOG_STEP_OUT
fi

if [ -f "$WORK_DIR/system/system/priv-app/SecSoundPicker/SecSoundPicker.apk" ]; then
    APPLY_PATCH "system" "system/priv-app/SecSoundPicker/SecSoundPicker.apk" \
        "$MODPATH/brandsound/SecSoundPicker.apk/0001-Enable-SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7.patch"
fi

