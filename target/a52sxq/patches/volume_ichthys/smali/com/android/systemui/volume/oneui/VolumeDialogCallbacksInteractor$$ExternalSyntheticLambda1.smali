.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->lambda$onVolumeChangedFromKey$0$com-android-systemui-volume-oneui-VolumeDialogCallbacksInteractor()V

    return-void
.end method
