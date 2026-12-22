.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onSliders(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->lambda$observeTitle$2(Ljava/lang/Runnable;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    return-void
.end method
