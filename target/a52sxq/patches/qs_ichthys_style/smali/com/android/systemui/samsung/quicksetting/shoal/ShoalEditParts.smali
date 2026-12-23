.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.super Ljava/lang/Object;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Title;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;
    }
.end annotation


# static fields
.field static final ACCENT:I = 0x0

.field static final ACTION_HEIGHT:F = 44.0f

.field static final AUTO_SCROLL_MILLIS_PER_PIXEL:I = 0x2

.field static final AUTO_SCROLL_ZONE:F = 48.0f

.field static final BLEED:F = 16.0f

.field static final BUTTON:F = 36.0f

.field static final CHEVRON_UP:I = 0x3

.field static final CHIP_HEIGHT:F = 30.0f

.field static final CLOSE:I = 0x2

.field static final COLLAPSED_CELL_SPACING:F = 4.0f

.field static final COLLAPSED_CIRCLE:F = 40.0f

.field static final COLLAPSED_MIN_GAP:F = 6.0f

.field static final COLLAPSED_ROW_GAP:F = 8.0f

.field static final DASH_OFF:F = 3.0f

.field static final DASH_ON:F = 4.0f

.field static final DASH_STROKE:F = 1.5f

.field static final DISABLED_ALPHA:F = 0.38f

.field static final FREE_SLOT_ALPHA:F = 0.6f

.field static final MARK_FILL_ALPHA:F = 0.14f

.field static final MEDIUM:I = 0x1f4

.field static final MINUS:I = 0x1

.field static final NORMAL:I = 0x190

.field static final OUTLINE:I = 0x2

.field static final PENDING_TIMEOUT_MILLIS:J = 0x5dcL

.field static final PLUS:I = 0x0

.field static final SECTION_LABEL_HEIGHT:F = 26.0f

.field static final SELECTION_GAP:F = 2.0f

.field static final SELECTION_STROKE:F = 2.0f

.field static final SEMI_BOLD:I = 0x258

.field static final SPRING:Landroid/animation/TimeInterpolator;

.field static final SPRING_MS:J = 0x1ceL

.field static final SPRING_W:D = 20.0

.field static final STEPPER_VALUE_WIDTH:F = 20.0f

.field static final TABS_HEIGHT:F = 34.0f

.field static final TABS_INSET:F = 3.0f

.field static final TILE:I = 0x1

.field static final TOP_BAR_HEIGHT:F = 56.0f

.field static final TRAY_COLUMNS:I = 0x5

.field static final TRAY_GRID_MAX_HEIGHT:F = 212.0f

.field static final TRAY_ITEM_WIDTH:F = 62.0f

.field static final TRAY_RADIUS:F = 22.0f

.field static final UNDO:I = 0x4

.field private static sDisplay:Landroid/graphics/Typeface;

.field private static sMono:Landroid/graphics/Typeface;

.field private static sText:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 76
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->SPRING:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static barSp(Landroid/content/Context;F)F
    .registers 4

    .line 367
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    const v1, 0x3fa66666    # 1.3f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr p1, v0

    .line 368
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    .line 367
    return p1
.end method

