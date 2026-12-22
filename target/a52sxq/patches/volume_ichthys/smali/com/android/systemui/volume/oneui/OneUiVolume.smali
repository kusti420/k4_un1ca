.class public final Lcom/android/systemui/volume/oneui/OneUiVolume;
.super Ljava/lang/Object;
.source "OneUiVolume.java"


# static fields
.field private static final SENTINEL:Ljava/lang/String; = "volume_panel_shadow_padding"

.field private static final SENTINEL_ON_DP:F = 36.0f

.field private static final TAG:Ljava/lang/String; = "VolumeDialog"

.field private static sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

.field private static sContext:Landroid/content/Context;

.field private static sController:Lcom/android/systemui/plugins/VolumeDialogController;

.field private static sFailed:Z

.field private static sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

.field private static sSamsung:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

.field private static sSentinelId:I

.field private static sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

.field private static sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method public static synthetic $r8$lambda$1H4FPnKJoe1kdWmY5S1c61MfvjY()Z
    .registers 1

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->oneUiSafetyWarningShowing()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 46
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSentinelId:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static callbacksInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;
    .registers 1

    .line 160
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    return-object v0
.end method

.method static controller()Lcom/android/systemui/plugins/VolumeDialogController;
    .registers 1

    .line 156
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    return-object v0
.end method

.method static fail(Ljava/lang/Throwable;)V
    .registers 3

    .line 186
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sFailed:Z

    if-eqz v0, :cond_5

    return-void

    .line 187
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sFailed:Z

    .line 188
    const-string v0, "VolumeDialog"

    const-string v1, "volume dialog failed, One UI\'s panel takes over"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 190
    :try_start_f
    sget-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    if-eqz p0, :cond_18

    sget-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->dismissNow()V

    .line 191
    :cond_18
    sget-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    if-eqz p0, :cond_22

    sget-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/systemui/plugins/VolumeDialogController;->notifyVisible(Z)V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_22} :catch_23

    .line 193
    :cond_22
    goto :goto_24

    .line 192
    :catch_23
    move-exception p0

    .line 194
    :goto_24
    return-void
.end method

.method static infraMediator()Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;
    .registers 1

    .line 139
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSamsung:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

    iget-object v0, v0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumePanel:Lcom/android/systemui/volume/VolumePanelImpl;

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_e

    :cond_8
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSamsung:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

    iget-object v0, v0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumePanel:Lcom/android/systemui/volume/VolumePanelImpl;

    iget-object v0, v0, Lcom/android/systemui/volume/VolumePanelImpl;->infraMediator:Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;

    :goto_e
    return-object v0
.end method

.method public static init(Ljava/lang/Object;)V
    .registers 11

    .line 53
    :try_start_0
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    if-eqz v0, :cond_5

    return-void

    .line 54
    :cond_5
    check-cast p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

    .line 55
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 56
    if-eqz v0, :cond_57

    iget-object v1, p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumeController:Lcom/android/systemui/plugins/VolumeDialogController;

    if-nez v1, :cond_12

    goto :goto_57

    .line 57
    :cond_12
    sput-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    .line 58
    sput-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSamsung:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

    .line 59
    iget-object p0, p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumeController:Lcom/android/systemui/plugins/VolumeDialogController;

    sput-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    .line 60
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    sget-object v1, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    invoke-direct {p0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;-><init>(Lcom/android/systemui/plugins/VolumeDialogController;)V

    sput-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    .line 61
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    sget-object v1, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    sget-object v2, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/plugins/VolumeDialogController;)V

    sput-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    .line 62
    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    sget-object v4, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    sget-object v5, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    sget-object v6, Lcom/android/systemui/volume/oneui/OneUiVolume;->sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    .line 63
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-class p0, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Landroid/view/accessibility/AccessibilityManager;

    new-instance v9, Lcom/android/systemui/volume/oneui/OneUiVolume$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Lcom/android/systemui/volume/oneui/OneUiVolume$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct/range {v3 .. v9}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/plugins/VolumeDialogController;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Landroid/content/ContentResolver;Landroid/view/accessibility/AccessibilityManager;Ljava/util/function/BooleanSupplier;)V

    sput-object v3, Lcom/android/systemui/volume/oneui/OneUiVolume;->sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 65
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    sget-object v1, Lcom/android/systemui/volume/oneui/OneUiVolume;->sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;-><init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    sput-object p0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_56} :catch_58
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_56} :catch_58

    .line 68
    goto :goto_5d

    .line 56
    :cond_57
    :goto_57
    return-void

    .line 66
    :catch_58
    move-exception v0

    move-object p0, v0

    .line 67
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->fail(Ljava/lang/Throwable;)V

    .line 69
    :goto_5d
    return-void
.end method

.method static isDialogVisible()Z
    .registers 1

    .line 130
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->isVisible()Z

    move-result v0

    if-nez v0, :cond_18

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sPlugin:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->hasDialog()Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0
.end method

