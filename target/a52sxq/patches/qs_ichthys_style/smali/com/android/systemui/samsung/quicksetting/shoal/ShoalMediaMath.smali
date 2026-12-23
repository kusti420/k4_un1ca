.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;
.super Ljava/lang/Object;
.source "ShoalMediaMath.java"


# static fields
.field static final DISMISS_FRACTION:F = 0.4f

.field static final DISMISS_TIMEOUT_MS:J = 0x3e8L

.field static final DISMISS_VELOCITY_DP:F = 600.0f

.field static final GLIDE_MS:J = 0x1f4L

.field static final LOCKED_RESISTANCE:F = 0.2f

.field static final SLIDE_OUT_MS:J = 0xb4L

.field static final SLOT_CUSTOM:I = 0x2

.field static final SLOT_NONE:I = 0x0

.field static final SLOT_RESERVED:I = 0x3

.field static final SLOT_SKIP:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clock(J)Ljava/lang/String;
    .registers 10

    .line 76
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_7

    move-wide p0, v0

    .line 77
    :cond_7
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    const-wide/16 v2, 0xe10

    div-long v2, p0, v2

    const-wide/16 v4, 0x3c

    div-long v6, p0, v4

    rem-long/2addr v6, v4

    rem-long/2addr p0, v4

    .line 78
    cmp-long v0, v2, v0

    if-lez v0, :cond_33

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_49

    .line 79
    :cond_33
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 78
    :goto_49
    return-object p0
.end method

.method static dismisses(FFFF)Z
    .registers 8

    .line 48
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr p2, v1

    cmpl-float p2, v0, p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p2, :cond_10

    move p2, v0

    goto :goto_11

    :cond_10
    move p2, v1

    .line 49
    :goto_11
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x44160000    # 600.0f

    mul-float/2addr p3, v3

    cmpl-float p3, v2, p3

    if-lez p3, :cond_24

    mul-float/2addr p1, p0

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_24

    move p0, v0

    goto :goto_25

    :cond_24
    move p0, v1

    .line 50
    :goto_25
    if-nez p2, :cond_2b

    if-eqz p0, :cond_2a

    goto :goto_2b

    :cond_2a
    move v0, v1

    :cond_2b
    :goto_2b
    return v0
.end method

.method static dragAlpha(FF)F
    .registers 5

    .line 55
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v1, :cond_8

    return v2

    .line 56
    :cond_8
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, p1

    .line 57
    sub-float p0, v2, p0

    invoke-static {p0, v2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static follow(FZ)F
    .registers 2

    .line 43
    if-eqz p1, :cond_3

    goto :goto_7

    :cond_3
    const p1, 0x3e4ccccd    # 0.2f

    mul-float/2addr p0, p1

    :goto_7
    return p0
.end method

.method static fraction(JJ)F
    .registers 6

    .line 29
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_9

    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0

    .line 30
    :cond_9
    long-to-float p0, p0

    long-to-float p1, p2

    div-float/2addr p0, p1

    .line 31
    const/4 p1, 0x0

    cmpg-float p2, p0, p1

    if-gez p2, :cond_12

    goto :goto_18

    :cond_12
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_18
    return p1
.end method

.method static glide(FFJ)F
    .registers 6

    .line 36
    const-wide/16 v0, 0x1f4

    cmp-long v0, p2, v0

    if-ltz v0, :cond_7

    return p1

    .line 37
    :cond_7
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_e

    return p0

    .line 38
    :cond_e
    sub-float/2addr p1, p0

    long-to-float p2, p2

    const/high16 p3, 0x43fa0000    # 500.0f

    div-float/2addr p2, p3

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method static position(JJFZJJ)J
    .registers 12

    .line 20
    nop

    .line 21
    const-wide/16 v0, 0x0

    if-eqz p5, :cond_13

    cmp-long p5, p2, v0

    if-lez p5, :cond_13

    const/4 p5, 0x0

    cmpl-float p5, p4, p5

    if-eqz p5, :cond_13

    sub-long/2addr p6, p2

    long-to-float p2, p6

    mul-float/2addr p2, p4

    float-to-long p2, p2

    add-long/2addr p0, p2

    .line 22
    :cond_13
    cmp-long p2, p0, v0

    if-gez p2, :cond_18

    move-wide p0, v0

    .line 23
    :cond_18
    cmp-long p2, p8, v0

    if-lez p2, :cond_21

    cmp-long p2, p0, p8

    if-lez p2, :cond_21

    goto :goto_22

    .line 24
    :cond_21
    move-wide p8, p0

    :goto_22
    return-wide p8
.end method

.method static slot(ZIIZ)I
    .registers 4

    .line 68
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    .line 69
    :cond_4
    if-eqz p3, :cond_8

    const/4 p0, 0x3

    return p0

    .line 70
    :cond_8
    if-ge p2, p1, :cond_c

    const/4 p0, 0x2

    return p0

    .line 71
    :cond_c
    const/4 p0, 0x0

    return p0
.end method
