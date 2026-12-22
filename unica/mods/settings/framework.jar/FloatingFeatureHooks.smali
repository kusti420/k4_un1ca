.class public final Lcom/samsung/android/core/compat/FloatingFeatureHooks;
.super Ljava/lang/Object;
.source "FloatingFeatureHooks.java"


# Backend for the UN1CA Settings toggles that override floating features at runtime
# (called from SemFloatingFeature.getBoolean/getInt/getString). Returning null keeps the value from
# floating_feature.xml, so an unset property never changes stock behaviour.
#   persist.sys.native_blur (true/false) -> SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG
# (the launcher animation type override is gone, see onGetString)


# direct methods
.method public static constructor blacklist <clinit>()V
    .locals 0

    return-void
.end method

.method public static blacklist onGetBoolean(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 2

    const-string v0, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_none

    const-string v0, "persist.sys.native_blur"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_none

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_none
    const/4 v0, 0x0

    return-object v0
.end method

.method public static blacklist onGetInt(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

# k4: the "Launcher animation type" option is gone (2026-10-11): the launcher always gets the source's own
# SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE (HighEnd on the S26 Ultra base). A leftover
# launcher animation type value from an older build is ignored (and removed at boot, prop_migration).
.method public static blacklist onGetString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
