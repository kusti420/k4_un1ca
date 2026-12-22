# Validate both layouts before generating removal or resize operations.
for side in source target; do
    info=$SOURCE_BUILD_INFO
    if [[ $side == target ]]; then info=$TARGET_BUILD_INFO; fi
    source "$SRC_DIR/target/a52sxq/installer/check-layout.sh" "$side" "$TMP_DIR/$side" "$info" || exit 1
done
