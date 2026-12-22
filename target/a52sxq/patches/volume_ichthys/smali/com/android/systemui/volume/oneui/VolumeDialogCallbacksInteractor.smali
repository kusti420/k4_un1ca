.class public final Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;
.super Ljava/lang/Object;
.source "VolumeDialogCallbacksInteractor.java"

# interfaces
.implements Lcom/android/systemui/plugins/VolumeDialogController$Callbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;
    }
.end annotation


# instance fields
.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;",
            ">;"
        }
    .end annotation
.end field

.field final mainHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/android/systemui/plugins/VolumeDialogController;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->listeners:Ljava/util/ArrayList;

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->mainHandler:Landroid/os/Handler;

    .line 46
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->mainHandler:Landroid/os/Handler;

    invoke-interface {p1, p0, v0}, Lcom/android/systemui/plugins/VolumeDialogController;->addCallback(Lcom/android/systemui/plugins/VolumeDialogController$Callbacks;Landroid/os/Handler;)V

    .line 47
    return-void
.end method

.method private static live()Z
    .registers 1

    .line 64
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isOn()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isDialogVisible()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private snapshot()Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->listeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method


# virtual methods
.method dispatchShowRequested(IZI)V
    .registers 6

    .line 60
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1, p1, p2, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onShowRequested(IZI)V

    goto :goto_8

    .line 61
    :cond_18
    return-void
.end method

.method synthetic lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method synthetic lambda$onAccessibilityModeChanged$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor(Ljava/lang/Boolean;)V
    .registers 4

    .line 116
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    .line 117
    :goto_b
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onAccessibilityModeChanged(Z)V

    goto :goto_13

    .line 118
    :cond_23
    return-void
.end method

.method synthetic lambda$onDismissRequested$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor(I)V
    .registers 4

    .line 75
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 76
    :cond_7
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onDismissRequested(I)V

    goto :goto_f

    .line 77
    :cond_1f
    return-void
.end method

.method synthetic lambda$onScreenOff$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor()V
    .registers 3

    .line 100
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 101
    :cond_7
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onScreenOff()V

    goto :goto_f

    .line 102
    :cond_1f
    return-void
.end method

.method synthetic lambda$onShowSafetyWarning$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor(I)V
    .registers 4

    .line 108
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 109
    :cond_7
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onShowSafetyWarning(I)V

    goto :goto_f

    .line 110
    :cond_1f
    return-void
.end method

.method synthetic lambda$onStateChanged$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor(Lcom/android/systemui/plugins/VolumeDialogController$State;)V
    .registers 4

    .line 83
    if-nez p1, :cond_3

    return-void

    .line 84
    :cond_3
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onStateChanged(Lcom/android/systemui/plugins/VolumeDialogController$State;)V

    goto :goto_b

    .line 85
    :cond_1b
    return-void
.end method

.method synthetic lambda$onVolumeChangedFromKey$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor()V
    .registers 3

    .line 129
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 130
    :cond_7
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->snapshot()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;

    invoke-interface {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;->onVolumeChangedFromKey()V

    goto :goto_f

    .line 131
    :cond_1f
    return-void
.end method

.method observe(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)Ljava/lang/Runnable;
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)V

    return-object v0
.end method

.method public onAccessibilityModeChanged(Ljava/lang/Boolean;)V
    .registers 3

    .line 115
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Ljava/lang/Boolean;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 119
    return-void
.end method

.method public onCaptionComponentStateChanged(Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .registers 3

    .line 143
    return-void
.end method

.method public onCaptionEnabledStateChanged(Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .registers 3

    .line 146
    return-void
.end method

.method public onConfigurationChanged()V
    .registers 1

    .line 95
    return-void
.end method

.method public onDismissRequested(I)V
    .registers 3

    .line 74
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;I)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 78
    return-void
.end method

.method public onLayoutDirectionChanged(I)V
    .registers 2

    .line 91
    return-void
.end method

.method public onScreenOff()V
    .registers 2

    .line 99
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 103
    return-void
.end method

.method public onShowCsdWarning(II)V
    .registers 3

    .line 124
    return-void
.end method

.method public onShowRequested(IZI)V
    .registers 4

    .line 70
    return-void
.end method

.method public onShowSafetyWarning(I)V
    .registers 3

    .line 107
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;I)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 111
    return-void
.end method

.method public onShowSilentHint()V
    .registers 1

    .line 139
    return-void
.end method

.method public onShowVibrateHint()V
    .registers 1

    .line 136
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/VolumeDialogController$State;)V
    .registers 3

    .line 82
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/plugins/VolumeDialogController$State;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 86
    return-void
.end method

.method public onVolumeChangedFromKey()V
    .registers 2

    .line 128
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 132
    return-void
.end method
