.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogStateInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)V

    return-void
.end method
