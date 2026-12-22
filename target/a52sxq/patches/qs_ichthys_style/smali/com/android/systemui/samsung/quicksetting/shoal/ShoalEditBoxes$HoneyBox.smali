.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HoneyBox"
.end annotation


# instance fields
.field geometry:[I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 173
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;-><init>(Landroid/content/Context;)V

    .line 174
    return-void
.end method


# virtual methods
.method cellLeft(I)F
    .registers 6

    .line 221
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 222
    if-eqz v0, :cond_2c

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 v1, p1, 0x3

    array-length v2, v0

    if-lt v1, v2, :cond_c

    goto :goto_2c

    .line 223
    :cond_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_15

    goto :goto_16

    :cond_15
    move v3, v2

    .line 224
    :goto_16
    if-eqz v3, :cond_26

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getWidth()I

    move-result v1

    add-int/lit8 p1, p1, 0x2

    aget p1, v0, p1

    sub-int/2addr v1, p1

    aget p1, v0, v2

    sub-int/2addr v1, p1

    int-to-float p1, v1

    goto :goto_2b

    :cond_26
    add-int/lit8 p1, p1, 0x2

    aget p1, v0, p1

    int-to-float p1, p1

    :goto_2b
    return p1

    .line 222
    :cond_2c
    :goto_2c
    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1
.end method

.method cellTop(I)F
    .registers 4

    .line 228
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 229
    if-eqz v0, :cond_10

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x3

    array-length v1, v0

    if-lt p1, v1, :cond_c

    goto :goto_10

    :cond_c
    aget p1, v0, p1

    int-to-float p1, p1

    goto :goto_12

    :cond_10
    :goto_10
    const/high16 p1, 0x7fc00000    # Float.NaN

    :goto_12
    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 13

    .line 202
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildCount()I

    move-result p1

    .line 203
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1a

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v2, :cond_1a

    .line 204
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    invoke-virtual {p1, v0, v0, p4, p5}, Landroid/view/View;->layout(IIII)V

    .line 205
    return-void

    .line 207
    :cond_1a
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 208
    if-nez p3, :cond_1f

    return-void

    .line 209
    :cond_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getLayoutDirection()I

    move-result p5

    if-ne p5, v1, :cond_26

    goto :goto_27

    :cond_26
    move v1, v0

    .line 210
    :goto_27
    sub-int/2addr p4, p2

    .line 211
    move p2, v0

    :goto_29
    if-ge p2, p1, :cond_55

    .line 212
    mul-int/lit8 p5, p2, 0x2

    add-int/lit8 p5, p5, 0x2

    .line 213
    add-int/lit8 v2, p5, 0x1

    array-length v3, p3

    if-lt v2, v3, :cond_35

    goto :goto_55

    .line 214
    :cond_35
    if-eqz v1, :cond_3f

    aget p5, p3, p5

    sub-int p5, p4, p5

    aget v3, p3, v0

    sub-int/2addr p5, v3

    goto :goto_41

    :cond_3f
    aget p5, p3, p5

    .line 215
    :goto_41
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    aget v4, p3, v2

    aget v5, p3, v0

    add-int/2addr v5, p5

    aget v2, p3, v2

    aget v6, p3, v0

    add-int/2addr v2, v6

    invoke-virtual {v3, p5, v4, v5, v2}, Landroid/view/View;->layout(IIII)V

    .line 211
    add-int/lit8 p2, p2, 0x1

    goto :goto_29

    .line 217
    :cond_55
    :goto_55
    return-void
.end method

.method protected onMeasure(II)V
    .registers 12

    .line 178
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 179
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildCount()I

    move-result v1

    .line 180
    const/4 p1, 0x0

    const/high16 p2, 0x42400000    # 48.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v1, v8, :cond_32

    invoke-virtual {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v0, :cond_32

    .line 181
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 182
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->px(F)I

    move-result p1

    .line 183
    invoke-virtual {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-static {v2, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 184
    invoke-static {p1, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 183
    invoke-virtual {p2, v0, v1}, Landroid/view/View;->measure(II)V

    .line 185
    invoke-virtual {p0, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->setMeasuredDimension(II)V

    .line 186
    return-void

    .line 188
    :cond_32
    if-nez v1, :cond_3a

    .line 189
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 190
    invoke-virtual {p0, v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->setMeasuredDimension(II)V

    .line 191
    return-void

    .line 193
    :cond_3a
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object v0

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->density:F

    mul-float v3, p1, p2

    .line 194
    const/high16 p1, 0x41000000    # 8.0f

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->px(F)I

    move-result v4

    const/high16 p1, 0x40d00000    # 6.5f

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->density:F

    mul-float v5, p2, p1

    .line 193
    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycomb([[IIIFIF)[I

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    .line 195
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    aget p1, p1, v7

    invoke-static {p1, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 196
    nop

    :goto_5d
    if-ge v7, v1, :cond_69

    invoke-virtual {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1, p1}, Landroid/view/View;->measure(II)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5d

    .line 197
    :cond_69
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    aget p1, p1, v8

    invoke-virtual {p0, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->setMeasuredDimension(II)V

    .line 198
    return-void
.end method

.method positions()I
    .registers 2

    .line 233
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_d

    :cond_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x2

    div-int/lit8 v0, v0, 0x2

    :goto_d
    return v0
.end method
