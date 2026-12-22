.class final Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;
.super Landroid/widget/ScrollView;
.source "SlimSidebar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimSidebar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SnapScrollView"
.end annotation


# instance fields
.field private mSnap:Z

.field private final mSnapRunnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimSidebar;


# direct methods
.method static bridge synthetic -$$Nest$fputmSnap(Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnap:Z

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/recents/slim/SlimSidebar;Landroid/content/Context;)V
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

    .line 289
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    .line 290
    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 281
    new-instance p1, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    .line 291
    return-void
.end method

.method private cancelSnap()V
    .registers 2

    .line 303
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnap:Z

    .line 304
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 305
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 310
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_9

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->cancelSnap()V

    .line 311
    :cond_9
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 316
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->cancelSnap()V

    .line 317
    invoke-super {p0}, Landroid/widget/ScrollView;->onDetachedFromWindow()V

    .line 318
    return-void
.end method

.method protected onScrollChanged(IIII)V
    .registers 5

    .line 295
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    .line 296
    sub-int/2addr p4, p2

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 p2, 0x1

    if-gt p1, p2, :cond_1b

    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnap:Z

    if-eqz p1, :cond_1b

    .line 297
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 298
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    const-wide/16 p2, 0x64

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 300
    :cond_1b
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 322
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 323
    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    const/4 v2, 0x3

    if-ne v0, v2, :cond_18

    .line 324
    :cond_a
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnap:Z

    .line 325
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 326
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->mSnapRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 328
    :cond_18
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
