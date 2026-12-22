.class Lcom/android/systemui/volume/oneui/VolumeDialog$1;
.super Ljava/lang/Object;
.source "VolumeDialog.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/volume/oneui/VolumeDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialog;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onViewAttachedToWindow$0$com-android-systemui-volume-oneui-VolumeDialog$1()V
    .registers 6

    .line 75
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->dispose()V

    .line 76
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    new-instance v1, Lcom/android/systemui/volume/oneui/DialogScope;

    invoke-direct {v1}, Lcom/android/systemui/volume/oneui/DialogScope;-><init>()V

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fputscope(Lcom/android/systemui/volume/oneui/VolumeDialog;Lcom/android/systemui/volume/oneui/DialogScope;)V

    .line 77
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v3}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetroot(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v4}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetvisibilityInteractor(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;-><init>(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialog;Lcom/android/systemui/volume/oneui/VolumeDialogLayout;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->bind()V

    .line 78
    return-void
.end method

.method synthetic lambda$onViewDetachedFromWindow$0$com-android-systemui-volume-oneui-VolumeDialog$1()V
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->dispose()V

    .line 85
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->-$$Nest$fputscope(Lcom/android/systemui/volume/oneui/VolumeDialog;Lcom/android/systemui/volume/oneui/DialogScope;)V

    .line 86
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 74
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialog$1$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialog$1;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 79
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 83
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialog$1$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialog$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialog$1;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 87
    return-void
.end method
