.class public final Lcom/android/systemui/statusbar/notification/stack/MagneticNotificationRowManagerImpl;
.super Ljava/lang/Object;
.source "qb/115226504 3655ab443a0ea09ce2b15d15e368429ef31190b327247cb9961687edafe16838"

.field public final vibratorHelper:Lcom/android/systemui/statusbar/VibratorHelper;

.method public final playThresholdHaptics()V
    .locals 3

    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    const/4 v1, 0x7

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object v0

    iget-object p0, p0, Lcom/android/systemui/statusbar/notification/stack/MagneticNotificationRowManagerImpl;->vibratorHelper:Lcom/android/systemui/statusbar/VibratorHelper;

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/VibratorHelper;->vibrate(Landroid/os/VibrationEffect;)V

    return-void
.end method
