.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;
.super Ljava/lang/Object;
.source "ShoalTorchLevels.java"


# static fields
.field static final DEFAULT_INDEX:I = 0x2

.field static final DEFAULT_LEVELS:I = 0x5

.field static final WARN_FROM_LEVEL:I = 0x4


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cardTop(IIIIII)I
    .registers 7

    .line 64
    add-int/2addr p1, p5

    .line 65
    if-lt p1, p3, :cond_8

    add-int v0, p1, p2

    if-gt v0, p4, :cond_8

    return p1

    .line 66
    :cond_8
    sub-int/2addr p0, p5

    sub-int/2addr p0, p2

    .line 67
    if-lt p0, p3, :cond_11

    add-int p5, p0, p2

    if-gt p5, p4, :cond_11

    return p0

    .line 68
    :cond_11
    sub-int/2addr p4, p2

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 69
    invoke-static {p0, p3}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static frac(II)F
    .registers 3

    .line 36
    const/4 v0, 0x1

    if-lt p1, v0, :cond_f

    if-gtz p0, :cond_6

    goto :goto_f

    .line 37
    :cond_6
    if-lt p0, p1, :cond_b

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_e

    :cond_b
    int-to-float p0, p0

    int-to-float p1, p1

    div-float/2addr p0, p1

    :goto_e
    return p0

    .line 36
    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method

.method static levelOfIndex(II)I
    .registers 3

    .line 22
    const/4 v0, 0x1

    if-ge p1, v0, :cond_4

    return v0

    .line 23
    :cond_4
    if-ltz p0, :cond_8

    if-lt p0, p1, :cond_e

    :cond_8
    const/4 p0, 0x2

    sub-int/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 24
    :cond_e
    add-int/2addr p0, v0

    return p0
.end method

.method static shownStep(ZII)I
    .registers 3

    .line 42
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_4
    const/4 p0, 0x1

    if-ge p1, p0, :cond_8

    goto :goto_10

    :cond_8
    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_10
    return p0
.end method

.method static stepAt(FFFZI)I
    .registers 7

    .line 29
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ge p4, v0, :cond_5

    return v1

    .line 30
    :cond_5
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fracAt(FFFZ)F

    move-result p0

    int-to-float p1, p4

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 31
    if-gez p0, :cond_12

    goto :goto_16

    :cond_12
    invoke-static {p0, p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_16
    return v1
.end method

.method static takesState(ZZZ)Z
    .registers 3

    .line 52
    if-eqz p2, :cond_7

    if-ne p0, p1, :cond_5

    goto :goto_7

    :cond_5
    const/4 p0, 0x0

    goto :goto_8

    :cond_7
    :goto_7
    const/4 p0, 0x1

    :goto_8
    return p0
.end method

.method static warns(I)Z
    .registers 2

    .line 56
    const/4 v0, 0x4

    if-lt p0, v0, :cond_5

    const/4 p0, 0x1

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method
