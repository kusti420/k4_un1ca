.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

.field public final synthetic f$1:Lcom/android/systemui/volume/oneui/VolumeDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;Lcom/android/systemui/volume/oneui/VolumeDialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->lambda$showDialog$1$com-android-systemui-volume-oneui-VolumeDialogPluginViewModel(Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    return-void
.end method
