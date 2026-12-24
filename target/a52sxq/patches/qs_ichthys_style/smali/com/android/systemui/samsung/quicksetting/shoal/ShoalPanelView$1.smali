.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ShoalPanelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fadeEdit(FLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cancelled:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field final synthetic val$end:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2129
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->val$end:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    .line 2134
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->cancelled:Z

    .line 2135
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 2139
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgeteditFade(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-ne v0, p1, :cond_e

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fputeditFade(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V

    .line 2140
    :cond_e
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->cancelled:Z

    if-nez p1, :cond_17

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;->val$end:Ljava/lang/Runnable;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$smguarded(Ljava/lang/Runnable;)V

    .line 2141
    :cond_17
    return-void
.end method
