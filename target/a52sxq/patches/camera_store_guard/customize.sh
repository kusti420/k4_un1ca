SKIPUNZIP=1
# See module.prop.
[ -f "$WORK_DIR/system/system/priv-app/SamsungCamera/SamsungCamera.apk" ] || ABORT "camera_store_guard: no /system/priv-app/SamsungCamera"
for CSG_APK in priv-app/SmartManager_v5/SmartManager_v5.apk priv-app/PhotoRemasterService/PhotoRemasterService.apk; do
    [ -f "$WORK_DIR/system/system/$CSG_APK" ] || ABORT "camera_store_guard: no /system/$CSG_APK (camera_guard list is stale)"
done
unset CSG_APK
EVAL "cp -f \"$MODPATH/camera_guard\" \"$WORK_DIR/system/system/bin/camera_guard\""
SET_METADATA "system" "system/bin/camera_guard" 0 2000 755 "u:object_r:system_file:s0"
cat > "$WORK_DIR/system/system/etc/init/camera_guard.rc" << 'RCEOF'
# Samsung Camera store-update guard (target/a52sxq/patches/camera_store_guard)
on property:sys.boot_completed=1
    start camera_guard

service camera_guard /system/bin/sh /system/bin/camera_guard
    user root
    group root
    seclabel u:r:shell:s0
    oneshot
    disabled
RCEOF
SET_METADATA "system" "system/etc/init/camera_guard.rc" 0 0 644 "u:object_r:system_file:s0"
LOG "- Samsung Camera, Device Care, Photo Remaster: a /data update is dropped at boot (camera_guard)"

# Device Care: a version number above the Galaxy Store's (13.8.95.3 = 1389503000), as for DressRoom in home_depth_clock.
# The Store then has nothing newer to offer, and PackageManager itself drops an older /data update at boot, so the
# user no longer sees an update come back undone after every reboot. camera_guard stays as the fallback.
DCV_APK="system/priv-app/SmartManager_v5/SmartManager_v5.apk"
DECODE_APK "system" "$DCV_APK" || ABORT "Failed to decode $DCV_APK"
python3 - "$APKTOOL_DIR/$DCV_APK/apktool.yml" 1999900000 << 'PYEOF' || ABORT "camera_store_guard: Device Care versionCode"
import re, sys
path, want = sys.argv[1], int(sys.argv[2])
text = open(path).read()
new, count = re.subn(r"^(\s*versionCode: )'?(\d+)'?$", lambda m: m.group(1) + str(want), text, flags=re.M)
assert count == 1, "versionCode lines: %d" % count
old = int(re.search(r"^\s*versionCode: '?(\d+)", text, re.M).group(1))
assert old <= want, "the base already has a higher versionCode: %d" % old
if new != text:
    open(path, "w").write(new)
print("  - Device Care versionCode %d -> %d" % (old, want))
PYEOF
unset DCV_APK
