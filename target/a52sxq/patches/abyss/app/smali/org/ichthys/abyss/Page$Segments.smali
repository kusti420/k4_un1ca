.class final Lorg/ichthys/abyss/Page$Segments;
.super Landroid/widget/LinearLayout;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Page;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Segments"
.end annotation


# instance fields
.field private final mWidest:Landroid/graphics/Typeface;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Segments;->mWidest:Landroid/graphics/Typeface;

    return-void
.end method

.method private fits(Landroid/widget/TextView;I)Z
    .registers 10

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    if-gtz p2, :cond_e

    return v0

    :cond_e
    new-instance v1, Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Segments;->mWidest:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-static {p0}, Ljava/text/BreakIterator;->getLineInstance(Ljava/util/Locale;)Ljava/text/BreakIterator;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/text/BreakIterator;->first()I

    move-result v3

    :cond_3f
    invoke-virtual {p0}, Ljava/text/BreakIterator;->next()I

    move-result v4

    move v6, v4

    move v4, v3

    move v3, v6

    const/4 v5, -0x1

    if-eq v3, v5, :cond_5b

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    int-to-float v5, p2

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3f

    return v0

    :cond_5b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {v2, v0, p0, v1, p2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p1}, Landroid/widget/TextView;->getBreakStrategy()I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p1}, Landroid/widget/TextView;->getHyphenationFrequency()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object p1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result p0

    const/4 p1, 0x2

    if-gt p0, p1, :cond_86

    const/4 p0, 0x1

    return p0

    :cond_86
    return v0
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 1

    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 1

    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p0

    return-object p0
.end method

.method protected onMeasure(II)V
    .registers 11

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getChildCount()I

    move-result v0

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    sget v3, Landroid/view/View$MeasureSpec;->UNSPECIFIED:I

    const/4 v4, 0x0

    if-eq v2, v3, :cond_48

    const/4 v2, 0x1

    if-le v0, v2, :cond_48

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getPaddingRight()I

    move-result v5

    sub-int/2addr v3, v5

    add-int/lit8 v5, v0, -0x1

    mul-int/2addr v5, v1

    sub-int/2addr v3, v5

    div-int/2addr v3, v0

    move v5, v4

    move v6, v5

    :goto_36
    if-ge v5, v0, :cond_49

    if-nez v6, :cond_49

    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/Page$Segments;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-direct {p0, v6, v3}, Lorg/ichthys/abyss/Page$Segments;->fits(Landroid/widget/TextView;I)Z

    move-result v6

    xor-int/2addr v6, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_36

    :cond_48
    move v6, v4

    :cond_49
    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page$Segments;->setOrientation(I)V

    move v2, v4

    :goto_4d
    if-ge v2, v0, :cond_8b

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/Page$Segments;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    if-eqz v6, :cond_5e

    move v7, v5

    goto :goto_5f

    :cond_5e
    move v7, v4

    :goto_5f
    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-eqz v6, :cond_64

    const/4 v5, -0x2

    :cond_64
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eqz v6, :cond_6a

    const/4 v5, 0x0

    goto :goto_6c

    :cond_6a
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_6c
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-nez v6, :cond_74

    if-lez v2, :cond_74

    move v5, v1

    goto :goto_75

    :cond_74
    move v5, v4

    :goto_75
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Segments;->getLayoutDirection()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->resolveLayoutDirection(I)V

    if-eqz v6, :cond_85

    if-lez v2, :cond_85

    move v5, v1

    goto :goto_86

    :cond_85
    move v5, v4

    :goto_86
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    :cond_8b
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
