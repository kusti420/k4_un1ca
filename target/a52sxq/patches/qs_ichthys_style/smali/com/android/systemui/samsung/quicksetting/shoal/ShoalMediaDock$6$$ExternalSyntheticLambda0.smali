.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

.field public final synthetic f$1:Landroid/animation/Animator;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;Landroid/animation/Animator;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$1:Landroid/animation/Animator;

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$1:Landroid/animation/Animator;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->lambda$onAnimationEnd$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$6(Landroid/animation/Animator;I)V

    return-void
.end method
