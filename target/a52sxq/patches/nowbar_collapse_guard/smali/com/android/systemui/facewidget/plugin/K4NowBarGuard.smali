.class public final Lcom/android/systemui/facewidget/plugin/K4NowBarGuard;
.super Ljava/lang/Object;

# k4 nowbar_collapse_guard: see target/a52sxq/patches/nowbar_collapse_guard/module.prop

.field public static volatile sCollapseAt:J

.method public static onExpandMode(Z)V
    .locals 2
    if-nez p0, :done
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    sput-wide v0, Lcom/android/systemui/facewidget/plugin/K4NowBarGuard;->sCollapseAt:J
    :done
    return-void
.end method

.method public static filter(Z)Z
    .locals 6
    const-string v0, "debug.k4.nowbar_force_fp"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :real
    const/4 p0, 0x1
    :real
    if-eqz p0, :out
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcom/android/systemui/facewidget/plugin/K4NowBarGuard;->sCollapseAt:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0x190
    cmp-long v4, v0, v2
    if-gez v4, :out
    new-instance v0, Ljava/lang/Throwable;
    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x2
    if-le v2, v3, :out
    aget-object v2, v1, v3
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;
    move-result-object v2
    const-string v4, "com.samsung.android.app.facewidget.presentation.NowBarCardViewModel"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :out
    const-string v4, "debug.k4.nowbar_force_fp"
    const/4 v5, 0x0
    invoke-static {v4, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :guard
    const-string v4, "K4NowBar"
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v5
    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :guard
    const-string v4, "debug.k4.nowbar_guard"
    const/4 v5, 0x1
    invoke-static {v4, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :out
    const/4 p0, 0x0
    :out
    return p0
.end method
