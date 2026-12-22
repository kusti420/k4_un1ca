.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;
.super Landroid/view/View;
.source "ShoalEditJunctionView.java"


# instance fields
.field private dashMark:Landroid/graphics/Paint;

.field private dashMuted:Landroid/graphics/Paint;

.field private final density:F

.field private final fill:Landroid/graphics/Paint;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSource:Landroid/graphics/drawable/Drawable;

.field private final markFill:Landroid/graphics/Paint;

.field marked:Z

.field moving:Z

.field private pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

.field private final ringPaint:Landroid/graphics/Paint;

.field selected:Z

.field final slot:I

.field tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;


# direct methods
.method constructor <init>(Landroid/content/Context;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 6

    .line 33
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->fill:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->ringPaint:Landroid/graphics/Paint;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->markFill:Landroid/graphics/Paint;

    .line 34
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->slot:I

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    .line 36
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->ringPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->ringPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    mul-float/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 38
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setClickable(Z)V

    .line 39
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setFocusable(Z)V

    .line 40
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setHapticFeedbackEnabled(Z)V

    .line 41
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 42
    return-void
.end method


# virtual methods
.method bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;ZZZ)V
    .registers 7

    .line 58
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 59
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->selected:Z

    .line 60
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->marked:Z

    .line 61
    iput-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->moving:Z

    .line 62
    const/4 p3, 0x0

    if-eqz p1, :cond_e

    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_f

    :cond_e
    move-object v0, p3

    .line 63
    :goto_f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->iconSource:Landroid/graphics/drawable/Drawable;

    if-eq v0, v1, :cond_3b

    .line 64
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->iconSource:Landroid/graphics/drawable/Drawable;

    .line 65
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    .line 66
    if-eqz v0, :cond_3b

    .line 67
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p3

    .line 68
    if-eqz p3, :cond_27

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_27
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    .line 69
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->finalFrame(Landroid/graphics/drawable/Drawable;)V

    .line 70
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 73
    :cond_3b
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setSelected(Z)V

    .line 74
    if-eqz p1, :cond_44

    if-nez p4, :cond_44

    const/4 p1, 0x1

    goto :goto_45

    :cond_44
    const/4 p1, 0x0

    :goto_45
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setLongClickable(Z)V

    .line 75
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->invalidate()V

    .line 76
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 80
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    .line 81
    const/high16 v5, 0x42200000    # 40.0f

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    mul-float/2addr v6, v5

    div-float/2addr v6, v3

    .line 83
    const/high16 v5, 0x40400000    # 3.0f

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    mul-float/2addr v7, v5

    div-float/2addr v7, v3

    add-float/2addr v7, v6

    .line 84
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    if-eqz v5, :cond_25

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->moving:Z

    if-nez v5, :cond_25

    const/4 v5, 0x1

    goto :goto_26

    :cond_25
    const/4 v5, 0x0

    .line 85
    :goto_26
    if-eqz v5, :cond_58

    .line 86
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 87
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->selected:Z

    if-eqz v3, :cond_37

    .line 88
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v7, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_40

    .line 89
    :cond_37
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->marked:Z

    if-eqz v3, :cond_40

    .line 90
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMark:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v7, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 92
    :cond_40
    :goto_40
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_57

    .line 93
    const/high16 v3, 0x41900000    # 18.0f

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    mul-float/2addr v5, v3

    .line 94
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    move v3, v4

    move v4, v5

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V

    .line 96
    :cond_57
    return-void

    .line 98
    :cond_58
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->marked:Z

    if-nez v5, :cond_6f

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->moving:Z

    if-eqz v5, :cond_61

    goto :goto_6f

    .line 103
    :cond_61
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMuted:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    div-float/2addr v5, v3

    sub-float/2addr v6, v5

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMuted:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_81

    .line 100
    :cond_6f
    :goto_6f
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->markFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 101
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMark:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    div-float/2addr v5, v3

    sub-float/2addr v6, v5

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMark:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 105
    :goto_81
    const/high16 v5, 0x41800000    # 16.0f

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->density:F

    mul-float/2addr v5, v6

    .line 106
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getContext()Landroid/content/Context;

    move-result-object v1

    div-float v3, v5, v3

    sub-float/2addr v2, v3

    sub-float/2addr v4, v3

    .line 107
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->marked:Z

    if-nez v3, :cond_9c

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->moving:Z

    if-eqz v3, :cond_97

    goto :goto_9c

    :cond_97
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    goto :goto_a0

    :cond_9c
    :goto_9c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    :goto_a0
    move v6, v0

    .line 106
    move v3, v2

    const/4 v2, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->glyph(Landroid/graphics/Canvas;Landroid/content/Context;IFFFI)V

    .line 108
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 113
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 114
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->moving:Z

    if-nez v0, :cond_e

    move v0, v1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 115
    :goto_f
    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->slot:I

    add-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%1$s, junction %2$s"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_38

    :cond_27
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->slot:I

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Junction %1$s, empty"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_38
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 116
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->selected:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 117
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 118
    return-void
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 4

    .line 45
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    .line 46
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->fill:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->tileOff:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 47
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->ringPaint:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 48
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->markFill:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->markFill:Landroid/graphics/Paint;

    const v1, 0x420ecccd    # 35.7f

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 50
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dashed(Landroid/content/Context;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMark:Landroid/graphics/Paint;

    .line 51
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dashed(Landroid/content/Context;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMuted:Landroid/graphics/Paint;

    .line 52
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->dashMuted:Landroid/graphics/Paint;

    const/high16 v1, 0x43190000    # 153.0f

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 53
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->icon:Landroid/graphics/drawable/Drawable;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 54
    :cond_51
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->invalidate()V

    .line 55
    return-void
.end method
