.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "WideBox"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 89
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;-><init>(Landroid/content/Context;)V

    .line 90
    return-void
.end method


# virtual methods
.method gap()I
    .registers 2

    .line 103
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v0

    return v0
.end method

.method junctionCentre(I)[F
    .registers 9

    .line 94
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getWidth()I

    move-result v0

    .line 95
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v1

    sub-int v1, v0, v1

    const/4 v2, 0x2

    div-int/2addr v1, v2

    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 96
    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v1, v4

    .line 97
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getLayoutDirection()I

    move-result v4

    const/4 v6, 0x0

    if-ne v4, v3, :cond_24

    move v4, v3

    goto :goto_25

    :cond_24
    move v4, v6

    .line 98
    :goto_25
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->rowAbove(I)I

    move-result p1

    .line 99
    if-eqz v4, :cond_2e

    int-to-float v0, v0

    sub-float v1, v0, v1

    :cond_2e
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v4

    mul-int/2addr v0, v4

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v4

    mul-int/2addr p1, v4

    add-int/2addr v0, p1

    int-to-float p1, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    add-float/2addr p1, v0

    new-array v0, v2, [F

    aput v1, v0, v6

    aput p1, v0, v3

    return-object v0
.end method

.method protected onLayout(ZIIII)V
    .registers 14

    .line 140
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildCount()I

    move-result p1

    .line 141
    const/4 p3, 0x0

    const/4 p5, 0x1

    if-ne p1, p5, :cond_1d

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v0, :cond_1d

    .line 142
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result p2

    invoke-virtual {p1, p3, p3, p4, p2}, Landroid/view/View;->layout(IIII)V

    .line 143
    return-void

    .line 145
    :cond_1d
    sub-int/2addr p4, p2

    .line 146
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result p2

    sub-int/2addr p4, p2

    div-int/lit8 p4, p4, 0x2

    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 147
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getLayoutDirection()I

    move-result p4

    if-ne p4, p5, :cond_31

    move p4, p5

    goto :goto_32

    :cond_31
    move p4, p3

    .line 148
    :goto_32
    const/high16 v0, 0x42380000    # 46.0f

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v0

    .line 149
    nop

    .line 150
    move v1, p3

    move v2, v1

    :goto_3b
    if-ge v1, p1, :cond_8f

    .line 151
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 152
    instance-of v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    if-eqz v4, :cond_68

    .line 153
    move-object v4, v3

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->slot:I

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->junctionCentre(I)[F

    move-result-object v4

    .line 154
    aget v5, v4, p3

    int-to-float v6, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    aget v4, v4, p5

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 155
    add-int v6, v5, v0

    add-int v7, v4, v0

    invoke-virtual {v3, v5, v4, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 156
    goto :goto_8c

    .line 158
    :cond_68
    rem-int/lit8 v4, v2, 0x2

    if-eqz p4, :cond_6e

    rsub-int/lit8 v4, v4, 0x1

    .line 159
    :cond_6e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v5

    add-int/2addr v5, p2

    mul-int/2addr v4, v5

    .line 160
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v7

    add-int/2addr v6, v7

    mul-int/2addr v5, v6

    .line 161
    add-int v6, v4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 162
    add-int/lit8 v2, v2, 0x1

    .line 150
    :goto_8c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 164
    :cond_8f
    return-void
.end method

.method protected onMeasure(II)V
    .registers 13

    .line 112
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 113
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildCount()I

    move-result p2

    .line 114
    const/4 v0, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x1

    if-ne p2, v2, :cond_31

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v3, :cond_31

    .line 115
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 116
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v2

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 115
    invoke-virtual {p2, v0, v1}, Landroid/view/View;->measure(II)V

    .line 117
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->setMeasuredDimension(II)V

    .line 118
    return-void

    .line 120
    :cond_31
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v3

    sub-int v3, p1, v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 121
    const/high16 v4, 0x42380000    # 46.0f

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v4

    .line 122
    nop

    .line 123
    move v5, v0

    move v6, v5

    :goto_46
    if-ge v5, p2, :cond_70

    .line 124
    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 125
    instance-of v8, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    if-eqz v8, :cond_5c

    .line 126
    invoke-static {v4, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 127
    invoke-static {v4, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 126
    invoke-virtual {v7, v8, v9}, Landroid/view/View;->measure(II)V

    goto :goto_6d

    .line 129
    :cond_5c
    add-int/lit8 v6, v6, 0x1

    .line 130
    invoke-static {v3, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 131
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v9

    invoke-static {v9, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 130
    invoke-virtual {v7, v8, v9}, Landroid/view/View;->measure(II)V

    .line 123
    :goto_6d
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 134
    :cond_70
    add-int/2addr v6, v2

    div-int/lit8 v6, v6, 0x2

    .line 135
    if-nez v6, :cond_76

    goto :goto_83

    :cond_76
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result p2

    mul-int/2addr p2, v6

    sub-int/2addr v6, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v0

    mul-int/2addr v6, v0

    add-int v0, p2, v6

    :goto_83
    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->setMeasuredDimension(II)V

    .line 136
    return-void
.end method

.method rowHeight()I
    .registers 2

    .line 107
    const/high16 v0, 0x42500000    # 52.0f

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v0

    return v0
.end method
