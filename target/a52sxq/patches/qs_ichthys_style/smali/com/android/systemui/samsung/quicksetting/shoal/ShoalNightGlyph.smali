.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;
.super Landroid/graphics/drawable/Drawable;
.source "ShoalNightGlyph.java"


# static fields
.field static final SPEC:Ljava/lang/String; = "BlueLightFilter"


# instance fields
.field final lit:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Z)V
    .registers 4

    .line 29
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    .line 30
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->lit:Z

    .line 31
    return-void
.end method

.method static is(Ljava/lang/String;)Z
    .registers 2

    .line 23
    const-string v0, "BlueLightFilter"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static wave()Landroid/graphics/Path;
    .registers 7

    .line 60
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 61
    const v1, 0x407ae148    # 3.92f

    const v2, 0x4129999a    # 10.6f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 62
    const v5, 0x41633333    # 14.2f

    const v6, 0x41433333    # 12.2f

    const/high16 v1, 0x40f00000    # 7.5f

    const v2, 0x41133333    # 9.2f

    const/high16 v3, 0x41380000    # 11.5f

    const v4, 0x4119999a    # 9.6f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 63
    const v5, 0x419c6666    # 19.55f

    const v6, 0x41733333    # 15.2f

    const v1, 0x417e6666    # 15.9f

    const v2, 0x415ccccd    # 13.8f

    const v3, 0x418ccccd    # 17.6f

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 64
    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 35
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 36
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 37
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 38
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 39
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 41
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 42
    const v0, 0x41233333    # 10.2f

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1, v3, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 43
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 44
    new-instance v0, Landroid/graphics/RectF;

    const v2, 0x40733333    # 3.8f

    const v3, 0x41a1999a    # 20.2f

    invoke-direct {v0, v2, v2, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 45
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->wave()Landroid/graphics/Path;

    move-result-object v2

    .line 46
    const v3, 0x4326dc29    # 166.86f

    const v4, 0x41b7c28f    # 22.97f

    invoke-virtual {v2, v0, v4, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 47
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 48
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 49
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->lit:Z

    if-eqz v2, :cond_85

    .line 50
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x73

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 51
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->wave()Landroid/graphics/Path;

    move-result-object v2

    .line 52
    const v3, -0x3cbedc29    # -193.14f

    invoke-virtual {v2, v0, v4, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 53
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 54
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 56
    :cond_85
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 57
    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 74
    const/16 v0, 0x60

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 69
    const/16 v0, 0x60

    return v0
.end method

.method public getOpacity()I
    .registers 2

    .line 88
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 79
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 83
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 84
    return-void
.end method
