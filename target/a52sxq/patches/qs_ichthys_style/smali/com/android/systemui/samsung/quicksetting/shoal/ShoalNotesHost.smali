.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;
.super Landroid/widget/FrameLayout;
.source "ShoalNotesHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;
    }
.end annotation


# static fields
.field private static final SNAP_MS:J = 0x12cL


# instance fields
.field private decided:Z

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private fraction:F

.field private keepOff:Z

.field listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;

.field private final minFling:I

.field private final notes:Landroid/view/View;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final slop:I

.field private snap:Landroid/animation/ValueAnimator;

.field private startFraction:F

.field private final tiles:Landroid/view/View;

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/View;Landroid/view/View;)V
    .registers 5

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 45
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 46
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->notes:Landroid/view/View;

    .line 47
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->tiles:Landroid/view/View;

    .line 48
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 49
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->slop:I

    .line 50
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->minFling:I

    .line 51
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->apply()V

    .line 54
    return-void
.end method

.method private apply()V
    .registers 6

    .line 93
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 94
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->rtl()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_10

    const/high16 v1, -0x40800000    # -1.0f

    goto :goto_11

    :cond_10
    move v1, v2

    .line 95
    :goto_11
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->tiles:Landroid/view/View;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    mul-float/2addr v4, v1

    mul-float/2addr v4, v0

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 96
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->notes:Landroid/view/View;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    sub-float/2addr v4, v2

    mul-float/2addr v1, v4

    mul-float/2addr v1, v0

    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 97
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->notes:Landroid/view/View;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x4

    if-lez v1, :cond_31

    move v1, v3

    goto :goto_32

    :cond_31
    move v1, v4

    :goto_32
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->tiles:Landroid/view/View;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3e

    goto :goto_3f

    :cond_3e
    move v3, v4

    :goto_3f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 99
    return-void
.end method

.method private rtl()Z
    .registers 3

    .line 57
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method private set(F)V
    .registers 3

    .line 84
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->notesFraction(F)F

    move-result p1

    .line 85
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_b

    return-void

    .line 86
    :cond_b
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    .line 87
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->apply()V

    .line 88
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;

    invoke-interface {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;->onNotesFraction(F)V

    .line 89
    :cond_19
    return-void
.end method

.method private track(Landroid/view/MotionEvent;Z)Z
    .registers 14

    .line 128
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch p2, :pswitch_data_116

    .line 175
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    return p1

    .line 139
    :pswitch_10
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_19

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 140
    :cond_19
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downX:F

    sub-float v7, p2, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downY:F

    sub-float v8, p2, v4

    .line 141
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    if-nez p2, :cond_81

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->decided:Z

    if-nez p2, :cond_81

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->keepOff:Z

    if-nez p2, :cond_81

    .line 142
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->slop:I

    int-to-float v4, v4

    cmpl-float p2, p2, v4

    if-gtz p2, :cond_4b

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->slop:I

    int-to-float v4, v4

    cmpl-float p2, p2, v4

    if-lez p2, :cond_81

    .line 143
    :cond_4b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v5

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tilePage()I

    move-result v6

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->slop:I

    int-to-float v9, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->rtl()Z

    move-result v10

    invoke-static/range {v5 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->startsPaging(ZIFFFZ)Z

    move-result p2

    if-eqz p2, :cond_7f

    .line 144
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    .line 145
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    if-eqz p2, :cond_6d

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 146
    :cond_6d
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->startFraction:F

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downX:F

    .line 148
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_81

    .line 150
    :cond_7f
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->decided:Z

    .line 154
    :cond_81
    :goto_81
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    if-eqz p2, :cond_a6

    .line 155
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->getWidth()I

    move-result p2

    invoke-static {p2, v3}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    .line 156
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downX:F

    sub-float/2addr p1, v2

    div-float/2addr p1, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->rtl()Z

    move-result p2

    if-eqz p2, :cond_9d

    goto :goto_9e

    :cond_9d
    move v0, v1

    :goto_9e
    mul-float/2addr p1, v0

    .line 157
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->startFraction:F

    add-float/2addr p2, p1

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->set(F)V

    .line 158
    return v3

    .line 160
    :cond_a6
    return v2

    .line 163
    :pswitch_a7
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    if-nez p1, :cond_ac

    return v2

    .line 164
    :cond_ac
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    .line 165
    nop

    .line 166
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_d2

    .line 167
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    const/16 p2, 0x3e8

    invoke-virtual {p1, p2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 168
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->rtl()Z

    move-result p2

    if-eqz p2, :cond_c7

    goto :goto_c8

    :cond_c7
    move v0, v1

    :goto_c8
    mul-float/2addr p1, v0

    .line 169
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 170
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    goto :goto_d3

    .line 166
    :cond_d2
    const/4 p1, 0x0

    .line 172
    :goto_d3
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->minFling:I

    int-to-float v0, v0

    invoke-static {p2, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->settleOnNotes(FFF)Z

    move-result p1

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 173
    return v3

    .line 130
    :pswitch_e0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downX:F

    .line 131
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->downY:F

    .line 132
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->decided:Z

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z

    .line 133
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p2, p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->keepsHorizontalDrags(Landroid/view/View;FF)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->keepOff:Z

    .line 134
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_109

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 135
    :cond_109
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    .line 136
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 137
    return v2

    nop

    :pswitch_data_116
    .packed-switch 0x0
        :pswitch_e0
        :pswitch_a7
        :pswitch_10
        :pswitch_a7
    .end packed-switch
.end method


# virtual methods
.method fraction()F
    .registers 2

    .line 61
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    return v0
.end method

.method synthetic lambda$showNotes$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesHost(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 79
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showNotes$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesHost(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 79
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->set(F)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 181
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 182
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    goto :goto_e

    .line 183
    :cond_c
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 182
    :goto_e
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 184
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 112
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->track(Landroid/view/MotionEvent;Z)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p1

    .line 113
    :catchall_6
    move-exception p1

    .line 114
    const/4 p1, 0x0

    return p1
.end method

.method onNotes()Z
    .registers 3

    .line 65
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 103
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 104
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->apply()V

    .line 105
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 121
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->track(Landroid/view/MotionEvent;Z)Z

    move-result p1

    if-nez p1, :cond_b

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->dragging:Z
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    if-eqz p1, :cond_c

    :cond_b
    const/4 v0, 0x1

    :cond_c
    return v0

    .line 122
    :catchall_d
    move-exception p1

    .line 123
    return v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 5

    .line 188
    const/16 v0, 0x2000

    const/4 v1, 0x1

    if-ne p1, v0, :cond_f

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v0

    if-nez v0, :cond_f

    .line 189
    invoke-virtual {p0, v1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 190
    return v1

    .line 192
    :cond_f
    const/16 v0, 0x1000

    if-ne p1, v0, :cond_1e

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 193
    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 194
    return v1

    .line 196
    :cond_1e
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method showNotes(ZZ)V
    .registers 5

    .line 70
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 71
    :cond_9
    if-eqz p1, :cond_e

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    .line 72
    :goto_f
    if-eqz p2, :cond_4d

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->isLaidOut()Z

    move-result p2

    if-nez p2, :cond_18

    goto :goto_4d

    .line 76
    :cond_18
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction:F

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    .line 77
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 78
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x3fcccccd    # 1.6f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 79
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 80
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->snap:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 81
    return-void

    .line 73
    :cond_4d
    :goto_4d
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->set(F)V

    .line 74
    return-void
.end method
