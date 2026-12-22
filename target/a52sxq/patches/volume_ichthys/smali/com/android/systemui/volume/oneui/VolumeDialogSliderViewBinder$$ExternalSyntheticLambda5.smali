.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    return-void
.end method


# virtual methods
.method public final onState(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    invoke-static {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->lambda$bindSlider$4(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    return-void
.end method