.method static boundsIn(Landroid/view/View;Landroid/view/View;)Landroid/graphics/RectF;
    .registers 5

    .line 720
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 721
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 722
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 723
    const/4 p1, 0x0

    aget v2, v1, p1

    aget p1, v0, p1

    sub-int/2addr v2, p1

    int-to-float p1, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    aget v0, v0, v2

    sub-int/2addr v1, v0

    int-to-float v0, v1

    .line 724
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p0, v0

    invoke-direct {v1, p1, v0, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method static dashed(Landroid/content/Context;I)Landroid/graphics/Paint;
    .registers 8

    .line 445
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 446
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 447
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 448
    new-instance v2, Landroid/graphics/DashPathEffect;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result p0

    const/4 v4, 0x2

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v3, v4, v5

    aput p0, v4, v1

    const/4 p0, 0x0

    invoke-direct {v2, v4, p0}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 449
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 450
    return-object v0
.end method

.method static display(I)Landroid/graphics/Typeface;
    .registers 3

    .line 339
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sDisplay:Landroid/graphics/Typeface;

    if-nez v0, :cond_e

    const-string v0, "syne"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->family(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sDisplay:Landroid/graphics/Typeface;

    .line 340
    :cond_e
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sDisplay:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static dp(Landroid/content/Context;F)F
    .registers 2

    .line 358
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static drawUndo(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;Z)V
    .registers 22

    .line 552
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 553
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 554
    const/high16 v3, 0x43a00000    # 320.0f

    const/high16 v4, 0x443e0000    # 760.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 555
    const v5, 0x443b2000    # 748.5f

    const v6, 0x43978000    # 303.0f

    const v7, 0x4391c000    # 291.5f

    invoke-virtual {v2, v6, v4, v7, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 556
    const/high16 v5, 0x438c0000    # 280.0f

    const v8, 0x44384000    # 737.0f

    const/high16 v9, 0x44340000    # 720.0f

    invoke-virtual {v2, v5, v8, v5, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 557
    const v8, 0x442fc000    # 703.0f

    const v10, 0x442ce000    # 691.5f

    invoke-virtual {v2, v5, v8, v7, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 558
    const/high16 v5, 0x442a0000    # 680.0f

    invoke-virtual {v2, v6, v5, v3, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 559
    const/high16 v6, 0x440d0000    # 564.0f

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 560
    const/high16 v7, 0x44200000    # 640.0f

    const v8, 0x441cc000    # 627.0f

    const v10, 0x44286000    # 673.5f

    invoke-virtual {v2, v8, v5, v10, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 561
    const/high16 v5, 0x44160000    # 600.0f

    const/high16 v7, 0x44070000    # 540.0f

    invoke-virtual {v2, v9, v5, v9, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 562
    const/high16 v5, 0x43dc0000    # 440.0f

    const/high16 v11, 0x43f00000    # 480.0f

    invoke-virtual {v2, v9, v11, v10, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 563
    const/high16 v5, 0x43c80000    # 400.0f

    invoke-virtual {v2, v8, v5, v6, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 564
    const/high16 v8, 0x439c0000    # 312.0f

    invoke-virtual {v2, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 565
    const/high16 v5, 0x43ee0000    # 476.0f

    const/high16 v9, 0x43c20000    # 388.0f

    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 566
    const v5, 0x43f38000    # 487.0f

    const/high16 v10, 0x43fc0000    # 504.0f

    const v12, 0x43c78000    # 399.0f

    invoke-virtual {v2, v12, v5, v12, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 567
    const v5, 0x44024000    # 521.0f

    const/high16 v10, 0x44050000    # 532.0f

    invoke-virtual {v2, v12, v5, v9, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 568
    const v5, 0x43bc8000    # 377.0f

    const v10, 0x4407c000    # 543.0f

    const/high16 v13, 0x43b40000    # 360.0f

    invoke-virtual {v2, v5, v10, v13, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 569
    const/high16 v5, 0x44050000    # 532.0f

    const v14, 0x43ab8000    # 343.0f

    const/high16 v15, 0x43a60000    # 332.0f

    invoke-virtual {v2, v14, v10, v15, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 570
    const/high16 v5, 0x433c0000    # 188.0f

    invoke-virtual {v2, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 571
    const v10, 0x43338000    # 179.5f

    const v14, 0x43bb8000    # 375.0f

    const/high16 v11, 0x43360000    # 182.0f

    const/high16 v4, 0x43bf0000    # 382.0f

    invoke-virtual {v2, v11, v4, v10, v14}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 572
    const/high16 v4, 0x43b80000    # 368.0f

    const/high16 v10, 0x43310000    # 177.0f

    invoke-virtual {v2, v10, v4, v10, v13}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 573
    const v4, 0x43338000    # 179.5f

    const v11, 0x43ac8000    # 345.0f

    const/high16 v14, 0x43b00000    # 352.0f

    invoke-virtual {v2, v10, v14, v4, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 574
    const/high16 v4, 0x43360000    # 182.0f

    const/high16 v11, 0x43a90000    # 338.0f

    invoke-virtual {v2, v4, v11, v5, v15}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 575
    invoke-virtual {v2, v15, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 576
    const v4, 0x43ab8000    # 343.0f

    invoke-virtual {v2, v4, v10, v13, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 577
    const v4, 0x43bc8000    # 377.0f

    invoke-virtual {v2, v4, v10, v9, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 578
    const/high16 v4, 0x43470000    # 199.0f

    const/high16 v5, 0x43580000    # 216.0f

    invoke-virtual {v2, v12, v4, v12, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 579
    const/high16 v4, 0x43690000    # 233.0f

    const/high16 v5, 0x43740000    # 244.0f

    invoke-virtual {v2, v12, v4, v9, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 580
    invoke-virtual {v2, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 581
    invoke-virtual {v2, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 582
    const v4, 0x4436a000    # 730.5f

    const v5, 0x43bf8000    # 383.0f

    const v8, 0x44254000    # 661.0f

    invoke-virtual {v2, v8, v3, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 583
    const/high16 v4, 0x43df0000    # 446.0f

    const/high16 v5, 0x44480000    # 800.0f

    invoke-virtual {v2, v5, v4, v5, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 584
    const v4, 0x4436a000    # 730.5f

    const v7, 0x442e4000    # 697.0f

    const v8, 0x441e8000    # 634.0f

    invoke-virtual {v2, v5, v8, v4, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 585
    const v4, 0x44254000    # 661.0f

    const/high16 v5, 0x443e0000    # 760.0f

    invoke-virtual {v2, v4, v5, v6, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 586
    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 587
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 588
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 589
    invoke-virtual/range {p0 .. p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 590
    const/high16 v4, 0x44700000    # 960.0f

    div-float v4, p3, v4

    invoke-virtual {v0, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 591
    if-eqz p5, :cond_124

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x43f00000    # 480.0f

    invoke-virtual {v0, v4, v5, v6, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 592
    :cond_124
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 593
    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 594
    return-void
.end method

.method private static family(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    .registers 4

    .line 333
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 334
    invoke-static {p0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    .line 335
    if-eqz p0, :cond_12

    if-eq p0, v0, :cond_12

    move-object p1, p0

    :cond_12
    return-object p1
.end method

.method static glyph(Landroid/graphics/Canvas;Landroid/content/Context;IFFFI)V
    .registers 17

    .line 527
    new-instance v4, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 528
    move/from16 v0, p6

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 529
    const/4 v7, 0x0

    const/4 v0, 0x4

    if-ne p2, v0, :cond_28

    .line 530
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p1

    if-ne p1, v6, :cond_1f

    move v5, v6

    goto :goto_20

    :cond_1f
    move v5, v7

    .line 531
    :goto_20
    move-object v0, p0

    move v1, p3

    move v2, p4

    move v3, p5

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->drawUndo(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;Z)V

    .line 532
    return-void

    .line 534
    :cond_28
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 535
    const v1, 0x3fe66666    # 1.8f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 536
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 538
    const/4 p1, 0x2

    packed-switch p2, :pswitch_data_9e

    .line 542
    new-array p2, p1, [[F

    new-array v1, v0, [F

    fill-array-data v1, :array_a8

    aput-object v1, p2, v7

    new-array v0, v0, [F

    fill-array-data v0, :array_b4

    aput-object v0, p2, v6

    goto :goto_7c

    .line 541
    :pswitch_51
    new-array p2, p1, [[F

    new-array v1, v0, [F

    fill-array-data v1, :array_c0

    aput-object v1, p2, v7

    new-array v0, v0, [F

    fill-array-data v0, :array_cc

    aput-object v0, p2, v6

    goto :goto_7c

    .line 540
    :pswitch_62
    new-array p2, v6, [[F

    new-array v0, v0, [F

    fill-array-data v0, :array_d8

    aput-object v0, p2, v7

    goto :goto_7c

    .line 539
    :pswitch_6c
    new-array p2, p1, [[F

    new-array v1, v0, [F

    fill-array-data v1, :array_e4

    aput-object v1, p2, v7

    new-array v0, v0, [F

    fill-array-data v0, :array_f0

    aput-object v0, p2, v6

    .line 544
    :goto_7c
    array-length v8, p2

    move v9, v7

    :goto_7e
    if-ge v9, v8, :cond_9d

    aget-object v0, p2, v9

    aget v1, v0, v7

    mul-float/2addr v1, p5

    add-float/2addr v1, p3

    aget v2, v0, v6

    mul-float/2addr v2, p5

    add-float/2addr v2, p4

    aget v3, v0, p1

    mul-float/2addr v3, p5

    add-float/2addr v3, p3

    const/4 v5, 0x3

    aget v0, v0, v5

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    move-object v5, v4

    move v4, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v4, v5

    add-int/lit8 v9, v9, 0x1

    goto :goto_7e

    .line 545
    :cond_9d
    return-void

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_6c
        :pswitch_62
        :pswitch_51
    .end packed-switch

    :array_a8
    .array-data 4
        0x3e800000    # 0.25f
        0x3f1eb852    # 0.62f
        0x3f000000    # 0.5f
        0x3ec28f5c    # 0.38f
    .end array-data

    :array_b4
    .array-data 4
        0x3f000000    # 0.5f
        0x3ec28f5c    # 0.38f
        0x3f400000    # 0.75f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_c0
    .array-data 4
        0x3e800000    # 0.25f
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
        0x3f400000    # 0.75f
    .end array-data

    :array_cc
    .array-data 4
        0x3f400000    # 0.75f
        0x3e800000    # 0.25f
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
    .end array-data

    :array_d8
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
        0x3f000000    # 0.5f
    .end array-data

    :array_e4
    .array-data 4
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_f0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
        0x3f000000    # 0.5f
    .end array-data
.end method

.method static synthetic lambda$static$0(F)F
    .registers 7

    .line 77
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    .line 78
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    return v0

    .line 79
    :cond_d
    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    float-to-double v2, p0

    mul-double/2addr v2, v0

    const-wide v0, 0x3fdd916872b020c5L    # 0.462

    mul-double/2addr v2, v0

    .line 80
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double v4, v2, v0

    neg-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v4, v2

    sub-double/2addr v0, v4

    double-to-float p0, v0

    return p0
.end method

.method static lineHeight(Landroid/widget/TextView;F)V
    .registers 4

    .line 427
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 428
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    .line 429
    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v1, v0

    int-to-float v0, v1

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 430
    return-void
.end method

.method static mono(I)Landroid/graphics/Typeface;
    .registers 3

    .line 344
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sMono:Landroid/graphics/Typeface;

    if-nez v0, :cond_e

    const-string v0, "jetbrains-mono"

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->family(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sMono:Landroid/graphics/Typeface;

    .line 345
    :cond_e
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sMono:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static px(Landroid/content/Context;F)I
    .registers 2

    .line 362
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static space(Landroid/content/Context;)Landroid/view/View;
    .registers 2

    .line 715
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 435
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    const-string v2, "com.android.systemui"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 436
    if-eqz p1, :cond_13

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_14

    return-object p0

    .line 438
    :cond_13
    goto :goto_15

    .line 437
    :catchall_14
    move-exception p0

    .line 439
    :goto_15
    return-object p2
.end method

.method static text(I)Landroid/graphics/Typeface;
    .registers 3

    .line 349
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sText:Landroid/graphics/Typeface;

    if-nez v0, :cond_e

    const-string v0, "instrument-sans"

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->family(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sText:Landroid/graphics/Typeface;

    .line 350
    :cond_e
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->sText:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;
    .registers 6

    .line 409
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 410
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 411
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 412
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 413
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 414
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 415
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 416
    const/4 p0, 0x1

    if-ne p4, p0, :cond_21

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 417
    :cond_21
    return-object v0
.end method

.method static tracking(Landroid/widget/TextView;F)V
    .registers 2

    .line 422
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 423
    return-void
.end method
