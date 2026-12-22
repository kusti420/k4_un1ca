.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;
.super Ljava/lang/Object;
.source "ShoalColor.java"


# static fields
.field static final BLACK:I = -0x1000000

.field static final GRAPHIC:D = 3.5

.field static final SPRING_DURATION_MS:J = 0xfaL

.field static final SPRING_STIFFNESS:D = 1500.0

.field static final TEXT:D = 5.0

.field static final WHITE:I = -0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alpha(I)I
    .registers 1

    .line 26
    ushr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method static contrast(II)D
    .registers 2

    .line 52
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->contrast(II)D

    move-result-wide p0

    return-wide p0
.end method

.method static dimmed(II)I
    .registers 2

    .line 75
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->dimmed(II)I

    move-result p0

    return p0
.end method

.method static varargs forGraphic(I[I)I
    .registers 2

    .line 70
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->forGraphic(I[I)I

    move-result p0

    return p0
.end method

.method static varargs forText(I[I)I
    .registers 2

    .line 66
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->forText(I[I)I

    move-result p0

    return p0
.end method

.method static fromOklab(DDD)I
    .registers 12

    .line 105
    const-wide v0, 0x3fd95d9920068c8aL    # 0.3963377774

    mul-double/2addr v0, p2

    add-double/2addr v0, p0

    const-wide v2, 0x3fcb9f751ffa8cc8L    # 0.2158037573

    mul-double/2addr v2, p4

    add-double/2addr v0, v2

    .line 106
    const-wide v2, 0x3fbb06117feec881L    # 0.1055613458

    mul-double/2addr v2, p2

    sub-double v2, p0, v2

    const-wide v4, 0x3fb058bf3fe39e34L    # 0.0638541728

    mul-double/2addr v4, p4

    sub-double/2addr v2, v4

    .line 107
    const-wide v4, 0x3fb6e86f5fdf38b5L    # 0.0894841775

    mul-double/2addr p2, v4

    sub-double/2addr p0, p2

    const-wide p2, 0x3ff4a9ecbffeaa8dL    # 1.291485548

    mul-double/2addr p4, p2

    sub-double/2addr p0, p4

    .line 108
    mul-double p2, v0, v0

    mul-double/2addr p2, v0

    .line 109
    mul-double p4, v2, v2

    mul-double/2addr p4, v2

    .line 110
    mul-double v0, p0, p0

    mul-double/2addr v0, p0

    .line 111
    const-wide p0, 0x40104e955dc3d73aL    # 4.0767416621

    mul-double/2addr p0, p2

    const-wide v2, 0x400a76317ea9de73L    # 3.3077115913

    mul-double/2addr v2, p4

    sub-double/2addr p0, v2

    const-wide v2, 0x3fcd906c3222ffefL    # 0.2309699292

    mul-double/2addr v2, v0

    add-double/2addr p0, v2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->gamma(D)I

    move-result p0

    .line 112
    const-wide v2, -0x400bb47a59d3d501L    # -1.2684380046

    mul-double/2addr v2, p2

    const-wide v4, 0x4004e0c87d01bf65L    # 2.6097574011

    mul-double/2addr v4, p4

    add-double/2addr v2, v4

    const-wide v4, 0x3fd5d82d4f5d4f2aL    # 0.3413193965

    mul-double/2addr v4, v0

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->gamma(D)I

    move-result p1

    .line 113
    const-wide v2, -0x408ed015a91ff98fL    # -0.0041960863

    mul-double/2addr p2, v2

    const-wide v2, 0x3fe68267c131178dL    # 0.7034186147

    mul-double/2addr p4, v2

    sub-double/2addr p2, p4

    const-wide p4, 0x3ffb5263caef6bcdL    # 1.707614701

    mul-double/2addr v0, p4

    add-double/2addr p2, v0

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->gamma(D)I

    move-result p2

    .line 114
    shl-int/lit8 p0, p0, 0x10

    const/high16 p3, -0x1000000

    or-int/2addr p0, p3

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, p2

    return p0
.end method

.method private static gamma(D)I
    .registers 8

    .line 40
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    .line 41
    const-wide v4, 0x3f69a5c37387b719L    # 0.0031308

    cmpg-double v4, p0, v4

    if-gtz v4, :cond_1c

    const-wide v4, 0x4029d70a3d70a3d7L    # 12.92

    mul-double/2addr p0, v4

    goto :goto_31

    :cond_1c
    const-wide v4, 0x3fdaaaaaaaaaaaabL    # 0.4166666666666667

    invoke-static {p0, p1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide v4, 0x3ff0e147ae147ae1L    # 1.055

    mul-double/2addr p0, v4

    const-wide v4, 0x3fac28f5c28f5c29L    # 0.055

    sub-double/2addr p0, v4

    .line 42
    :goto_31
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    const-wide v0, 0x406fe00000000000L    # 255.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method static lerp(IIF)I
    .registers 19

    .line 85
    move/from16 v0, p2

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_8

    return p0

    .line 86
    :cond_8
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_f

    return p1

    .line 87
    :cond_f
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->oklab(I)[D

    move-result-object v1

    invoke-static/range {p1 .. p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->oklab(I)[D

    move-result-object v2

    .line 88
    const/4 v3, 0x0

    aget-wide v4, v1, v3

    aget-wide v6, v2, v3

    aget-wide v8, v1, v3

    sub-double/2addr v6, v8

    float-to-double v8, v0

    mul-double/2addr v6, v8

    add-double v10, v4, v6

    const/4 v0, 0x1

    aget-wide v4, v1, v0

    aget-wide v6, v2, v0

    aget-wide v12, v1, v0

    sub-double/2addr v6, v12

    mul-double/2addr v6, v8

    add-double v12, v4, v6

    const/4 v0, 0x2

    aget-wide v4, v1, v0

    aget-wide v6, v2, v0

    aget-wide v0, v1, v0

    sub-double/2addr v6, v0

    mul-double/2addr v6, v8

    add-double v14, v4, v6

    .line 89
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v0

    int-to-double v0, v0

    invoke-static/range {p1 .. p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v2

    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v4

    sub-int/2addr v2, v4

    int-to-double v4, v2

    mul-double/2addr v4, v8

    add-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    .line 90
    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-static/range {v10 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->fromOklab(DDD)I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0
.end method

.method private static lin(I)D
    .registers 5

    .line 35
    int-to-double v0, p0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    .line 36
    const-wide v2, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_17

    const-wide v2, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v0, v2

    goto :goto_2c

    :cond_17
    const-wide v2, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v0, v2

    const-wide v2, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v0, v2

    const-wide v2, 0x4003333333333333L    # 2.4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    :goto_2c
    return-wide v0
.end method

.method static luminance(I)D
    .registers 3

    .line 47
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->luminance(I)D

    move-result-wide v0

    return-wide v0
.end method

.method static oklab(I)[D
    .registers 13

    .line 94
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->lin(I)D

    move-result-wide v0

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->lin(I)D

    move-result-wide v2

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->lin(I)D

    move-result-wide v4

    .line 95
    const-wide v6, 0x3fda61d629f2e197L    # 0.4122214708

    mul-double/2addr v6, v0

    const-wide v8, 0x3fe129a2d9e60e32L    # 0.5363325363

    mul-double/2addr v8, v2

    add-double/2addr v6, v8

    const-wide v8, 0x3faa572112081026L    # 0.0514459929

    mul-double/2addr v8, v4

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v6

    .line 96
    const-wide v8, 0x3fcb1fa76156a7c5L    # 0.2119034982

    mul-double/2addr v8, v0

    const-wide v10, 0x3fe5c84a69936914L    # 0.6806995451

    mul-double/2addr v10, v2

    add-double/2addr v8, v10

    const-wide v10, 0x3fbb7e5df0497455L    # 0.1073969566

    mul-double/2addr v10, v4

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v8

    .line 97
    const-wide v10, 0x3fb69afd7a044c17L    # 0.0883024619

    mul-double/2addr v0, v10

    const-wide v10, 0x3fd207ae728a2f45L    # 0.2817188376

    mul-double/2addr v2, v10

    add-double/2addr v0, v2

    const-wide v2, 0x3fe428c9177a5edbL    # 0.6299787005

    mul-double/2addr v4, v2

    add-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v0

    .line 98
    const-wide v2, 0x3fcaf02a3fe8a4faL    # 0.2104542553

    mul-double/2addr v2, v6

    const-wide v4, 0x3fe9655120032aadL    # 0.793617785

    mul-double/2addr v4, v8

    add-double/2addr v2, v4

    const-wide v4, 0x3f70add9bd572b38L    # 0.0040720468

    mul-double/2addr v4, v0

    sub-double/2addr v2, v4

    const-wide v4, 0x3fffa5e1bfffde12L    # 1.9779984951

    mul-double/2addr v4, v6

    const-wide v10, 0x40036dc1bffe5d3eL    # 2.428592205

    mul-double/2addr v10, v8

    sub-double/2addr v4, v10

    const-wide v10, 0x3fdcd686fff371a5L    # 0.4505937099

    mul-double/2addr v10, v0

    add-double/2addr v4, v10

    const-wide v10, 0x3f9a869680b729e0L    # 0.0259040371

    mul-double/2addr v6, v10

    const-wide v10, 0x3fe90c776001f502L    # 0.7827717662

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    const-wide v8, 0x3fe9e0ac0001353dL    # 0.808675766

    mul-double/2addr v0, v8

    sub-double/2addr v6, v0

    const/4 p0, 0x3

    new-array p0, p0, [D

    const/4 v0, 0x0

    aput-wide v2, p0, v0

    const/4 v0, 0x1

    aput-wide v4, p0, v0

    const/4 v0, 0x2

    aput-wide v6, p0, v0

    return-object p0
.end method

.method static onFill(I)I
    .registers 1

    .line 57
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->onFill(I)I

    move-result p0

    return p0
.end method

.method static over(II)I
    .registers 7

    .line 166
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    .line 167
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v0

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 168
    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 169
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, v3

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 170
    const/high16 p1, -0x1000000

    shl-int/lit8 v0, v1, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 v0, v2, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method static parseHex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 6

    .line 175
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 176
    :cond_4
    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 178
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    const/16 v3, 0x10

    if-ne v1, v2, :cond_2a

    invoke-static {p0, v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    const-wide v3, 0xff000000L

    or-long/2addr v1, v3

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 179
    :cond_2a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3c

    invoke-static {p0, v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_3b
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_3b} :catch_3e

    return-object p0

    .line 182
    :cond_3c
    nop

    .line 183
    return-object v0

    .line 180
    :catch_3e
    move-exception p0

    .line 181
    return-object v0
.end method

.method static varargs readable(ID[I)I
    .registers 4

    .line 62
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->readable(ID[I)I

    move-result p0

    return p0
.end method

.method static scaleValue(IF)I
    .registers 12

    .line 135
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v1

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 136
    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sub-float v4, v3, v4

    .line 138
    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v8, 0x42700000    # 60.0f

    if-nez v6, :cond_2f

    move v2, v5

    goto :goto_4b

    .line 139
    :cond_2f
    cmpl-float v6, v3, v0

    if-nez v6, :cond_3a

    sub-float/2addr v2, p0

    div-float/2addr v2, v4

    const/high16 p0, 0x40c00000    # 6.0f

    rem-float/2addr v2, p0

    mul-float/2addr v2, v8

    goto :goto_4b

    .line 140
    :cond_3a
    cmpl-float v6, v3, v2

    if-nez v6, :cond_44

    sub-float/2addr p0, v0

    div-float/2addr p0, v4

    add-float/2addr p0, v7

    mul-float v2, p0, v8

    goto :goto_4b

    .line 141
    :cond_44
    sub-float/2addr v0, v2

    div-float/2addr v0, v4

    const/high16 p0, 0x40800000    # 4.0f

    add-float/2addr v0, p0

    mul-float v2, v0, v8

    .line 142
    :goto_4b
    cmpg-float p0, v2, v5

    if-gez p0, :cond_52

    const/high16 p0, 0x43b40000    # 360.0f

    add-float/2addr v2, p0

    .line 143
    :cond_52
    cmpl-float p0, v3, v5

    if-nez p0, :cond_58

    move v4, v5

    goto :goto_59

    :cond_58
    div-float/2addr v4, v3

    .line 144
    :goto_59
    mul-float/2addr v3, p1

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 145
    mul-float/2addr v4, p1

    div-float/2addr v2, v8

    rem-float v0, v2, v7

    sub-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float/2addr p0, v0

    mul-float/2addr p0, v4

    sub-float/2addr p1, v4

    .line 147
    float-to-int v0, v2

    rem-int/lit8 v0, v0, 0x6

    .line 148
    packed-switch v0, :pswitch_data_a8

    .line 154
    move v9, v4

    move v4, p0

    move p0, v5

    move v5, v9

    goto :goto_8c

    .line 153
    :pswitch_7b
    move v9, v5

    move v5, p0

    move p0, v9

    goto :goto_8c

    .line 152
    :pswitch_7f
    goto :goto_8c

    .line 151
    :pswitch_80
    move v9, v4

    move v4, p0

    move p0, v9

    goto :goto_8c

    .line 150
    :pswitch_84
    move v9, v5

    move v5, p0

    move p0, v4

    move v4, v9

    goto :goto_8c

    .line 149
    :pswitch_89
    move v9, v5

    move v5, v4

    move v4, v9

    .line 156
    :goto_8c
    add-float/2addr v5, p1

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    add-float/2addr p0, p1

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    add-float/2addr v4, p1

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p1

    or-int/2addr p0, p1

    return p0

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_89
        :pswitch_84
        :pswitch_80
        :pswitch_7f
        :pswitch_7b
    .end packed-switch
.end method

.method static spring(F)F
    .registers 7

    .line 122
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    .line 123
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    return v0

    .line 124
    :cond_d
    const-wide v0, 0x4097700000000000L    # 1500.0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    float-to-double v2, p0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v0, v2

    .line 125
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double v4, v0, v2

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v4, v0

    sub-double/2addr v2, v4

    double-to-float p0, v2

    return p0
.end method

.method static withAlpha(IF)I
    .registers 4

    .line 30
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 31
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method static withAlphaByte(II)I
    .registers 3

    .line 161
    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
