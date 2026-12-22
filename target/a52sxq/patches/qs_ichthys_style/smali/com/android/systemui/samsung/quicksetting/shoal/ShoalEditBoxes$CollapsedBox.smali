.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CollapsedBox"
.end annotation


# instance fields
.field private cellWidth:F

.field private circle:I

.field columns:I

.field pitch:F

.field rowPitch:I

.field spacing:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 249
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;-><init>(Landroid/content/Context;)V

    .line 242
    const/4 p1, 0x7

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->columns:I

    .line 250
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 10

    .line 272
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->columns:I

    const/4 p3, 0x1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 273
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->getLayoutDirection()I

    move-result p5

    const/4 v0, 0x0

    if-ne p5, p3, :cond_f

    goto :goto_10

    :cond_f
    move p3, v0

    .line 274
    :goto_10
    sub-int/2addr p4, p2

    .line 275
    nop

    :goto_12
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->getChildCount()I

    move-result p2

    if-ge v0, p2, :cond_48

    .line 276
    rem-int p2, v0, p1

    int-to-float p2, p2

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->pitch:F

    mul-float/2addr p2, p5

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->cellWidth:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    int-to-float v1, v1

    sub-float/2addr p5, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p5, v1

    add-float/2addr p2, p5

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 277
    if-eqz p3, :cond_33

    sub-int p2, p4, p2

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    sub-int/2addr p2, p5

    .line 278
    :cond_33
    div-int p5, v0, p1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->rowPitch:I

    mul-int/2addr p5, v1

    .line 279
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    add-int/2addr v2, p2

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    add-int/2addr v3, p5

    invoke-virtual {v1, p2, p5, v2, v3}, Landroid/view/View;->layout(IIII)V

    .line 275
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 281
    :cond_48
    return-void
.end method

.method protected onMeasure(II)V
    .registers 10

    .line 254
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 255
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->columns:I

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 256
    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->px(F)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->spacing:I

    .line 257
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->spacing:I

    add-int/lit8 v2, p2, -0x1

    mul-int/2addr v1, v2

    sub-int v1, p1, v1

    int-to-float v1, v1

    int-to-float v2, p2

    div-float/2addr v1, v2

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->cellWidth:F

    .line 258
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->cellWidth:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->spacing:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->pitch:F

    .line 259
    const/high16 v1, 0x42200000    # 40.0f

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->px(F)I

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->pitch:F

    const/high16 v3, 0x40c00000    # 6.0f

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->density:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    .line 261
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->px(F)I

    move-result v1

    .line 262
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->rowPitch:I

    .line 263
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->getChildCount()I

    move-result v3

    .line 264
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->circle:I

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 265
    move v5, v2

    :goto_59
    if-ge v5, v3, :cond_65

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v4, v4}, Landroid/view/View;->measure(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    .line 266
    :cond_65
    add-int/2addr v3, p2

    sub-int/2addr v3, v0

    div-int/2addr v3, p2

    .line 267
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->rowPitch:I

    mul-int/2addr v3, p2

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->setMeasuredDimension(II)V

    .line 268
    return-void
.end method
