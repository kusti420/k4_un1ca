.class Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "VolumeDialogViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->collect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private done:Z

.field final synthetic this$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method private finish()V
    .registers 3

    .line 135
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->done:Z

    if-eqz v0, :cond_5

    return-void

    .line 136
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->done:Z

    .line 137
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->-$$Nest$fgetdialog(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)Lcom/android/systemui/volume/oneui/VolumeDialog;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 138
    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    .line 147
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->finish()V

    .line 148
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 142
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;->finish()V

    .line 143
    return-void
.end method
