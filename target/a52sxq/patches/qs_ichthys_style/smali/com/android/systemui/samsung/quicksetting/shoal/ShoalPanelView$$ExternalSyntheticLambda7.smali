.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lambda$syncFit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Landroid/animation/ValueAnimator;)V

    return-void
.end method
