.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda16;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    return-void
.end method


# virtual methods
.method public final onVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda16;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$animateVisibility$1$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    return-void
.end method
