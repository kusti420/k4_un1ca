# libhwui, SkiaVulkanPipeline::draw (0x7806b0, after each frame): when to hand the driver's pipeline cache to ShaderCache,
# which writes it 4 s later to com.android.skia.shaders_cache in the app's device-protected cache folder.
# The source asks only ShaderCache's own flag. A new SHADER sets it, and it is cleared once the cache has the same size
# in two frames, so a pipeline made later from known shaders is lost with the process and compiled again next time.
# GrVkGpu knows: byte 0x8c9 is set for each pipeline compiled after a cache miss, and cleared by the save.
#   if (initialized && gpu && (flag || (gpu->caps[0x621] && gpu[0x8c9]))) gpu->storeVkPipelineCacheData(0x1f0000)
# - caps[0x621] = the driver can report a cache miss (849). Without it Skia sets 0x8c9 for every pipeline, cached or
#   not, so there the source's rule stays.
# - 0x1f0000 instead of "no limit": ShaderCache refuses 2 MB and more without clearing its flag, so a larger cache was
#   read from the driver in every frame and never saved. The driver leaves out the entries that do not fit.
# The new call is relative to its place in the file, so only the exact S26 Ultra library is patched.
HWUI="$WORK_DIR/system/system/lib64/libhwui.so"
[ "$(sha256sum < "$HWUI")" = "adf114e521b900e4423af8146b92184c0c73233579db557b2b9d5d99b7f0b01c  -" ] || \
    ABORT "hwui_pipeline_cache: unknown libhwui.so, find SkiaVulkanPipeline::draw again"
HEX_PATCH_ONCE "$HWUI" \
    "5f0700718101005478010036383400902800805208a71439e04240f9a00000b4080040f901008092087d40f900013fd61fa71439" \
    "ba010034e04240f9600100b4084840f908855839092463390801090a1803082ab80000363a870339e103a0d27d0af6973f870339" || \
    ABORT "hwui_pipeline_cache: libhwui.so not patched"
LOG "- Vulkan app renderer: compiled pipelines survive an app restart"
unset HWUI
