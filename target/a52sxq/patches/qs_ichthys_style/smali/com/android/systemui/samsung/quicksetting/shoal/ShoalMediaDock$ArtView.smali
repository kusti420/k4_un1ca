.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;
.super Landroid/view/View;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ArtView"
.end annotation


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final density:F

.field private final paint:Landroid/graphics/Paint;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field radiusDp:F

.field private final src:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V
    .registers 5

    .line 1234
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1226
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    .line 1227
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->clip:Landroid/graphics/Path;

    .line 1228
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->box:Landroid/graphics/RectF;

    .line 1229
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->src:Landroid/graphics/Rect;

    .line 1231
    const/high16 p1, 0x41600000    # 14.0f

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->radiusDp:F

    .line 1235
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 1236
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->density:F

    .line 1237
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setImportantForAccessibility(I)V

    .line 1238
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 1248
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getHeight()I

    move-result v1

    .line 1249
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->radiusDp:F

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->density:F

    mul-float/2addr v2, v3

    .line 1250
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->box:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1251
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->bitmap:Landroid/graphics/Bitmap;

    .line 1252
    if-eqz v3, :cond_77

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_77

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    if-lez v4, :cond_77

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-lez v4, :cond_77

    .line 1253
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1254
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->clip:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->box:Landroid/graphics/RectF;

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v5, v2, v2, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1255
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 1256
    int-to-float v5, v2

    div-float v5, v0, v5

    int-to-float v6, v4

    div-float v6, v1, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1257
    div-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1258
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->src:Landroid/graphics/Rect;

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v4, v1

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v0, v2

    add-int/2addr v1, v4

    invoke-virtual {v5, v2, v4, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 1259
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1260
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1261
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->src:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->box:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1262
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1263
    return-void

    .line 1266
    :cond_77
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1267
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockArtGround:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1268
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->box:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1269
    const/high16 v2, 0x41a00000    # 20.0f

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->density:F

    mul-float/2addr v3, v2

    const/high16 v2, 0x42300000    # 44.0f

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->density:F

    mul-float/2addr v4, v2

    div-float v2, v0, v4

    mul-float v6, v3, v2

    .line 1270
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1271
    sub-float/2addr v0, v6

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float/2addr v1, v6

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1272
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->paint:Landroid/graphics/Paint;

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->clip:Landroid/graphics/Path;

    const/4 v5, 0x4

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->drawGlyph(Landroid/graphics/Canvas;IFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    .line 1273
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V

    .line 1274
    return-void
.end method

.method setBitmap(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 1241
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->bitmap:Landroid/graphics/Bitmap;

    if-ne p1, v0, :cond_5

    return-void

    .line 1242
    :cond_5
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->bitmap:Landroid/graphics/Bitmap;

    .line 1243
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->invalidate()V

    .line 1244
    return-void
.end method
