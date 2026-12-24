# vendor/lib64/sensors.ssc.so (stock A52s file) reads persist.vendor.sensors.enable.mag_filter in the constructor of
# its magnetometer class, default "false", and only filters the readings when it is "true". Stock sets it in
# /system/build.prop; that file now comes from the donor, which has the line in /vendor/build.prop instead.
# It goes to /vendor/build.prop: init refuses vendor-prefixed keys from system files, and vendor_init may set
# vendor_sensors_prop. A value saved in /data/property is loaded later and wins.
MAG_KEY="persist.vendor.sensors.enable.mag_filter"
MAG_STOCK="$FW_DIR/$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")/system/system/build.prop"
[ -f "$MAG_STOCK" ] || ABORT "sensor_mag_filter: stock build.prop not found"
MAG_VALUE="$(sed -n "s/^$MAG_KEY=//p" "$MAG_STOCK")"
[[ "$MAG_VALUE" =~ ^(true|false)$ ]] || ABORT "sensor_mag_filter: expected one $MAG_KEY in the stock build.prop"
grep -qaF "$MAG_KEY" "$WORK_DIR/vendor/lib64/sensors.ssc.so" || ABORT "sensor_mag_filter: sensors.ssc.so no longer reads $MAG_KEY"
SET_PROP "vendor" "$MAG_KEY" "$MAG_VALUE"
unset MAG_KEY MAG_STOCK MAG_VALUE
