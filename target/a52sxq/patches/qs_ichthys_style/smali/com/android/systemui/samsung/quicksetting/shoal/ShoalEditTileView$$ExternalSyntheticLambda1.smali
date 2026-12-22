.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

.field public final synthetic f$1:F

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;FF)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$1:F

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$2:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$1:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;->f$2:F

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lambda$onLayout$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTileView(FFLandroid/animation/ValueAnimator;)V

    return-void
.end method
