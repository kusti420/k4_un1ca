# See module.prop. smali/ is generated from src/ by src/build.sh. src/com/.../K4WallpaperColors.java says how the calls fit together.
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- Keeping the colours of an unchanged wallpaper"
python3 "$SRC_DIR/target/a52sxq/patches/wallpaper_colors_once/hook.py" "$APKTOOL_DIR/system/framework/services.jar" \
    || ABORT "Failed to apply wallpaper_colors_once"
unset SERVICES
