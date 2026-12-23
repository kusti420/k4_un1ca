.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;
.super Ljava/lang/Object;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Names"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;
    }
.end annotation


# static fields
.field private static final CLEARLY_LARGER:F = 1.25f

.field static final LARGE_COLUMNS:I = 0x4

.field static final LONG_WORD_COLUMNS:I = 0x3

.field static final TRAY_SP:F = 10.5f

.field private static final TRAY_SPACE:F = 4.0f

.field static final WIDE_SP:F = 14.0f


# direct methods
.method static bridge synthetic -$$Nest$smwhole(Landroid/text/TextPaint;Ljava/lang/CharSequence;IFF)F
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->whole(Landroid/text/TextPaint;Ljava/lang/CharSequence;IFF)F

    move-result p0

    return p0
.end method

.method constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fit(Landroid/text/TextPaint;Ljava/lang/Iterable;FFF)F
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/TextPaint;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;FFF)F"
        }
    .end annotation

    .line 171
    nop

    :goto_1
    cmpl-float v0, p3, p4

    if-lez v0, :cond_17

    .line 172
    invoke-virtual {p0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 173
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->widest(Landroid/text/TextPaint;Ljava/lang/Iterable;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, p2, v1

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_15

    return p3

    .line 171
    :cond_15
    sub-float/2addr p3, v1

    goto :goto_1

    .line 175
    :cond_17
    return p4
.end method

.method static large(Landroid/content/Context;F)Z
    .registers 3

    .line 139
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->spPx(Landroid/content/Context;F)F

    move-result v0

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result p0

    const p1, 0x3c23d70a    # 0.01f

    add-float/2addr p0, p1

    cmpl-float p0, v0, p0

    if-lez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout;
    .registers 16

    .line 295
    invoke-static/range {p0 .. p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->lines(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    .line 296
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    const/4 v7, 0x2

    if-gt v1, v7, :cond_10

    return-object v0

    .line 297
    :cond_10
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 298
    invoke-static {}, Landroid/icu/text/BreakIterator;->getLineInstance()Landroid/icu/text/BreakIterator;

    move-result-object v8

    .line 299
    invoke-virtual {v8, v0}, Landroid/icu/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 300
    invoke-virtual {v8}, Landroid/icu/text/BreakIterator;->last()I

    .line 301
    invoke-virtual {v8}, Landroid/icu/text/BreakIterator;->previous()I

    move-result v1

    :goto_22
    if-lez v1, :cond_6f

    const/4 v2, -0x1

    if-eq v1, v2, :cond_6f

    .line 302
    const/4 v9, 0x0

    invoke-virtual {v0, v9, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 303
    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->lines(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p1

    .line 304
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_6e

    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    if-ne v3, v7, :cond_68

    invoke-virtual {p1, v9}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v3

    invoke-static {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->wordEnd(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_68

    goto :goto_6e

    .line 301
    :cond_68
    invoke-virtual {v8}, Landroid/icu/text/BreakIterator;->previous()I

    move-result v1

    move-object p1, v2

    goto :goto_22

    .line 304
    :cond_6e
    :goto_6e
    return-object p1

    .line 301
    :cond_6f
    move-object v2, p1

    .line 307
    move-object p1, v2

    invoke-static/range {p0 .. p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->lines(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, v7}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 308
    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    .line 307
    return-object p0
.end method

.method private static lines(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout$Builder;
    .registers 8

    .line 319
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 320
    invoke-virtual {p0, p4}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 321
    if-eqz p5, :cond_17

    sget-object p1, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    goto :goto_19

    :cond_17
    sget-object p1, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    :goto_19
    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setTextDirection(Landroid/text/TextDirectionHeuristic;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 322
    invoke-virtual {p0, v1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 323
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p3, p1}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 319
    return-object p0
.end method

.method private static next(Landroid/icu/text/BreakIterator;Ljava/lang/String;)I
    .registers 5

    .line 147
    invoke-virtual {p0}, Landroid/icu/text/BreakIterator;->next()I

    move-result v0

    .line 148
    :goto_4
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1c

    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_1c

    invoke-virtual {p0}, Landroid/icu/text/BreakIterator;->next()I

    move-result v0

    goto :goto_4

    .line 149
    :cond_1c
    return v0
.end method

.method static shorten(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)Ljava/lang/CharSequence;
    .registers 12

    .line 249
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 250
    invoke-static {}, Landroid/icu/text/BreakIterator;->getLineInstance()Landroid/icu/text/BreakIterator;

    move-result-object v0

    .line 251
    invoke-virtual {v0, p0}, Landroid/icu/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 252
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    invoke-virtual {v0}, Landroid/icu/text/BreakIterator;->first()I

    move-result v2

    .line 254
    :goto_14
    invoke-static {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->next(Landroid/icu/text/BreakIterator;Ljava/lang/String;)I

    move-result v3

    move v8, v3

    move v3, v2

    move v2, v8

    const/4 v4, -0x1

    if-eq v2, v4, :cond_51

    .line 255
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 256
    invoke-virtual {p1, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    int-to-float v6, p2

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_36

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_14

    .line 257
    :cond_36
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, p1, v6, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 258
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v6, v4

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_14

    .line 260
    :cond_51
    return-object v1
.end method

.method static spPx(Landroid/content/Context;F)F
    .registers 3

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static tray(Landroid/content/Context;Ljava/util/List;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;I)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;"
        }
    .end annotation

    .line 220
    move-object/from16 v0, p0

    const/high16 v1, 0x41280000    # 10.5f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->large(Landroid/content/Context;F)Z

    move-result v2

    if-nez v2, :cond_17

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;-><init>(IFILandroid/text/TextPaint;FFLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts-IA;)V

    return-object v3

    .line 221
    :cond_17
    new-instance v8, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v8, v2}, Landroid/text/TextPaint;-><init>(I)V

    .line 222
    const/16 v2, 0x190

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 223
    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->spPx(Landroid/content/Context;F)F

    move-result v9

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v10

    .line 224
    invoke-virtual {v8, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 225
    div-int/lit8 v1, p2, 0x3

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    .line 226
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 227
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_47
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_63

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 228
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v8, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->widest(Landroid/text/TextPaint;Ljava/lang/Iterable;)F

    move-result v6

    cmpg-float v6, v6, v1

    if-gtz v6, :cond_62

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_62
    goto :goto_47

    .line 230
    :cond_63
    const/4 v1, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    filled-new-array {v1, v4, v5}, [I

    move-result-object v1

    const/4 v4, 0x0

    move v6, v4

    :goto_6c
    if-ge v6, v5, :cond_be

    aget v7, v1, v6

    .line 231
    div-int v11, p2, v7

    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v12

    sub-int/2addr v11, v12

    .line 232
    nop

    .line 233
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_a2

    .line 234
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v12

    new-array v13, v12, [F

    .line 235
    move v14, v4

    :goto_85
    if-ge v14, v12, :cond_96

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v8, v15, v11, v9, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->whole(Landroid/text/TextPaint;Ljava/lang/CharSequence;IFF)F

    move-result v15

    aput v15, v13, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_85

    .line 236
    :cond_96
    invoke-static {v13}, Ljava/util/Arrays;->sort([F)V

    .line 238
    div-int/lit8 v12, v12, 0x4

    aget v12, v13, v12

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    goto :goto_a3

    .line 233
    :cond_a2
    move v12, v9

    .line 240
    :goto_a3
    const/high16 v13, 0x3fa00000    # 1.25f

    mul-float/2addr v13, v10

    invoke-static {v9, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    cmpl-float v13, v12, v13

    if-gez v13, :cond_b4

    if-ne v7, v5, :cond_b1

    goto :goto_b4

    .line 230
    :cond_b1
    add-int/lit8 v6, v6, 0x1

    goto :goto_6c

    .line 241
    :cond_b4
    :goto_b4
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;

    move v5, v7

    move v7, v11

    const/4 v11, 0x0

    move v6, v12

    invoke-direct/range {v4 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;-><init>(IFILandroid/text/TextPaint;FFLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts-IA;)V

    return-object v4

    .line 244
    :cond_be
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method private static whole(Landroid/text/TextPaint;Ljava/lang/CharSequence;IFF)F
    .registers 14

    .line 204
    nop

    .line 205
    :goto_1
    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 206
    invoke-virtual {p0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 207
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->widest(Landroid/text/TextPaint;Ljava/lang/Iterable;)F

    move-result v0

    int-to-float v1, p2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2f

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, p0

    move-object v3, p1

    move v5, p2

    invoke-static/range {v3 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->lines(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFLandroid/text/Layout$Alignment;Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 208
    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result p0

    const/4 p1, 0x2

    if-gt p0, p1, :cond_32

    return p3

    .line 207
    :cond_2f
    move-object v4, p0

    move-object v3, p1

    move v5, p2

    .line 209
    :cond_32
    cmpl-float p0, p3, p4

    if-nez p0, :cond_38

    const/4 p0, 0x0

    return p0

    .line 204
    :cond_38
    sub-float/2addr p3, v2

    move-object p1, v3

    move-object p0, v4

    move p2, v5

    goto :goto_1
.end method

.method static wide(Landroid/content/Context;Ljava/util/List;I)[F
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;I)[F"
        }
    .end annotation

    .line 268
    nop

    .line 269
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->large(Landroid/content/Context;F)Z

    move-result v1

    const/4 v2, 0x3

    if-nez v1, :cond_10

    new-array p0, v2, [F

    fill-array-data p0, :array_a4

    return-object p0

    .line 270
    :cond_10
    int-to-float v1, p2

    const/high16 v3, 0x43160000    # 150.0f

    invoke-static {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_21

    .line 271
    nop

    .line 272
    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v3, 0x41b00000    # 22.0f

    goto :goto_24

    .line 270
    :cond_21
    const/high16 v3, 0x42100000    # 36.0f

    move v1, v0

    .line 275
    :goto_24
    const/high16 v4, 0x42280000    # 42.0f

    invoke-static {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v4

    .line 276
    const/high16 v5, 0x41880000    # 17.0f

    invoke-static {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->spPx(Landroid/content/Context;F)F

    move-result v5

    .line 277
    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->spPx(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v4, v5

    .line 275
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 278
    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->spPx(Landroid/content/Context;F)F

    move-result v6

    mul-float/2addr v4, v6

    .line 279
    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x2

    mul-int/2addr v6, v7

    sub-int/2addr p2, v6

    invoke-static {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr p2, v6

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr p2, v6

    int-to-float p2, p2

    .line 280
    new-instance v6, Landroid/text/TextPaint;

    const/4 v8, 0x1

    invoke-direct {v6, v8}, Landroid/text/TextPaint;-><init>(I)V

    .line 281
    const/16 v9, 0x258

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 283
    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 284
    invoke-virtual {v6, p0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 286
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_78
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_96

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    .line 287
    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->widest(Landroid/text/TextPaint;Ljava/lang/Iterable;)F

    move-result v10

    sub-float v11, p2, v5

    cmpg-float v10, v10, v11

    if-gtz v10, :cond_95

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    :cond_95
    goto :goto_78

    .line 289
    :cond_96
    invoke-static {v6, v0, p2, v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->fit(Landroid/text/TextPaint;Ljava/lang/Iterable;FFF)F

    move-result p0

    new-array p1, v2, [F

    const/4 p2, 0x0

    aput p0, p1, p2

    aput v1, p1, v8

    aput v3, p1, v7

    return-object p1

    :array_a4
    .array-data 4
        0x0
        0x41600000    # 14.0f
        0x42100000    # 36.0f
    .end array-data
.end method

.method private static widest(Landroid/text/TextPaint;Ljava/lang/Iterable;)F
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/TextPaint;",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)F"
        }
    .end annotation

    .line 154
    nop

    .line 155
    invoke-static {}, Landroid/icu/text/BreakIterator;->getLineInstance()Landroid/icu/text/BreakIterator;

    move-result-object v0

    .line 156
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 157
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 158
    invoke-virtual {v0, v2}, Landroid/icu/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 159
    invoke-virtual {v0}, Landroid/icu/text/BreakIterator;->first()I

    move-result v3

    .line 160
    :goto_21
    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->next(Landroid/icu/text/BreakIterator;Ljava/lang/String;)I

    move-result v4

    move v6, v4

    move v4, v3

    move v3, v6

    const/4 v5, -0x1

    if-eq v3, v5, :cond_3c

    .line 161
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_21

    .line 163
    :cond_3c
    goto :goto_a

    .line 164
    :cond_3d
    return v1
.end method

.method private static wordEnd(Ljava/lang/String;I)Z
    .registers 3

    .line 312
    invoke-static {}, Landroid/icu/text/BreakIterator;->getLineInstance()Landroid/icu/text/BreakIterator;

    move-result-object v0

    .line 313
    invoke-virtual {v0, p0}, Landroid/icu/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 314
    invoke-virtual {v0, p1}, Landroid/icu/text/BreakIterator;->isBoundary(I)Z

    move-result p0

    return p0
.end method
