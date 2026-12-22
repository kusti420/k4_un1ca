.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->lambda$bindSlider$1(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    return-void
.end method
