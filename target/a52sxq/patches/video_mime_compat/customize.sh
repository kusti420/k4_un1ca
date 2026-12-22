# Register the extra local file type while retaining the donor APK and its signing identity.
APPLY_PATCH "system" "system/framework/services.jar" "$MODPATH/0001-Match-local-video-mp2t.patch" || return 1
APPLY_PATCH "system" "system/framework/framework.jar" "$MODPATH/0002-Identify-m2p-program-streams.patch" || return 1
