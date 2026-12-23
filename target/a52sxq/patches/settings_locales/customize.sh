# The default labels are added by several patches, including post_mods.sh.
# Keep the translations in separate resource files and never overwrite another patch.
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "Settings locale decode failed"
for lang in tr ja ar de ru es fr in; do
    labels="values-$lang/a52sxq_labels.xml"
    dest="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/res/$labels"
    if [ ! -e "$dest" ]; then
        install -D -m 0644 "$MODPATH/res/$labels" "$dest" || ABORT "Cannot install $labels"
    fi
    cmp -s "$MODPATH/res/$labels" "$dest" || ABORT "Conflicting Settings translations in $labels"
done
unset lang dest labels
