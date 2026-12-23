.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;
.super Landroid/view/View;
.source "ShoalNotesHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Indicator"
.end annotation


# static fields
.field private static final DOT:F = 6.0f

.field private static final PILL:F = 18.0f

.field private static final PIN:F = 14.0f

.field private static final SPACE:F = 6.0f


# instance fields
.field private final density:F

.field host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

.field private notesOn:Z

.field private final p:Landroid/graphics/Paint;

.field private page:I

.field private pages:I

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 5

    .line 214
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 207
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->p:Landroid/graphics/Paint;

    .line 208
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->path:Landroid/graphics/Path;

    .line 209
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    .line 215
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 216
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->density:F

    .line 217
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setClickable(Z)V

    .line 218
    const-string p1, "Notes page"

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 219
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setLayoutDirection(I)V

    .line 220
    return-void
.end method

.method private drawnWidth()F
    .registers 5

    .line 251
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->totalWidth()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->space()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    return v0
.end method

.method private fit()F
    .registers 3

    .line 255
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->drawnWidth()F

    move-result v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private px(F)F
    .registers 3

    .line 231
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private space()F
    .registers 5

    .line 246
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v1, v2

    const/high16 v3, 0x42000000    # 32.0f

    add-float/2addr v1, v3

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    add-int/lit8 v3, v3, 0x1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v2

    invoke-static {v0, v1, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->spacing(FFIF)F

    move-result v0

    return v0
.end method

.method private totalWidth()F
    .registers 6

    .line 239
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v0

    .line 240
    const/4 v1, 0x0

    :goto_7
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    const/high16 v3, 0x40c00000    # 6.0f

    if-ge v1, v2, :cond_28

    if-lez v1, :cond_14

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->notesOn:Z

    if-nez v4, :cond_1f

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->page:I

    if-ne v1, v4, :cond_1f

    const/high16 v3, 0x41900000    # 18.0f

    :cond_1f
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 241
    :cond_28
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method bounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .registers 2

    .line 310
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 311
    return-object p1
.end method

.method drawnDot()F
    .registers 3

    .line 260
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->fit()F

    move-result v1

    mul-float/2addr v1, v0

    return v1
.end method

.method synthetic lambda$onTouchEvent$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesHost$Indicator(Z)V
    .registers 4

    .line 289
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    return-void
.end method

.method synthetic lambda$performClick$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesHost$Indicator()V
    .registers 4

    .line 305
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    return-void
.end method

.method naturalWidth()I
    .registers 2

    .line 235
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->totalWidth()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 20

    .line 265
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 266
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->space()F

    move-result v2

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->fit()F

    move-result v3

    .line 267
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->drawnWidth()F

    move-result v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    div-float v6, v2, v5

    add-float v9, v4, v6

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    .line 268
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    move-object/from16 v7, p1

    invoke-virtual {v7, v3, v3, v6, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 269
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v6

    div-float/2addr v6, v5

    sub-float v10, v4, v6

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v11

    .line 270
    iget-boolean v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->notesOn:Z

    if-eqz v6, :cond_44

    iget v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    goto :goto_46

    :cond_44
    iget v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    :goto_46
    move v12, v6

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->p:Landroid/graphics/Paint;

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->path:Landroid/graphics/Path;

    .line 269
    const/4 v8, 0x0

    invoke-static/range {v7 .. v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesGlyphs;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    .line 271
    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v3

    add-float/2addr v3, v2

    add-float/2addr v9, v3

    .line 272
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 273
    const/4 v3, 0x0

    move v6, v3

    :goto_5e
    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    if-ge v6, v7, :cond_b6

    .line 274
    if-lez v6, :cond_65

    add-float/2addr v9, v2

    :cond_65
    move v11, v9

    .line 275
    iget-boolean v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->notesOn:Z

    if-nez v7, :cond_70

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->page:I

    if-ne v6, v7, :cond_70

    const/4 v7, 0x1

    goto :goto_71

    :cond_70
    move v7, v3

    .line 276
    :goto_71
    const/high16 v8, 0x40c00000    # 6.0f

    if-eqz v7, :cond_7c

    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v9

    goto :goto_80

    :cond_7c
    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v9

    .line 277
    :goto_80
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->p:Landroid/graphics/Paint;

    if-eqz v7, :cond_87

    iget v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    goto :goto_89

    :cond_87
    iget v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    :goto_89
    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 278
    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v7

    div-float/2addr v7, v5

    sub-float v12, v4, v7

    add-float v13, v11, v9

    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v7

    div-float/2addr v7, v5

    add-float v14, v4, v7

    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v7

    div-float v15, v7, v5

    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result v7

    div-float v16, v7, v5

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->p:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    move-object/from16 v17, v7

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 279
    nop

    .line 273
    add-int/lit8 v6, v6, 0x1

    move v9, v13

    goto :goto_5e

    .line 281
    :cond_b6
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    .line 297
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 298
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->notesOn:Z

    if-eqz v0, :cond_e

    const-string v0, "Notes page"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_26

    :cond_e
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->page:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Quick settings tiles, page %1$s of %2$s"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_26
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 299
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 285
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_50

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_50

    .line 286
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->drawnWidth()F

    move-result v2

    sub-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 287
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    sub-float/2addr p1, v4

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->fit()F

    move-result v2

    div-float/2addr p1, v2

    add-float/2addr v3, p1

    .line 288
    const/high16 p1, 0x41600000    # 14.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->px(F)F

    move-result p1

    add-float/2addr v0, p1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->space()F

    move-result p1

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    cmpg-float p1, v3, v0

    if-gez p1, :cond_44

    move p1, v1

    goto :goto_45

    :cond_44
    const/4 p1, 0x0

    .line 289
    :goto_45
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;Z)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 290
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 292
    :cond_50
    return v1
.end method

.method public performClick()Z
    .registers 2

    .line 304
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 305
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_f

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 306
    :cond_f
    const/4 v0, 0x1

    return v0
.end method

.method set(IIZ)V
    .registers 7

    .line 223
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-eq v0, v2, :cond_c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->requestLayout()V

    .line 224
    :cond_c
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->pages:I

    .line 225
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->page:I

    .line 226
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->notesOn:Z

    .line 227
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->invalidate()V

    .line 228
    return-void
.end method
