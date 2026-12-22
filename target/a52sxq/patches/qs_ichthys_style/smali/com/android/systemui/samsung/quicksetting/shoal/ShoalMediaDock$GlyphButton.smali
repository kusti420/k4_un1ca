.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;
.super Landroid/view/View;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GlyphButton"
.end annotation


# instance fields
.field private final arc:Landroid/graphics/RectF;

.field private final bg:Landroid/graphics/drawable/GradientDrawable;

.field private buffering:Z

.field private circle:I

.field custom:Ljava/lang/String;

.field private final density:F

.field private final disc:Z

.field private glyph:I

.field icon:Landroid/graphics/drawable/Drawable;

.field private final mask:Landroid/graphics/drawable/GradientDrawable;

.field private final paint:Landroid/graphics/Paint;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final path:Landroid/graphics/Path;


# direct methods
.method static bridge synthetic -$$Nest$fgetcircle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->circle:I

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V
    .registers 7

    .line 1298
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1285
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    .line 1286
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->path:Landroid/graphics/Path;

    .line 1287
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    .line 1288
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->arc:Landroid/graphics/RectF;

    .line 1289
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->mask:Landroid/graphics/drawable/GradientDrawable;

    .line 1299
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 1300
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    .line 1301
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->glyph:I

    .line 1302
    iput-boolean p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->disc:Z

    .line 1303
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1304
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->mask:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1305
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->mask:Landroid/graphics/drawable/GradientDrawable;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1306
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1307
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const p2, 0x33ffffff

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    const/4 p3, 0x0

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->mask:Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1, p2, p3, p4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1308
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setClickable(Z)V

    .line 1309
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setFocusable(Z)V

    .line 1310
    return-void
.end method

.method private static centred(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1320
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {p0}, [Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 1321
    const/4 p0, 0x0

    invoke-virtual {v0, p0, p1, p1}, Landroid/graphics/drawable/LayerDrawable;->setLayerSize(III)V

    .line 1322
    const/16 p1, 0x11

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V

    .line 1323
    return-object v0
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 1328
    const-string v0, "android.widget.Button"

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 1362
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->disc:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockOnAccent:I

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    :goto_11
    move v4, v0

    .line 1363
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->buffering:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_80

    .line 1364
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->circle:I

    if-lez v0, :cond_1f

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->circle:I

    goto :goto_23

    :cond_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getWidth()I

    move-result v0

    :goto_23
    int-to-float v0, v0

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v2

    .line 1365
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->arc:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    div-float/2addr v3, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v0

    div-float/2addr v6, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getHeight()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v0

    div-float/2addr v7, v1

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1366
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1367
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1368
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1369
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1370
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    rem-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x3eb851ec    # 0.36f

    mul-float v4, v0, v1

    .line 1371
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->arc:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x43870000    # 270.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1372
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->postInvalidateOnAnimation()V

    .line 1373
    return-void

    .line 1375
    :cond_80
    move-object v2, p1

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_a4

    .line 1376
    const/high16 p1, 0x41900000    # 18.0f

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    mul-float v5, v0, p1

    .line 1377
    move p1, v1

    move-object v1, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p1

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    move v7, v4

    move v4, v0

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V

    .line 1378
    return-void

    .line 1380
    :cond_a4
    move p1, v1

    move-object v1, v2

    const/high16 v0, 0x41800000    # 16.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    mul-float v3, v2, v0

    .line 1381
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1382
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v3

    div-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v3

    div-float/2addr v2, p1

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1383
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->glyph:I

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->paint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->path:Landroid/graphics/Path;

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->drawGlyph(Landroid/graphics/Canvas;IFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    .line 1384
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1385
    return-void
.end method

.method restyle()V
    .registers 4

    .line 1333
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->disc:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1334
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccent:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1335
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_34

    .line 1337
    :cond_16
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1338
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->density:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1340
    :goto_34
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->invalidate()V

    .line 1341
    return-void
.end method

.method setBuffering(Z)V
    .registers 3

    .line 1350
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->buffering:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 1351
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->buffering:Z

    .line 1352
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->invalidate()V

    .line 1353
    return-void
.end method

.method setCircle(I)V
    .registers 5

    .line 1314
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->circle:I

    .line 1315
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->centred(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1316
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x33ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->mask:Landroid/graphics/drawable/GradientDrawable;

    invoke-static {v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->centred(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1317
    return-void
.end method

.method setGlyph(I)V
    .registers 3

    .line 1344
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->glyph:I

    if-ne p1, v0, :cond_5

    return-void

    .line 1345
    :cond_5
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->glyph:I

    .line 1346
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->invalidate()V

    .line 1347
    return-void
.end method

.method setUsable(Z)V
    .registers 2

    .line 1356
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setEnabled(Z)V

    .line 1357
    if-eqz p1, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p1, 0x3ecccccd    # 0.4f

    :goto_b
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setAlpha(F)V

    .line 1358
    return-void
.end method
