.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;
.super Ljava/lang/Object;
.source "ShoalBrightnessMath.java"


# static fields
.field static final DC_GAP_MS:J = 0x78L

.field static final DC_TAP_MS:J = 0x2dL

.field static final DELTA_PROGRESS:F = 0.015f

.field static final DRAG_MAX_SCALE:F = 0.2f

.field static final DRAG_MIN_SCALE:F = 0.0f

.field static final EXPONENT:F = 1.1235955f

.field static final FLOOR_GRAB_DP:F = 32.0f

.field static final GAMMA_MAX:I = 0xffff

.field static final LOWER_BOOKEND:F = 0.05f

.field static final LOW_TICKS:I = 0x5

.field static final MAX_VELOCITY:F = 1.0f

.field static final SHAPE_CIRCLE:I = 0x1

.field static final SHAPE_DEFAULT:I = 0x0

.field static final SHAPE_ROUNDED_SQUARE:I = 0x2

.field static final SHAPE_SQUARE:I = 0x3

.field static final UPPER_BOOKEND:F = 1.0f

.field static final VELOCITY_MAX_BUMP:F = 0.15f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accelerate(F)F
    .registers 1

    .line 94
    mul-float/2addr p0, p0

    return p0
.end method

.method static clamp01(F)F
    .registers 3

    .line 27
    cmpl-float v0, p0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    :goto_5
    goto :goto_11

    :cond_6
    cmpg-float v0, p0, v1

    if-gez v0, :cond_b

    goto :goto_5

    :cond_b
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :goto_11
    return v1
.end method

.method static clampToFloor(FFZ)F
    .registers 3

    .line 57
    if-eqz p2, :cond_a

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :cond_a
    return p0
.end method

.method static cornerDp(IF)F
    .registers 4

    .line 75
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p1, v1

    .line 76
    packed-switch p0, :pswitch_data_16

    .line 79
    return v1

    .line 78
    :pswitch_d
    return v0

    .line 77
    :pswitch_e
    const/high16 p0, 0x3e800000    # 0.25f

    mul-float/2addr p1, p0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :pswitch_data_16
    .packed-switch 0x2
        :pswitch_e
        :pswitch_d
    .end packed-switch
.end method

.method static dragScale(FF)F
    .registers 4

    .line 99
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr p0, v0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->accelerate(F)F

    move-result p0

    .line 100
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->accelerate(F)F

    move-result p1

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v0

    const/4 v0, 0x0

    add-float/2addr p1, v0

    .line 101
    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr p0, v0

    add-float/2addr p1, p0

    .line 102
    float-to-double p0, p1

    const-wide v0, 0x3ff1fa3f40000000L    # 1.1235954761505127

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    return p0
.end method

.method static dragTick(JJFFJZ)Z
    .registers 10

    .line 123
    const/4 v0, 0x1

    if-eqz p8, :cond_4

    return v0

    .line 124
    :cond_4
    sub-long/2addr p0, p2

    const-wide/16 p2, 0x5

    mul-long/2addr p6, p2

    cmp-long p0, p0, p6

    if-ltz p0, :cond_19

    sub-float/2addr p4, p5

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3c75c28f    # 0.015f

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    return v0
.end method

.method static edgeScale(F)F
    .registers 5

    .line 107
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr p0, v0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->accelerate(F)F

    move-result p0

    .line 108
    const v0, 0x3f733333    # 0.95f

    mul-float/2addr p0, v0

    const v0, 0x3d4ccccd    # 0.05f

    add-float/2addr p0, v0

    .line 109
    float-to-double v0, p0

    const-wide v2, 0x3ff1fa3f40000000L    # 1.1235954761505127

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    return p0
.end method

.method static floorX(FFFZ)F
    .registers 4

    .line 62
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->xOf(FFFZ)F

    move-result p0

    return p0
.end method

.method static gammaOfLevel(F)I
    .registers 2

    .line 37
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    const v0, 0x477fff00    # 65535.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static grabsFloor(FFFFZF)Z
    .registers 6

    .line 67
    invoke-static {p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->floorX(FFFZ)F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p5

    if-gtz p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method static levelOfGamma(I)F
    .registers 2

    .line 32
    int-to-float p0, p0

    const v0, 0x477fff00    # 65535.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    return p0
.end method

.method static percent(F)I
    .registers 2

    .line 42
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static percentText(I)Ljava/lang/String;
    .registers 6

    .line 47
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/text/NumberFormat;->getPercentInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    int-to-double v1, p0

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    div-double/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static showFloor(ZZ)Z
    .registers 2

    .line 52
    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method
