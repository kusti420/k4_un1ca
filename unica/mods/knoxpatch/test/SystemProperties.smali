.class public Landroid/os/SystemProperties;
.super Ljava/lang/Object;

.method public static whitelist get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    invoke-static {p0, p1}, Lcom/samsung/android/core/compat/KnoxPatchHooks;->onSystemPropertiesGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :sec_ext_knoxpatch_get_default

    return-object v0

    :sec_ext_knoxpatch_get_default
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->native_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
