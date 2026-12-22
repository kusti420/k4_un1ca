.class final Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;
.super Landroid/view/View;
.source "OneUiVolumeSlider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;,
        Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;,
        Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;
    }
.end annotation


# static fields
.field static final TOUCH_END:I = 0x2

.field static final TOUCH_MOVE:I = 0x1

.field static final TOUCH_START:I


# instance fields
.field private callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

.field private final clip:Landroid/graphics/Path;

.field private dragging:Z

.field private expanded:Z

.field private final fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

.field private final fillPaint:Landroid/graphics/Paint;

.field private gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

.field private final glyphPaint:Landroid/graphics/Paint;

.field private glyphPaths:[[Landroid/graphics/Path;

.field private host:Landroid/view/View;

.field private lastSeenValue:F

.field private panelOnLeft:Z

.field private pulsePhase:I

.field private final pulseReturn:Ljava/lang/Runnable;

.field private final rect:Landroid/graphics/RectF;

.field private restoreValue:F

.field private final squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

.field private squishOwnedByPulse:Z

.field private state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

.field private final stepMetrics:Landroid/graphics/Paint$FontMetricsInt;

.field private stepText:Ljava/lang/String;

.field private final strokePaint:Landroid/graphics/Paint;

.field private textLocale:Ljava/util/Locale;

.field private final textPaint:Landroid/graphics/Paint;

.field private textStep:I

.field private touched:Z

.field private zenIcon:Landroid/graphics/drawable/Drawable;

.field private zenIconLoaded:Z


# direct methods
.method public static synthetic $r8$lambda$fjGLWDRSgSH7OOMn2qipxoXMOZI(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->toggleMute()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 148
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 113
    iput-object p0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->host:Landroid/view/View;

    .line 120
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lastSeenValue:F

    .line 121
    iput p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    .line 125
    new-instance p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulseReturn:Ljava/lang/Runnable;

    .line 133
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fillPaint:Landroid/graphics/Paint;

    .line 134
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    .line 135
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    .line 136
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    .line 137
    new-instance p1, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepMetrics:Landroid/graphics/Paint$FontMetricsInt;

    .line 141
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->clip:Landroid/graphics/Path;

    .line 142
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    .line 149
    new-instance p1, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    const/4 v2, 0x0

    invoke-direct {p1, v2, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;-><init>(FLcom/android/systemui/volume/oneui/Springs$Setter;)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    .line 150
    new-instance p1, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;-><init>(FLcom/android/systemui/volume/oneui/Springs$Setter;)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    .line 154
    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setImportantForAccessibility(I)V

    .line 155
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->numberTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 156
    return-void
.end method

.method private beginLevelDrag(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V
    .registers 3

    .line 165
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    .line 166
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->hapticUser(Landroid/content/ContentResolver;)I

    move-result v0

    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->hapticUser:I

    .line 167
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onDragStarted()V

    .line 168
    return-void
.end method

.method private cancelGesture()V
    .registers 3

    .line 630
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 631
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 632
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->dragStarted:Z

    if-eqz v1, :cond_e

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onDragCancel(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V

    .line 633
    :cond_e
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setTouched(Z)V

    .line 634
    return-void
.end method

.method private density()F
    .registers 2

    .line 275
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method private drawBottomIcon(Landroid/graphics/Canvas;IIII)V
    .registers 14

    .line 427
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 428
    sub-int/2addr p2, v6

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 429
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result p2

    sub-int/2addr p3, p2

    sub-int v5, p3, v6

    .line 432
    invoke-static {p4}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->oneUiStreamIconRes(I)I

    move-result p2

    .line 433
    if-gez p2, :cond_40

    .line 434
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->zenIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 435
    if-eqz p2, :cond_3c

    .line 436
    add-int p3, v4, v6

    add-int/2addr v6, v5

    invoke-virtual {p2, v4, v5, p3, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 437
    new-instance p3, Landroid/graphics/PorterDuffColorFilter;

    sget-object p4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p3, p5, p4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 438
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 439
    return-void

    .line 441
    :cond_3c
    const/16 p2, 0xf

    move v3, p2

    goto :goto_41

    .line 433
    :cond_40
    move v3, p2

    .line 443
    :goto_41
    move-object v1, p0

    move-object v2, p1

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->drawGlyph(Landroid/graphics/Canvas;IIIII)V

    .line 444
    return-void
.end method

.method private drawGlyph(Landroid/graphics/Canvas;IIIII)V
    .registers 12

    .line 464
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaths:[[Landroid/graphics/Path;

    if-nez v0, :cond_a

    .line 465
    const/16 v0, 0x14

    new-array v0, v0, [[Landroid/graphics/Path;

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaths:[[Landroid/graphics/Path;

    .line 467
    :cond_a
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs;->GLYPHS:[[Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;

    aget-object v0, v0, p2

    .line 468
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaths:[[Landroid/graphics/Path;

    aget-object v1, v1, p2

    const/4 v2, 0x0

    if-nez v1, :cond_2d

    .line 469
    array-length v1, v0

    new-array v1, v1, [Landroid/graphics/Path;

    .line 470
    move v3, v2

    :goto_19
    array-length v4, v0

    if-ge v3, v4, :cond_29

    aget-object v4, v0, v3

    iget-object v4, v4, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->pathData:Ljava/lang/String;

    invoke-static {v4}, Landroid/util/PathParser;->createPathFromPathData(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v4

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 471
    :cond_29
    iget-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaths:[[Landroid/graphics/Path;

    aput-object v1, v3, p2

    .line 473
    :cond_2d
    int-to-float p5, p5

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr p5, v1

    .line 474
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 475
    int-to-float p3, p3

    int-to-float p4, p4

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 476
    invoke-virtual {p1, p5, p5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 477
    iget-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 478
    nop

    :goto_43
    array-length p3, v0

    if-ge v2, p3, :cond_ab

    .line 479
    aget-object p3, v0, v2

    .line 480
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaths:[[Landroid/graphics/Path;

    aget-object p4, p4, p2

    aget-object p4, p4, v2

    .line 481
    iget-boolean p5, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->fill:Z

    if-eqz p5, :cond_5e

    .line 482
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 483
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 485
    :cond_5e
    iget-boolean p5, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->stroke:Z

    if-eqz p5, :cond_a8

    .line 486
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 487
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    iget p6, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->strokeWidth:F

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 488
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    iget p6, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->cap:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne p6, v4, :cond_7b

    sget-object p6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    goto :goto_84

    :cond_7b
    iget p6, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->cap:I

    if-ne p6, v3, :cond_82

    sget-object p6, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    goto :goto_84

    :cond_82
    sget-object p6, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    :goto_84
    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 489
    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    iget p6, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->join:I

    if-ne p6, v4, :cond_90

    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    goto :goto_99

    :cond_90
    iget p3, p3, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->join:I

    if-ne p3, v3, :cond_97

    sget-object p3, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    goto :goto_99

    .line 490
    :cond_97
    sget-object p3, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    .line 489
    :goto_99
    invoke-virtual {p5, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 491
    iget-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    const/high16 p5, 0x40800000    # 4.0f

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    .line 492
    iget-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 478
    :cond_a8
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 495
    :cond_ab
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 496
    return-void
.end method

.method private drawMoreGlyph(Landroid/graphics/Canvas;II)V
    .registers 12

    .line 388
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result v0

    .line 389
    sub-int/2addr p2, v0

    int-to-float p2, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 390
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result v2

    .line 391
    const/high16 v3, 0x40600000    # 3.5f

    invoke-direct {p0, v3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result v3

    .line 392
    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result v4

    .line 393
    mul-int/lit8 v5, v3, 0x3

    mul-int/lit8 v6, v4, 0x2

    add-int/2addr v5, v6

    .line 394
    sub-int v5, v0, v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr p2, v5

    .line 395
    sub-int/2addr v0, v3

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v2, v0

    .line 396
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 397
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    const/4 p3, 0x0

    :goto_44
    const/4 v0, 0x3

    if-ge p3, v0, :cond_59

    .line 399
    add-int v0, v3, v4

    mul-int/2addr v0, p3

    add-int/2addr v0, p2

    int-to-float v0, v0

    int-to-float v5, v3

    div-float/2addr v5, v1

    add-float/2addr v0, v5

    .line 400
    int-to-float v6, v2

    add-float/2addr v6, v5

    iget-object v7, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->glyphPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 398
    add-int/lit8 p3, p3, 0x1

    goto :goto_44

    .line 402
    :cond_59
    return-void
.end method

.method private drawPill(Landroid/graphics/Canvas;)V
    .registers 18

    .line 330
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v7, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 331
    if-nez v7, :cond_9

    return-void

    .line 332
    :cond_9
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getWidth()I

    move-result v8

    .line 333
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getHeight()I

    move-result v9

    .line 334
    if-lez v8, :cond_145

    if-gtz v9, :cond_17

    goto/16 :goto_145

    .line 335
    :cond_17
    invoke-direct {v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->night()Z

    move-result v2

    if-eqz v2, :cond_20

    sget-object v2, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;->DARK:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    goto :goto_22

    :cond_20
    sget-object v2, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;->LIGHT:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    :goto_22
    move-object v10, v2

    .line 336
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v2, v11

    .line 338
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 339
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 342
    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-eqz v2, :cond_49

    .line 343
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fillPaint:Landroid/graphics/Paint;

    iget v3, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->expandedTrack:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    int-to-float v4, v8

    int-to-float v5, v9

    iget-object v6, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fillPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 348
    :cond_49
    int-to-float v5, v9

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value()F

    move-result v1

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v1, v14, v15}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result v1

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 349
    if-lez v1, :cond_73

    .line 350
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fillPaint:Landroid/graphics/Paint;

    iget v3, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->fill:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    sub-int v1, v9, v1

    int-to-float v3, v1

    int-to-float v4, v8

    iget-object v6, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fillPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v6, v5

    goto :goto_76

    .line 349
    :cond_73
    move-object/from16 v1, p1

    move v6, v5

    .line 354
    :goto_76
    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-nez v2, :cond_85

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->canExpand()Z

    move-result v2

    if-eqz v2, :cond_85

    iget v2, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->glyph:I

    invoke-direct {v0, v1, v8, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->drawMoreGlyph(Landroid/graphics/Canvas;II)V

    .line 356
    :cond_85
    iget v2, v7, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->glyph:I

    .line 357
    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-eqz v2, :cond_97

    const/high16 v2, 0x40800000    # 4.0f

    goto :goto_99

    :cond_97
    const/high16 v2, 0x42000000    # 32.0f

    :goto_99
    move v5, v2

    .line 356
    move v2, v8

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->drawStepNumber(Landroid/graphics/Canvas;IIIF)V

    .line 358
    iget v4, v7, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    iget v5, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->glyph:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->drawBottomIcon(Landroid/graphics/Canvas;IIII)V

    .line 361
    iget-boolean v4, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-eqz v4, :cond_b0

    const/high16 v15, 0x3f400000    # 0.75f

    :cond_b0
    invoke-direct {v0, v15}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pxF(F)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 362
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v11

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-float v5, v7

    .line 361
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 363
    div-float v5, v4, v11

    .line 364
    iget-object v7, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    iget-boolean v8, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-eqz v8, :cond_d5

    iget v8, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->expandedStrokeColor:I

    goto :goto_d7

    :cond_d5
    iget v8, v10, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->trackStrokeColor:I

    :goto_d7
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 365
    mul-float/2addr v11, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v11, v3

    if-lez v3, :cond_f9

    .line 366
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 367
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    int-to-float v2, v2

    invoke-virtual {v3, v14, v14, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 368
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_141

    .line 369
    :cond_f9
    cmpg-float v3, v12, v5

    if-gez v3, :cond_120

    .line 370
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 371
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 372
    int-to-float v2, v2

    sub-float v5, v2, v4

    sub-float v7, v6, v4

    invoke-virtual {v1, v4, v4, v5, v7}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 373
    iget-object v4, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4, v14, v14, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 374
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 375
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 376
    goto :goto_141

    .line 377
    :cond_120
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 378
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 379
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    int-to-float v2, v2

    sub-float/2addr v2, v5

    sub-float v4, v6, v5

    invoke-virtual {v3, v5, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 380
    sub-float/2addr v12, v5

    invoke-static {v14, v12}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 381
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 383
    :goto_141
    invoke-virtual {v1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 384
    return-void

    .line 334
    :cond_145
    :goto_145
    return-void
.end method

.method private drawStepNumber(Landroid/graphics/Canvas;IIIF)V
    .registers 10

    .line 406
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 407
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepText:Ljava/lang/String;

    if-eqz v1, :cond_21

    iget v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textStep:I

    if-ne v1, p3, :cond_21

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textLocale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 408
    :cond_21
    invoke-static {p3, v0}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->stepLabel(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepText:Ljava/lang/String;

    .line 409
    iput p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textStep:I

    .line 410
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textLocale:Ljava/util/Locale;

    .line 412
    :cond_2b
    iget-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepText:Ljava/lang/String;

    .line 413
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 414
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    .line 415
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 414
    const/4 v1, 0x2

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 416
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p4

    .line 417
    int-to-float v0, p2

    const v1, 0x3f666666    # 0.9f

    mul-float v2, v0, v1

    cmpl-float v2, p4, v2

    if-lez v2, :cond_64

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v0

    mul-float/2addr v3, v1

    div-float/2addr v3, p4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 418
    :cond_64
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepMetrics:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 419
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p4

    float-to-double v0, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p4, v0

    .line 420
    sub-int/2addr p2, p4

    int-to-float p2, p2

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p2, p4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 421
    invoke-direct {p0, p5}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->px(F)I

    move-result p4

    .line 422
    int-to-float p2, p2

    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->stepMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget p5, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr p4, p5

    int-to-float p4, p4

    iget-object p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 423
    return-void
.end method

.method private handleTouch(Landroid/view/MotionEvent;)V
    .registers 13

    .line 531
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 532
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 533
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    const/4 v3, 0x0

    if-nez v2, :cond_e

    .line 534
    iput-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 535
    return-void

    .line 538
    :cond_e
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_33

    .line 539
    if-nez v1, :cond_19

    move v2, v6

    goto :goto_24

    .line 540
    :cond_19
    const/4 v2, 0x2

    if-eq v1, v5, :cond_24

    if-ne v1, v4, :cond_1f

    goto :goto_24

    .line 541
    :cond_1f
    if-ne v1, v2, :cond_23

    move v2, v5

    goto :goto_24

    :cond_23
    const/4 v2, -0x1

    .line 542
    :cond_24
    :goto_24
    if-ltz v2, :cond_33

    iget-object v7, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v9

    invoke-interface {v7, v2, v8, v9}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onTouch(IFF)V

    .line 545
    :cond_33
    if-nez v0, :cond_41

    .line 546
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    if-eqz p1, :cond_40

    if-eq v1, v5, :cond_3d

    if-ne v1, v4, :cond_40

    .line 547
    :cond_3d
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->cancelGesture()V

    .line 549
    :cond_40
    return-void

    .line 551
    :cond_41
    const/4 v0, 0x0

    packed-switch v1, :pswitch_data_158

    :pswitch_45
    goto/16 :goto_156

    .line 594
    :pswitch_47
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 595
    if-nez v0, :cond_4d

    goto/16 :goto_156

    .line 596
    :cond_4d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 597
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->pointerId:I

    if-ne v2, v3, :cond_156

    .line 599
    if-nez v1, :cond_5c

    goto :goto_5d

    :cond_5c
    move v5, v6

    .line 600
    :goto_5d
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->pointerId:I

    .line 601
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastX:F

    .line 602
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastY:F

    .line 603
    goto/16 :goto_156

    .line 622
    :pswitch_71
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->cancelGesture()V

    .line 623
    goto/16 :goto_156

    .line 562
    :pswitch_76
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 563
    if-nez v1, :cond_7c

    goto/16 :goto_156

    .line 564
    :cond_7c
    iget v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->pointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    .line 565
    if-gez v2, :cond_86

    goto/16 :goto_156

    .line 566
    :cond_86
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 567
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 568
    iget v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastX:F

    sub-float v2, v3, v2

    .line 569
    iget v4, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastY:F

    sub-float v4, p1, v4

    .line 570
    iput v3, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastX:F

    .line 571
    iput p1, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastY:F

    .line 572
    iget-boolean v7, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->dragStarted:Z

    if-nez v7, :cond_fa

    .line 573
    iget v7, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopX:F

    add-float/2addr v7, v2

    iput v7, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopX:F

    .line 574
    iget v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopY:F

    add-float/2addr v2, v4

    iput v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopY:F

    .line 575
    iget v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopX:F

    float-to-double v7, v2

    iget v2, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopY:F

    float-to-double v9, v2

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v2, v7

    .line 576
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    int-to-float v4, v4

    .line 577
    cmpl-float v7, v2, v4

    if-ltz v7, :cond_dd

    .line 579
    iget p1, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopX:F

    iget v0, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopX:F

    div-float/2addr v0, v2

    mul-float/2addr v0, v4

    sub-float/2addr p1, v0

    .line 580
    iget v0, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopY:F

    iget v3, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->slopY:F

    div-float/2addr v3, v2

    mul-float/2addr v3, v4

    sub-float/2addr v0, v3

    .line 581
    iput-boolean v5, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->dragStarted:Z

    .line 582
    iput-boolean v6, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->tapAlive:Z

    .line 583
    invoke-direct {p0, v1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onDragStart(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V

    .line 584
    invoke-direct {p0, v1, p1, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onDrag(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;FF)V

    .line 585
    :cond_dc
    goto :goto_f9

    :cond_dd
    cmpg-float v2, v3, v0

    if-ltz v2, :cond_f7

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v3, v2

    if-gtz v2, :cond_f7

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_f7

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_dc

    .line 586
    :cond_f7
    iput-boolean v6, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->tapAlive:Z

    .line 588
    :goto_f9
    goto :goto_156

    .line 589
    :cond_fa
    invoke-direct {p0, v1, v2, v4}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onDrag(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;FF)V

    .line 591
    goto :goto_156

    .line 607
    :pswitch_fe
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 608
    iput-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 609
    if-eqz v1, :cond_135

    .line 610
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 611
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 612
    iget-boolean v3, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->dragStarted:Z

    if-eqz v3, :cond_114

    .line 613
    invoke-direct {p0, v1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onDragEnd(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V

    goto :goto_135

    .line 614
    :cond_114
    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->tapAlive:Z

    if-eqz v1, :cond_135

    cmpl-float v1, v2, v0

    if-ltz v1, :cond_135

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_135

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_135

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_135

    .line 615
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onTap(F)V

    .line 618
    :cond_135
    :goto_135
    invoke-direct {p0, v6}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setTouched(Z)V

    .line 619
    goto :goto_156

    .line 553
    :pswitch_139
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    invoke-direct {v0, v3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider-IA;)V

    .line 554
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->pointerId:I

    .line 555
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastX:F

    .line 556
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->lastY:F

    .line 557
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 558
    invoke-direct {p0, v5}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setTouched(Z)V

    .line 559
    nop

    .line 627
    :cond_156
    :goto_156
    return-void

    nop

    :pswitch_data_158
    .packed-switch 0x0
        :pswitch_139
        :pswitch_fe
        :pswitch_76
        :pswitch_71
        :pswitch_45
        :pswitch_45
        :pswitch_47
    .end packed-switch
.end method

.method private night()Z
    .registers 3

    .line 289
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private static numberTypeface()Landroid/graphics/Typeface;
    .registers 5

    .line 299
    const-string v0, "sans-serif"

    .line 301
    :try_start_2
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    .line 302
    const-string v2, "config_bodyFontFamily"

    const-string v3, "string"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 303
    if-eqz v2, :cond_1f

    .line 304
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 305
    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1c} :catch_20

    if-nez v2, :cond_1f

    move-object v0, v1

    .line 308
    :cond_1f
    goto :goto_21

    .line 307
    :catch_20
    move-exception v1

    .line 309
    :goto_21
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 310
    const/16 v2, 0x1f4

    invoke-static {v0, v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    .line 311
    const/16 v2, 0x258

    invoke-static {v0, v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method private onDrag(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;FF)V
    .registers 7

    .line 667
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 668
    iget v1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    add-float/2addr v1, p2

    iput v1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    .line 669
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalY:F

    add-float/2addr p2, p3

    iput p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalY:F

    .line 670
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    const/4 p3, 0x1

    if-nez p2, :cond_2d

    .line 671
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    iget v1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalY:F

    invoke-static {p2, v1}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->dragMode(FF)I

    move-result p2

    iput p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    .line 672
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    if-ne p2, p3, :cond_26

    iget-boolean p2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-eqz p2, :cond_26

    const/4 p2, -0x1

    iput p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    .line 673
    :cond_26
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    if-ne p2, p3, :cond_2d

    .line 674
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->beginLevelDrag(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V

    .line 677
    :cond_2d
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    if-ne p2, p3, :cond_5f

    .line 680
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->startValue:F

    iget p3, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalY:F

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getHeight()I

    move-result v1

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {p2, p3, v1, v2, v0}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->dragValue(FFIFF)F

    move-result p2

    .line 681
    iget p3, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->latestValue:F

    cmpl-float p3, p2, p3

    if-eqz p3, :cond_90

    .line 682
    iput p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->latestValue:F

    .line 683
    iget p3, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->hapticUser:I

    if-ltz p3, :cond_59

    iget p1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->hapticUser:I

    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->current()I

    move-result p3

    if-ne p1, p3, :cond_59

    .line 684
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->performHapticFeedback(I)Z

    .line 686
    :cond_59
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1, p2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onValueChanged(F)V

    goto :goto_90

    .line 688
    :cond_5f
    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_90

    iget-boolean p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->swipeFired:Z

    if-nez p2, :cond_90

    iget p2, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pxF(F)F

    move-result v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_90

    .line 689
    iput-boolean p3, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->swipeFired:Z

    .line 690
    iget p1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    iget-boolean p2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->panelOnLeft:Z

    invoke-static {p1, p2}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->towardEdge(FZ)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 691
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onSwipeDismiss()V

    goto :goto_91

    .line 693
    :cond_8a
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onExpandClicked()V

    goto :goto_91

    .line 688
    :cond_90
    :goto_90
    nop

    .line 696
    :goto_91
    return-void
.end method

.method private onDragCancel(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V
    .registers 3

    .line 707
    iget p1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    .line 708
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    .line 709
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onDragFinished()V

    .line 711
    :cond_d
    return-void
.end method

.method private onDragEnd(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V
    .registers 4

    .line 699
    iget v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 700
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    iget p1, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->latestValue:F

    invoke-interface {v0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onValueChangeFinished(F)V

    .line 701
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    .line 702
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onDragFinished()V

    .line 704
    :cond_14
    return-void
.end method

.method private onDragStart(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;)V
    .registers 3

    .line 658
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->startValue:F

    .line 659
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->latestValue:F

    .line 660
    const/4 v0, 0x0

    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalX:F

    .line 661
    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->totalY:F

    .line 662
    const/4 v0, 0x0

    iput v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->mode:I

    .line 663
    iput-boolean v0, p1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->swipeFired:Z

    .line 664
    return-void
.end method

.method private onTap(F)V
    .registers 4

    .line 638
    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pxF(F)F

    move-result v0

    .line 639
    cmpg-float v1, p1, v0

    if-gtz v1, :cond_10

    .line 641
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onExpandClicked()V

    goto :goto_23

    .line 642
    :cond_10
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-nez v1, :cond_23

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_23

    .line 643
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->toggleMute()V

    .line 646
    :cond_23
    :goto_23
    return-void
.end method

.method private onValueEffect(F)V
    .registers 6

    .line 238
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulseReturn:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 239
    iget v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    iget v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_18

    .line 240
    :cond_f
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squishOwnedByPulse:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stop()V

    .line 242
    :cond_18
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 243
    iget-boolean v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    if-nez v2, :cond_2a

    iget-boolean v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->touched:Z

    if-nez v2, :cond_2a

    iget v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lastSeenValue:F

    cmpl-float v2, p1, v2

    if-eqz v2, :cond_2a

    move v0, v1

    .line 244
    :cond_2a
    iput p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lastSeenValue:F

    .line 245
    if-eqz v0, :cond_47

    iget-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-nez p1, :cond_47

    .line 246
    iput v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 247
    iput-boolean v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squishOwnedByPulse:Z

    .line 248
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    const v1, 0x3f733333    # 0.95f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x43fa0000    # 500.0f

    invoke-virtual {p1, v1, v2, v3, v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->animateTo(FFFLjava/lang/Runnable;)V

    .line 253
    :cond_47
    return-void
.end method

.method static performPanelAction(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;ZILjava/lang/Runnable;Ljava/lang/Runnable;)Z
    .registers 7

    .line 778
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->canExpand()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    if-eqz p1, :cond_c

    .line 779
    const/high16 p1, 0x80000

    goto :goto_e

    :cond_c
    const/high16 p1, 0x40000

    :goto_e
    if-ne p2, p1, :cond_14

    .line 780
    invoke-static {p3}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 781
    return v1

    .line 783
    :cond_14
    iget-boolean p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-nez p1, :cond_28

    const/16 p1, 0x10

    if-ne p2, p1, :cond_28

    iget p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_28

    .line 784
    invoke-static {p4}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 785
    return v1

    .line 787
    :cond_28
    const/4 p0, 0x0

    return p0
.end method

.method private px(F)I
    .registers 3

    .line 280
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->density()F

    move-result v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private pxF(F)F
    .registers 3

    .line 285
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->density()F

    move-result v0

    mul-float/2addr p1, v0

    return p1
.end method

.method private setProgress(F)V
    .registers 4

    .line 792
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 793
    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;FLcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 794
    return-void
.end method

.method private setTouched(Z)V
    .registers 6

    .line 257
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->touched:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 258
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->touched:Z

    .line 259
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squishOwnedByPulse:Z

    .line 260
    iget v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_14

    iget v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    :cond_14
    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 261
    :cond_16
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_20

    const v2, 0x3f88f5c3    # 1.07f

    goto :goto_21

    :cond_20
    move v2, v1

    :goto_21
    if-eqz p1, :cond_26

    const/high16 p1, 0x43960000    # 300.0f

    goto :goto_28

    :cond_26
    const/high16 p1, 0x43480000    # 200.0f

    :goto_28
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, p1, v3}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->animateTo(FFFLjava/lang/Runnable;)V

    .line 262
    return-void
.end method

.method private toggleMute()V
    .registers 5

    .line 650
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 651
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    invoke-static {v1, v2, v0, v3}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->toggleMute(FFFF)[F

    move-result-object v0

    .line 652
    const/4 v1, 0x0

    aget v1, v0, v1

    iput v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    .line 653
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    const/4 v2, 0x1

    aget v3, v0, v2

    invoke-interface {v1, v3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onValueChanged(F)V

    .line 654
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    aget v0, v0, v2

    invoke-interface {v1, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onValueChangeFinished(F)V

    .line 655
    return-void
.end method

.method private zenIcon()Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 447
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->zenIconLoaded:Z

    if-nez v0, :cond_37

    .line 448
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->zenIconLoaded:Z

    .line 449
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 450
    const-string v1, "ic_zen_mode_type_special_dnd"

    const-string v2, "ic_zen_24dp"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x2

    if-ge v2, v3, :cond_37

    aget-object v3, v1, v2

    .line 451
    const-string v4, "drawable"

    const-string v5, "android"

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 452
    if-nez v3, :cond_24

    goto :goto_34

    .line 454
    :cond_24
    :try_start_24
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->zenIcon:Landroid/graphics/drawable/Drawable;
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_32} :catch_33

    .line 455
    goto :goto_37

    .line 456
    :catch_33
    move-exception v3

    .line 450
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 460
    :cond_37
    :goto_37
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->zenIcon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-volume-oneui-OneUiVolumeSlider()V
    .registers 2

    .line 125
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-volume-oneui-OneUiVolumeSlider()V
    .registers 5

    .line 126
    iget v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    return-void

    .line 127
    :cond_6
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 128
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squishOwnedByPulse:Z

    .line 129
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x43e10000    # 450.0f

    invoke-virtual {v0, v2, v2, v3, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->animateTo(FFFLjava/lang/Runnable;)V

    .line 130
    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-volume-oneui-OneUiVolumeSlider()V
    .registers 2

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-volume-oneui-OneUiVolumeSlider(F)V
    .registers 2

    .line 149
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-volume-oneui-OneUiVolumeSlider(F)V
    .registers 3

    .line 151
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->host:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    .line 152
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->host:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    .line 153
    return-void
.end method

.method synthetic lambda$onDraw$0$com-android-systemui-volume-oneui-OneUiVolumeSlider(Landroid/graphics/Canvas;)V
    .registers 2

    .line 326
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->drawPill(Landroid/graphics/Canvas;)V

    return-void
.end method

.method synthetic lambda$onTouchEvent$0$com-android-systemui-volume-oneui-OneUiVolumeSlider(Landroid/view/MotionEvent;)V
    .registers 2

    .line 526
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->handleTouch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method synthetic lambda$onValueEffect$0$com-android-systemui-volume-oneui-OneUiVolumeSlider()V
    .registers 4

    .line 249
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 250
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulseReturn:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 251
    return-void
.end method

.method synthetic lambda$setProgress$0$com-android-systemui-volume-oneui-OneUiVolumeSlider(FLcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 5

    .line 793
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    iget v1, p2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget p2, p2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {p1, v1, p2}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result p1

    invoke-interface {v0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onValueChanged(F)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 266
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 267
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stop()V

    .line 268
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stop()V

    .line 269
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulseReturn:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 270
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 326
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/graphics/Canvas;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 327
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 8

    .line 717
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 718
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 719
    if-nez v0, :cond_8

    return-void

    .line 720
    :cond_8
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 721
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->canExpand()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 722
    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    if-eqz v1, :cond_1a

    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    goto :goto_1c

    .line 723
    :cond_1a
    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 722
    :goto_1c
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 725
    :cond_1f
    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-eqz v1, :cond_2b

    .line 726
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->canExpand()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 727
    return-void

    .line 729
    :cond_2b
    const-string v1, "android.widget.SeekBar"

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 730
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    cmpl-float v1, v1, v2

    const/4 v2, 0x1

    if-lez v1, :cond_77

    .line 731
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    cmpl-float v1, v1, v3

    if-lez v1, :cond_44

    const-string v1, "volume_panel_hint_mute"

    goto :goto_46

    :cond_44
    const-string v1, "volume_panel_hint_unmute"

    .line 732
    :goto_46
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "string"

    invoke-virtual {v3, v1, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 733
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 734
    new-instance v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 735
    if-nez v1, :cond_61

    const/4 v1, 0x0

    goto :goto_6f

    :cond_61
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_6f
    const/16 v4, 0x10

    invoke-direct {v3, v4, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 734
    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 737
    :cond_77
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    invoke-static {v2, v1, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 739
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_97

    .line 740
    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 742
    :cond_97
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_aa

    .line 743
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 745
    :cond_aa
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 746
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 318
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 319
    iget-object p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->clip:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->rewind()V

    .line 320
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, 0x40000000    # 2.0f

    div-float v5, p3, p4

    .line 321
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->clip:Landroid/graphics/Path;

    int-to-float v3, p1

    int-to-float v4, p2

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 322
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 526
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/MotionEvent;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 527
    const/4 p1, 0x1

    return p1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 8

    .line 751
    const/16 v0, 0x40

    if-eq p1, v0, :cond_67

    const/16 v0, 0x80

    if-ne p1, v0, :cond_9

    goto :goto_67

    .line 755
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 756
    if-eqz v0, :cond_62

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    if-eqz v1, :cond_62

    .line 757
    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;)V

    new-instance v2, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    invoke-static {v0, v1, p1, v3, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->performPanelAction(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;ZILjava/lang/Runnable;Ljava/lang/Runnable;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2a

    return v2

    .line 758
    :cond_2a
    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_30

    return v3

    .line 759
    :cond_30
    const v1, 0x102003d

    if-ne p1, v1, :cond_49

    .line 760
    if-eqz p2, :cond_48

    const-string p1, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    invoke-virtual {p2, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_40

    goto :goto_48

    .line 763
    :cond_40
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setProgress(F)V

    .line 764
    return v2

    .line 761
    :cond_48
    :goto_48
    return v3

    .line 766
    :cond_49
    const/16 v1, 0x1000

    if-eq p1, v1, :cond_51

    const/16 v4, 0x2000

    if-ne p1, v4, :cond_62

    .line 768
    :cond_51
    iget p2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    if-ne p1, v1, :cond_5a

    move v3, v2

    :cond_5a
    invoke-static {p2, v4, v0, v3}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->a11yScrollTarget(FFFZ)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setProgress(F)V

    .line 770
    return v2

    .line 773
    :cond_62
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 753
    :cond_67
    :goto_67
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method reset()V
    .registers 3

    .line 190
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stop()V

    .line 191
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->squish:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->snapTo(F)V

    .line 192
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulseReturn:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 193
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->pulsePhase:I

    .line 194
    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    .line 195
    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->touched:Z

    .line 196
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 197
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lastSeenValue:F

    .line 198
    iput v1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    .line 199
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    .line 200
    return-void
.end method

.method setCallbacks(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;)V
    .registers 2

    .line 161
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->callbacks:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    .line 162
    return-void
.end method

.method setExpanded(Z)V
    .registers 2

    .line 184
    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->expanded:Z

    .line 185
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->invalidate()V

    .line 186
    return-void
.end method

.method setPanelOnLeft(Z)V
    .registers 2

    .line 171
    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->panelOnLeft:Z

    .line 172
    return-void
.end method

.method setSquishHost(Landroid/view/View;)V
    .registers 2

    .line 179
    if-nez p1, :cond_3

    move-object p1, p0

    :cond_3
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->host:Landroid/view/View;

    .line 180
    return-void
.end method

.method setState(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 7

    .line 203
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 204
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 205
    iget v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {v1, v2, v3}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->fraction(FFF)F

    move-result v1

    .line 206
    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v0, :cond_20

    .line 208
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->snapTo(F)V

    .line 209
    iget v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->lastSeenValue:F

    .line 211
    iget v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    goto :goto_7a

    .line 213
    :cond_20
    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    iget v4, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    if-eq v3, v4, :cond_2d

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    if-eqz v3, :cond_2d

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->cancelGesture()V

    .line 214
    :cond_2d
    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    iget v4, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    if-ne v3, v4, :cond_3d

    iget-object v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    .line 215
    :cond_3d
    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iput v3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->restoreValue:F

    .line 217
    :cond_41
    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v4, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_4e

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    invoke-direct {p0, v3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->onValueEffect(F)V

    .line 220
    :cond_4e
    iget v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {v3, v4, v0}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->fraction(FFF)F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_68

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    .line 221
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_7a

    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    if-eqz v0, :cond_7a

    .line 222
    :cond_68
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->dragging:Z

    if-eqz v0, :cond_72

    .line 223
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->snapTo(F)V

    goto :goto_7a

    .line 225
    :cond_72
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->fill:Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;

    const/high16 v3, 0x43e10000    # 450.0f

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->animateTo(FFFLjava/lang/Runnable;)V

    .line 229
    :cond_7a
    :goto_7a
    iget-boolean v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-eqz v0, :cond_81

    const v2, 0x3f333333    # 0.7f

    :cond_81
    invoke-virtual {p0, v2}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setAlpha(F)V

    .line 230
    iget-boolean v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->gesture:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;

    if-eqz v0, :cond_8f

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->cancelGesture()V

    .line 231
    :cond_8f
    iget-object p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 232
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->invalidate()V

    .line 233
    return-void
.end method
