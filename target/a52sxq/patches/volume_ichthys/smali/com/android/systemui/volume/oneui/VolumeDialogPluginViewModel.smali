.class final Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;
.super Ljava/lang/Object;
.source "VolumeDialogPluginViewModel.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;


# instance fields
.field private final context:Landroid/content/Context;

.field private showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

.field private final visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->context:Landroid/content/Context;

    .line 17
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 18
    invoke-virtual {p2, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)Ljava/lang/Runnable;

    .line 19
    return-void
.end method

.method private showDialog()V
    .registers 4

    .line 37
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialog;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialog;-><init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    .line 38
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    .line 39
    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 48
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->show()V

    .line 49
    return-void
.end method


# virtual methods
.method dismissNow()V
    .registers 3

    .line 53
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    .line 54
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    .line 55
    if-eqz v0, :cond_c

    .line 57
    :try_start_7
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->dismiss()V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_a} :catch_b

    .line 59
    goto :goto_c

    .line 58
    :catch_b
    move-exception v0

    .line 61
    :cond_c
    :goto_c
    return-void
.end method

.method hasDialog()Z
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method synthetic lambda$showDialog$0$com-android-systemui-volume-oneui-VolumeDialogPluginViewModel(Lcom/android/systemui/volume/oneui/VolumeDialog;Landroid/content/DialogInterface;)V
    .registers 3

    .line 39
    new-instance p2, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    invoke-static {p2}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showDialog$1$com-android-systemui-volume-oneui-VolumeDialogPluginViewModel(Lcom/android/systemui/volume/oneui/VolumeDialog;)V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    if-eq v0, p1, :cond_5

    return-void

    .line 41
    :cond_5
    iget-boolean p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialog;->dismissedFromModel:Z

    if-nez p1, :cond_f

    .line 42
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->dismissDialog(I)V

    .line 44
    :cond_f
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    .line 46
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->onVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    .line 47
    return-void
.end method

.method public onScreenOff()V
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->dismissFromModel()V

    .line 34
    :cond_9
    return-void
.end method

.method public onVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V
    .registers 3

    .line 27
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showing:Lcom/android/systemui/volume/oneui/VolumeDialog;

    if-eqz v0, :cond_5

    return-void

    .line 28
    :cond_5
    iget p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogPluginViewModel;->showDialog()V

    .line 29
    :cond_d
    return-void
.end method
