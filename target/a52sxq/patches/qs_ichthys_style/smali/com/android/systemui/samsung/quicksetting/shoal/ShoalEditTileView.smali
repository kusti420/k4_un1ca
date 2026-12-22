.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;
.super Landroid/view/View;
.source "ShoalEditTileView.java"


# static fields
.field static final CIRCLE:I = 0x1

.field static final TRAY:I = 0x2

.field static final WIDE:I


# instance fields
.field private dash:Landroid/graphics/Paint;

.field private final density:F

.field description:Ljava/lang/String;

.field private final fill:Landroid/graphics/Paint;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSource:Landroid/graphics/drawable/Drawable;

.field private innerOnEnd:Z

.field final kind:I

.field private labelCentre:F

.field private labelLayout:Landroid/text/StaticLayout;

.field private final labelPaint:Landroid/text/TextPaint;

.field private labelSource:Ljava/lang/CharSequence;

.field private labelWidth:I

.field private lastLeft:I

.field private lastTop:I

.field private final markFill:Landroid/graphics/Paint;

.field moving:Z

.field private pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

.field private placed:Z

.field private final r:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private scoopAbove:Z

.field private scoopBelow:Z

.field private final scoops:Landroid/graphics/Path;

.field selected:Z

.field private final shape:Landroid/graphics/Path;

.field private shapeDirty:Z

.field private shapeH:F

.field private shapeW:F

.field private slide:Landroid/animation/ValueAnimator;

.field final tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;


