# secinputdev-service.jar (S26U code) starts Samsung's in-house touch diagnostics ("TaaS") in every build:
# getInHouse() is a compile-time true. It opens a gesture monitor for every touch event, counts rage taps and tool type
# changes, and hands them to factory apps, the absent Issue Tracker and HQM statistics. The stock A52s jar has an older
# version that starts only if the touch driver sets feature bit 0x10000; ours reports 0x301, so stock never ran it.
# Samsung's own "not in-house" path starts none of it. Touch, palm, grip and pen handling do not use it.
APPLY_PATCH "system" "system/framework/secinputdev-service.jar" "$MODPATH/0001-touch-diagnostics-off.patch"
