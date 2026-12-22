.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->lambda$bindSlider$5(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    return-void
.end method
