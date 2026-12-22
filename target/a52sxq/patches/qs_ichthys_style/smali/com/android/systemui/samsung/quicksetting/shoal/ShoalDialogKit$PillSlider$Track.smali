.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;
.super Landroid/view/View;
.source "ShoalDialogKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Track"
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final hairline:F

.field private final inset:F

.field private moved:Z

.field private final pad:F

.field private final paint:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private scrolling:Z

.field private final slop:I

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

.field private final thumbW:F


# direct methods
.method static bridge synthetic -$$Nest$fgetdragging(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->dragging:Z

    return p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Landroid/content/Context;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    .line 271
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 263
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    .line 264
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    .line 272
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->pad:F

    .line 273
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->thumbW:F

    .line 274
    const/high16 v0, 0x40e00000    # 7.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->inset:F

    .line 275
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    .line 276
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->slop:I

    .line 277
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->setFocusable(Z)V

    .line 278
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetlabel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 279
    return-void
.end method

.method private rtl()Z
    .registers 3

    .line 282
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method private valueAtX(F)I
    .registers 9

    .line 360
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getWidth()I

    move-result v0

    int-to-float v2, v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->pad:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->rtl()Z

    move-result v4

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmin(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v5

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v6

    move v1, p1

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->valueAt(FFFZII)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 287
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getHeight()I

    move-result v1

    int-to-float v6, v1

    .line 288
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmin(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmin(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 289
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->pad:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->rtl()Z

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->xOf(FFFZ)F

    move-result v1

    .line 290
    const/high16 v8, 0x40000000    # 2.0f

    div-float v9, v6, v8

    .line 291
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 292
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v3

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->track:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 293
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 294
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v9, v9, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 295
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 296
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 297
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v4, v9, v9, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 298
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 299
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->rtl()Z

    move-result v2

    if-eqz v2, :cond_6f

    move v3, v1

    :cond_6f
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->rtl()Z

    move-result v2

    if-eqz v2, :cond_77

    move v5, v0

    goto :goto_78

    :cond_77
    move v5, v1

    .line 300
    :goto_78
    cmpl-float v2, v5, v3

    if-lez v2, :cond_91

    .line 301
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v4

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accentFill:I

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 302
    const/4 v4, 0x0

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_92

    .line 300
    :cond_91
    move-object v2, p1

    .line 304
    :goto_92
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 305
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v3

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 306
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->thumbW:F

    div-float/2addr v3, v8

    sub-float v3, v1, v3

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->inset:F

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->thumbW:F

    div-float/2addr v5, v8

    add-float/2addr v1, v5

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->inset:F

    sub-float v5, v6, v5

    invoke-virtual {p1, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 307
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->thumbW:F

    div-float/2addr v1, v8

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->thumbW:F

    div-float/2addr v3, v8

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 308
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 309
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 310
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 311
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v1, v8

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v3, v8

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v4, v8

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v4, v8

    sub-float/2addr v6, v4

    invoke-virtual {p1, v1, v3, v0, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 312
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->r:Landroid/graphics/RectF;

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v0, v8

    sub-float v0, v9, v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->hairline:F

    div-float/2addr v1, v8

    sub-float/2addr v9, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v9, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 313
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 6

    .line 365
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 366
    const-string v0, "android.widget.SeekBar"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 367
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetformat(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;->of(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 368
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmin(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-static {v3, v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 370
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetenabledSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 371
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 372
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 373
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 375
    :cond_4f
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 317
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetenabledSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 318
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_f8

    .line 355
    return v2

    .line 351
    :pswitch_13
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->finished(I)V

    .line 352
    :cond_2a
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->dragging:Z

    .line 353
    return v2

    .line 326
    :pswitch_2d
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->scrolling:Z

    if-eqz v0, :cond_32

    return v2

    .line 327
    :cond_32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->downX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 328
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->downY:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 330
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-nez v4, :cond_61

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->slop:I

    int-to-float v4, v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_61

    cmpl-float v3, v3, v0

    if-lez v3, :cond_61

    .line 331
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->scrolling:Z

    .line 332
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 333
    return v2

    .line 335
    :cond_61
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-nez v1, :cond_7d

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->slop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7d

    .line 336
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->dragging:Z

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    .line 337
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz v0, :cond_7d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    invoke-interface {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->started()V

    .line 339
    :cond_7d
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->valueAtX(F)I

    move-result p1

    invoke-static {v0, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$mupdate(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;ILandroid/view/View;)V

    .line 340
    :cond_8e
    return v2

    .line 342
    :pswitch_8f
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->scrolling:Z

    if-nez v0, :cond_de

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-nez v0, :cond_aa

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->downY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->slop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_aa

    goto :goto_de

    .line 343
    :cond_aa
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    if-nez v0, :cond_c8

    .line 344
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz v0, :cond_bb

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    invoke-interface {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->started()V

    .line 345
    :cond_bb
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->valueAtX(F)I

    move-result p1

    invoke-static {v0, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$mupdate(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;ILandroid/view/View;)V

    .line 347
    :cond_c8
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->dragging:Z

    .line 348
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz p1, :cond_dd

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->finished(I)V

    .line 349
    :cond_dd
    return v2

    .line 342
    :cond_de
    :goto_de
    return v2

    .line 320
    :pswitch_df
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->downX:F

    .line 321
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->downY:F

    .line 322
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->scrolling:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->moved:Z

    .line 323
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 324
    return v2

    nop

    :pswitch_data_f8
    .packed-switch 0x0
        :pswitch_df
        :pswitch_8f
        :pswitch_2d
        :pswitch_13
    .end packed-switch
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 379
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetenabledSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 381
    :cond_d
    const v0, 0x102003d

    if-ne p1, v0, :cond_26

    if-eqz p2, :cond_26

    .line 382
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p1

    int-to-float p1, p1

    const-string v0, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_49

    .line 383
    :cond_26
    const/16 v0, 0x1000

    if-ne p1, v0, :cond_38

    .line 384
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p2

    add-int/2addr p1, p2

    goto :goto_49

    .line 385
    :cond_38
    const/16 v0, 0x2000

    if-ne p1, v0, :cond_70

    .line 386
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p2

    sub-int/2addr p1, p2

    .line 390
    :goto_49
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz p2, :cond_56

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->started()V

    .line 391
    :cond_56
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p2, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$mupdate(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;ILandroid/view/View;)V

    .line 392
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz p1, :cond_6e

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->-$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->finished(I)V

    .line 393
    :cond_6e
    const/4 p1, 0x1

    return p1

    .line 388
    :cond_70
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
