.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

.field public final synthetic f$1:Landroid/view/MotionEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Landroid/view/MotionEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;->f$1:Landroid/view/MotionEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;->f$1:Landroid/view/MotionEvent;

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$bind$5(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Landroid/view/MotionEvent;)V

    return-void
.end method
