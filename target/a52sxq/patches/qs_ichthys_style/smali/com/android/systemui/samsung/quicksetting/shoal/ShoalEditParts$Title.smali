.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;
.super Landroid/widget/TextView;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Title"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Typeface;I)V
    .registers 4

    .line 377
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 378
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setTypeface(Landroid/graphics/Typeface;)V

    .line 379
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setTextColor(I)V

    .line 380
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setIncludeFontPadding(Z)V

    .line 381
    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setMaxLines(I)V

    .line 382
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 383
    const/16 p2, 0x10

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setGravity(I)V

    .line 384
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setBreakStrategy(I)V

    .line 385
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setHyphenationFrequency(I)V

    .line 386
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 16

    .line 390
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getCompoundPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getCompoundPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 391
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 392
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 393
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->barSp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 394
    new-instance v4, Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 395
    :goto_38
    cmpl-float v5, v3, v2

    const/4 v6, 0x0

    if-lez v5, :cond_82

    .line 396
    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 397
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v1, v6, v5, v4, v8}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    .line 398
    invoke-virtual {v5, v6}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v5

    const/4 v8, 0x2

    if-gt v5, v8, :cond_5e

    move v5, v7

    goto :goto_5f

    :cond_5e
    move v5, v6

    .line 399
    :goto_5f
    const-string v8, " "

    invoke-virtual {v1, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move v10, v6

    :goto_67
    if-ge v10, v9, :cond_7b

    aget-object v11, v8, v10

    invoke-virtual {v4, v11}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v11

    int-to-float v12, v0

    cmpg-float v11, v11, v12

    if-gtz v11, :cond_76

    move v11, v7

    goto :goto_77

    :cond_76
    move v11, v6

    :goto_77
    and-int/2addr v5, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_67

    .line 400
    :cond_7b
    if-eqz v5, :cond_7e

    goto :goto_82

    .line 395
    :cond_7e
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v3, v5

    goto :goto_38

    .line 402
    :cond_82
    :goto_82
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->getTextSize()F

    move-result v0

    cmpl-float v0, v3, v0

    if-eqz v0, :cond_8d

    invoke-virtual {p0, v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;->setTextSize(IF)V

    .line 403
    :cond_8d
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 404
    return-void
.end method
