.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;
.super Landroid/view/View;
.source "ShoalBrightnessSlider.java"

# interfaces
.implements Lcom/android/systemui/animation/LaunchableView;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Pill"
.end annotation


# static fields
.field static final AUTO:I = 0x2

.field static final FLOOR:I = 0x1

.field private static final H:F = 28.0f

.field private static final ICON:F = 16.0f

.field static final NIGHT:I = 0x0

.field private static final PAD:F = 10.0f

.field private static final RADIUS:F = 14.0f

.field private static final TEXT_GAP:F = 5.0f

.field private static final TEXT_SP:F = 12.0f


# instance fields
.field active:Z

.field private cachedUnit:F

.field enabledLook:Z

.field private final fill:Landroid/graphics/Paint;

.field private final filled:Z

.field private final glyph:Landroid/graphics/Paint;

.field icon:Landroid/graphics/drawable/Drawable;

.field iconLit:Z

.field private final kind:I

.field private final metrics:Landroid/graphics/Paint$FontMetrics;

.field private final points:[F

.field private final r:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;

.field text:Ljava/lang/String;

.field private final textPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/content/Context;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1160
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    .line 1161
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1150
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->fill:Landroid/graphics/Paint;

    .line 1151
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->stroke:Landroid/graphics/Paint;

    .line 1152
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    .line 1153
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    .line 1154
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->r:Landroid/graphics/RectF;

    .line 1155
    new-instance p1, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->metrics:Landroid/graphics/Paint$FontMetrics;

    .line 1158
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    .line 1267
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->cachedUnit:F

    .line 1162
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->kind:I

    .line 1163
    if-ne p3, p2, :cond_3f

    const/16 p1, 0x14

    :goto_3c
    new-array p1, p1, [F

    goto :goto_46

    :cond_3f
    const/4 p1, 0x2

    if-ne p3, p1, :cond_45

    const/16 p1, 0x20

    goto :goto_3c

    :cond_45
    const/4 p1, 0x0

    :goto_46
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    .line 1164
    iput-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->filled:Z

    .line 1165
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->stroke:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1166
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1167
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    const/16 p3, 0x190

    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1168
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setClickable(Z)V

    .line 1169
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setFocusable(Z)V

    .line 1170
    return-void
.end method

.method private drawAuto(Landroid/graphics/Canvas;FI)V
    .registers 12

    .line 1286
    const/high16 v0, 0x41800000    # 16.0f

    div-float v3, p2, v0

    .line 1287
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1288
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1289
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 p3, 0x3fc00000    # 1.5f

    mul-float/2addr p3, v3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1290
    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p2, v3

    const p3, 0x40933333    # 4.6f

    mul-float/2addr p3, v3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1291
    const v6, 0x40c66666    # 6.2f

    const v7, 0x40eccccd    # 7.4f

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x41000000    # 8.0f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->rays(Landroid/graphics/Canvas;FFFFF)V

    .line 1292
    iget-object p1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const p2, 0x3f99999a    # 1.2f

    mul-float/2addr p2, v3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1293
    const/high16 v6, 0x41000000    # 8.0f

    const v7, 0x40b33333    # 5.6f

    const v4, 0x40c33333    # 6.1f

    const v5, 0x41233333    # 10.2f

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 1294
    const v6, 0x411e6666    # 9.9f

    const v7, 0x41233333    # 10.2f

    const/high16 v4, 0x41000000    # 8.0f

    const v5, 0x40b33333    # 5.6f

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 1295
    const v6, 0x41133333    # 9.2f

    const v7, 0x4109999a    # 8.6f

    const v4, 0x40d9999a    # 6.8f

    const v5, 0x4109999a    # 8.6f

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 1296
    return-void
.end method

.method private drawFloor(Landroid/graphics/Canvas;FI)V
    .registers 12

    .line 1300
    const/high16 v0, 0x41800000    # 16.0f

    div-float v3, p2, v0

    .line 1301
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1302
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1303
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 p3, 0x3fc00000    # 1.5f

    mul-float/2addr p3, v3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1304
    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p2, v3

    const p3, 0x40eccccd    # 7.4f

    mul-float/2addr p3, v3

    const v0, 0x40266666    # 2.6f

    mul-float/2addr v0, v3

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1305
    const v6, 0x4089999a    # 4.3f

    const v7, 0x40b9999a    # 5.8f

    const/high16 v4, 0x41000000    # 8.0f

    const v5, 0x40eccccd    # 7.4f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->rays(Landroid/graphics/Canvas;FFFFF)V

    .line 1306
    iget-object p1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p2, v3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1307
    const/high16 v6, 0x41600000    # 14.0f

    const v7, 0x4159999a    # 13.6f

    const/high16 v4, 0x40000000    # 2.0f

    const v5, 0x4159999a    # 13.6f

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 1308
    return-void
.end method

.method private drawMoon(Landroid/graphics/Canvas;FI)V
    .registers 20

    .line 1312
    move-object/from16 v0, p0

    const/high16 v1, 0x41800000    # 16.0f

    div-float v1, p2, v1

    .line 1313
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    move/from16 v3, p3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1314
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1315
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1316
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetrect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/graphics/RectF;

    move-result-object v2

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v4, v1

    const/high16 v5, 0x41580000    # 13.5f

    mul-float/2addr v5, v1

    invoke-virtual {v2, v4, v4, v5, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1317
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetrect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/graphics/RectF;

    move-result-object v5

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 v6, 0x428c0000    # 70.0f

    const/high16 v7, 0x435c0000    # 220.0f

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1318
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetrect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/graphics/RectF;

    move-result-object v2

    const/high16 v4, 0x40b00000    # 5.5f

    mul-float/2addr v4, v1

    const/high16 v5, 0x41700000    # 15.0f

    mul-float/2addr v5, v1

    const/high16 v6, 0x41300000    # 11.0f

    mul-float/2addr v1, v6

    invoke-virtual {v2, v4, v3, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1319
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetrect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/graphics/RectF;

    move-result-object v11

    const/4 v14, 0x0

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    const/high16 v12, 0x42dc0000    # 110.0f

    const/high16 v13, 0x42dc0000    # 110.0f

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1320
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFFF)V
    .registers 7

    .line 1262
    mul-float/2addr p3, p2

    mul-float/2addr p4, p2

    mul-float/2addr p5, p2

    mul-float/2addr p6, p2

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    move-object p0, p1

    move p1, p3

    move p3, p5

    move-object p5, p2

    move p2, p4

    move p4, p6

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1263
    return-void
.end method

.method private rays(Landroid/graphics/Canvas;FFFFF)V
    .registers 13

    .line 1270
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->cachedUnit:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_51

    .line 1271
    const/4 v0, 0x0

    :goto_7
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    array-length v1, v1

    if-ge v0, v1, :cond_4f

    .line 1272
    div-int/lit8 v1, v0, 0x4

    mul-int/lit8 v1, v1, 0x2d

    int-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide v3, 0x4066800000000000L    # 180.0

    div-double/2addr v1, v3

    .line 1273
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    neg-float v1, v1

    .line 1274
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    mul-float v4, v3, p5

    add-float/2addr v4, p3

    mul-float/2addr v4, p2

    aput v4, v2, v0

    .line 1275
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    add-int/lit8 v4, v0, 0x1

    mul-float v5, v1, p5

    add-float/2addr v5, p4

    mul-float/2addr v5, p2

    aput v5, v2, v4

    .line 1276
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    add-int/lit8 v4, v0, 0x2

    mul-float/2addr v3, p6

    add-float/2addr v3, p3

    mul-float/2addr v3, p2

    aput v3, v2, v4

    .line 1277
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    add-int/lit8 v3, v0, 0x3

    mul-float/2addr v1, p6

    add-float/2addr v1, p4

    mul-float/2addr v1, p2

    aput v1, v2, v3

    .line 1271
    add-int/lit8 v0, v0, 0x4

    goto :goto_7

    .line 1279
    :cond_4f
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->cachedUnit:F

    .line 1281
    :cond_51
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->points:[F

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    .line 1282
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 1179
    const-string v0, "android.widget.Button"

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 1192
    :try_start_0
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 1193
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->filled:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_14

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    if-eqz v3, :cond_14

    move v3, v5

    goto :goto_15

    :cond_14
    move v3, v4

    .line 1196
    :goto_15
    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v3, :cond_2b

    .line 1197
    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessOnAccent:I

    iget-boolean v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    if-eqz v7, :cond_21

    move v7, v8

    goto :goto_24

    :cond_21
    const v7, 0x3ecccccd    # 0.4f

    :goto_24
    invoke-static {v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v6

    .line 1198
    move v9, v6

    move v6, v4

    goto :goto_47

    .line 1199
    :cond_2b
    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    if-eqz v6, :cond_3a

    .line 1200
    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    if-eqz v6, :cond_36

    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentText:I

    goto :goto_38

    :cond_36
    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentDimmed:I

    .line 1201
    :goto_38
    move v9, v6

    goto :goto_47

    .line 1203
    :cond_3a
    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    if-eqz v6, :cond_41

    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    goto :goto_43

    :cond_41
    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabelDimmed:I

    .line 1204
    :goto_43
    iget v7, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessHairline:I

    move v9, v6

    move v6, v7

    .line 1206
    :goto_47
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v7, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v7

    .line 1207
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getWidth()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getHeight()I

    move-result v12

    int-to-float v12, v12

    const/4 v13, 0x0

    invoke-virtual {v10, v13, v13, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1208
    if-eqz v3, :cond_6f

    .line 1209
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->fill:Landroid/graphics/Paint;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccent:I

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1210
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v7, v7, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1212
    :cond_6f
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v2

    const/high16 v10, 0x40000000    # 2.0f

    if-eqz v2, :cond_a1

    .line 1213
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    if-eqz v3, :cond_80

    const/high16 v3, 0x3fc00000    # 1.5f

    goto :goto_81

    :cond_80
    move v3, v8

    :goto_81
    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1214
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1215
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1216
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->r:Landroid/graphics/RectF;

    div-float/2addr v2, v10

    invoke-virtual {v3, v2, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 1217
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->r:Landroid/graphics/RectF;

    sub-float/2addr v7, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v7, v7, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1219
    :cond_a1
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v2

    .line 1220
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v2

    div-float/2addr v6, v10

    .line 1221
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getLayoutDirection()I

    move-result v7

    if-ne v7, v5, :cond_c0

    move v11, v5

    goto :goto_c1

    :cond_c0
    move v11, v4

    .line 1222
    :goto_c1
    if-eqz v11, :cond_cb

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v3

    sub-float v3, v4, v2

    :cond_cb
    move v12, v3

    .line 1223
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->kind:I

    if-nez v3, :cond_10f

    .line 1224
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_101

    .line 1226
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->iconLit:Z

    if-nez v3, :cond_e6

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    if-nez v3, :cond_dd

    goto :goto_e6

    :cond_dd
    const v3, 0x3f19999a    # 0.6f

    invoke-static {v9, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v3

    move v7, v3

    goto :goto_e7

    :cond_e6
    :goto_e6
    move v7, v9

    .line 1227
    :goto_e7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 1228
    move v5, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->icon:Landroid/graphics/drawable/Drawable;

    div-float v4, v5, v10

    move v13, v6

    move v6, v3

    add-float v3, v12, v4

    add-float/2addr v4, v13

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V

    move v2, v5

    .line 1229
    goto :goto_124

    .line 1230
    :cond_101
    move v13, v6

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1231
    invoke-virtual {p1, v12, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1232
    invoke-direct {p0, p1, v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->drawMoon(Landroid/graphics/Canvas;FI)V

    .line 1233
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_124

    .line 1236
    :cond_10f
    move v13, v6

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1237
    invoke-virtual {p1, v12, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1238
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->kind:I

    if-ne v3, v5, :cond_11e

    invoke-direct {p0, p1, v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->drawFloor(Landroid/graphics/Canvas;FI)V

    goto :goto_121

    :cond_11e
    invoke-direct {p0, p1, v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->drawAuto(Landroid/graphics/Canvas;FI)V

    .line 1239
    :goto_121
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1241
    :goto_124
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    if-eqz v3, :cond_190

    .line 1242
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1243
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->metrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 1244
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v10

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v4, v4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v5

    div-float/2addr v4, v10

    sub-float/2addr v3, v4

    .line 1245
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 1246
    const/high16 v5, 0x40a00000    # 5.0f

    if-eqz v11, :cond_15a

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v2

    sub-float/2addr v12, v2

    sub-float/2addr v12, v4

    goto :goto_162

    :cond_15a
    add-float/2addr v12, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v2

    add-float/2addr v12, v2

    .line 1247
    :goto_162
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v6, 0x42240000    # 41.0f

    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v5

    sub-float/2addr v2, v5

    .line 1248
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5
    :try_end_174
    .catchall {:try_start_0 .. :try_end_174} :catchall_191

    .line 1250
    :try_start_174
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$smrowFit(FF)F

    move-result v2

    if-eqz v11, :cond_17c

    add-float/2addr v4, v12

    goto :goto_17d

    :cond_17c
    move v4, v12

    :goto_17d
    invoke-virtual {p1, v2, v8, v4, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 1251
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v12, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_187
    .catchall {:try_start_174 .. :try_end_187} :catchall_18b

    .line 1253
    :try_start_187
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1254
    goto :goto_190

    .line 1253
    :catchall_18b
    move-exception v0

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1254
    throw v0
    :try_end_190
    .catchall {:try_start_187 .. :try_end_190} :catchall_191

    .line 1258
    :cond_190
    :goto_190
    goto :goto_199

    .line 1256
    :catchall_191
    move-exception v0

    .line 1257
    const-string v1, "ShoalQs"

    const-string v2, "brightness: pill draw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1259
    :goto_199
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 1184
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$msp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mfitRowHeight(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/graphics/Paint;F)V

    .line 1185
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->textPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    add-float/2addr p1, p2

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 1186
    :goto_26
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v0, 0x42100000    # 36.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result p2

    add-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setMeasuredDimension(II)V

    .line 1187
    return-void
.end method

.method public setShouldBlockVisibilityChanges(Z)V
    .registers 2

    .line 1175
    return-void
.end method
