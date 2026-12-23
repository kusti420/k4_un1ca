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

    .line 147
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildCount()I

    move-result p1

    .line 148
    const/4 p3, 0x0

    const/4 p5, 0x1

    if-ne p1, p5, :cond_1d

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v0, :cond_1d

    .line 149
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result p2

    invoke-virtual {p1, p3, p3, p4, p2}, Landroid/view/View;->layout(IIII)V

    .line 150
    return-void

    .line 152
    :cond_1d
    sub-int/2addr p4, p2

    .line 153
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result p2

    sub-int/2addr p4, p2

    div-int/lit8 p4, p4, 0x2

    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 154
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getLayoutDirection()I

    move-result p4

    if-ne p4, p5, :cond_31

    move p4, p5

    goto :goto_32

    :cond_31
    move p4, p3

    .line 155
    :goto_32
    const/high16 v0, 0x42380000    # 46.0f

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v0

    .line 156
    nop

    .line 157
    move v1, p3

    move v2, v1

    :goto_3b
    if-ge v1, p1, :cond_8f

    .line 158
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 159
    instance-of v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    if-eqz v4, :cond_68

    .line 160
    move-object v4, v3

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->slot:I

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->junctionCentre(I)[F

    move-result-object v4

    .line 161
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

    .line 162
    add-int v6, v5, v0

    add-int v7, v4, v0

    invoke-virtual {v3, v5, v4, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 163
    goto :goto_8c

    .line 165
    :cond_68
    rem-int/lit8 v4, v2, 0x2

    if-eqz p4, :cond_6e

    rsub-int/lit8 v4, v4, 0x1

    .line 166
    :cond_6e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v5

    add-int/2addr v5, p2

    mul-int/2addr v4, v5

    .line 167
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v7

    add-int/2addr v6, v7

    mul-int/2addr v5, v6

    .line 168
    add-int v6, v4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 169
    add-int/lit8 v2, v2, 0x1

    .line 157
    :goto_8c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 171
    :cond_8f
    return-void
.end method

.method protected onMeasure(II)V
    .registers 19

    .line 112
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 113
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildCount()I

    move-result v2

    .line 114
    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v5, :cond_33

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    instance-of v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v6, :cond_33

    .line 115
    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 116
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v5

    invoke-static {v5, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 115
    invoke-virtual {v2, v4, v3}, Landroid/view/View;->measure(II)V

    .line 117
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->setMeasuredDimension(II)V

    .line 118
    return-void

    .line 120
    :cond_33
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v6

    sub-int v6, v1, v6

    const/4 v7, 0x2

    div-int/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 121
    const/high16 v8, 0x42380000    # 46.0f

    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->px(F)I

    move-result v8

    .line 122
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 123
    move v10, v4

    :goto_4b
    if-ge v10, v2, :cond_61

    .line 124
    invoke-virtual {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    .line 125
    instance-of v12, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    if-eqz v12, :cond_5e

    check-cast v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_5e
    add-int/lit8 v10, v10, 0x1

    goto :goto_4b

    .line 127
    :cond_61
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v9, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->wide(Landroid/content/Context;Ljava/util/List;I)[F

    move-result-object v9

    .line 128
    nop

    .line 129
    move v10, v4

    move v11, v10

    :goto_6c
    if-ge v10, v2, :cond_af

    .line 130
    invoke-virtual {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 131
    instance-of v13, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    if-eqz v13, :cond_84

    .line 132
    invoke-static {v8, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    .line 133
    invoke-static {v8, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v14

    .line 132
    invoke-virtual {v12, v13, v14}, Landroid/view/View;->measure(II)V

    move/from16 p1, v5

    goto :goto_aa

    .line 135
    :cond_84
    add-int/lit8 v11, v11, 0x1

    .line 136
    instance-of v13, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    if-eqz v13, :cond_99

    move-object v13, v12

    check-cast v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    aget v14, v9, v4

    aget v15, v9, v5

    move/from16 p1, v5

    aget v5, v9, v7

    invoke-virtual {v13, v14, v4, v15, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fitName(FIFF)V

    goto :goto_9b

    :cond_99
    move/from16 p1, v5

    .line 137
    :goto_9b
    invoke-static {v6, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 138
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v13

    invoke-static {v13, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    .line 137
    invoke-virtual {v12, v5, v13}, Landroid/view/View;->measure(II)V

    .line 129
    :goto_aa
    add-int/lit8 v10, v10, 0x1

    move/from16 v5, p1

    goto :goto_6c

    .line 141
    :cond_af
    move/from16 p1, v5

    add-int/lit8 v11, v11, 0x1

    div-int/2addr v11, v7

    .line 142
    if-nez v11, :cond_b7

    goto :goto_c5

    :cond_b7
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v2

    mul-int/2addr v2, v11

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v3

    mul-int/2addr v11, v3

    add-int v4, v2, v11

    :goto_c5
    invoke-virtual {v0, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->setMeasuredDimension(II)V

    .line 143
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
