.class final Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;
.super Landroid/widget/ScrollView;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ListScroll"
.end annotation


# instance fields
.field private mArmed:Z

.field private mCanceled:Z

.field private mFromBottom:I

.field private final mPinch:Landroid/view/ScaleGestureDetector;

.field private mPinching:Z

.field private mScale:F

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method static bridge synthetic -$$Nest$fgetmArmed(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mArmed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCanceled(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mCanceled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mScale:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmArmed(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mArmed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;F)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mScale:F

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/Context;)V
    .registers 4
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

    .line 2019
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    .line 2020
    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2015
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mScale:F

    .line 2021
    new-instance p1, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)V

    invoke-direct {p1, p2, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinch:Landroid/view/ScaleGestureDetector;

    .line 2037
    return-void
.end method

.method private contentHeight()I
    .registers 3

    .line 2098
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_f

    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    :cond_f
    return v1
.end method

.method private finishPinch(Z)V
    .registers 4

    .line 2081
    const/4 v0, 0x0

    if-eqz p1, :cond_9

    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mArmed:Z

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    move p1, v0

    .line 2082
    :goto_a
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    .line 2083
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mScale:F

    .line 2084
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mArmed:Z

    .line 2085
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mpinchEnded(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 2086
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 2042
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmScroll(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    move-result-object v1

    if-ne v1, p0, :cond_8f

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v1

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmAdded(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v1

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmRestricted(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v1

    if-eqz v1, :cond_23

    goto/16 :goto_8f

    .line 2043
    :cond_23
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 2044
    if-nez v1, :cond_32

    .line 2045
    iget-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    if-eqz v2, :cond_30

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->finishPinch(Z)V

    .line 2046
    :cond_30
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mCanceled:Z

    .line 2048
    :cond_32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v2

    and-int/lit8 v2, v2, 0x20

    const/4 v3, 0x1

    if-eqz v2, :cond_49

    .line 2049
    iput-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mCanceled:Z

    .line 2052
    iget-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    if-eqz v2, :cond_49

    const/4 v2, 0x6

    if-ne v1, v2, :cond_49

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mpinchEnded(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 2054
    :cond_49
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmUserScrolled(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 2055
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2058
    iget-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    const/4 v4, 0x3

    if-eqz v2, :cond_69

    if-eq v1, v3, :cond_5c

    if-ne v1, v4, :cond_69

    .line 2059
    :cond_5c
    if-ne v1, v3, :cond_64

    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mCanceled:Z

    if-nez p1, :cond_64

    move p1, v3

    goto :goto_65

    :cond_64
    move p1, v0

    :goto_65
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->finishPinch(Z)V

    .line 2060
    return v3

    .line 2062
    :cond_69
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    if-eqz v1, :cond_85

    .line 2063
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    if-nez v1, :cond_84

    .line 2064
    iput-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    .line 2065
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 2066
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->setAction(I)V

    .line 2067
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2068
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 2070
    :cond_84
    return v3

    .line 2072
    :cond_85
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mPinching:Z

    if-eqz v1, :cond_8a

    return v3

    .line 2073
    :cond_8a
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_8e
    .catchall {:try_start_1 .. :try_end_8e} :catchall_90

    return p1

    .line 2042
    :cond_8f
    :goto_8f
    return v0

    .line 2074
    :catchall_90
    move-exception p1

    .line 2075
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2076
    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    .line 2107
    invoke-super/range {p0 .. p5}, Landroid/widget/ScrollView;->onLayout(ZIIII)V

    move-object p1, p0

    .line 2109
    :try_start_4
    iget-object p2, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmUserScrolled(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result p2

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->contentHeight()I

    move-result p3

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getHeight()I

    move-result p4

    iget p5, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mFromBottom:I

    invoke-static {p2, p3, p4, p5}, Lcom/android/systemui/recents/slim/SlimLogic;->anchoredScroll(ZIII)I

    move-result p2

    .line 2110
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getScrollY()I

    move-result p3

    const/4 p4, 0x0

    if-eq p2, p3, :cond_22

    invoke-virtual {p0, p4, p2}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->scrollTo(II)V

    .line 2111
    :cond_22
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->contentHeight()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getHeight()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-static {p4, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getScrollY()I

    move-result p3

    sub-int/2addr p2, p3

    iput p2, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mFromBottom:I
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_37

    .line 2114
    goto :goto_3e

    .line 2112
    :catchall_37
    move-exception v0

    move-object p2, v0

    .line 2113
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2115
    :goto_3e
    return-void
.end method

.method protected onScrollChanged(IIII)V
    .registers 5

    .line 2119
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    .line 2120
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->contentHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->getHeight()I

    move-result p3

    sub-int/2addr p1, p3

    const/4 p3, 0x0

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mFromBottom:I

    .line 2121
    return-void
.end method

.method resetAnchor()V
    .registers 3

    .line 2092
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmUserScrolled(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 2093
    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->mFromBottom:I

    .line 2094
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->requestLayout()V

    .line 2095
    return-void
.end method
