.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;
.super Landroid/widget/LinearLayout;
.source "ShoalColumn.java"


# instance fields
.field private dock:Landroid/view/View;

.field private dockInRow:Z

.field private footer:Landroid/view/View;

.field private header:Landroid/view/View;

.field private main:Landroid/view/View;

.field private side:I

.field private slider:Landroid/view/View;

.field private sliderLow:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 25
    return-void
.end method

.method private static exactly(I)I
    .registers 2

    .line 120
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0
.end method

.method private footerBeside(Z)V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->beside:Z

    if-eq v0, p1, :cond_19

    .line 114
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    iput-boolean p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->beside:Z

    .line 115
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 117
    :cond_19
    return-void
.end method

.method private static free()I
    .registers 1

    .line 124
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    return v0
.end method

.method private inSide(Landroid/view/View;)Z
    .registers 3

    .line 128
    if-eqz p1, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private layoutRow(II)V
    .registers 9

    .line 81
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    .line 82
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v2

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v3

    sub-int/2addr p1, v3

    .line 83
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    if-eqz v3, :cond_2c

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_2c

    .line 84
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-static {v3, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 85
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 87
    :cond_2c
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    invoke-static {v3, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 88
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v2

    sub-int/2addr p2, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr p2, v2

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dockPlace(I)[I

    move-result-object v2

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 89
    invoke-static {v0, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 90
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getLayoutDirection()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_57

    sub-int/2addr p1, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int v2, p1, v2

    :cond_57
    add-int/2addr v1, v2

    .line 91
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->centreY()I

    move-result p1

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sub-int/2addr p2, p1

    .line 90
    invoke-static {v3, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 92
    return-void
.end method

.method private measureRow(II)V
    .registers 10

    .line 68
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 69
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v1

    sub-int v1, p2, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 70
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    filled-new-array {v2, v3}, [Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    :goto_27
    const/4 v4, 0x2

    if-ge v3, v4, :cond_4a

    aget-object v4, v2, v3

    .line 71
    if-eqz v4, :cond_47

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_37

    goto :goto_47

    .line 72
    :cond_37
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v5

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->free()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/view/View;->measure(II)V

    .line 73
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    sub-int/2addr v1, v4

    .line 70
    :cond_47
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    .line 75
    :cond_4a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dockPlace(I)[I

    move-result-object v3

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/view/View;->measure(II)V

    .line 76
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v0

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Landroid/view/View;->measure(II)V

    .line 77
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setMeasuredDimension(II)V

    .line 78
    return-void
.end method

.method private static place(Landroid/view/View;II)V
    .registers 5

    .line 193
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 194
    return-void
.end method

.method private rowHasDock()Z
    .registers 3

    .line 59
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dockInRow:Z

    if-eqz v0, :cond_18

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    if-gtz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inSide(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 60
    :goto_19
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    instance-of v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->withDock:Z

    if-eq v1, v0, :cond_32

    .line 61
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    iput-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->withDock:Z

    .line 62
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    .line 64
    :cond_32
    return v0
.end method

.method static sliderParams(IZ)Landroid/view/ViewGroup$LayoutParams;
    .registers 5

    .line 202
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 204
    if-eqz p1, :cond_c

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_e

    :cond_c
    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 205
    :goto_e
    return-object v0
.end method

.method private static width(Landroid/view/View;I)I
    .registers 3

    .line 132
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 133
    iget v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr p1, v0

    iget p0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr p1, p0

    return p1
.end method


# virtual methods
.method dockInRow()Z
    .registers 2

    .line 48
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dockInRow:Z

    return v0
.end method

.method inset()I
    .registers 3

    .line 96
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    .line 158
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->rowHasDock()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 159
    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    invoke-direct {p0, p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->layoutRow(II)V

    .line 160
    return-void

    .line 162
    :cond_c
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    if-gtz v0, :cond_14

    .line 163
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 164
    return-void

    .line 166
    :cond_14
    move-object p1, p0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    .line 167
    :goto_1e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result p2

    sub-int/2addr p4, p2

    .line 168
    if-eqz v1, :cond_2e

    iget p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    sub-int/2addr p4, p2

    goto :goto_2f

    :cond_2e
    move p4, v0

    .line 169
    :goto_2f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result p2

    sub-int/2addr p5, p3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p5, p3

    .line 170
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    if-eqz v1, :cond_3e

    goto :goto_41

    :cond_3e
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    add-int/2addr v0, v1

    :goto_41
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inset()I

    move-result v1

    add-int/2addr v1, p2

    invoke-static {p3, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 171
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    const/16 v0, 0x8

    if-eqz p3, :cond_63

    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-eq p3, v0, :cond_63

    .line 172
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-static {p3, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 173
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    add-int/2addr p2, p3

    .line 175
    :cond_63
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-eq p3, v0, :cond_77

    .line 176
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    sub-int/2addr p5, p3

    .line 177
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    invoke-static {p3, p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 179
    :cond_77
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inSide(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_9c

    .line 180
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 181
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget v1, p3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v0, v1

    sub-int/2addr p5, v0

    .line 182
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    iget v1, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, p4

    invoke-static {v0, v1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 183
    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr p5, p3

    .line 185
    :cond_9c
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inSide(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_c6

    .line 186
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 187
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sliderLow:Z

    if-eqz v0, :cond_bb

    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sub-int/2addr p5, p2

    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    sub-int/2addr p5, p2

    goto :goto_be

    :cond_bb
    iget p5, p3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr p5, p2

    .line 188
    :goto_be
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p4, p2

    invoke-static {p1, p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->place(Landroid/view/View;II)V

    .line 190
    :cond_c6
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 138
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->rowHasDock()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 139
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->measureRow(II)V

    .line 140
    return-void

    .line 142
    :cond_a
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    if-gtz v0, :cond_12

    .line 143
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 144
    return-void

    .line 146
    :cond_12
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 147
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v0

    sub-int v0, p2, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 148
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footerBeside(Z)V

    .line 149
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sideFixed(I)I

    .line 150
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inSide(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_4b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->width(Landroid/view/View;I)I

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v2

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->free()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    .line 151
    :cond_4b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inSide(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_70

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->width(Landroid/view/View;I)I

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    .line 152
    :cond_70
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v2

    sub-int v2, p1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inset()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/view/View;->measure(II)V

    .line 153
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setMeasuredDimension(II)V

    .line 154
    return-void
.end method

.method parts(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 6

    .line 32
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    .line 33
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->slider:Landroid/view/View;

    .line 34
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    .line 35
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dock:Landroid/view/View;

    .line 36
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    .line 37
    return-void
.end method

.method setDockInRow(Z)V
    .registers 3

    .line 52
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dockInRow:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 53
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dockInRow:Z

    .line 54
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->requestLayout()V

    .line 55
    return-void
.end method

.method setSide(IZ)V
    .registers 4

    .line 40
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    if-ne v0, p1, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sliderLow:Z

    if-ne v0, p2, :cond_9

    return-void

    .line 41
    :cond_9
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    .line 42
    if-lez p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footerBeside(Z)V

    .line 43
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sliderLow:Z

    .line 44
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->requestLayout()V

    .line 45
    return-void
.end method

.method side()I
    .registers 2

    .line 28
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    return v0
.end method

.method sideFixed(I)I
    .registers 10

    .line 101
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footerBeside(Z)V

    .line 102
    nop

    .line 103
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->header:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footer:Landroid/view/View;

    filled-new-array {v1, v2}, [Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_10
    const/4 v5, 0x2

    if-ge v3, v5, :cond_33

    aget-object v5, v1, v3

    .line 104
    if-eqz v5, :cond_30

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_20

    goto :goto_30

    .line 105
    :cond_20
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->exactly(I)I

    move-result v6

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Landroid/view/View;->measure(II)V

    .line 106
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v4, v5

    .line 103
    :cond_30
    :goto_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 108
    :cond_33
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side:I

    if-lez p1, :cond_38

    goto :goto_39

    :cond_38
    move v0, v2

    :goto_39
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->footerBeside(Z)V

    .line 109
    return v4
.end method

.method sliderIndex()I
    .registers 2

    .line 198
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->main:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->indexOfChild(Landroid/view/View;)I

    move-result v0

    return v0
.end method
