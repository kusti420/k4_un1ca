# The vendor device identifies the A52s for both supported regional models.
A52S_DEVICE="$(GET_PROP "vendor" "ro.product.vendor.device")"
[ "$A52S_DEVICE" = "$TARGET_CODENAME" ] || ABORT "Unexpected vendor device for $TARGET_CODENAME: $A52S_DEVICE"
SET_PROP "system" "ro.product.device" "$A52S_DEVICE"

# Samsung init replaces the global model with ro.product.system.model when the
# system and vendor product names differ. Select both values from the same
# bootloader SKU while init assembles its initial property map.
A52S_MODEL='${ro.boot.em.model:-Galaxy A52s 5G}'
SET_PROP "system" "ro.product.model" "$A52S_MODEL"
SET_PROP "system" "ro.product.system.model" "$A52S_MODEL"
unset A52S_DEVICE A52S_MODEL
