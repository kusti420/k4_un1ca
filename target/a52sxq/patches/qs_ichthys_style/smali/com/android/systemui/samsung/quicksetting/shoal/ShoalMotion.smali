.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;
.super Ljava/lang/Object;
.source "ShoalMotion.java"


# static fields
.field static final CONTENT_TRAVEL_DP:F = 120.0f

.field static final HEADER_TRAVEL_DP:F = 50.0f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clean(F)F
    .registers 3

    .line 11
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-lez v1, :cond_b

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :cond_b
    return v0
.end method

.method static contentAlpha(FF)F
    .registers 4

    .line 29
    const v0, 0x3e3851ec    # 0.18f

    const v1, 0x3f570a3d    # 0.84f

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p0

    const v0, 0x3dcccccd    # 0.1f

    const v1, 0x3f6147ae    # 0.88f

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static contentY(FFFF)F
    .registers 5

    .line 37
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_6

    goto :goto_7

    :cond_6
    move p2, p3

    .line 40
    :goto_7
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float/2addr p0, p2

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p1

    sub-float/2addr v0, p1

    mul-float/2addr v0, p3

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    neg-float p0, p0

    return p0
.end method

.method static headerAlpha(FF)F
    .registers 4

    .line 33
    const v0, 0x3ea3d70a    # 0.32f

    const v1, 0x3f75c28f    # 0.96f

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p0

    const v0, 0x3e23d70a    # 0.16f

    const v1, 0x3f666666    # 0.9f

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static headerY(FFF)F
    .registers 3

    .line 44
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    neg-float p0, p1

    mul-float/2addr p0, p2

    return p0
.end method

.method static lerp(FFF)F
    .registers 3

    .line 24
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method static ramp(FFF)F
    .registers 3

    .line 20
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->range(FFF)F

    move-result p0

    .line 21
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method static range(FFF)F
    .registers 3

    .line 15
    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result p0

    return p0
.end method

.method static rowReveal(FFFFF)F
    .registers 7

    .line 48
    const/4 v0, 0x0

    cmpl-float v1, p4, v0

    if-lez v1, :cond_30

    cmpl-float v1, p2, v0

    if-gtz v1, :cond_a

    goto :goto_30

    .line 49
    :cond_a
    sub-float v1, p1, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 50
    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v1, v0

    add-float/2addr p1, p2

    add-float/2addr p1, p3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 51
    cmpl-float p2, p1, v0

    if-gtz p2, :cond_26

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p0

    return p0

    .line 52
    :cond_26
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result p0

    mul-float/2addr p0, p4

    invoke-static {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p0

    return p0

    .line 48
    :cond_30
    :goto_30
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result p0

    return p0
.end method

.method static travel(F)F
    .registers 3

    .line 26
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result p0

    return p0
.end method

.method static visible(FF)Z
    .registers 4

    .line 56
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentAlpha(FF)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_14

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerAlpha(FF)F

    move-result p0

    cmpl-float p0, p0, v1

    if-lez p0, :cond_12

    goto :goto_14

    :cond_12
    const/4 p0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 p0, 0x1

    :goto_15
    return p0
.end method
