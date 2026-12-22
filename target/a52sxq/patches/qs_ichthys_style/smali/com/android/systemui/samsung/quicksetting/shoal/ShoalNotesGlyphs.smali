.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesGlyphs;
.super Ljava/lang/Object;
.source "ShoalNotesGlyphs.java"


# static fields
.field static final CHECK:I = 0x9

.field static final CLIPBOARD:I = 0x8

.field static final CLOSE:I = 0xa

.field static final COPY:I = 0x3

.field static final EYE:I = 0x2

.field static final LIST:I = 0x6

.field static final LOCK:I = 0x1

.field static final PIN:I = 0x0

.field static final SHARE:I = 0x4

.field static final TINT:I = 0x7

.field static final TRASH:I = 0x5


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;Landroid/graphics/Path;)V
    .registers 35

    .line 19
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p7

    const/high16 v3, 0x41c00000    # 24.0f

    div-float v9, p4, v3

    .line 20
    move/from16 v3, p5

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 21
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 22
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 23
    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 24
    const v3, 0x3fe66666    # 1.8f

    mul-float/2addr v3, v9

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 25
    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 26
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    .line 27
    move/from16 v3, p2

    move/from16 v4, p3

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 28
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    .line 29
    const/high16 v4, 0x40f00000    # 7.5f

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41280000    # 10.5f

    const/high16 v7, 0x41600000    # 14.0f

    const/high16 v8, 0x41580000    # 13.5f

    const/high16 v10, 0x40e00000    # 7.0f

    const/high16 v11, 0x41680000    # 14.5f

    const/high16 v12, 0x40900000    # 4.5f

    const/high16 v13, 0x419c0000    # 19.5f

    const/high16 v14, 0x41900000    # 18.0f

    const/high16 v15, 0x41800000    # 16.0f

    const/high16 v16, 0x41980000    # 19.0f

    const/high16 v17, 0x41200000    # 10.0f

    const/high16 v18, 0x41700000    # 15.0f

    const/high16 v19, 0x40600000    # 3.5f

    const/high16 v20, 0x41100000    # 9.0f

    const/high16 v21, 0x40a00000    # 5.0f

    const/high16 v22, 0x41a40000    # 20.5f

    const/high16 v23, 0x41400000    # 12.0f

    const/high16 v24, 0x40200000    # 2.5f

    const/high16 v25, 0x418c0000    # 17.5f

    const/high16 v26, 0x40d00000    # 6.5f

    packed-switch p1, :pswitch_data_2ba

    .line 135
    mul-float v3, v9, v26

    invoke-virtual {v2, v3, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 136
    mul-float v9, v9, v25

    invoke-virtual {v2, v9, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 137
    invoke-virtual {v2, v9, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 138
    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 139
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2b5

    .line 128
    :pswitch_7b
    const v3, 0x4019999a    # 2.4f

    mul-float/2addr v3, v9

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 129
    mul-float v3, v9, v21

    const/high16 v4, 0x41480000    # 12.5f

    mul-float/2addr v4, v9

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 130
    mul-float v3, v9, v17

    mul-float v4, v9, v25

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 131
    mul-float v3, v9, v16

    mul-float/2addr v9, v10

    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 132
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 133
    goto/16 :goto_2b5

    .line 122
    :pswitch_9c
    mul-float v2, v9, v21

    mul-float v4, v9, v16

    const/high16 v5, 0x41a80000    # 21.0f

    mul-float/2addr v5, v9

    invoke-virtual {v3, v2, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 123
    mul-float v2, v9, v24

    invoke-virtual {v0, v3, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 124
    mul-float v2, v9, v20

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v9

    mul-float v5, v9, v18

    mul-float/2addr v10, v9

    invoke-virtual {v3, v2, v4, v5, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 125
    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v9, v2

    invoke-virtual {v0, v3, v9, v9, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 126
    goto/16 :goto_2b5

    .line 114
    :pswitch_be
    mul-float v10, v9, v23

    mul-float v12, v9, v19

    invoke-virtual {v2, v10, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 115
    mul-float v3, v9, v5

    mul-float v4, v9, v20

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v9

    const/high16 v6, 0x41380000    # 11.5f

    mul-float/2addr v6, v9

    mul-float v8, v9, v11

    move v7, v5

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 116
    move/from16 v20, v4

    move v3, v5

    move v11, v6

    move v13, v8

    mul-float v4, v9, v14

    const v2, 0x410b3333    # 8.7f

    mul-float v5, v9, v2

    mul-float v6, v9, v22

    move v8, v6

    move-object/from16 v2, p7

    move v7, v10

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 117
    move v3, v4

    move v4, v6

    move/from16 v23, v7

    const v2, 0x4174cccd    # 15.3f

    mul-float/2addr v2, v9

    move v6, v3

    move v7, v3

    move v5, v3

    move v8, v13

    move v3, v2

    move-object/from16 v2, p7

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 118
    move v3, v5

    mul-float v5, v9, v15

    move v4, v11

    move v8, v12

    move/from16 v6, v20

    move/from16 v7, v23

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 119
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 120
    goto/16 :goto_2b5

    .line 100
    :pswitch_10d
    mul-float v4, v9, v19

    mul-float/2addr v12, v9

    const/high16 v5, 0x41080000    # 8.5f

    mul-float/2addr v5, v9

    const/high16 v6, 0x41180000    # 9.5f

    mul-float/2addr v6, v9

    invoke-virtual {v3, v4, v12, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 101
    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v6, v9

    invoke-virtual {v0, v3, v6, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 102
    mul-float/2addr v11, v9

    mul-float/2addr v13, v9

    invoke-virtual {v3, v4, v11, v5, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 103
    invoke-virtual {v0, v3, v6, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 104
    const v3, 0x4099999a    # 4.8f

    mul-float/2addr v3, v9

    const/high16 v4, 0x41880000    # 17.0f

    mul-float/2addr v4, v9

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 105
    const v3, 0x40b9999a    # 5.8f

    mul-float/2addr v3, v9

    mul-float/2addr v14, v9

    invoke-virtual {v2, v3, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 106
    const v3, 0x40eccccd    # 7.4f

    mul-float/2addr v3, v9

    const v5, 0x417ccccd    # 15.8f

    mul-float/2addr v5, v9

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 107
    const/high16 v3, 0x41380000    # 11.5f

    mul-float/2addr v3, v9

    mul-float/2addr v10, v9

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 108
    mul-float v9, v9, v22

    invoke-virtual {v2, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 109
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 110
    invoke-virtual {v2, v9, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 111
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 112
    goto/16 :goto_2b5

    .line 83
    :pswitch_15b
    mul-float/2addr v12, v9

    mul-float v3, v9, v26

    invoke-virtual {v2, v12, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 84
    mul-float/2addr v13, v9

    invoke-virtual {v2, v13, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 85
    const/high16 v5, 0x41180000    # 9.5f

    mul-float/2addr v5, v9

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 86
    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v8, v9

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 87
    mul-float/2addr v11, v9

    invoke-virtual {v2, v11, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 88
    invoke-virtual {v2, v11, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 89
    invoke-virtual {v2, v3, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 90
    mul-float/2addr v4, v9

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v5, v9

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 91
    const/high16 v4, 0x41840000    # 16.5f

    mul-float/2addr v4, v9

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 92
    mul-float v4, v9, v25

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 93
    mul-float v3, v9, v17

    mul-float/2addr v6, v9

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 94
    mul-float/2addr v15, v9

    invoke-virtual {v2, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 95
    mul-float/2addr v9, v7

    invoke-virtual {v2, v9, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 96
    invoke-virtual {v2, v9, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 97
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 98
    goto/16 :goto_2b5

    .line 73
    :pswitch_1a3
    mul-float v3, v9, v25

    const/high16 v4, 0x40b00000    # 5.5f

    mul-float/2addr v4, v9

    mul-float v5, v9, v24

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 74
    mul-float v4, v9, v26

    mul-float v6, v9, v23

    invoke-virtual {v0, v4, v6, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 75
    const/high16 v4, 0x41940000    # 18.5f

    mul-float/2addr v4, v9

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 76
    const v3, 0x410b3333    # 8.7f

    mul-float/2addr v3, v9

    const v4, 0x412b3333    # 10.7f

    mul-float/2addr v4, v9

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 77
    const v4, 0x4174cccd    # 15.3f

    mul-float/2addr v4, v9

    const v5, 0x40d9999a    # 6.8f

    mul-float/2addr v5, v9

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 78
    const v5, 0x4154cccd    # 13.3f

    mul-float/2addr v5, v9

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 79
    const v3, 0x4189999a    # 17.2f

    mul-float/2addr v9, v3

    invoke-virtual {v2, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 81
    goto/16 :goto_2b5

    .line 60
    :pswitch_1e3
    const/high16 v4, 0x41080000    # 8.5f

    mul-float v10, v9, v4

    mul-float/2addr v13, v9

    invoke-virtual {v3, v10, v10, v13, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 61
    mul-float v4, v9, v24

    invoke-virtual {v0, v3, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 62
    const/high16 v3, 0x41780000    # 15.5f

    mul-float/2addr v3, v9

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 63
    mul-float v11, v9, v26

    invoke-virtual {v2, v3, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 64
    mul-float v4, v9, v21

    mul-float v5, v9, v18

    mul-float v6, v9, v12

    mul-float v7, v9, v8

    move v8, v6

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 65
    move v9, v3

    move v3, v4

    move v12, v5

    move v4, v6

    move v13, v7

    invoke-virtual {v2, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 66
    move v5, v4

    move v6, v3

    move v7, v4

    move v8, v11

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 67
    invoke-virtual {v2, v4, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 68
    move v7, v8

    move v8, v9

    move v5, v3

    move v3, v4

    move v6, v9

    move v4, v12

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 69
    invoke-virtual {v2, v10, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 70
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 71
    goto/16 :goto_2b5

    .line 53
    :pswitch_22a
    mul-float v10, v9, v24

    mul-float v8, v9, v23

    invoke-virtual {v2, v10, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 54
    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v9

    const/high16 v4, 0x40b00000    # 5.5f

    mul-float/2addr v4, v9

    mul-float v5, v9, v14

    const/high16 v6, 0x41ac0000    # 21.5f

    mul-float v7, v9, v6

    move v6, v4

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 55
    const/high16 v2, 0x41940000    # 18.5f

    mul-float v4, v9, v2

    move v6, v4

    move v2, v5

    move v5, v3

    move v3, v2

    move-object/from16 v2, p7

    move v7, v10

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 56
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 57
    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v9, v2

    invoke-virtual {v0, v8, v8, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 58
    goto :goto_2b5

    .line 44
    :pswitch_259
    mul-float v7, v9, v21

    mul-float v10, v9, v6

    mul-float v6, v9, v16

    mul-float v8, v9, v22

    invoke-virtual {v3, v7, v10, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 45
    mul-float v6, v9, v24

    invoke-virtual {v0, v3, v6, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 46
    mul-float v3, v9, v5

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 47
    mul-float v8, v9, v4

    invoke-virtual {v2, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 48
    mul-float v5, v9, v15

    move v4, v6

    move v7, v5

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 49
    invoke-virtual {v2, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 50
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 51
    goto :goto_2b5

    .line 31
    :pswitch_281
    mul-float v3, v9, v20

    mul-float v4, v9, v19

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 32
    mul-float v5, v9, v18

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 33
    mul-float v5, v9, v17

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 34
    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 35
    mul-float v5, v9, v26

    mul-float/2addr v8, v9

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 36
    mul-float v5, v9, v25

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 37
    mul-float/2addr v7, v9

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 38
    invoke-virtual {v2, v7, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 39
    mul-float v3, v9, v23

    invoke-virtual {v2, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 40
    mul-float v9, v9, v22

    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 41
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 42
    nop

    .line 142
    :goto_2b5
    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    .line 143
    return-void

    nop

    :pswitch_data_2ba
    .packed-switch 0x0
        :pswitch_281
        :pswitch_259
        :pswitch_22a
        :pswitch_1e3
        :pswitch_1a3
        :pswitch_15b
        :pswitch_10d
        :pswitch_be
        :pswitch_9c
        :pswitch_7b
    .end packed-switch
.end method
