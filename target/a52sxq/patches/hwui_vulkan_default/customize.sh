# Settings > K4_UN1CA > "Vulkan renderer" (persist.sys.hwui_vulkan) -> debug.hwui.renderer, the renderer of the app UI
# (HWUI). OpenGL (skiagl) is the default (owner, 2026-10-21); the switch selects Vulkan (skiavk).
# - This libhwui (the S26 Ultra's; see hwui_pipeline_cache) reads only debug.hwui.renderer. It does not know
#   ro.hwui.use_vulkan, and with debug.hwui.renderer unset it uses VULKAN. So "off" has to be set too:
#   unica/mods/settings/system/etc/init/vulkan.rc only ever sets skiavk.
# - It is set once per boot, at zygote-start: the persistent properties are loaded by then, and the zygote reads the
#   value ~3 s later when it preloads the graphics driver. NOT with "on property:persist.sys.hwui_vulkan=...": such a
#   trigger also runs at the tap in Settings, and every process reads the renderer when it first draws, so SystemUI and
#   the launcher kept the old renderer while newly started apps got the other one, from a zygote that had preloaded the
#   old one's driver. At boot, init runs property triggers only 1.4-1.9 s after it started the zygote.
#   Settings asks for a reboot; until then debug.hwui.renderer is the renderer really in use.
# - SurfaceFlinger does not follow the switch: its RenderEngine is OpenGL (Ganesh) as long as debug.renderengine.backend
#   and debug.renderengine.graphite are unset.
# ro.hwui.use_vulkan (empty in the stock vendor build.prop) is dropped: only the Settings switch reads it, and hides
# itself when it is true. SET_PROP would append a second line, and read-only props keep their first value.
sed -i "/^ro\.hwui\.use_vulkan=/d" "$WORK_DIR/vendor/build.prop"
! grep -q "^ro\.hwui\.use_vulkan=" "$WORK_DIR/vendor/build.prop" || ABORT "hwui_vulkan_default: ro.hwui.use_vulkan is still set"
SET_PROP "system" "persist.sys.hwui_vulkan" "false"
RC="$WORK_DIR/system/system/etc/init/a52sxq_hwui_renderer.rc"
cat > "$RC" << 'RCEOF'
# "Vulkan renderer" switch: one renderer for the whole boot (OpenGL is the default). See patches/hwui_vulkan_default.
on zygote-start && property:persist.sys.hwui_vulkan=true
    setprop debug.hwui.renderer skiavk

on zygote-start && property:persist.sys.hwui_vulkan=false
    setprop debug.hwui.renderer skiagl
RCEOF
SET_METADATA "system" "system/etc/init/a52sxq_hwui_renderer.rc" 0 0 644 "u:object_r:system_file:s0"
LOG "- UI renderer defaults to OpenGL; the Vulkan renderer switch applies at the next boot"
unset RC
