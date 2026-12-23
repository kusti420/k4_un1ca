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

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 29
    return-void
.end method

.method private info()Landroid/content/om/OverlayInfo;
    .registers 5

    .line 33
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/content/om/OverlayManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/om/OverlayManager;

    .line 34
    if-nez v1, :cond_e

    return-object v0

    .line 35
    :cond_e
    const-string v2, "com.android.systemui.theme.oneui6volume"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/om/OverlayManager;->getOverlayInfo(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/om/OverlayInfo;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_18} :catch_19

    return-object v0

    .line 36
    :catch_19
    move-exception v1

    .line 37
    return-object v0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x4

    return v0

    .line 44
    :cond_a
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->info()Landroid/content/om/OverlayInfo;

    move-result-object v0

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    goto :goto_13

    :cond_12
    const/4 v0, 0x3

    :goto_13
    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 49
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 50
    :try_start_3
    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    if-eqz v1, :cond_b

    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    monitor-exit v0

    return v1

    .line 51
    :cond_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1c

    .line 52
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->info()Landroid/content/om/OverlayInfo;

    move-result-object v0

    .line 53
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

    .line 51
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

    .line 75
    nop

    :goto_1
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 76
    :try_start_4
    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    .line 77
    sget v2, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    .line 78
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_3e

    .line 80
    :try_start_9
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    const-class v3, Landroid/content/om/OverlayManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/om/OverlayManager;

    .line 81
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v3, "com.android.systemui.theme.oneui6volume"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v0, v3, v1, v4}, Landroid/content/om/OverlayManager;->setEnabled(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_24} :catch_25

    .line 84
    :cond_24
    goto :goto_2d

    .line 82
    :catch_25
    move-exception v0

    .line 83
    const-string v1, "OneUi6Volume"

    const-string v3, "Could not switch the One UI 6 volume overlay"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    :goto_2d
    const-class v1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v1

    .line 86
    :try_start_30
    sget v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    if-ne v0, v2, :cond_39

    .line 87
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    .line 88
    monitor-exit v1

    return-void

    .line 90
    :cond_39
    monitor-exit v1

    .line 91
    goto :goto_1

    .line 90
    :catchall_3b
    move-exception v0

    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_30 .. :try_end_3d} :catchall_3b

    throw v0

    .line 78
    :catchall_3e
    move-exception v1

    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw v1
.end method

.method public setChecked(Z)Z
    .registers 5

    .line 58
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 60
    :cond_a
    const-class v0, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;

    monitor-enter v0

    .line 61
    :try_start_d
    sput-boolean p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sWant:Z

    .line 62
    sget p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    const/4 v2, 0x1

    add-int/2addr p1, v2

    sput p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sSeq:I

    .line 63
    sget-boolean p1, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    if-nez p1, :cond_1a

    move v1, v2

    .line 64
    :cond_1a
    sput-boolean v2, Lcom/samsung/android/settings/extended/ui/OneUi6VolumeController;->sRunning:Z

    .line 65
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_2a

    .line 66
    if-eqz v1, :cond_29

    new-instance p1, Ljava/lang/Thread;

    const-string v0, "OneUi6Volume"

    invoke-direct {p1, p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 67
    :cond_29
    return v2

    .line 65
    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1
.end method
