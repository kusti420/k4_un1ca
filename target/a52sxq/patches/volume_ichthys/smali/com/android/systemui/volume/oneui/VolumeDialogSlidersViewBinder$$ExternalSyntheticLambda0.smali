.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->lambda$bind$6$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    return-void
.end method
