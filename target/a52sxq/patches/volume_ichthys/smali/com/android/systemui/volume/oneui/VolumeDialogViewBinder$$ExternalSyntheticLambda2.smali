.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    return-void
.end method


# virtual methods
.method public final onState(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    invoke-static {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$bind$0(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    return-void
.end method
