.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;
.super Ljava/lang/Object;
.source "ShoalTrack.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fill(FFFZ[F)V
    .registers 7

    .line 36
    const v0, 0x3f7fbe77    # 0.999f

    cmpl-float v0, p0, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_e

    if-eqz p3, :cond_c

    move p0, v1

    goto :goto_1f

    :cond_c
    move p0, p1

    goto :goto_1f

    .line 37
    :cond_e
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_1b

    if-eqz p3, :cond_19

    move p0, p1

    goto :goto_1f

    :cond_19
    move p0, v1

    goto :goto_1f

    .line 38
    :cond_1b
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->xOf(FFFZ)F

    move-result p0

    .line 39
    :goto_1f
    if-eqz p3, :cond_22

    move v1, p0

    :cond_22
    const/4 p2, 0x0

    aput v1, p4, p2

    .line 40
    if-eqz p3, :cond_28

    goto :goto_29

    :cond_28
    move p1, p0

    :goto_29
    const/4 p0, 0x1

    aput p1, p4, p0

    .line 41
    return-void
.end method

.method static fill(FFFZ)[F
    .registers 5

    .line 29
    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 30
    invoke-static {p0, p1, p2, p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fill(FFFZ[F)V

    .line 31
    return-object v0
.end method

.method static fracAt(FFFZ)F
    .registers 5

    .line 14
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 15
    sub-float/2addr p0, p2

    div-float/2addr p0, p1

    .line 16
    const/4 p1, 0x0

    cmpg-float p2, p0, p1

    if-gez p2, :cond_12

    goto :goto_16

    :cond_12
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 17
    :goto_16
    if-eqz p3, :cond_1a

    sub-float p1, v0, p1

    :cond_1a
    return p1
.end method

.method static xOf(FFFZ)F
    .registers 6

    .line 22
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    move p0, v0

    goto :goto_d

    :cond_7
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 23
    :goto_d
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p2

    sub-float v1, p1, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr p0, v0

    add-float/2addr p2, p0

    .line 24
    if-eqz p3, :cond_1c

    sub-float p2, p1, p2

    :cond_1c
    return p2
.end method
