.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogVisibilityInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)V

    return-void
.end method