# direct methods
.method constructor <init>(Landroid/content/Context;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 7

    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fill:Landroid/graphics/Paint;

    .line 37
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    .line 38
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->markFill:Landroid/graphics/Paint;

    .line 41
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelWidth:I

    .line 48
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->r:Landroid/graphics/RectF;

    .line 56
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    .line 57
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeDirty:Z

    .line 167
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeW:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeH:F

    .line 66
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    .line 67
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->density:F

    .line 69
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 71
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setClickable(Z)V

    .line 72
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setFocusable(Z)V

    .line 74
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setHapticFeedbackEnabled(Z)V

    .line 75
    if-nez p2, :cond_7a

    .line 76
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    const/16 v0, 0x258

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_88

    .line 77
    :cond_7a
    const/4 p1, 0x2

    if-ne p2, p1, :cond_88

    .line 78
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    const/16 v0, 0x190

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 80
    :cond_88
    :goto_88
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->syncTile()V

    .line 81
    if-nez p2, :cond_9d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->ascent()F

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/text/TextPaint;->descent()F

    move-result p2

    add-float/2addr p1, p2

    div-float/2addr p1, p3

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelCentre:F

    .line 82
    :cond_9d
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 83
    return-void
.end method

.method private buildShape(FF)V
    .registers 8

    .line 147
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeDirty:Z

    if-nez v0, :cond_11

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeW:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_11

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeH:F

    cmpl-float v0, v0, p2

    if-nez v0, :cond_11

    return-void

    .line 148
    :cond_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeDirty:Z

    .line 149
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeW:F

    .line 150
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeH:F

    .line 151
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v1

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 152
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 153
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 154
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->r:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p2, v2, v1, v1, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 155
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 156
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopAbove:Z

    if-nez p2, :cond_4b

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopBelow:Z

    if-nez p2, :cond_4b

    return-void

    .line 157
    :cond_4b
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, v3

    .line 158
    const/high16 v1, 0x42380000    # 46.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v1

    div-float/2addr v1, v3

    .line 159
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->innerOnEnd:Z

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getLayoutDirection()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_69

    move v3, v4

    goto :goto_6a

    :cond_69
    move v3, v0

    :goto_6a
    if-ne v2, v3, :cond_6d

    move v0, v4

    .line 160
    :cond_6d
    if-eqz v0, :cond_71

    add-float/2addr p1, p2

    goto :goto_72

    :cond_71
    neg-float p1, p2

    .line 161
    :goto_72
    const/high16 v0, 0x42500000    # 52.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    .line 162
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopAbove:Z

    if-eqz v2, :cond_89

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    neg-float v3, p2

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, p1, v3, v1, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 163
    :cond_89
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopBelow:Z

    if-eqz v2, :cond_95

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    add-float/2addr v0, p2

    sget-object p2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, p1, v0, v1, p2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 164
    :cond_95
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 165
    return-void
.end method

.method private dp(F)F
    .registers 3

    .line 86
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawIcon(Landroid/graphics/Canvas;FFF)V
    .registers 13

    .line 269
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_5

    return-void

    .line 270
    :cond_5
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p4, v0

    add-float v3, p2, v0

    add-float v4, p3, v0

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->density:F

    .line 271
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    if-eqz p2, :cond_1a

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    goto :goto_1b

    :cond_1a
    const/4 p2, -0x1

    :goto_1b
    move v7, p2

    .line 270
    move-object v1, p1

    move v5, p4

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V

    .line 272
    return-void
.end method

.method static synthetic lambda$onLayout$0(F)F
    .registers 2

    .line 288
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->SPRING:Landroid/animation/TimeInterpolator;

    invoke-interface {v0, p0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p0

    return p0
.end method

.method private ring(Landroid/graphics/Canvas;FFF)V
    .registers 8

    .line 263
    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    div-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 264
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->r:Landroid/graphics/RectF;

    neg-float v2, v1

    add-float/2addr p2, v1

    add-float/2addr p3, v1

    invoke-virtual {v0, v2, v2, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 265
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->r:Landroid/graphics/RectF;

    add-float/2addr p4, v1

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4, p4, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 266
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 90
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method


# virtual methods
.method circleSize()F
    .registers 2

    .line 179
    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v0

    return v0
.end method

.method synthetic lambda$onLayout$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTileView(FFLandroid/animation/ValueAnimator;)V
    .registers 4

    .line 290
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    .line 291
    mul-float/2addr p1, p3

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationX(F)V

    .line 292
    mul-float/2addr p2, p3

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationY(F)V

    .line 293
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 303
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 304
    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationX(F)V

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationY(F)V

    .line 306
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 307
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 196
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 197
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/high16 v10, 0x40000000    # 2.0f

    if-nez v4, :cond_b8

    .line 198
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v4

    .line 199
    invoke-direct {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->buildShape(FF)V

    .line 200
    iget-boolean v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->moving:Z

    if-eqz v11, :cond_37

    .line 202
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->markFill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 203
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dash:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 204
    return-void

    .line 206
    :cond_37
    iget-boolean v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->selected:Z

    if-eqz v11, :cond_52

    .line 208
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v11

    .line 209
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4c

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoops:Landroid/graphics/Path;

    invoke-virtual {v1, v12}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 210
    :cond_4c
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring(Landroid/graphics/Canvas;FFF)V

    .line 211
    invoke-virtual {v1, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 213
    :cond_52
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shape:Landroid/graphics/Path;

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 214
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v4

    .line 215
    const/high16 v11, 0x42100000    # 36.0f

    invoke-direct {v0, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v11

    .line 216
    invoke-direct {v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v7

    .line 217
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getLayoutDirection()I

    move-result v12

    if-ne v12, v8, :cond_70

    goto :goto_71

    :cond_70
    move v8, v9

    .line 219
    :goto_71
    if-eqz v8, :cond_77

    sub-float v12, v2, v4

    sub-float/2addr v12, v7

    goto :goto_78

    :cond_77
    move v12, v4

    .line 220
    :goto_78
    sub-float v13, v3, v7

    div-float/2addr v13, v10

    invoke-direct {v0, v1, v12, v13, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->drawIcon(Landroid/graphics/Canvas;FFF)V

    .line 221
    add-float/2addr v11, v4

    invoke-direct {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v6

    add-float/2addr v11, v6

    .line 222
    sub-float/2addr v2, v11

    sub-float v4, v2, v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 223
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v6, v4, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 224
    div-float/2addr v3, v10

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelCentre:F

    sub-float v5, v3, v5

    .line 225
    if-eqz v8, :cond_aa

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-virtual {v3, v4, v9, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v3

    sub-float v11, v2, v3

    .line 226
    :cond_aa
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    const/4 v2, 0x0

    move-object v0, v1

    move-object v1, v4

    move v4, v11

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 227
    return-void

    .line 229
    :cond_b8
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v11, 0x2

    if-ne v4, v11, :cond_c2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->circleSize()F

    move-result v4

    goto :goto_c6

    :cond_c2
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 230
    :goto_c6
    div-float v12, v2, v10

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-ne v13, v11, :cond_cf

    div-float v13, v4, v10

    goto :goto_d1

    :cond_cf
    div-float v13, v3, v10

    .line 231
    :goto_d1
    div-float v14, v4, v10

    .line 232
    iget-boolean v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->moving:Z

    if-eqz v15, :cond_ee

    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-eq v15, v11, :cond_ee

    .line 234
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->markFill:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13, v14, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 235
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dash:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v14, v2

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dash:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13, v14, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 236
    return-void

    .line 238
    :cond_ee
    iget-boolean v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->selected:Z

    if-eqz v15, :cond_f9

    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-eq v15, v11, :cond_f9

    invoke-direct {v0, v1, v2, v3, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring(Landroid/graphics/Canvas;FFF)V

    .line 239
    :cond_f9
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 240
    invoke-direct {v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v3

    .line 241
    div-float v7, v3, v10

    sub-float/2addr v12, v7

    sub-float/2addr v13, v7

    invoke-direct {v0, v1, v12, v13, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->drawIcon(Landroid/graphics/Canvas;FFF)V

    .line 242
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-ne v3, v11, :cond_179

    .line 243
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 244
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    if-eqz v3, :cond_11d

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelWidth:I

    if-eq v3, v2, :cond_165

    .line 245
    :cond_11d
    iput v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelWidth:I

    .line 246
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-static {v3, v9, v7, v8, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 247
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 248
    invoke-virtual {v2, v11}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 249
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 250
    invoke-virtual {v2, v9}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 251
    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->sp(F)F

    move-result v3

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    sub-float/2addr v7, v8

    sub-float/2addr v3, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v7}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 252
    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    .line 254
    :cond_165
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 255
    invoke-direct {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v3

    add-float/2addr v4, v3

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 256
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    invoke-virtual {v0, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 257
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 259
    :cond_179
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 311
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 312
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->description:Ljava/lang/String;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->description:Ljava/lang/String;

    goto :goto_e

    :cond_a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    :goto_e
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 313
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->selected:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 314
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 315
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 9

    .line 278
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 279
    move-object p1, p0

    iget-boolean p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->placed:Z

    if-eqz p4, :cond_5f

    iget p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastLeft:I

    if-ne p2, p4, :cond_10

    iget p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastTop:I

    if-eq p3, p4, :cond_5f

    .line 281
    :cond_10
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getTranslationX()F

    move-result p4

    iget p5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastLeft:I

    int-to-float p5, p5

    add-float/2addr p4, p5

    int-to-float p5, p2

    sub-float/2addr p4, p5

    .line 282
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getTranslationY()F

    move-result p5

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastTop:I

    int-to-float v0, v0

    add-float/2addr p5, v0

    int-to-float v0, p3

    sub-float/2addr p5, v0

    .line 283
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2d

    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 284
    :cond_2d
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationX(F)V

    .line 285
    invoke-virtual {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setTranslationY(F)V

    .line 286
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_68

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    .line 287
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x1ce

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 288
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 289
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 294
    iget-object p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->start()V

    .line 296
    :cond_5f
    const/4 p4, 0x1

    iput-boolean p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->placed:Z

    .line 297
    iput p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastLeft:I

    .line 298
    iput p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->lastTop:I

    .line 299
    return-void

    nop

    :array_68
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 184
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_34

    .line 186
    const/high16 v0, 0x42780000    # 62.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 187
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->circleSize()F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->sp(F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 188
    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->resolveSize(II)I

    move-result p1

    invoke-static {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setMeasuredDimension(II)V

    .line 189
    return-void

    .line 191
    :cond_34
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 192
    return-void
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 5

    .line 94
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    .line 95
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->fill:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->tileOff:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->ring:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 97
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->markFill:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->markFill:Landroid/graphics/Paint;

    const v1, 0x420ecccd    # 35.7f

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 99
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dashed(Landroid/content/Context;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->dash:Landroid/graphics/Paint;

    .line 100
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_39

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    goto :goto_3b

    :cond_39
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    :goto_3b
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 101
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 102
    :cond_49
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    .line 103
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 104
    return-void
.end method

.method setScoops(ZZZ)V
    .registers 5

    .line 137
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopAbove:Z

    if-ne p1, v0, :cond_d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopBelow:Z

    if-ne p2, v0, :cond_d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->innerOnEnd:Z

    if-ne p3, v0, :cond_d

    return-void

    .line 138
    :cond_d
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopAbove:Z

    .line 139
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->scoopBelow:Z

    .line 140
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->innerOnEnd:Z

    .line 141
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->shapeDirty:Z

    .line 142
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 143
    return-void
.end method

.method setState(ZZ)V
    .registers 4

    .line 170
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->selected:Z

    if-ne v0, p1, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->moving:Z

    if-ne v0, p2, :cond_9

    return-void

    .line 171
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->selected:Z

    .line 172
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->moving:Z

    .line 173
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setSelected(Z)V

    .line 174
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 175
    return-void
.end method

.method syncTile()V
    .registers 4

    .line 109
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_41

    .line 110
    :cond_a
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-nez v0, :cond_11

    const/high16 v0, 0x41600000    # 14.0f

    goto :goto_13

    :cond_11
    const/high16 v0, 0x41280000    # 10.5f

    :goto_13
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->sp(F)F

    move-result v0

    .line 111
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_41

    .line 112
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 113
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->kind:I

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->ascent()F

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    add-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelCentre:F

    .line 114
    :cond_3c
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    .line 115
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 118
    :cond_41
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->iconSource:Landroid/graphics/drawable/Drawable;

    if-eq v0, v2, :cond_89

    .line 119
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->iconSource:Landroid/graphics/drawable/Drawable;

    .line 120
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    .line 121
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_86

    .line 122
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    .line 123
    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_6e

    :cond_6a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    :goto_6e
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    .line 124
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->finalFrame(Landroid/graphics/drawable/Drawable;)V

    .line 125
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 127
    :cond_86
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 129
    :cond_89
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelSource:Ljava/lang/CharSequence;

    if-eq v0, v2, :cond_9c

    .line 130
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelSource:Ljava/lang/CharSequence;

    .line 131
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->labelLayout:Landroid/text/StaticLayout;

    .line 132
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->invalidate()V

    .line 134
    :cond_9c
    return-void
.end method
