.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

.field public final synthetic f$1:Landroid/animation/ValueAnimator;

.field public final synthetic f$2:F

.field public final synthetic f$3:F

.field public final synthetic f$4:F

.field public final synthetic f$5:F


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;FFFF)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$1:Landroid/animation/ValueAnimator;

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$2:F

    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$3:F

    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$4:F

    iput p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$5:F

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$1:Landroid/animation/ValueAnimator;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$2:F

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$3:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$4:F

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;->f$5:F

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->lambda$show$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;FFFF)V

    return-void
.end method
