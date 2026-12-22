.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;
.super Landroid/view/View;
.source "ShoalEditButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;
    }
.end annotation


# static fields
.field static final BORDER:F = 1.0f

.field static final COMPACT_ICON:F = 16.0f

.field static final COMPACT_SIZE:F = 32.0f

.field static final DASH:F = 4.0f

.field static final DASH_GAP:F = 3.0f

.field private static final EDIT_VIEWPORT:F = 960.0f

.field static final FILL_ALPHA:F = 0.14f

.field static final ICON:F = 20.0f

.field private static final PRESSED_ALPHA:F = 0.1f

.field static final RING:F = 1.5f

.field static final SIZE:F = 44.0f


# instance fields
.field compact:Z

.field private final density:F

.field private final fill:Landroid/graphics/Paint;

.field private final glyph:Landroid/graphics/Path;

.field private final ink:Landroid/graphics/Paint;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final ring:Landroid/graphics/Paint;

.field private final ripple:Landroid/graphics/drawable/RippleDrawable;

.field private final rippleMask:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 7

    .line 56
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->fill:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    .line 49
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ink:Landroid/graphics/Paint;

    .line 50
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->editGlyph()Landroid/graphics/Path;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->glyph:Landroid/graphics/Path;

    .line 51
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    .line 57
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 58
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    .line 59
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ink:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 60
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->fill:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 63
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 64
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1, v0, v2, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ripple:Landroid/graphics/drawable/RippleDrawable;

    .line 65
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ripple:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setClickable(Z)V

    .line 67
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setFocusable(Z)V

    .line 68
    const-string p1, "accessibility_quick_settings_edit"

    const-string v0, "Edit"

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 70
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 76
    return-void
.end method

