# K4_UN1CA Settings controller for the One UI 6 volume panel overlay (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "OneUi6VolumeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final OVERLAY:Ljava/lang/String; = "com.android.systemui.theme.oneui6volume"

.field private static final TAG:Ljava/lang/String; = "OneUi6Volume"

.field private static sRunning:Z

.field private static sSeq:I

.field private static sWant:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 27
    return-void
.end method

.method private info()Landroid/content/om/OverlayInfo;
    .registers 5

    .line 31
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/content/om/OverlayManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/om/OverlayManager;

    .line 32
    if-nez v1, :cond_e

    return-object v0

    .line 33
    :cond_e
    const-string v2, "com.android.systemui.theme.oneui6volume"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/om/OverlayManager;->getOverlayInfo(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/om/OverlayInfo;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_18} :catch_19

    return-object v0

    .line 34
    :catch_19
    move-exception v1

    .line 35
    return-object v0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 41
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->info()Landroid/content/om/OverlayInfo;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x3

    :goto_9
    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 46
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 47
    :try_start_3
    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    if-eqz v1, :cond_b

    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    monitor-exit v0

    return v1

    .line 48
    :cond_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1c

    .line 49
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->info()Landroid/content/om/OverlayInfo;

    move-result-object v0

    .line 50
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/content/om/OverlayInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0

    .line 48
    :catchall_1c
    move-exception v1

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method public run()V
    .registers 6

    .line 71
    nop

    :goto_1
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 72
    :try_start_4
    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    .line 73
    sget v2, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    .line 74
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_36

    .line 76
    :try_start_9
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    const-class v3, Landroid/content/om/OverlayManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/om/OverlayManager;

    .line 77
    const-string v3, "com.android.systemui.theme.oneui6volume"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v0, v3, v1, v4}, Landroid/content/om/OverlayManager;->setEnabled(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_1c} :catch_1d

    .line 80
    goto :goto_25

    .line 78
    :catch_1d
    move-exception v0

    .line 79
    const-string v1, "OneUi6Volume"

    const-string v3, "Could not switch the One UI 6 volume overlay"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    :goto_25
    const-class v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v1

    .line 82
    :try_start_28
    sget v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    if-ne v0, v2, :cond_31

    .line 83
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    .line 84
    monitor-exit v1

    return-void

    .line 86
    :cond_31
    monitor-exit v1

    .line 87
    goto :goto_1

    .line 86
    :catchall_33
    move-exception v0

    monitor-exit v1
    :try_end_35
    .catchall {:try_start_28 .. :try_end_35} :catchall_33

    throw v0

    .line 74
    :catchall_36
    move-exception v1

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v1
.end method

.method public setChecked(Z)Z
    .registers 4

    .line 56
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 57
    :try_start_3
    sput-boolean p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    .line 58
    sget p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    sput p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    .line 59
    sget-boolean p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    if-nez p1, :cond_11

    move p1, v1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    .line 60
    :goto_12
    sput-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    .line 61
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_22

    .line 62
    if-eqz p1, :cond_21

    new-instance p1, Ljava/lang/Thread;

    const-string v0, "OneUi6Volume"

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 63
    :cond_21
    return v1

    .line 61
    :catchall_22
    move-exception p1

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p1
.end method
