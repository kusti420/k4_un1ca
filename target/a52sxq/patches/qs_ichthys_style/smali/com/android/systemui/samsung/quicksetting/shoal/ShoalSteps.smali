.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;
.super Ljava/lang/Object;
.source "ShoalSteps.java"


# static fields
.field static final HAPTIC_NONE:I = 0x0

.field static final HAPTIC_SWITCH_OFF:I = 0x2

.field static final HAPTIC_SWITCH_ON:I = 0x1

.field static final MAX_TICKS:I = 0x28

.field static final MODE_OFF:I = 0x0

.field static final MODE_ON:I = 0x1

.field static final MODE_SCHEDULED:I = 0x2

.field static final TOGGLE_WINDOW_MS:J = 0x5dcL


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dimLevel(I)I
    .registers 3

    .line 85
    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr v1, p0

    return v1
.end method

.method static dimPercent(I)I
    .registers 3

    .line 80
    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr v1, p0

    return v1
.end method

.method static nextNightMode(I)I
    .registers 2

    .line 73
    const/4 v0, 0x1

    if-nez p0, :cond_4

    goto :goto_9

    :cond_4
    if-ne p0, v0, :cond_8

    const/4 v0, 0x2

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static nightMode(ZZ)I
    .registers 2

    .line 59
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_9

    :cond_4
    if-eqz p1, :cond_8

    const/4 p0, 0x2

    goto :goto_9

    :cond_8
    const/4 p0, 0x1

    :goto_9
    return p0
.end method

.method static nightPillText(I)Ljava/lang/String;
    .registers 2

    .line 68
    const/4 v0, 0x2

    if-ne p0, v0, :cond_6

    const-string p0, "Scheduled"

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return-object p0
.end method

.method static quantize(IIII)I
    .registers 5

    .line 15
    const/4 v0, 0x1

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 16
    sub-int/2addr p0, p1

    int-to-float p0, p0

    int-to-float v0, p3

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 17
    mul-int/2addr p0, p3

    add-int/2addr p0, p1

    .line 18
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static tick(IIIII)Z
    .registers 9

    .line 29
    const/4 v0, 0x0

    if-ne p1, p0, :cond_4

    return v0

    .line 30
    :cond_4
    const/4 v1, 0x1

    invoke-static {p4, v1}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 31
    sub-int v2, p3, p2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v2, p4

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 32
    div-int/lit8 v2, v2, 0x28

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 33
    sub-int v3, p1, p2

    div-int/2addr v3, p4

    div-int/2addr v3, v2

    sub-int/2addr p0, p2

    div-int/2addr p0, p4

    div-int/2addr p0, v2

    if-ne v3, p0, :cond_27

    if-eq p1, p2, :cond_27

    if-ne p1, p3, :cond_28

    :cond_27
    move v0, v1

    :cond_28
    return v0
.end method

.method static toggleHaptic(ZIJ)I
    .registers 8

    .line 47
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_1f

    const-wide/16 v2, 0x5dc

    cmp-long p2, p2, v2

    if-gtz p2, :cond_1f

    if-nez p1, :cond_10

    goto :goto_1f

    .line 48
    :cond_10
    const/4 p2, 0x1

    const/4 p3, 0x2

    if-ne p1, p3, :cond_16

    move p1, p2

    goto :goto_17

    :cond_16
    move p1, v1

    .line 49
    :goto_17
    if-ne p1, p0, :cond_1a

    return v1

    .line 50
    :cond_1a
    if-eqz p1, :cond_1d

    goto :goto_1e

    :cond_1d
    move p2, p3

    :goto_1e
    return p2

    .line 47
    :cond_1f
    :goto_1f
    return v1
.end method

.method static valueAt(FFFZII)I
    .registers 7

    .line 23
    sub-int/2addr p5, p4

    const/4 v0, 0x1

    invoke-static {p5, v0}, Ljava/lang/Math;->max(II)I

    move-result p5

    .line 24
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fracAt(FFFZ)F

    move-result p0

    int-to-float p1, p5

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p4, p0

    return p4
.end method
