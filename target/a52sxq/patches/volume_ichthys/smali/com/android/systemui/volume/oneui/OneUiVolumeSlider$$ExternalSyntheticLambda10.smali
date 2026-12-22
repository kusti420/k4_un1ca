.class public final synthetic Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

.field public final synthetic f$1:F

.field public final synthetic f$2:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;FLcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    iput p2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$1:F

    iput-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$2:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    iget v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$1:F

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;->f$2:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lambda$setProgress$0$com-android-systemui-volume-oneui-OneUiVolumeSlider(FLcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    return-void
.end method
