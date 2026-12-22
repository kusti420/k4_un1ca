.class Lcom/android/systemui/recents/slim/SlimCardView$9;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->addSplitOption()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mStartY:F

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 400
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private settle()V
    .registers 4

    .line 436
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mdp(Lcom/android/systemui/recents/slim/SlimCardView;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setElevation(F)V

    .line 437
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 438
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 406
    :try_start_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_84

    .line 427
    return v0

    .line 424
    :pswitch_9
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView$9;->settle()V

    .line 425
    return v0

    .line 413
    :pswitch_d
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->mStartY:F

    sub-float/2addr p2, v1

    invoke-virtual {p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView;->setTranslationY(F)V

    .line 414
    return v0

    .line 416
    :pswitch_1a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->mStartY:F

    sub-float/2addr p1, v1

    .line 417
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView$9;->settle()V

    .line 418
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 419
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {v1}, Lcom/android/systemui/recents/slim/SlimCardView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->splitDragIsTap(FF)Z

    move-result p1

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p1

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-interface {p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->split(Lcom/android/systemui/recents/slim/SlimCardView;)V

    goto :goto_51

    .line 420
    :cond_42
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-interface {p1, v1, p2}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->splitDrop(Lcom/android/systemui/recents/slim/SlimCardView;F)V

    .line 421
    :goto_51
    return v0

    .line 408
    :pswitch_52
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->mStartY:F

    .line 409
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_69

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 410
    :cond_69
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p2, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mdp(Lcom/android/systemui/recents/slim/SlimCardView;F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView;->setElevation(F)V
    :try_end_77
    .catchall {:try_start_0 .. :try_end_77} :catchall_78

    .line 411
    return v0

    .line 429
    :catchall_78
    move-exception p1

    .line 430
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 431
    const/4 p1, 0x0

    return p1

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_52
        :pswitch_1a
        :pswitch_d
        :pswitch_9
    .end packed-switch
.end method
