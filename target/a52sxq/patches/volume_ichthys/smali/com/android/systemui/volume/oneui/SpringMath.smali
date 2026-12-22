.class public final Lcom/android/systemui/volume/oneui/SpringMath;
.super Ljava/lang/Object;
.source "SpringMath.java"


# static fields
.field public static final COMPOSE_DEFAULT_THRESHOLD:F = 0.01f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static composeDurationMillis(FFFFFF)J
    .registers 16

    .line 62
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_b

    const-wide p0, 0x8637bd05af6L

    return-wide p0

    .line 63
    :cond_b
    float-to-double v0, p0

    float-to-double v2, p1

    float-to-double p0, p4

    float-to-double p4, p5

    div-double v4, p0, p4

    sub-float/2addr p2, p3

    float-to-double p0, p2

    div-double v6, p0, p4

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v0 .. v9}, Lcom/android/systemui/volume/oneui/SpringMath;->estimateAnimationDurationMillis(DDDDD)J

    move-result-wide p0

    return-wide p0
.end method

.method public static dynAtEquilibrium(FFFF)Z
    .registers 5

    .line 183
    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr p3, v0

    .line 184
    const/high16 v0, 0x427a0000    # 62.5f

    mul-float/2addr v0, p3

    .line 185
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_19

    sub-float/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p3

    if-gez p0, :cond_19

    const/4 p0, 0x1

    goto :goto_1a

    :cond_19
    const/4 p0, 0x0

    :goto_1a
    return p0
.end method

