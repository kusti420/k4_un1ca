.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TrayGrid"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 287
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;-><init>(Landroid/content/Context;)V

    .line 288
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 12

    .line 309
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildCount()I

    move-result p1

    .line 310
    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingRight()I

    move-result p2

    sub-int/2addr p4, p2

    .line 311
    int-to-float p2, p4

    const/high16 p3, 0x40a00000    # 5.0f

    div-float/2addr p2, p3

    .line 312
    const/high16 p3, 0x41200000    # 10.0f

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->px(F)I

    move-result p3

    .line 313
    nop

    .line 314
    const/4 p4, 0x0

    move p5, p4

    move v0, p5

    :goto_1d
    if-ge p5, p1, :cond_2e

    invoke-virtual {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 p5, p5, 0x1

    goto :goto_1d

    .line 315
    :cond_2e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getLayoutDirection()I

    move-result p5

    const/4 v1, 0x1

    if-ne p5, v1, :cond_36

    goto :goto_37

    :cond_36
    move v1, p4

    .line 316
    :goto_37
    nop

    :goto_38
    if-ge p4, p1, :cond_75

    .line 317
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 318
    rem-int/lit8 v2, p4, 0x5

    .line 319
    if-eqz v1, :cond_44

    rsub-int/lit8 v2, v2, 0x4

    .line 320
    :cond_44
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingLeft()I

    move-result v3

    int-to-float v3, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v3, v2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float v2, p2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 321
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingTop()I

    move-result v3

    div-int/lit8 v4, p4, 0x5

    add-int v5, v0, p3

    mul-int/2addr v4, v5

    add-int/2addr v3, v4

    .line 322
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {p5, v2, v3, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 316
    add-int/lit8 p4, p4, 0x1

    goto :goto_38

    .line 324
    :cond_75
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    .line 292
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 293
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildCount()I

    move-result p2

    .line 294
    nop

    .line 295
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_c
    if-ge v1, p2, :cond_28

    .line 296
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 297
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 298
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 297
    invoke-virtual {v3, v4, v5}, Landroid/view/View;->measure(II)V

    .line 299
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 295
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 301
    :cond_28
    add-int/lit8 p2, p2, 0x5

    add-int/lit8 p2, p2, -0x1

    div-int/lit8 p2, p2, 0x5

    .line 302
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->px(F)I

    move-result v1

    .line 303
    if-nez p2, :cond_37

    goto :goto_46

    .line 304
    :cond_37
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingBottom()I

    move-result v3

    add-int/2addr v0, v3

    mul-int/2addr v2, p2

    add-int/2addr v0, v2

    add-int/lit8 p2, p2, -0x1

    mul-int/2addr p2, v1

    add-int/2addr v0, p2

    .line 303
    :goto_46
    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setMeasuredDimension(II)V

    .line 305
    return-void
.end method
