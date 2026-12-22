.class final Lcom/android/systemui/recents/slim/SlimCardView$Thumb;
.super Landroid/view/View;
.source "SlimCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Thumb"
.end annotation


# instance fields
.field mBitmap:Landroid/graphics/Bitmap;

.field private final mDst:Landroid/graphics/Rect;

.field private final mPaint:Landroid/graphics/Paint;

.field private final mSrc:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 606
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 602
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mPaint:Landroid/graphics/Paint;

    .line 603
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mSrc:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mDst:Landroid/graphics/Rect;

    .line 607
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 618
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    .line 619
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_62

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lez v1, :cond_62

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getWidth()I

    move-result v1

    if-lez v1, :cond_62

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1d

    goto :goto_62

    .line 621
    :cond_1d
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_2c

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-nez v1, :cond_2c

    return-void

    .line 622
    :cond_2c
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/android/systemui/recents/slim/SlimLogic;->thumbSource(IIII)[I

    move-result-object v1

    .line 623
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mSrc:Landroid/graphics/Rect;

    const/4 v3, 0x0

    aget v4, v1, v3

    const/4 v5, 0x1

    aget v1, v1, v5

    invoke-virtual {v2, v3, v3, v4, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 624
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mDst:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->getHeight()I

    move-result v4

    invoke-virtual {v1, v3, v3, v2, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 625
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mSrc:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mDst:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_61
    .catchall {:try_start_0 .. :try_end_61} :catchall_63

    .line 628
    goto :goto_67

    .line 619
    :cond_62
    :goto_62
    return-void

    .line 626
    :catchall_63
    move-exception p1

    .line 627
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    .line 629
    :goto_67
    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 611
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 612
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->thumbHeight(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->setMeasuredDimension(II)V

    .line 613
    return-void
.end method
