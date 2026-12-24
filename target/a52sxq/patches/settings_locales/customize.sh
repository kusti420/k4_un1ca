# The default labels are added by several patches, including post_mods.sh.
# Keep the translations in separate resource files and never overwrite another patch.
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "Settings locale decode failed"
for lang in tr ja ar de ru es fr in it pl pt-rBR ro hu cs zh-rCN uk vi hi zh-rTW zh-rHK pt-rPT bg el sr b+sr+Latn th fa bs mk-rMK sq-rAL az-rAZ be-rBY uz-rUZ mr-rIN et-rEE nl sv da fi nb ko hr sk sl lt lv; do
    labels="values-$lang/a52sxq_labels.xml"
    dest="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/res/$labels"
    if [ ! -e "$dest" ]; then
        install -D -m 0644 "$MODPATH/res/$labels" "$dest" || ABORT "Cannot install $labels"
    fi
    cmp -s "$MODPATH/res/$labels" "$dest" || ABORT "Conflicting Settings translations in $labels"
done
unset lang dest labels