.method private static isInteractive()Z
    .registers 2

    .line 134
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 135
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method static isOn()Z
    .registers 5

    .line 110
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sFailed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4a

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    if-nez v0, :cond_a

    goto :goto_4a

    .line 112
    :cond_a
    :try_start_a
    sget v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSentinelId:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_25

    .line 113
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "volume_panel_shadow_padding"

    const-string v3, "dimen"

    sget-object v4, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSentinelId:I

    .line 115
    :cond_25
    sget v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSentinelId:I

    if-nez v0, :cond_2a

    return v1

    .line 116
    :cond_2a
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSentinelId:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 117
    sget-object v2, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 118
    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isOnDp(F)Z

    move-result v0
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_47} :catch_48

    return v0

    .line 119
    :catch_48
    move-exception v0

    .line 120
    return v1

    .line 110
    :cond_4a
    :goto_4a
    return v1
.end method

.method static isOnDp(F)Z
    .registers 2

    .line 126
    const/high16 v0, 0x42100000    # 36.0f

    sub-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method static isTv()Z
    .registers 2

    .line 172
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_14

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method static logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 197
    const-string v0, "VolumeDialog"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    return-void
.end method

.method public static onPlaySound(IZ)I
    .registers 3

    .line 94
    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 95
    :cond_4
    :try_start_4
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->ownsPanel()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 96
    :cond_c
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isDialogVisible()Z

    move-result p1
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_10} :catch_15
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_10} :catch_15

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    const/4 p0, -0x1

    :goto_14
    return p0

    .line 97
    :catch_15
    move-exception p0

    .line 98
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->fail(Ljava/lang/Throwable;)V

    .line 99
    return p1
.end method

.method public static onShowRequested(Ljava/lang/Object;IZI)Z
    .registers 8

    .line 75
    const/4 p0, 0x0

    :try_start_1
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->ownsPanel()Z

    move-result v0

    if-nez v0, :cond_8

    return p0

    .line 76
    :cond_8
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->oneUiStoreState()Lcom/samsung/systemui/splugins/volume/VolumePanelState;

    move-result-object v0

    .line 77
    sget-object v1, Lcom/android/systemui/volume/oneui/OneUiVolume;->sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    .line 78
    const/4 v2, 0x1

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/samsung/systemui/splugins/volume/VolumePanelState;->isAnimating()Z

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {v0}, Lcom/samsung/systemui/splugins/volume/VolumePanelState;->isQpVolumeBarEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_23
    return v2

    .line 79
    :cond_24
    invoke-static {}, Lcom/android/systemui/volume/UiCombinedState;->isAnyOpenNow()Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v0, 0x3

    if-eq v1, v0, :cond_33

    if-eqz v1, :cond_33

    const/16 v0, 0xb

    if-ne v1, v0, :cond_34

    .line 81
    :cond_33
    return v2

    .line 83
    :cond_34
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->dispatchShowRequested(IZI)V
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_39} :catch_3a
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_39} :catch_3a

    .line 84
    return v2

    .line 85
    :catch_3a
    move-exception p1

    .line 86
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->fail(Ljava/lang/Throwable;)V

    .line 87
    return p0
.end method

.method private static oneUiSafetyWarningShowing()Z
    .registers 1

    .line 151
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->oneUiStoreState()Lcom/samsung/systemui/splugins/volume/VolumePanelState;

    move-result-object v0

    .line 152
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/samsung/systemui/splugins/volume/VolumePanelState;->isShowingVolumeSafetyWarningDialog()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static oneUiStoreState()Lcom/samsung/systemui/splugins/volume/VolumePanelState;
    .registers 1

    .line 144
    :try_start_0
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sSamsung:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;

    iget-object v0, v0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumePanel:Lcom/android/systemui/volume/VolumePanelImpl;

    iget-object v0, v0, Lcom/android/systemui/volume/VolumePanelImpl;->store:Lcom/android/systemui/volume/store/VolumePanelStore;

    iget-object v0, v0, Lcom/android/systemui/volume/store/VolumePanelStore;->currentState:Lcom/samsung/systemui/splugins/volume/VolumePanelState;
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 145
    :catch_9
    move-exception v0

    .line 146
    const/4 v0, 0x0

    return-object v0
.end method

.method private static ownsPanel()Z
    .registers 1

    .line 105
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sCallbacks:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    if-eqz v0, :cond_22

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isOn()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sController:Lcom/android/systemui/plugins/VolumeDialogController;

    .line 106
    invoke-interface {v0}, Lcom/android/systemui/plugins/VolumeDialogController;->isVolumeStarEnabled()Z

    move-result v0

    if-nez v0, :cond_22

    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->aodEnabled()Z

    move-result v0

    if-nez v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    .line 105
    :goto_23
    return v0
.end method

.method static safe(Ljava/lang/Runnable;)V
    .registers 2

    .line 177
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sFailed:Z

    if-eqz v0, :cond_5

    return-void

    .line 179
    :cond_5
    :try_start_5
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_9
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_8} :catch_9

    .line 182
    goto :goto_d

    .line 180
    :catch_9
    move-exception p0

    .line 181
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->fail(Ljava/lang/Throwable;)V

    .line 183
    :goto_d
    return-void
.end method

.method static stateInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;
    .registers 1

    .line 164
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sState:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    return-object v0
.end method

.method static visibilityInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;
    .registers 1

    .line 168
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolume;->sVisibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    return-object v0
.end method
