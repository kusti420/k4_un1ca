.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lambda$setBrightnessMirror$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V

    return-void
.end method
