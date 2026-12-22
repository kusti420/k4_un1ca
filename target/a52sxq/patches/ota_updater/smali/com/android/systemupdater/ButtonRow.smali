.class public Lcom/android/systemupdater/ButtonRow;
.super Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private dimen(Ljava/lang/String;)I
    .registers 5

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "dimen"

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method private fits(Landroid/widget/Button;Ljava/lang/CharSequence;I)Z
    .registers 4

    if-eqz p2, :cond_22

    invoke-direct {p0, p1}, Lcom/android/systemupdater/ButtonRow;->textPaint(Landroid/widget/Button;)Landroid/graphics/Paint;

    move-result-object p0

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p0

    invoke-virtual {p1}, Landroid/widget/Button;->getPaddingLeft()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p0, p2

    invoke-virtual {p1}, Landroid/widget/Button;->getPaddingRight()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p0, p1

    int-to-float p1, p3

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_20

    goto :goto_22

    :cond_20
    const/4 p0, 0x0

    return p0

    :cond_22
    :goto_22
    const/4 p0, 0x1

    return p0
.end method

.method private keepWordsWhole(Landroid/widget/Button;Ljava/lang/CharSequence;I)V
    .registers 9

    invoke-direct {p0, p1}, Lcom/android/systemupdater/ButtonRow;->textPaint(Landroid/widget/Button;)Landroid/graphics/Paint;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_23

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "\\s+"

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v2, p2

    move v3, v0

    :goto_14
    if-ge v3, v2, :cond_23

    aget-object v4, p2, v3

    invoke-virtual {p0, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_23
    invoke-virtual {p1}, Landroid/widget/Button;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p3, p2

    invoke-virtual {p1}, Landroid/widget/Button;->getPaddingRight()I

    move-result p2

    sub-int/2addr p3, p2

    int-to-float p2, p3

    cmpl-float v2, v1, p2

    if-lez v2, :cond_3b

    if-lez p3, :cond_3b

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result p0

    mul-float/2addr p0, p2

    div-float/2addr p0, v1

    goto :goto_3f

    :cond_3b
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result p0

    :goto_3f
    invoke-virtual {p1}, Landroid/widget/Button;->getTextSize()F

    move-result p2

    cmpl-float p2, p2, p0

    if-eqz p2, :cond_4a

    invoke-virtual {p1, v0, p0}, Landroid/widget/Button;->setTextSize(IF)V

    :cond_4a
    return-void
.end method

.method private textPaint(Landroid/widget/Button;)Landroid/graphics/Paint;
    .registers 6

    new-instance v0, Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/widget/Button;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/systemupdater/ButtonRow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "button_textsize"

    const-string v3, "dimen"

    invoke-virtual {v1, v2, v3, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    return-object v0
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemupdater/ButtonRow;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/android/systemupdater/ButtonRow;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-eq v6, v7, :cond_24

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v6

    if-eq v6, v7, :cond_24

    move v6, v3

    goto :goto_25

    :cond_24
    move v6, v1

    :goto_25
    const-string v7, "spacing_horizontal_small"

    invoke-direct {v0, v7}, Lcom/android/systemupdater/ButtonRow;->dimen(Ljava/lang/String;)I

    move-result v7

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v8

    invoke-virtual {v0}, Lcom/android/systemupdater/ButtonRow;->getPaddingLeft()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-virtual {v0}, Lcom/android/systemupdater/ButtonRow;->getPaddingRight()I

    move-result v9

    sub-int/2addr v8, v9

    sub-int/2addr v8, v7

    const/4 v9, 0x2

    div-int/2addr v8, v9

    if-eqz v6, :cond_57

    move-object v10, v2

    check-cast v10, Landroid/widget/Button;

    invoke-virtual {v10}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-direct {v0, v10, v11, v8}, Lcom/android/systemupdater/ButtonRow;->fits(Landroid/widget/Button;Ljava/lang/CharSequence;I)Z

    move-result v10

    if-eqz v10, :cond_55

    invoke-virtual {v5}, Landroid/widget/Button;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-direct {v0, v5, v10, v8}, Lcom/android/systemupdater/ButtonRow;->fits(Landroid/widget/Button;Ljava/lang/CharSequence;I)Z

    move-result v10

    if-nez v10, :cond_57

    :cond_55
    move v10, v3

    goto :goto_58

    :cond_57
    move v10, v1

    :goto_58
    if-nez v10, :cond_5c

    if-nez v6, :cond_5f

    :cond_5c
    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v7

    :cond_5f
    move-object v11, v2

    check-cast v11, Landroid/widget/Button;

    invoke-virtual {v11}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-direct {v0, v11, v12, v8}, Lcom/android/systemupdater/ButtonRow;->keepWordsWhole(Landroid/widget/Button;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5}, Landroid/widget/Button;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-direct {v0, v5, v12, v8}, Lcom/android/systemupdater/ButtonRow;->keepWordsWhole(Landroid/widget/Button;Ljava/lang/CharSequence;I)V

    if-eqz v6, :cond_74

    move v8, v1

    goto :goto_7a

    :cond_74
    const-string v8, "button_single_min_width"

    invoke-direct {v0, v8}, Lcom/android/systemupdater/ButtonRow;->dimen(Ljava/lang/String;)I

    move-result v8

    :goto_7a
    if-eqz v10, :cond_7e

    const/4 v12, -0x1

    goto :goto_83

    :cond_7e
    if-eqz v6, :cond_82

    move v12, v1

    goto :goto_83

    :cond_82
    const/4 v12, -0x2

    :goto_83
    new-array v13, v9, [Landroid/view/View;

    aput-object v2, v13, v1

    aput-object v4, v13, v3

    move v3, v1

    :goto_8a
    if-ge v3, v9, :cond_a6

    aget-object v4, v13, v3

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;

    iput v12, v14, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-eqz v6, :cond_9d

    if-nez v10, :cond_9d

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_9e

    :cond_9d
    const/4 v15, 0x0

    :goto_9e
    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v4, v8}, Landroid/view/View;->setMinimumWidth(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8a

    :cond_a6
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v6, :cond_b2

    if-nez v10, :cond_b2

    move v3, v7

    goto :goto_b3

    :cond_b2
    move v3, v1

    :goto_b3
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    if-eqz v10, :cond_b9

    move v1, v7

    :cond_b9
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v8}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v0, v10}, Lcom/android/systemupdater/ButtonRow;->setOrientation(I)V

    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
