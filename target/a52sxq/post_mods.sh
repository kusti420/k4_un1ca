# Runs after unica/mods (see unica/mods/zz_target). Undo miracle floating features the A52s can't back.

# k4: MMFW_SUPPORT_PHOTOHDR (set by miracle) is kept. The camera reads it as SUPPORT_JPEGR_PICTURE_FORMAT and then saves
# Ultra HDR photos (JPEG + gain map) instead of plain SDR JPEGs; testers saw their photos "end up SDR". The panel has no
# HDR headroom, so on the phone they look the same (Gallery/Google Photos request desiredHdrSdrRatio 1, measured
# 2026-11-13, no brightness change); the HDR rendition shows on HDR screens the photo is shared to.
# TalkBack AI image descriptions run on AICore/Gemini Nano, which has no SM7325 model
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_ACCESSIBILITY_SUPPORT_AI_CORE_IMAGE_DESCRIPTION" --delete
# Game Booster "Touch response speed": secinputdev sends the TSP command set_fast_response, which the A52s stm_ts.ko
# doesn't implement (it has set_game_mode/glove_mode/set_sip_mode only, same module as stock); stock had no such option
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_TOUCH_FAST_RESPONSE" --delete
# Gallery natural-language search / "My favorite contents": their apps (MediaSearch, MFContents) are debloated (CPU-only
# indexers of the whole gallery, see debloat.sh); without the keys Gallery and Smart Suggestions don't offer them
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MSCH_SUPPORT_NLSEARCH" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_VISION_SUPPORT_AI_MY_FAVORITE_CONTENTS" --delete
# On-device Gauss LLM ("Samsung Language Core", com.samsung.android.offline.languagemodel): no model ships (unica
# debloats the S26 store stub) and SamsungAiCore's supported_config.json only lists LLM/LVM runtimes for
# sm8850/sm8750/s5e9965/s5e9955 (QNN HTP V79+/ENN). With the keys set Keyboard "Style and grammar" (on-device), Smart
# Suggestions suggested replies and Call Assistant's on-device call summary are offered with no backend, and they send
# the user to the Store for an SM8850 Language Core. Cloud Writing/Chat assist and call summaries don't use these keys.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_OFFLINE_LANGUAGEMODEL" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_CONFIG_FOUNDATION_MODEL" --delete
# GENAI_CONFIG_LLM_VERSION (miracle sets 2.81, S26U stock 0.81) is the on-device Gauss generation, read only by
# on-device paths (feature audit 2026-10-16 F1): Launcher Finder "Recall" (decimal >= 70), My Files "Show file
# summaries"/summary notice (dots stripped, > 70, so "2.69" would still be 269: delete, don't lower), Keyboard
# on-device contextual/suggested replies (>= 50 / >= 70), InCallUI live suggestions + TelephonyUI call brief/call
# suggestion (>= 81, also need PERSONALIZED_DATA_CORE), Smart Suggestions suggested replies, Moments AI summary and
# services.jar NmRune AI notification priority/summary/nudge. Every reader treats a missing key as unsupported.
# Keyboard Writing assist (cloud), Interpreter and Finder semantic search (SSCO + SEMANTIC_SEARCH_VERSION) don't read
# it; TelephonyUI's call screening badge helper does (isSupportCallScreeningLlm) but nothing calls it.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_CONFIG_LLM_VERSION" --delete
# Time/weather AI wallpaper (SpriteWallpaper "magician", any value but V1/None): generated through SamsungAiCore's
# LVM (LVMInterface.RunWallpaperMix* on QNN HTP V81), on-device only. "None" is the __floating_feature fallback.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_TIME_WEATHER_WALLPAPER" "None"

