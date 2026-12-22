.class public final Lcom/android/systemui/volume/oneui/OneUiSliderMath;
.super Ljava/lang/Object;
.source "OneUiSliderMath.java"


# static fields
.field static final UPDATE_GRACE_MS:I = 0x3e8


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a11yScrollTarget(FFFZ)F
    .registers 5

    .line 88
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 89
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 91
    sub-float/2addr v0, p1

    const/high16 p1, 0x41a00000    # 20.0f

    div-float/2addr v0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 92
    if-eqz p3, :cond_15

    goto :goto_16

    :cond_15
    neg-float p1, p1

    :goto_16
    add-float/2addr p0, p1

    return p0
.end method

.method static coerceIn(FFF)F
    .registers 4

    .line 17
    cmpg-float v0, p0, p1

    if-gez v0, :cond_6

    move p0, p1

    goto :goto_b

    :cond_6
    cmpl-float p1, p0, p2

    if-lez p1, :cond_b

    move p0, p2

    :cond_b
    :goto_b
    return p0
.end method

.method public static coerceLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;
    .registers 4

    .line 80
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_14

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_13

    goto :goto_14

    .line 83
    :cond_13
    return-object p0

    .line 81
    :cond_14
    :goto_14
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    iget v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->level:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->withLevel(I)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    move-result-object p0

    return-object p0
.end method

.method public static dragMode(FF)I
    .registers 2

    .line 41
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p0, p0, p1

    if-lez p0, :cond_e

    const/4 p0, 0x2

    goto :goto_f

    :cond_e
    const/4 p0, 0x1

    :goto_f
    return p0
.end method

.method public static dragValue(FFIFF)F
    .registers 5

    .line 36
    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {p3, p4}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->span(FF)F

    move-result p2

    mul-float/2addr p1, p2

    sub-float/2addr p0, p1

    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->roundToInt(F)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p0, p3, p4}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result p0

    return p0
.end method

.method public static fraction(FFF)F
    .registers 3

    .line 28
    sub-float/2addr p0, p1

    invoke-static {p1, p2}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->span(FF)F

    move-result p1

    div-float/2addr p0, p1

    const/4 p1, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p2}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result p0

    return p0
.end method

.method static roundToInt(F)I
    .registers 1

    .line 13
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static slideAlpha(F)F
    .registers 3

    .line 103
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public static slideTranslation(IF)I
    .registers 6

    .line 98
    rsub-int/lit8 v0, p0, 0x0

    int-to-double v0, v0

    float-to-double v2, p1

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    add-int/2addr p0, p1

    return p0
.end method

.method public static span(FF)F
    .registers 2

    .line 22
    sub-float/2addr p1, p0

    .line 23
    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_7

    goto :goto_9

    :cond_7
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_9
    return p1
.end method

.method public static stateValue(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;Ljava/lang/Float;JJ)F
    .registers 8

    .line 69
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    sub-long/2addr p4, p2

    const-wide/16 p2, 0x3e8

    cmp-long p2, p4, p2

    if-gez p2, :cond_d

    move p2, v0

    goto :goto_e

    :cond_d
    move p2, v1

    .line 70
    :goto_e
    if-eqz p1, :cond_2e

    iget p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float p3, p3

    iget p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-static {p4}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result p4

    if-eqz p4, :cond_20

    .line 71
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p4

    goto :goto_29

    :cond_20
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p4

    invoke-static {p4}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->roundToInt(F)I

    move-result p4

    int-to-float p4, p4

    :goto_29
    cmpl-float p3, p3, p4

    if-nez p3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v0, v1

    .line 72
    :goto_2f
    if-eqz p1, :cond_3e

    if-eqz p2, :cond_3e

    .line 73
    if-eqz v0, :cond_39

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float p0, p0

    goto :goto_3d

    :cond_39
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    :goto_3d
    return p0

    .line 75
    :cond_3e
    iget-boolean p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    if-eqz p1, :cond_46

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float p0, p0

    goto :goto_48

    :cond_46
    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    :goto_48
    return p0
.end method

.method static stepLabel(ILjava/util/Locale;)Ljava/lang/String;
    .registers 6

    .line 108
    invoke-static {p1}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object p1

    .line 109
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/text/NumberFormat;->setGroupingUsed(Z)V

    .line 110
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 111
    int-to-double v0, p0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toggleMute(FFFF)[F
    .registers 8

    .line 54
    cmpl-float v0, p0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-lez v0, :cond_e

    .line 55
    new-array p2, v3, [F

    aput p0, p2, v2

    aput p1, p2, v1

    return-object p2

    .line 57
    :cond_e
    invoke-static {p3, p1, p2}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result p0

    .line 58
    cmpl-float p2, p0, p1

    if-gtz p2, :cond_19

    const/high16 p0, 0x3f800000    # 1.0f

    add-float/2addr p0, p1

    .line 59
    :cond_19
    new-array p1, v3, [F

    aput p3, p1, v2

    aput p0, p1, v1

    return-object p1
.end method

.method public static towardEdge(FZ)Z
    .registers 5

    .line 46
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_a

    cmpg-float p0, p0, v2

    if-gez p0, :cond_f

    goto :goto_e

    :cond_a
    cmpl-float p0, p0, v2

    if-lez p0, :cond_f

    :goto_e
    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    return v0
.end method
