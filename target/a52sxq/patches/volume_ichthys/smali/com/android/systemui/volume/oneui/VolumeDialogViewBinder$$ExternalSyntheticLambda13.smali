.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/animation/ValueAnimator;


# direct methods
.method public synthetic constructor <init>(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda13;->f$0:Landroid/animation/ValueAnimator;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda13;->f$0:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$collect$4(Landroid/animation/ValueAnimator;)V

    return-void
.end method