# Game Booster: the ROM reports itself as SM-S948B, so server-side game policies (resolution/fps/perf targets per
# model) would be the S26 Ultra's for a far weaker SoC. Stock A52s has no policy queries and no default game frame
# rate (games start at 60); the __floating_feature fallback derives 120 from the panel's default refresh rate.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_GAME_SERVER_POLICY_QUERIES" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_CONFIG_GAME_DEFAULT_FRAMERATE" "60"
# Game Booster "Allow more heat" / manual performance routine (S26U only, stock A52s has neither): GameTools then sends
# SSRM per-mode SIOP levels (setSIOPMode / each_siop_mode) that siop_a52sxq_sm7325.xml does not define, so the toggle is
# either a no-op or lifts the skin-temperature caps on a phone with no vapour chamber.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_CONFIG_GAMEBOOSTER_MORE_HEAT" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_GAMEBOOSTER_MANUAL_ROUTINE" --delete

# Game Booster "Pause USB Power Delivery" (pass-through charging): BatteryService writes /sys/class/power_supply/
# battery/pass_through, which only the bone-machine kernel provides (k4 patch 0008 holds the charger in
# CHARGING_OFF while set). The stock A52s kernel has no such node, so only offer it with our kernel.
if [ ! -f "$SRC_DIR/target/a52sxq/patches/kernel_bone_machine/disable" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_PASS_THROUGH" "TRUE"
fi
# Glasses (XR projected) support from the S26U Miracle features: no glasses app on this port (feature audit 2026-10-16 F7)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_SUPPORT_WEARABLE_GLASSES" --delete

# Guard: one line per key. SET_FLOATING_FEATURE_CONFIG replaces by line number, so a key that ever ends up twice
# (e.g. EU_BATTERY_REGULATORY, reported twice on the phone) breaks later replaces. Keep the first occurrence.
FF_XML="$WORK_DIR/system/system/etc/floating_feature.xml"
if [ -f "$FF_XML" ]; then
    FF_DUPES="$(grep -o -P '(?<=<)SEC_FLOATING_FEATURE_[A-Z0-9_]+(?=>)' "$FF_XML" | sort | uniq -d | tr '\n' ' ')"
    if [ "$FF_DUPES" ]; then
        LOG "- Removing duplicate floating features: $FF_DUPES"
        awk 'match($0, /<SEC_FLOATING_FEATURE_[A-Z0-9_]+>/) { k = substr($0, RSTART, RLENGTH); if (seen[k]++) next } { print }' \
            "$FF_XML" > "$FF_XML.tmp" && mv -f "$FF_XML.tmp" "$FF_XML"
    fi
    unset FF_DUPES
fi
unset FF_XML

# Gallery Remaster AI HDR models (target/a52sxq/patches/remaster_models): installed here, not from the patch, because
# unica/patches/legacy replaces /vendor/etc/midas after the device patches have run
if [ ! -f "$SRC_DIR/target/a52sxq/patches/remaster_models/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/remaster_models/install.sh"
    REMASTER_MODELS_INSTALL
    unset REMASTER_MODELS_LIST
    unset -f REMASTER_MODELS_SRC REMASTER_MODELS_CHECK_SOURCES REMASTER_MODELS_INSTALL
fi

# Home screen depth clock switch (target/a52sxq/patches/home_depth_clock): added here, not from the patch, because
# res/xml/sec_ext_ui_settings.xml only exists once unica/mods/settings has run
if [ ! -f "$SRC_DIR/target/a52sxq/patches/home_depth_clock/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/home_depth_clock/settings.sh"
fi

# Abyss row in K4_UN1CA Settings (target/a52sxq/patches/abyss): here for the same reason, the page exists only after
# unica/mods/settings
if [ ! -f "$SRC_DIR/target/a52sxq/patches/abyss/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/abyss/settings_entry.sh"
fi

# IchthysOS quick panel switch in UN1CA UI settings (target/a52sxq/patches/qs_ichthys_style): here for the same reason
if [ ! -f "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/settings.sh"
fi

# Slim recents switch in UN1CA UI settings (target/a52sxq/patches/recents_style): here for the same reason
if [ ! -f "$SRC_DIR/target/a52sxq/patches/recents_style/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/recents_style/settings.sh"
fi

# One UI 6 volume panel switch in UN1CA UI settings (target/a52sxq/patches/volume_ichthys): here for the same
# reason; a standalone switch, its row is appended to the end of the page
if [ ! -f "$SRC_DIR/target/a52sxq/patches/volume_ichthys/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/volume_ichthys/settings.sh"
fi

# Lock screen shortcut position switch in UN1CA UI settings (target/a52sxq/patches/lockscreen_shortcut_corners): here
# for the same reason
if [ ! -f "$SRC_DIR/target/a52sxq/patches/lockscreen_shortcut_corners/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/lockscreen_shortcut_corners/settings.sh"
fi

# Stronger RAM compression (zstd) switch in UN1CA UI settings (target/a52sxq/patches/launch_tuning): here for the same reason
if [ ! -f "$SRC_DIR/target/a52sxq/patches/launch_tuning/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/launch_tuning/settings.sh"
fi

# The IchthysOS quick panel's rows get a page of their own (target/a52sxq/patches/quick_panel_page): after
# qs_ichthys_style/settings.sh has added them, before the layout. One switch turns both off: qs_ichthys_style/disable
if [ ! -f "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/quick_panel_page/settings.sh"
fi

# Groups the rows of the K4_UN1CA UI settings page: after every settings.sh above
# shellcheck source=/dev/null
source "$SRC_DIR/target/a52sxq/settings_layout.sh"

# Advanced diagnostics needs the final K4 settings page and status icon row.
if [ ! -f "$SRC_DIR/target/a52sxq/patches/advanced_diagnostics/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/advanced_diagnostics/settings.sh"
fi

# Kernel selector packages (target/a52sxq/patches/kernel_selector): here, not from the patch, because unica/patches/proca,
# unica/patches/legacy and unica/mods/erofs rewrite work_dir/kernel/boot.img and vendor_boot.img after the device
# patches; the "back to 5.4" package must hold the images the ROM zip installs. Nothing after this point touches
# work_dir/kernel (create_target_files_zip.sh only AVB-signs, and skips the images signed here).
if [ ! -f "$SRC_DIR/target/a52sxq/patches/kernel_selector/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/kernel_selector/package.sh"
fi

# hal3_mass SamsungCamera fixes (target/a52sxq/patches/camera_stability): applied here, not from the patch, because the
# r9qxxx camera is only installed and decoded by unica/patches/camera, which runs after the device patches
if [ ! -f "$SRC_DIR/target/a52sxq/patches/camera_stability/disable" ] && \
        $TARGET_CAMERA_SUPPORT_MASS_APP_FLAVOR && ! $SOURCE_CAMERA_SUPPORT_MASS_APP_FLAVOR; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/camera_stability/apply.sh"
fi

# hal3_mass SamsungCamera: black layer behind the window for its blurred panels (target/a52sxq/patches/
# camera_blur_backdrop), applied here for the same reason as camera_stability
if [ ! -f "$SRC_DIR/target/a52sxq/patches/camera_blur_backdrop/disable" ] && \
        $TARGET_CAMERA_SUPPORT_MASS_APP_FLAVOR && ! $SOURCE_CAMERA_SUPPORT_MASS_APP_FLAVOR; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/camera_blur_backdrop/apply.sh"
fi

# Google APEXes byte-identical to the source firmware (target/a52sxq/patches/play_system_updates): checked here, after
# every other patch and mod, so nothing that runs later can re-sign or rebuild one unnoticed
if [ ! -f "$SRC_DIR/target/a52sxq/patches/play_system_updates/disable" ]; then
    # shellcheck source=/dev/null
    source "$SRC_DIR/target/a52sxq/patches/play_system_updates/google_apex_guard.sh"
else
    LOGW "play_system_updates is disabled: the Google APEX byte-identity build guard is skipped too"
fi

# Default font size: the A52s floating feature value 3 was an index into the stock A52s 7-step table; One UI 9's
# 9-step table makes it 1.08x (the S26U ships 2 = 1.0x). Keep the normal size as the default.
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_CONFIG_DEFAULT_FONT_SIZE" "2"

# Guard: every SELinux type named in plat_property_contexts must be a member of the property_type attribute, or init
# cannot create that property's file ("Failed to initialize property area", init abort, bootloop - 9.3.94 shipped
# tethering_gap_prop without it). Catches any patch that declares a *_prop type and forgets the attribute.
PPC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
PCIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
if [ -f "$PPC" ] && [ -f "$PCIL" ]; then
    PT_LINE="$(grep "^(typeattributeset property_type (" "$PCIL")"
    [ -n "$PT_LINE" ] || ABORT "post_mods: no property_type attribute set in plat_sepolicy.cil"
    while read -r t; do
        case " ${PT_LINE#*(typeattributeset property_type (} " in
            *" $t "*) ;;
            *) ABORT "post_mods: property type $t (plat_property_contexts) is not in property_type - init would abort at boot" ;;
        esac
    done < <(sed -n 's/^[^#][^ ]* *u:object_r:\([a-z0-9_]*\):s0.*/\1/p' "$PPC" | sort -u)
    LOG "- Property contexts: every type is a property_type member"
fi
unset PPC PCIL PT_LINE t

# every property the A52s' own vendor and odm set is still there (the odm partition itself comes from the source firmware)
python3 "$SRC_DIR/target/a52sxq/post_mods.d/stock_props.py" \
    "$FW_DIR/$(cut -d "/" -f 1 <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 <<< "$TARGET_FIRMWARE")" "$WORK_DIR" \
    || ABORT "A stock vendor or odm property is lost"

# Target patch controllers call unica/mods' OwnerOnly, which their own earlier member checks cannot see yet
python3 "$SRC_DIR/target/a52sxq/post_mods.d/owner_only_check.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" \
    || ABORT "post_mods: a Settings controller calls OwnerOnly, which is not in SecSettings"

# floating_feature.xml sanity (last step of the build): 9.3.108 shipped a 7-line file after SET_FLOATING_FEATURE_CONFIG
# matched a key as a prefix of another and `sed c\` rewrote every line; SystemUI's BasicRune.<clinit> then threw
# NumberFormatException on an empty value at every start (no status bar, no navbar, USB blocked as "locked").
FFX="$WORK_DIR/system/system/etc/floating_feature.xml"
[ -f "$FFX" ] || ABORT "post_mods: floating_feature.xml missing"
FFN="$(grep -c '^    <SEC_FLOATING_FEATURE_[A-Z0-9_]*>.*</SEC_FLOATING_FEATURE_[A-Z0-9_]*>$' "$FFX")"
[ "$FFN" -ge 200 ] || ABORT "post_mods: floating_feature.xml has only $FFN feature lines (expected 200+), the file was damaged"
grep -q '^</SecFloatingFeatureSet>$' "$FFX" || ABORT "post_mods: floating_feature.xml has no closing SecFloatingFeatureSet"
if command -v xmllint > /dev/null 2>&1; then
    xmllint --noout "$FFX" 2> /dev/null || ABORT "post_mods: floating_feature.xml is not well-formed XML"
fi
# Require the exact A52s values from sff.sh. Count XML elements independently
# of indentation so a second value cannot shadow the validated one.
python3 - "$FFX" <<'PYEOF' || ABORT "post_mods: invalid required floating features"
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

path = Path(sys.argv[1])
data = path.read_bytes()
root = ET.fromstring(data)
if root.tag != "SecFloatingFeatureSet":
    sys.exit("Unexpected floating feature root")
for key, expected in (
    ("SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_MODE", "2"),
    ("SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY_WITHOUT_IC", "TRUE"),
):
    matches = list(root.iter(key))
    if (len(matches) != 1 or matches[0] not in root or len(matches[0])
            or matches[0].text != expected
            or f"    <{key}>{expected}</{key}>".encode() not in data.splitlines()):
        sys.exit(f"Expected exactly one {key} with value {expected}")
PYEOF
LOG "- floating_feature.xml: $FFN features, well-formed"
unset FFX FFN

# About phone device picture: the phone's own product code instead of unica/mods/device_image's S26 Ultra one
source "$SRC_DIR/target/$TARGET_CODENAME/post_mods.d/device_image_a52s.sh"

# Log video colour tables: 52 MB that only a camera with Log video can use
source "$SRC_DIR/target/$TARGET_CODENAME/post_mods.d/log_video_luts.sh"
