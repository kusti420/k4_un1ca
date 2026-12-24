# Colour tables for Log video of the Galaxy S26 Ultra (/system/cameradata/logCubefiles, 52 MB). init.rc copies 33 MB of
# them to /data/vendor/LogVideofilters on the first boot. Their only reader is the video editor's Log filter, which asks
# SEC_FLOATING_FEATURE_CAMERA_CONFIG_LOG_VIDEO first (VECheckerSupportingScope.isSupportingLUT); FilterProvider only
# stores the names. The A52s camera has no Log video, so without the key drop the tables and the copy.
# Runs after all mods: the key has its final value.
LOG_LUTS="$WORK_DIR/system/system/cameradata/logCubefiles"
LOG_LUTS_RC="$WORK_DIR/system/system/etc/init/hw/init.rc"
if [ -d "$LOG_LUTS" ]; then
    LOG_VIDEO="$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_LOG_VIDEO")" \
        || ABORT "log_video_luts: cannot read floating_feature.xml"
    if [ "$LOG_VIDEO" ] || grep -q -s "SUPPORT_LOG_VIDEO\" value=\"true" "$WORK_DIR/system/system/cameradata/camera-feature.xml"; then
        LOG "- Keeping the Log video colour tables: this build offers Log video"
    else
        python3 - "$LOG_LUTS_RC" <<'PYEOF' || ABORT "log_video_luts: the copy action in init.rc has changed, re-check it"
import re
import sys

path = sys.argv[1]
with open(path, newline="") as file:
    text = file.read()
action = re.compile(r"^on property:persist\.sys\.loglut_preloaded=[ \t]*\n(?:(?!on |service |import ).*\n)*?"
                    r"[ \t]*setprop persist\.sys\.loglut_preloaded preload_done[ \t]*\n", re.M)
text, count = action.subn("", text)
if count != 1 or "LogVideofilters" in text or "logCubefiles" in text:
    sys.exit(1)
with open(path, "w", newline="") as file:
    file.write(text)
PYEOF
        DELETE_FROM_WORK_DIR "system" "system/cameradata/logCubefiles"
    fi
fi
unset LOG_LUTS LOG_LUTS_RC LOG_VIDEO
