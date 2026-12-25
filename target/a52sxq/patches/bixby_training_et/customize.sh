# se0.n.k supplies one wake word to both clauses. Keep the Samsung APK intact.
# apktool drops locale-only resources. A default translation would affect every locale.
if [ -f "$WORK_DIR/system/system/priv-app/Bixby/Bixby.apk" ]; then
    (
        set -e
        tmp=$(mktemp -d)
        trap 'rm -r -- "$tmp"' EXIT
        dest="$WORK_DIR/product/overlay/BixbyTrainingEt"
        unzip -p "$TOOLS_DIR/bin/apktool.jar" prebuilt/linux/aapt2 > "$tmp/aapt2"
        chmod 755 "$tmp/aapt2"
        "$tmp/aapt2" compile --dir "$MODPATH/res" -o "$tmp/res.zip"
        "$tmp/aapt2" link --no-resource-removal -I "$WORK_DIR/system/system/framework/framework-res.apk" \
            --manifest "$MODPATH/AndroidManifest.xml" --min-sdk-version 30 --target-sdk-version 36 \
            --version-code 1 --version-name 1.0 -o "$tmp/overlay.apk" "$tmp/res.zip"
        cert=aosp
        if $ROM_IS_OFFICIAL; then cert=unica; fi
        signapk "$SRC_DIR/security/${cert}_platform.x509.pem" "$SRC_DIR/security/${cert}_platform.pk8" \
            "$tmp/overlay.apk" "$tmp/signed.apk"
        install -Dm644 "$tmp/signed.apk" "$dest/BixbyTrainingEt.apk"
    )
    [ "$?" = 0 ] || ABORT "Failed to build Bixby training overlay"
    SET_METADATA product overlay/BixbyTrainingEt 0 0 755 "u:object_r:system_file:s0"
    SET_METADATA product overlay/BixbyTrainingEt/BixbyTrainingEt.apk 0 0 644 "u:object_r:system_file:s0"
    ALLOW_SYSTEM_PRELOAD os.ichthys.overlay.bixby.wakeup
fi
