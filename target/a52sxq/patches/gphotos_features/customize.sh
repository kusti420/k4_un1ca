SKIPUNZIP=1
# The shipped XML carries no comment (every app can read /system/etc/sysconfig): the identity part (Pixel XL / marlin) is
# spoofed per app by SamsungPropsHooks (framework.jar) for the preinstalled Google Photos only, while the Settings.Global
# key ichthys_gphotos_props (default on, hidden from ordinary apps by settings_read_gate) is not 0; Photos also checks
# these two features.
ADD_TO_WORK_DIR "$MODPATH" "system" "system/etc/sysconfig/gphotos_unlimited.xml" 0 0 644 "u:object_r:system_file:s0"
