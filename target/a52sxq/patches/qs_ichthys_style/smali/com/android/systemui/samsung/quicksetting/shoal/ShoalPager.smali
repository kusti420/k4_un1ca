.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;
.super Landroid/view/ViewGroup;
.source "ShoalPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;
    }
.end annotation


# static fields
.field private static final EDGE_RESISTANCE:F = 0.35f

.field static final PAGE_SPACING:F = 16.0f

.field private static final SNAP_MS:I = 0x104


# instance fields
.field private downX:F

.field private downY:F

.field private dragging:Z

.field private lastX:F

.field private listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;

.field private final minFling:I

.field private page:I

.field private final scroller:Landroid/widget/OverScroller;

.field private final touchSlop:I

.field private velocity:Landroid/view/VelocityTracker;

.field private vertical:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 41
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance v0, Landroid/widget/OverScroller;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-direct {v0, p1, v1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    .line 43
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->touchSlop:I

    .line 45
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->minFling:I

    .line 46
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setClipChildren(Z)V

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setClipToPadding(Z)V

    .line 48
    return-void
.end method

.method private clampPage(I)I
    .registers 3

    .line 105
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private classify(Landroid/view/MotionEvent;)V
    .registers 5

    .line 186
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downY:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 187
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->touchSlop:I

    int-to-float v2, v2

    cmpl-float v2, v1, v2

    if-lez v2, :cond_25

    cmpl-float v2, v1, v0

    if-ltz v2, :cond_25

    .line 188
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    goto :goto_3d

    .line 189
    :cond_25
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->touchSlop:I

    int-to-float v2, v2

    cmpl-float v2, v0, v2

    if-lez v2, :cond_3d

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3d

    .line 190
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->startDrag()V

    .line 191
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->lastX:F

    .line 193
    :cond_3d
    :goto_3d
    return-void
.end method

.method private drag(F)V
    .registers 7

    .line 250
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 251
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 252
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, p1

    .line 253
    int-to-float v4, v1

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_35

    int-to-float v4, v2

    cmpl-float v4, v3, v4

    if-lez v4, :cond_3f

    :cond_35
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr p1, v4

    add-float/2addr v3, p1

    .line 254
    :cond_3f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    .line 255
    sub-int/2addr v1, p1

    int-to-float v1, v1

    add-int/2addr v2, p1

    int-to-float p1, v2

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 256
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scrollTo(II)V

    .line 257
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->notifyPosition()V

    .line 258
    return-void
.end method

.method private endTracking()V
    .registers 2

    .line 283
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c

    .line 284
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 285
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    .line 287
    :cond_c
    return-void
.end method

.method private notifyPosition()V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->position()F

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;->onPagePosition(FI)V

    .line 119
    :cond_f
    return-void
.end method

.method private pageX(I)I
    .registers 5

    .line 86
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    .line 87
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_d

    move v1, v2

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 88
    :goto_e
    if-eqz v1, :cond_13

    sub-int/2addr v0, v2

    sub-int p1, v0, p1

    :cond_13
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->stride()I

    move-result v0

    mul-int/2addr p1, v0

    return p1
.end method

.method private position()F
    .registers 5

    .line 110
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->stride()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v1

    .line 111
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getWidth()I

    move-result v2

    if-lez v2, :cond_29

    const/4 v2, 0x1

    if-gt v1, v2, :cond_12

    goto :goto_29

    .line 112
    :cond_12
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    int-to-float v0, v0

    div-float/2addr v3, v0

    .line 113
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLayoutDirection()I

    move-result v0

    if-ne v0, v2, :cond_21

    move v0, v2

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    .line 114
    :goto_22
    if-eqz v0, :cond_28

    sub-int/2addr v1, v2

    int-to-float v0, v1

    sub-float v3, v0, v3

    :cond_28
    return v3

    .line 111
    :cond_29
    :goto_29
    const/4 v0, 0x0

    return v0
.end method

.method private settle(F)V
    .registers 6

    .line 262
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->position()F

    move-result v0

    .line 263
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_d

    move v1, v2

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 264
    :goto_e
    if-eqz v1, :cond_12

    move v1, p1

    goto :goto_13

    :cond_12
    neg-float v1, p1

    .line 266
    :goto_13
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->minFling:I

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_40

    .line 267
    const/4 p1, 0x0

    cmpl-float p1, v1, p1

    float-to-double v0, v0

    if-lez p1, :cond_2b

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    add-int/2addr p1, v2

    goto :goto_31

    :cond_2b
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    sub-int/2addr p1, v2

    .line 269
    :goto_31
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    sub-int/2addr v0, v2

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    add-int/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_44

    .line 271
    :cond_40
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 273
    :goto_44
    invoke-virtual {p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 274
    return-void
.end method

.method private startDrag()V
    .registers 3

    .line 196
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    .line 197
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 198
    if-eqz v1, :cond_c

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 199
    :cond_c
    return-void
.end method

.method private stride()I
    .registers 3

    .line 80
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_19

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    .line 81
    :goto_1a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getWidth()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method private track(Landroid/view/MotionEvent;Z)V
    .registers 4

    .line 277
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_b

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    goto :goto_12

    .line 278
    :cond_b
    if-eqz p2, :cond_12

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->clear()V

    .line 279
    :cond_12
    :goto_12
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 280
    return-void
.end method


# virtual methods
.method public computeScroll()V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 141
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scrollTo(II)V

    .line 142
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->notifyPosition()V

    .line 143
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->postInvalidateOnAnimation()V

    .line 145
    :cond_18
    return-void
.end method

.method currentPage()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    return v0
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 314
    const-string v0, "android.widget.HorizontalScrollView"

    return-object v0
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 319
    const/4 v0, 0x0

    return v0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 293
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 294
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 295
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1e

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 296
    :cond_1e
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    if-lez v0, :cond_27

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 297
    :cond_27
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 156
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_9

    return v1

    .line 157
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_52

    .line 180
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    return p1

    .line 171
    :pswitch_13
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->track(Landroid/view/MotionEvent;Z)V

    .line 172
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-nez v0, :cond_21

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->classify(Landroid/view/MotionEvent;)V

    .line 173
    :cond_21
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    return p1

    .line 176
    :pswitch_24
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->endTracking()V

    .line 177
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    .line 178
    return v1

    .line 159
    :pswitch_2a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->lastX:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downX:F

    .line 160
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downY:F

    .line 161
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    .line 162
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    .line 163
    invoke-direct {p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->track(Landroid/view/MotionEvent;Z)V

    .line 164
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_4f

    .line 166
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 167
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->startDrag()V

    .line 169
    :cond_4f
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    return p1

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_24
        :pswitch_13
        :pswitch_24
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    .line 93
    sub-int/2addr p4, p2

    .line 94
    const/4 p1, 0x0

    move p2, p1

    :goto_3
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result p3

    if-ge p2, p3, :cond_1d

    .line 95
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 96
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result p5

    .line 97
    add-int v0, p5, p4

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p3, p5, p1, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 94
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 99
    :cond_1d
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->clampPage(I)I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    .line 100
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-nez p2, :cond_3a

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p2}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p2

    if-eqz p2, :cond_3a

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scrollTo(II)V

    .line 101
    :cond_3a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->notifyPosition()V

    .line 102
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 66
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 67
    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 68
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 69
    nop

    .line 70
    move v2, v0

    :goto_11
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_29

    .line 71
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 72
    invoke-virtual {v3, p2, v1}, Landroid/view/View;->measure(II)V

    .line 73
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 70
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 75
    :cond_29
    invoke-virtual {p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setMeasuredDimension(II)V

    .line 76
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 203
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_9

    return v1

    .line 204
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_8a

    .line 244
    return v2

    .line 239
    :pswitch_12
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-eqz p1, :cond_19

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->settle(F)V

    .line 240
    :cond_19
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    .line 241
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->endTracking()V

    .line 242
    return v2

    .line 217
    :pswitch_1f
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->track(Landroid/view/MotionEvent;Z)V

    .line 218
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-nez v0, :cond_36

    .line 219
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    if-eqz v0, :cond_2b

    return v1

    .line 220
    :cond_2b
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->classify(Landroid/view/MotionEvent;)V

    .line 221
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-nez v0, :cond_36

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    xor-int/2addr p1, v2

    return p1

    .line 223
    :cond_36
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->lastX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->drag(F)V

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->lastX:F

    .line 225
    return v2

    .line 227
    :pswitch_47
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    if-eqz p1, :cond_60

    .line 228
    nop

    .line 229
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_5d

    .line 230
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 231
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    .line 233
    :cond_5d
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->settle(F)V

    .line 235
    :cond_60
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->dragging:Z

    .line 236
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->endTracking()V

    .line 237
    return v2

    .line 207
    :pswitch_66
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->lastX:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downX:F

    .line 208
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->downY:F

    .line 209
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->vertical:Z

    .line 210
    invoke-direct {p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->track(Landroid/view/MotionEvent;Z)V

    .line 211
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_89

    .line 212
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 213
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->startDrag()V

    .line 215
    :cond_89
    return v2

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_66
        :pswitch_47
        :pswitch_1f
        :pswitch_12
    .end packed-switch
.end method

.method pageCount()I
    .registers 2

    .line 55
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    return v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 6

    .line 301
    const/16 v0, 0x1000

    const/4 v1, 0x1

    if-ne p1, v0, :cond_15

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_15

    .line 302
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    add-int/2addr p1, v1

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 303
    return v1

    .line 305
    :cond_15
    const/16 v0, 0x2000

    if-ne p1, v0, :cond_24

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    if-lez v0, :cond_24

    .line 306
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    sub-int/2addr p1, v1

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 307
    return v1

    .line 309
    :cond_24
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;

    .line 52
    return-void
.end method

.method setPage(IZ)V
    .registers 11

    .line 125
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->clampPage(I)I

    move-result p1

    .line 126
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->page:I

    .line 127
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_12

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageX(I)I

    move-result p1

    goto :goto_13

    :cond_12
    move p1, v1

    .line 128
    :goto_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 129
    :cond_20
    if-eqz p2, :cond_45

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getWidth()I

    move-result p2

    if-lez p2, :cond_45

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result p2

    if-eq p2, p1, :cond_45

    .line 130
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getScrollX()I

    move-result p2

    sub-int v5, p1, p2

    const/4 v6, 0x0

    const/16 v7, 0x104

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    .line 131
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->postInvalidateOnAnimation()V

    goto :goto_48

    .line 133
    :cond_45
    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->scrollTo(II)V

    .line 135
    :goto_48
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->notifyPosition()V

    .line 136
    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .registers 3

    .line 149
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method