.method private diameter()F
    .registers 4

    .line 103
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x42000000    # 32.0f

    goto :goto_9

    :cond_7
    const/high16 v0, 0x42300000    # 44.0f

    :goto_9
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v0, v1

    .line 104
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private static editGlyph()Landroid/graphics/Path;
    .registers 15

    .line 158
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton-IA;)V

    .line 159
    const/high16 v1, 0x43200000    # 160.0f

    const/high16 v2, 0x44520000    # 840.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->moveTo(FF)V

    .line 160
    const/high16 v1, -0x3e1c0000    # -28.5f

    const/high16 v2, -0x3ec80000    # -11.5f

    const/high16 v3, -0x3e780000    # -17.0f

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 161
    const/high16 v1, 0x42f00000    # 120.0f

    const/high16 v2, 0x44480000    # 800.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadTo(FF)V

    .line 162
    const/high16 v1, -0x3d3e0000    # -97.0f

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->vRel(F)V

    .line 163
    const/high16 v2, -0x3e800000    # -16.0f

    const/high16 v5, 0x40c00000    # 6.0f

    const/high16 v6, -0x3e0c0000    # -30.5f

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 164
    const/high16 v2, 0x41880000    # 17.0f

    const/high16 v7, -0x3e340000    # -25.5f

    invoke-virtual {v0, v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadRel(FF)V

    .line 165
    const v8, 0x43fc8000    # 505.0f

    const/high16 v9, -0x3c040000    # -504.0f

    invoke-virtual {v0, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 166
    const/high16 v8, 0x41d40000    # 26.5f

    const/high16 v9, 0x41400000    # 12.0f

    const/high16 v10, -0x3ed00000    # -11.0f

    invoke-virtual {v0, v9, v10, v8, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 167
    const/high16 v3, -0x3f400000    # -6.0f

    const/high16 v8, 0x41f40000    # 30.5f

    invoke-virtual {v0, v8, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadRel(FF)V

    .line 168
    const/high16 v3, 0x41f80000    # 31.0f

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v0, v11, v4, v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 169
    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v12, 0x41d00000    # 26.0f

    invoke-virtual {v0, v12, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadRel(FF)V

    .line 170
    const/high16 v3, 0x425c0000    # 55.0f

    const/high16 v13, 0x42600000    # 56.0f

    invoke-virtual {v0, v3, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 171
    const/high16 v3, 0x418c0000    # 17.5f

    const/high16 v14, 0x41300000    # 11.0f

    invoke-virtual {v0, v9, v14, v3, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 172
    const/high16 v3, 0x40b00000    # 5.5f

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-virtual {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadRel(FF)V

    .line 173
    const/high16 v3, -0x3f500000    # -5.5f

    invoke-virtual {v0, v4, v11, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 174
    const v3, 0x444c4000    # 817.0f

    const v4, 0x439c8000    # 313.0f

    invoke-virtual {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadTo(FF)V

    .line 175
    invoke-virtual {v0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineTo(FF)V

    .line 176
    invoke-virtual {v0, v10, v14, v7, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadRel(FFFF)V

    .line 177
    invoke-virtual {v0, v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadRel(FF)V

    .line 178
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->hRel(F)V

    .line 179
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->close()V

    .line 180
    const/high16 v1, 0x44080000    # 544.0f

    const/high16 v2, -0x3bfc0000    # -528.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->moveRel(FF)V

    .line 181
    const/high16 v1, -0x3da00000    # -56.0f

    invoke-virtual {v0, v13, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 182
    invoke-virtual {v0, v1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 183
    invoke-virtual {v0, v1, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 184
    invoke-virtual {v0, v13, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineRel(FF)V

    .line 185
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->close()V

    .line 186
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic lambda$new$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/View;)V
    .registers 2

    .line 71
    const/4 p1, 0x1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->dismiss(Z)V

    .line 72
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->falseTap()Z

    move-result p1

    if-eqz p1, :cond_b

    return-void

    .line 73
    :cond_b
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 74
    return-void
.end method

.method static synthetic lambda$new$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    .line 73
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 144
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 145
    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    return-object p1

    .line 147
    :cond_1d
    goto :goto_1f

    .line 146
    :catchall_1e
    move-exception p1

    .line 148
    :goto_1f
    return-object p2
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 139
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 120
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 121
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->diameter()F

    move-result v2

    .line 122
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_14

    return-void

    .line 123
    :cond_14
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    div-float/2addr v1, v3

    .line 124
    div-float v4, v2, v3

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 126
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    .line 127
    sub-float/2addr v2, v4

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 128
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    if-eqz v2, :cond_33

    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_35

    :cond_33
    const/high16 v2, 0x41a00000    # 20.0f

    :goto_35
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v2, v4

    .line 129
    const/high16 v4, 0x44700000    # 960.0f

    div-float v4, v2, v4

    .line 130
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 131
    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    sub-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 132
    invoke-virtual {p1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 133
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->glyph:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ink:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 134
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 135
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 109
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 110
    iget-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    if-eqz p3, :cond_a

    const/high16 p3, 0x42000000    # 32.0f

    goto :goto_c

    :cond_a
    const/high16 p3, 0x42300000    # 44.0f

    :goto_c
    iget p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr p3, p4

    .line 111
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p4

    int-to-float p4, p4

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 113
    int-to-float p4, p1

    sub-float/2addr p4, p3

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    const/4 v1, 0x0

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float p4, p2

    sub-float/2addr p4, p3

    div-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 114
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ripple:Landroid/graphics/drawable/RippleDrawable;

    new-instance v2, Landroid/graphics/drawable/InsetDrawable;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    move v6, v4

    move v7, v5

    invoke-direct/range {v2 .. v7}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    const p4, 0x102002e

    invoke-virtual {p3, p4, v2}, Landroid/graphics/drawable/RippleDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    .line 115
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ripple:Landroid/graphics/drawable/RippleDrawable;

    sub-int/2addr p1, v4

    sub-int/2addr p2, v5

    invoke-virtual {p3, v4, v5, p1, p2}, Landroid/graphics/drawable/RippleDrawable;->setHotspotBounds(IIII)V

    .line 116
    return-void
.end method

.method restyle()V
    .registers 8

    .line 83
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 84
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ink:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editGlyph:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 85
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    if-eqz v1, :cond_2e

    .line 86
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->fill:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editCompactFill:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editCompactRing:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 88
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 89
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_64

    .line 91
    :cond_2e
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->fill:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editFill:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 92
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editRing:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 94
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ring:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/DashPathEffect;

    const/high16 v3, 0x40800000    # 4.0f

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x40400000    # 3.0f

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->density:F

    mul-float/2addr v5, v3

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v6, 0x0

    aput v4, v3, v6

    const/4 v4, 0x1

    aput v5, v3, v4

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 96
    :goto_64
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->ripple:Landroid/graphics/drawable/RippleDrawable;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->buttonRipple:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    .line 98
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->invalidate()V

    .line 99
    return-void
.end method
