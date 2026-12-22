.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field public final synthetic f$1:Landroid/animation/ValueAnimator;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

.field public final synthetic f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$1:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$1:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lambda$syncFit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    return-void
.end method