.method static estimateAnimationDurationMillis(DDDDD)J
    .registers 35

    .line 70
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double v0, v0, p2

    invoke-static/range {p0 .. p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    .line 71
    mul-double v2, v0, v0

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    mul-double v4, v4, p0

    sub-double/2addr v2, v4

    .line 72
    const-wide/16 v4, 0x0

    cmpg-double v6, v2, v4

    if-gez v6, :cond_18

    move-wide v7, v4

    goto :goto_1c

    :cond_18
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    .line 73
    :goto_1c
    if-gez v6, :cond_26

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    .line 74
    :cond_26
    neg-double v0, v0

    add-double v2, v0, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double v11, v2, v9

    .line 75
    mul-double v13, v4, v9

    .line 76
    sub-double/2addr v0, v7

    mul-double v15, v0, v9

    .line 77
    move-wide/from16 v17, p2

    move-wide/from16 v19, p4

    move-wide/from16 v21, p6

    move-wide/from16 v23, p8

    invoke-static/range {v11 .. v24}, Lcom/android/systemui/volume/oneui/SpringMath;->estimateDurationInternal(DDDDDDD)J

    move-result-wide v0

    return-wide v0
.end method

.method private static estimateCriticallyDamped(DDDD)D
    .registers 27

    .line 111
    move-wide/from16 v0, p6

    .line 112
    mul-double v2, p0, p2

    sub-double v4, p4, v2

    .line 113
    div-double v6, v0, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    div-double v6, v6, p0

    .line 114
    div-double v8, v0, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    .line 115
    nop

    .line 116
    const/4 v10, 0x0

    move-wide v12, v8

    move v11, v10

    :goto_20
    const/4 v14, 0x5

    if-gt v11, v14, :cond_32

    div-double v12, v12, p0

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->log(D)D

    move-result-wide v12

    sub-double v12, v8, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_20

    .line 117
    :cond_32
    div-double v12, v12, p0

    .line 118
    invoke-static {v6, v7}, Lcom/android/systemui/volume/oneui/SpringMath;->notFinite(D)Z

    move-result v8

    if-eqz v8, :cond_3c

    move-wide v6, v12

    goto :goto_47

    :cond_3c
    invoke-static {v12, v13}, Lcom/android/systemui/volume/oneui/SpringMath;->notFinite(D)Z

    move-result v8

    if-eqz v8, :cond_43

    goto :goto_47

    :cond_43
    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 119
    :goto_47
    add-double v8, v2, v4

    neg-double v8, v8

    mul-double v11, p0, v4

    div-double/2addr v8, v11

    .line 120
    mul-double v11, p0, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    mul-double v13, v13, p2

    mul-double v15, v4, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    mul-double/2addr v15, v11

    add-double/2addr v13, v15

    .line 122
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_87

    const-wide/16 v11, 0x0

    cmpg-double v15, v8, v11

    if-gtz v15, :cond_6a

    goto :goto_87

    .line 124
    :cond_6a
    cmpl-double v8, v8, v11

    if-lez v8, :cond_7e

    neg-double v8, v13

    cmpg-double v8, v8, v0

    if-gez v8, :cond_7e

    .line 125
    cmpg-double v8, v4, v11

    if-gez v8, :cond_7c

    cmpl-double v8, p2, v11

    if-lez v8, :cond_7c

    move-wide v6, v11

    .line 126
    :cond_7c
    neg-double v0, v0

    goto :goto_88

    .line 128
    :cond_7e
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double v6, v6, p0

    neg-double v6, v6

    div-double v8, p2, v4

    sub-double/2addr v6, v8

    .line 129
    goto :goto_88

    .line 123
    :cond_87
    :goto_87
    neg-double v0, v0

    .line 131
    :goto_88
    nop

    .line 132
    const-wide v8, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 133
    :goto_8e
    const-wide v11, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v8, v8, v11

    if-lez v8, :cond_c2

    const/16 v8, 0x64

    if-ge v10, v8, :cond_c2

    .line 134
    add-int/lit8 v10, v10, 0x1

    .line 135
    nop

    .line 136
    mul-double v8, v4, v6

    add-double v8, p2, v8

    mul-double v11, p0, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    mul-double/2addr v8, v13

    add-double/2addr v8, v0

    .line 137
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    add-double/2addr v13, v11

    mul-double/2addr v13, v4

    add-double/2addr v13, v2

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    mul-double/2addr v13, v11

    .line 138
    div-double/2addr v8, v13

    sub-double v8, v6, v8

    .line 139
    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    .line 140
    move-wide/from16 v17, v8

    move-wide v8, v6

    move-wide/from16 v6, v17

    goto :goto_8e

    .line 141
    :cond_c2
    return-wide v6
.end method

.method private static estimateDurationInternal(DDDDDDD)J
    .registers 26

    .line 84
    move-wide/from16 v0, p8

    const-wide/16 v2, 0x0

    cmpl-double v4, p10, v2

    if-nez v4, :cond_f

    cmpl-double v4, v0, v2

    if-nez v4, :cond_f

    const-wide/16 p0, 0x0

    return-wide p0

    .line 85
    :cond_f
    cmpg-double v2, p10, v2

    if-gez v2, :cond_14

    neg-double v0, v0

    :cond_14
    move-wide v8, v0

    .line 86
    invoke-static/range {p10 .. p11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    .line 88
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, p6, v0

    if-lez v2, :cond_29

    .line 89
    move-wide v2, p0

    move-wide/from16 v4, p4

    move-wide/from16 v10, p12

    invoke-static/range {v2 .. v11}, Lcom/android/systemui/volume/oneui/SpringMath;->estimateOverDamped(DDDDD)D

    move-result-wide p0

    goto :goto_41

    .line 90
    :cond_29
    cmpg-double v0, p6, v0

    if-gez v0, :cond_36

    .line 91
    move-wide v2, p0

    move-wide v4, p2

    move-wide/from16 v10, p12

    invoke-static/range {v2 .. v11}, Lcom/android/systemui/volume/oneui/SpringMath;->estimateUnderDamped(DDDDD)D

    move-result-wide p0

    goto :goto_41

    .line 93
    :cond_36
    move-wide p2, p0

    move-wide/from16 p8, p12

    move-wide/from16 p4, v6

    move-wide/from16 p6, v8

    invoke-static/range {p2 .. p9}, Lcom/android/systemui/volume/oneui/SpringMath;->estimateCriticallyDamped(DDDD)D

    move-result-wide p0

    .line 95
    :goto_41
    const-wide p2, 0x408f400000000000L    # 1000.0

    mul-double/2addr p0, p2

    double-to-long p0, p0

    return-wide p0
.end method

.method private static estimateOverDamped(DDDDD)D
    .registers 33

    .line 145
    move-wide/from16 v0, p8

    mul-double v2, p0, p4

    sub-double v2, v2, p6

    sub-double v4, p0, p2

    div-double/2addr v2, v4

    .line 146
    sub-double v6, p4, v2

    .line 147
    div-double v8, v0, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    div-double v8, v8, p0

    .line 148
    div-double v10, v0, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    div-double v10, v10, p2

    .line 149
    invoke-static {v8, v9}, Lcom/android/systemui/volume/oneui/SpringMath;->notFinite(D)Z

    move-result v12

    if-eqz v12, :cond_2b

    move-wide v8, v10

    goto :goto_36

    :cond_2b
    invoke-static {v10, v11}, Lcom/android/systemui/volume/oneui/SpringMath;->notFinite(D)Z

    move-result v12

    if-eqz v12, :cond_32

    goto :goto_36

    :cond_32
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    .line 150
    :goto_36
    mul-double v10, v6, p0

    neg-double v12, v2

    mul-double v12, v12, p2

    div-double v12, v10, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->log(D)D

    move-result-wide v12

    sub-double v14, p2, p0

    div-double/2addr v12, v14

    .line 151
    mul-double v14, p0, v12

    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    mul-double/2addr v14, v6

    mul-double v16, p2, v12

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->exp(D)D

    move-result-wide v16

    mul-double v16, v16, v2

    add-double v14, v14, v16

    .line 153
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v16

    if-nez v16, :cond_85

    const-wide/16 v16, 0x0

    cmpg-double v18, v12, v16

    if-gtz v18, :cond_62

    goto :goto_85

    .line 155
    :cond_62
    cmpl-double v12, v12, v16

    if-lez v12, :cond_77

    neg-double v12, v14

    cmpg-double v12, v12, v0

    if-gez v12, :cond_77

    .line 156
    cmpl-double v4, v2, v16

    if-lez v4, :cond_75

    cmpg-double v4, v6, v16

    if-gez v4, :cond_75

    move-wide/from16 v8, v16

    .line 157
    :cond_75
    neg-double v0, v0

    goto :goto_86

    .line 159
    :cond_77
    mul-double v8, v2, p2

    mul-double v8, v8, p2

    neg-double v8, v8

    mul-double v12, v10, p0

    div-double/2addr v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    div-double/2addr v8, v4

    .line 160
    goto :goto_86

    .line 154
    :cond_85
    :goto_85
    neg-double v0, v0

    .line 162
    :goto_86
    mul-double v4, p0, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    mul-double/2addr v4, v10

    mul-double v12, v2, p2

    mul-double v14, p2, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    mul-double/2addr v14, v12

    add-double/2addr v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v14, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v4, v4, v14

    if-gez v4, :cond_a5

    return-wide v8

    .line 163
    :cond_a5
    nop

    .line 164
    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v14, 0x0

    .line 165
    :goto_ac
    const-wide v15, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v4, v4, v15

    if-lez v4, :cond_e9

    const/16 v4, 0x64

    if-ge v14, v4, :cond_e9

    .line 166
    add-int/lit8 v14, v14, 0x1

    .line 167
    nop

    .line 168
    mul-double v4, p0, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v15

    mul-double/2addr v15, v6

    mul-double v17, p2, v8

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->exp(D)D

    move-result-wide v19

    mul-double v19, v19, v2

    add-double v15, v15, v19

    add-double/2addr v15, v0

    .line 169
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    mul-double/2addr v4, v10

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->exp(D)D

    move-result-wide v17

    mul-double v17, v17, v12

    add-double v4, v4, v17

    .line 170
    div-double/2addr v15, v4

    sub-double v4, v8, v15

    .line 171
    sub-double/2addr v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    .line 172
    move-wide/from16 v21, v8

    move-wide v8, v4

    move-wide/from16 v4, v21

    goto :goto_ac

    .line 173
    :cond_e9
    return-wide v8
.end method

.method private static estimateUnderDamped(DDDDD)D
    .registers 12

    .line 100
    nop

    .line 101
    mul-double v0, p0, p4

    sub-double/2addr p6, v0

    div-double/2addr p6, p2

    .line 102
    mul-double/2addr p4, p4

    mul-double/2addr p6, p6

    add-double/2addr p4, p6

    invoke-static {p4, p5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    .line 103
    div-double/2addr p8, p2

    invoke-static {p8, p9}, Ljava/lang/Math;->log(D)D

    move-result-wide p2

    div-double/2addr p2, p0

    return-wide p2
.end method

.method private static notFinite(D)Z
    .registers 3

    .line 107
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method public static updateValues(FFFFFD)[F
    .registers 26

    .line 19
    move/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p4

    move/from16 v3, p1

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    .line 20
    sub-float v5, p3, v0

    float-to-double v5, v5

    .line 21
    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double v7, p5, v7

    .line 22
    float-to-double v9, v1

    mul-double/2addr v9, v9

    .line 23
    neg-float v11, v1

    float-to-double v11, v11

    mul-double/2addr v11, v3

    .line 26
    const/high16 v13, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v13

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    if-lez v1, :cond_51

    .line 28
    sub-double/2addr v9, v13

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v3, v9

    .line 29
    add-double v9, v11, v3

    .line 30
    sub-double/2addr v11, v3

    .line 31
    mul-double v3, v11, v5

    float-to-double v1, v2

    sub-double/2addr v3, v1

    sub-double v1, v11, v9

    div-double/2addr v3, v1

    .line 32
    sub-double/2addr v5, v3

    .line 33
    mul-double v1, v11, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    mul-double/2addr v13, v5

    mul-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v15

    mul-double/2addr v15, v3

    add-double/2addr v13, v15

    .line 34
    mul-double/2addr v5, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    mul-double/2addr v5, v1

    mul-double/2addr v3, v9

    .line 35
    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    mul-double/2addr v3, v1

    add-double/2addr v5, v3

    .line 36
    goto :goto_ac

    :cond_51
    if-nez v1, :cond_70

    .line 38
    nop

    .line 39
    float-to-double v1, v2

    mul-double v9, v3, v5

    add-double/2addr v1, v9

    .line 40
    neg-double v3, v3

    mul-double v9, v3, v7

    .line 41
    mul-double/2addr v7, v1

    add-double/2addr v5, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    mul-double v13, v5, v7

    .line 42
    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    mul-double/2addr v5, v7

    mul-double/2addr v5, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    add-double/2addr v5, v1

    .line 43
    goto :goto_ac

    .line 44
    :cond_70
    sub-double v9, v13, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v3, v9

    .line 46
    nop

    .line 47
    div-double/2addr v13, v3

    neg-double v9, v11

    mul-double/2addr v9, v5

    float-to-double v1, v2

    add-double/2addr v9, v1

    mul-double/2addr v13, v9

    .line 48
    mul-double v1, v3, v7

    .line 49
    mul-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double/2addr v15, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    mul-double v17, v17, v13

    add-double v15, v15, v17

    mul-double/2addr v9, v15

    .line 50
    mul-double/2addr v11, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    move-wide/from16 p1, v1

    neg-double v1, v3

    mul-double/2addr v1, v5

    .line 51
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v1, v5

    mul-double/2addr v3, v13

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    mul-double/2addr v7, v1

    add-double v5, v11, v7

    move-wide v13, v9

    .line 53
    :goto_ac
    float-to-double v0, v0

    add-double/2addr v13, v0

    double-to-float v0, v13

    double-to-float v1, v5

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    return-object v2
.end method
