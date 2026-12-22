SKIPUNZIP=1
# A full product image no longer contains our old override. For reused work
# directories remove only the exact old file, including its packaging metadata.
av1_xml="$WORK_DIR/product/etc/media_codecs_c2.xml"
if [ -e "$av1_xml" ] || [ -L "$av1_xml" ]; then
    [ ! -L "$av1_xml" ] && [ -f "$av1_xml" ] && \
        echo "5044f545b3529560dfc3fb620b4623f85db9ffbdf7206e3dfd462754c5dc1552  $av1_xml" | sha256sum --check --status || \
        ABORT "codec_av1_sw_off: unknown product codec override, check native AVIF availability"
    DELETE_FROM_WORK_DIR "product" "etc/media_codecs_c2.xml" || ABORT "Cannot remove old software AV1 override"
    [ ! -e "$av1_xml" ] || ABORT "Old software AV1 override remains"
fi
unset av1_xml
ls "$WORK_DIR"/system/system/apex/com.google.android.media.swcodec*.apex >/dev/null 2>&1 || \
    ABORT "codec_av1_sw_off: no Google swcodec APEX in system/apex"
DECODE_APK "system" "system/framework/framework.jar"
python3 -I "$MODPATH/discovery.py" "$APKTOOL_DIR/system/framework/framework.jar" || \
    ABORT "codec_av1_sw_off: unexpected framework codec discovery implementation"
LOG "- Preserve native AVIF and filter software AV1 from Java video discovery"
