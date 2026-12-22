.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)V

    return-void
.end method
