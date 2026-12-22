.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;
.super Ljava/lang/Object;
.source "ShoalContrast.java"


# static fields
.field private static final BLACK:I = -0x1000000

.field private static final CACHE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final CACHE_SIZE:I = 0x40

.field static final DIMMED:D = 3.0

.field static final GRAPHIC:D = 3.5

.field static final TEXT:D = 5.0

.field private static final WHITE:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 27
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast$1;-><init>(IFZ)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->CACHE:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blendARGB(IIF)I
    .registers 8

    .line 144
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 145
    ushr-int/lit8 v1, p0, 0x18

    int-to-float v1, v1

    mul-float/2addr v1, v0

    ushr-int/lit8 v2, p1, 0x18

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 146
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->red(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    .line 147
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    .line 148
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    .line 149
    float-to-int p1, v1

    shl-int/lit8 p1, p1, 0x18

    float-to-int p2, v2

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p1, p2

    float-to-int p2, v3

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    float-to-int p0, p0

    or-int/2addr p0, p1

    return p0
.end method

.method static contrast(II)D
    .registers 6

    .line 97
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->luminance(I)D

    move-result-wide v0

    const-wide v2, 0x3fa999999999999aL    # 0.05

    add-double/2addr v0, v2

    .line 98
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->luminance(I)D

    move-result-wide p0

    add-double/2addr p0, v2

    .line 99
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    div-double/2addr v2, p0

    return-wide v2
.end method

.method static dimmed(II)I
    .registers 3

    .line 77
    const v0, 0x3ee66666    # 0.45f

    invoke-static {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->dimmed(IIF)I

    move-result p0

    return p0
.end method

.method static dimmed(IIF)I
    .registers 5

    .line 85
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result p0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p0, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->blendARGB(IIF)I

    move-result p0

    .line 86
    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-static {p0, v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->readable(ID[I)I

    move-result p0

    return p0
.end method

.method static varargs forGraphic(I[I)I
    .registers 4

    .line 43
    const-wide/high16 v0, 0x400c000000000000L    # 3.5

    invoke-static {p0, v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->readable(ID[I)I

    move-result p0

    return p0
.end method

.method static varargs forText(I[I)I
    .registers 4

    .line 38
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    invoke-static {p0, v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->readable(ID[I)I

    move-result p0

    return p0
.end method

.method static luminance(I)D
    .registers 20

    .line 104
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    .line 105
    const-wide v4, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v6, v0, v4

    const-wide v7, 0x4029d70a3d70a3d7L    # 12.92

    const-wide v9, 0x4003333333333333L    # 2.4

    const-wide v11, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v13, 0x3fac28f5c28f5c29L    # 0.055

    if-gez v6, :cond_2a

    div-double/2addr v0, v7

    goto :goto_30

    :cond_2a
    add-double/2addr v0, v13

    div-double/2addr v0, v11

    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    .line 106
    :goto_30
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->green(I)I

    move-result v6

    move-wide v15, v2

    int-to-double v2, v6

    div-double/2addr v2, v15

    .line 107
    cmpg-double v6, v2, v4

    if-gez v6, :cond_3d

    div-double/2addr v2, v7

    goto :goto_43

    :cond_3d
    add-double/2addr v2, v13

    div-double/2addr v2, v11

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 108
    :goto_43
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam;->blue(I)I

    move-result v6

    move-wide/from16 v17, v4

    int-to-double v4, v6

    div-double/2addr v4, v15

    .line 109
    cmpg-double v6, v4, v17

    if-gez v6, :cond_51

    div-double/2addr v4, v7

    goto :goto_57

    :cond_51
    add-double/2addr v4, v13

    div-double/2addr v4, v11

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    .line 110
    :goto_57
    const-wide v6, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, v6

    const-wide v6, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v2, v6

    add-double/2addr v0, v2

    const-wide v2, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v4, v2

    add-double/2addr v0, v4

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private static minContrast(I[I)D
    .registers 8

    .line 133
    nop

    .line 134
    array-length v0, p1

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_17

    aget v4, p1, v3

    invoke-static {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->contrast(II)D

    move-result-wide v4

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 135
    :cond_17
    return-wide v1
.end method

.method static onFill(I)I
    .registers 7

    .line 91
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result p0

    .line 92
    const/high16 v0, -0x1000000

    invoke-static {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->contrast(II)D

    move-result-wide v1

    const/4 v3, -0x1

    invoke-static {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->contrast(II)D

    move-result-wide v4

    cmpl-double p0, v1, v4

    if-ltz p0, :cond_14

    goto :goto_15

    :cond_14
    move v0, v3

    :goto_15
    return v0
.end method

.method private static opaque(I)I
    .registers 2

    .line 139
    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method

.method static varargs readable(ID[I)I
    .registers 11

    .line 52
    if-eqz p3, :cond_72

    array-length v0, p3

    if-nez v0, :cond_6

    goto :goto_72

    .line 53
    :cond_6
    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    .line 54
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result v1

    .line 55
    invoke-static {v1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->minContrast(I[I)D

    move-result-wide v2

    cmpl-double v2, v2, p1

    if-ltz v2, :cond_16

    return p0

    .line 56
    :cond_16
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 57
    array-length v3, p3

    const/4 v4, 0x0

    :goto_2b
    if-ge v4, v3, :cond_3d

    aget v5, p3, v4

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    .line 58
    :cond_3d
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 60
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter v2

    .line 61
    :try_start_44
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 62
    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_44 .. :try_end_4d} :catchall_6f

    .line 64
    if-eqz v3, :cond_54

    .line 65
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_66

    .line 67
    :cond_54
    invoke-static {v1, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->solve(ID[I)I

    move-result p1

    .line 68
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter p2

    .line 69
    :try_start_5b
    sget-object p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->CACHE:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    monitor-exit p2

    move p0, p1

    .line 72
    :goto_66
    const p1, 0xffffff

    and-int/2addr p0, p1

    or-int/2addr p0, v0

    return p0

    .line 70
    :catchall_6c
    move-exception p0

    monitor-exit p2
    :try_end_6e
    .catchall {:try_start_5b .. :try_end_6e} :catchall_6c

    throw p0

    .line 62
    :catchall_6f
    move-exception p0

    :try_start_70
    monitor-exit v2
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    throw p0

    .line 52
    :cond_72
    :goto_72
    return p0
.end method

.method private static solve(ID[I)I
    .registers 11

    .line 117
    nop

    .line 118
    array-length v0, p3

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_6
    if-ge v4, v0, :cond_16

    aget v5, p3, v4

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result v5

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->luminance(I)D

    move-result-wide v5

    add-double/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 119
    :cond_16
    array-length v0, p3

    int-to-double v4, v0

    div-double/2addr v1, v4

    const-wide v4, 0x3fc6e978d4fdf3b6L    # 0.179

    cmpg-double v0, v1, v4

    if-gez v0, :cond_23

    const/4 v3, 0x1

    .line 120
    :cond_23
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$Cam;->fromInt(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$Cam;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$Cam;->getHue()F

    move-result v1

    .line 122
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$Cam;->getChroma()F

    move-result v0

    .line 123
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$CamUtils;->lstarFromInt(I)F

    move-result p0

    .line 124
    :goto_33
    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v4, 0x0

    if-eqz v3, :cond_3d

    cmpg-float v5, p0, v2

    if-gez v5, :cond_62

    goto :goto_41

    :cond_3d
    cmpl-float v5, p0, v4

    if-lez v5, :cond_62

    .line 125
    :goto_41
    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_4b

    add-float/2addr p0, v5

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_50

    :cond_4b
    sub-float/2addr p0, v5

    invoke-static {v4, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 126
    :goto_50
    invoke-static {v1, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCam$Cam;->getInt(FFF)I

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->opaque(I)I

    move-result v2

    .line 127
    invoke-static {v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->minContrast(I[I)D

    move-result-wide v4

    cmpl-double v4, v4, p1

    if-ltz v4, :cond_61

    return v2

    .line 128
    :cond_61
    goto :goto_33

    .line 129
    :cond_62
    if-eqz v3, :cond_66

    const/4 p0, -0x1

    goto :goto_68

    :cond_66
    const/high16 p0, -0x1000000

    :goto_68
    return p0
.end method
