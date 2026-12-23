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


# instance fields
.field private columns:I

.field private names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 298
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;-><init>(Landroid/content/Context;)V

    .line 294
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->names:Ljava/util/List;

    .line 295
    const/4 p1, 0x5

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    .line 299
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 13

    .line 333
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildCount()I

    move-result p1

    .line 334
    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingRight()I

    move-result p2

    sub-int/2addr p4, p2

    .line 335
    int-to-float p2, p4

    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    int-to-float p3, p3

    div-float/2addr p2, p3

    .line 336
    const/high16 p3, 0x41200000    # 10.0f

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->px(F)I

    move-result p3

    .line 337
    nop

    .line 338
    const/4 p4, 0x0

    move p5, p4

    move v0, p5

    :goto_1e
    if-ge p5, p1, :cond_2f

    invoke-virtual {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 p5, p5, 0x1

    goto :goto_1e

    .line 339
    :cond_2f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getLayoutDirection()I

    move-result p5

    const/4 v1, 0x1

    if-ne p5, v1, :cond_38

    move p5, v1

    goto :goto_39

    :cond_38
    move p5, p4

    .line 340
    :goto_39
    nop

    :goto_3a
    if-ge p4, p1, :cond_7e

    .line 341
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 342
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    rem-int v3, p4, v3

    .line 343
    if-eqz p5, :cond_4b

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    sub-int/2addr v4, v1

    sub-int v3, v4, v3

    .line 344
    :cond_4b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingLeft()I

    move-result v4

    int-to-float v4, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v4, v3

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float v3, p2, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    add-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 345
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingTop()I

    move-result v4

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    div-int v5, p4, v5

    add-int v6, v0, p3

    mul-int/2addr v5, v6

    add-int/2addr v4, v5

    .line 346
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/view/View;->layout(IIII)V

    .line 340
    add-int/lit8 p4, p4, 0x1

    goto :goto_3a

    .line 348
    :cond_7e
    return-void
.end method

.method protected onMeasure(II)V
    .registers 12

    .line 308
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 309
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildCount()I

    move-result p2

    .line 310
    nop

    .line 312
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->names:Ljava/util/List;

    .line 313
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingLeft()I

    move-result v2

    sub-int v2, p1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    .line 312
    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->tray(Landroid/content/Context;Ljava/util/List;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;

    move-result-object v0

    .line 314
    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->columns:I

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    .line 315
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_25
    if-ge v2, p2, :cond_57

    .line 316
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 317
    instance-of v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    if-eqz v5, :cond_41

    .line 318
    move-object v5, v4

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    .line 319
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->sizeOf(Ljava/lang/CharSequence;)F

    move-result v6

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->size:F

    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->width:I

    invoke-virtual {v5, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fitTrayName(FFI)V

    .line 321
    :cond_41
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 322
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 321
    invoke-virtual {v4, v5, v6}, Landroid/view/View;->measure(II)V

    .line 323
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 315
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 325
    :cond_57
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    add-int/2addr p2, v0

    add-int/lit8 p2, p2, -0x1

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->columns:I

    div-int/2addr p2, v0

    .line 326
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->px(F)I

    move-result v0

    .line 327
    if-nez p2, :cond_68

    goto :goto_77

    .line 328
    :cond_68
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->getPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/2addr v3, p2

    add-int/2addr v1, v3

    add-int/lit8 p2, p2, -0x1

    mul-int/2addr p2, v0

    add-int/2addr v1, p2

    .line 327
    :goto_77
    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setMeasuredDimension(II)V

    .line 329
    return-void
.end method

.method setNames(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->names:Ljava/util/List;

    .line 303
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->requestLayout()V

    .line 304
    return-void
.end method
