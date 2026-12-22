.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;
.super Landroid/view/ViewGroup;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Pager"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private decided:Z

.field private downX:F

.field private downY:F

.field private lastTouchX:F

.field private final minFling:F

.field private position:F

.field private final slop:I

.field private swiping:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private vt:Landroid/view/VelocityTracker;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1000
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1001
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 1002
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    .line 1003
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->slop:I

    .line 1005
    const/high16 p2, 0x43c80000    # 400.0f

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F

    move-result p1

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->minFling:F

    .line 1006
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->setClipChildren(Z)V

    .line 1007
    return-void
.end method

.method private apply()V
    .registers 3

    .line 1035
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    .line 1036
    :goto_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    if-eqz v1, :cond_e

    neg-float v0, v0

    :cond_e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->setScrollX(I)V

    .line 1037
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgettabs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->current()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->setPage(I)V

    .line 1038
    return-void
.end method

.method private inSideways(Landroid/view/ViewGroup;FF)Z
    .registers 11

    .line 1160
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_6
    if-ltz v0, :cond_69

    .line 1161
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1162
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_66

    .line 1163
    :cond_13
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    sub-float v3, p2, v3

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    sub-float v4, p3, v4

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v5

    sub-float/2addr v4, v5

    .line 1164
    const/4 v5, 0x0

    cmpg-float v6, v3, v5

    if-ltz v6, :cond_66

    cmpg-float v5, v4, v5

    if-ltz v5, :cond_66

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v3, v5

    if-gez v5, :cond_66

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_47

    goto :goto_66

    .line 1165
    :cond_47
    instance-of v5, v2, Landroid/widget/HorizontalScrollView;

    if-eqz v5, :cond_4c

    return v1

    .line 1166
    :cond_4c
    instance-of v5, v2, Landroid/view/ViewGroup;

    if-eqz v5, :cond_66

    move-object v5, v2

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/View;->getScrollX()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v3, v6

    invoke-virtual {v2}, Landroid/view/View;->getScrollY()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v4, v2

    invoke-direct {p0, v5, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->inSideways(Landroid/view/ViewGroup;FF)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 1167
    return v1

    .line 1160
    :cond_66
    :goto_66
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 1170
    :cond_69
    const/4 p1, 0x0

    return p1
.end method

.method private settle(I)V
    .registers 6

    .line 1047
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1048
    :cond_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    .line 1049
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 1050
    const/4 v3, 0x2

    new-array v3, v3, [F

    aput v0, v3, v1

    aput p1, v3, v2

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    .line 1051
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x1ce

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1052
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->SPRING:Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1053
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1057
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1058
    return-void
.end method

.method private track(Landroid/view/MotionEvent;Z)V
    .registers 4

    .line 1174
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_6

    if-eqz p2, :cond_15

    .line 1175
    :cond_6
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_f

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 1176
    :cond_f
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    .line 1178
    :cond_15
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1179
    return-void
.end method


# virtual methods
.method animateTo(I)V
    .registers 3

    .line 1042
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdrag(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v0

    if-eqz v0, :cond_9

    return-void

    .line 1043
    :cond_9
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->settle(I)V

    .line 1044
    return-void
.end method

.method cancelSwipe()V
    .registers 3

    .line 1061
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1062
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1063
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_11

    .line 1064
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 1065
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    .line 1067
    :cond_11
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2f

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->settle(I)V

    .line 1068
    :cond_2f
    return-void
.end method

.method current()I
    .registers 2

    .line 1010
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method synthetic lambda$settle$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Pager(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1054
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    .line 1055
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->apply()V

    .line 1056
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 1073
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdrag(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1074
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_a4

    .line 1107
    :pswitch_12
    return v1

    .line 1089
    :pswitch_13
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->track(Landroid/view/MotionEvent;Z)V

    .line 1090
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    if-nez v0, :cond_74

    .line 1091
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downY:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 1092
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->slop:I

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_4e

    cmpl-float v3, v0, v1

    if-lez v3, :cond_4e

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downX:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getScrollX()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downY:F

    invoke-direct {p0, p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->inSideways(Landroid/view/ViewGroup;FF)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 1095
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    goto :goto_74

    .line 1096
    :cond_4e
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->slop:I

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_6b

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6b

    .line 1097
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1098
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1099
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->lastTouchX:F

    .line 1100
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_74

    .line 1101
    :cond_6b
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->slop:I

    int-to-float p1, p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_74

    .line 1102
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1105
    :cond_74
    :goto_74
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    return p1

    .line 1076
    :pswitch_77
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->lastTouchX:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downX:F

    .line 1077
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downY:F

    .line 1078
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1079
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1080
    invoke-direct {p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->track(Landroid/view/MotionEvent;Z)V

    .line 1081
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_a2

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_a2

    .line 1082
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1083
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1084
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1085
    return v2

    .line 1087
    :cond_a2
    return v1

    nop

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_77
        :pswitch_12
        :pswitch_13
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    .line 1025
    sub-int/2addr p4, p2

    .line 1026
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getLayoutDirection()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    goto :goto_b

    :cond_a
    move v0, p2

    .line 1027
    :goto_b
    move p1, p2

    :goto_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildCount()I

    move-result v1

    if-ge p1, v1, :cond_26

    .line 1028
    if-eqz v0, :cond_16

    neg-int v1, p1

    goto :goto_17

    :cond_16
    move v1, p1

    :goto_17
    mul-int/2addr v1, p4

    .line 1029
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int v3, v1, p4

    sub-int v4, p5, p3

    invoke-virtual {v2, v1, p2, v3, v4}, Landroid/view/View;->layout(IIII)V

    .line 1027
    add-int/lit8 p1, p1, 0x1

    goto :goto_c

    .line 1031
    :cond_26
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->apply()V

    .line 1032
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 1015
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 1016
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 1017
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1018
    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 1017
    invoke-virtual {v1, v3, v2}, Landroid/view/View;->measure(II)V

    .line 1016
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1020
    :cond_23
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->setMeasuredDimension(II)V

    .line 1021
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 1113
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdrag(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1114
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_13

    move v0, v2

    goto :goto_14

    :cond_13
    move v0, v1

    :goto_14
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->track(Landroid/view/MotionEvent;Z)V

    .line 1115
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_d4

    .line 1154
    return v2

    .line 1120
    :pswitch_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->lastTouchX:F

    sub-float/2addr v0, v4

    .line 1121
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iput v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->lastTouchX:F

    .line 1122
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    if-nez v4, :cond_45

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downX:F

    sub-float/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->slop:I

    int-to-float v4, v4

    cmpl-float p1, p1, v4

    if-lez p1, :cond_45

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1123
    :cond_45
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    if-nez p1, :cond_4a

    return v2

    .line 1124
    :cond_4a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getLayoutDirection()I

    move-result p1

    if-ne p1, v2, :cond_51

    move v1, v2

    .line 1125
    :cond_51
    if-eqz v1, :cond_54

    goto :goto_55

    :cond_54
    neg-float v0, v0

    :goto_55
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getWidth()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 1126
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getChildCount()I

    move-result p1

    sub-int/2addr p1, v2

    int-to-float p1, p1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    add-float/2addr v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    .line 1127
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->apply()V

    .line 1128
    return v2

    .line 1132
    :pswitch_76
    nop

    .line 1133
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_90

    .line 1134
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 1135
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p1

    .line 1136
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->getLayoutDirection()I

    move-result v0

    if-ne v0, v2, :cond_91

    neg-float p1, p1

    goto :goto_91

    .line 1133
    :cond_90
    move p1, v3

    .line 1139
    :cond_91
    :goto_91
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->minFling:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_b0

    .line 1140
    cmpg-float p1, p1, v3

    if-gez p1, :cond_a7

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    goto :goto_ae

    :cond_a7
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    :goto_ae
    double-to-int p1, v3

    goto :goto_b6

    .line 1142
    :cond_b0
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->position:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1144
    :goto_b6
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->swiping:Z

    .line 1145
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->decided:Z

    .line 1146
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c6

    .line 1147
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 1148
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->vt:Landroid/view/VelocityTracker;

    .line 1150
    :cond_c6
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->settle(I)V

    .line 1151
    return v2

    .line 1117
    :pswitch_ca
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->lastTouchX:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->downX:F

    .line 1118
    return v2

    nop

    :pswitch_data_d4
    .packed-switch 0x0
        :pswitch_ca
        :pswitch_76
        :pswitch_20
        :pswitch_76
    .end packed-switch
.end method
