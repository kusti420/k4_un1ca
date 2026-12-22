.class public interface abstract Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;
.super Ljava/lang/Object;
.source "VolumeDialogCallbacksInteractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public onAccessibilityModeChanged(Z)V
    .registers 2

    .line 33
    return-void
.end method

.method public onDismissRequested(I)V
    .registers 2

    .line 29
    return-void
.end method

.method public onScreenOff()V
    .registers 1

    .line 39
    return-void
.end method

.method public onShowRequested(IZI)V
    .registers 4

    .line 27
    return-void
.end method

.method public onShowSafetyWarning(I)V
    .registers 2

    .line 37
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/VolumeDialogController$State;)V
    .registers 2

    .line 31
    return-void
.end method

.method public onVolumeChangedFromKey()V
    .registers 1

    .line 35
    return-void
.end method
