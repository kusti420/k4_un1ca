.class public final Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;
.super Ljava/lang/Object;
.source "VolumeDialogOverscrollViewModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;,
        Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;
    }
.end annotation


# static fields
.field static final OFFSET_TO_TRANSLATION_RATIO:F = 3.0f

.field public static final TOUCH_END:I = 0x2

.field public static final TOUCH_MOVE:I = 0x1

.field public static final TOUCH_START:I


# instance fields
.field private direction:Ljava/lang/Float;

.field private lastTouchType:I

.field private lastTouchY:F

.field private final maxDeviation:F

.field private final offsetInterpolator:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;

.field private final sink:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;

.field private startPosition:Ljava/lang/Float;


# direct methods
.method public constructor <init>(FLcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;)V
    .registers 5

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchType:I

    .line 41
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->maxDeviation:F

    .line 42
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->offsetInterpolator:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;

    .line 43
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->sink:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;

    .line 44
    return-void
.end method

.method static areOfTheSameSign(FF)Z
    .registers 6

    .line 107
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_e

    cmpg-float p0, p1, v0

    if-gez p0, :cond_c

    goto :goto_d

    :cond_c
    move v2, v3

    :goto_d
    return v2

    .line 108
    :cond_e
    cmpl-float p0, p0, v0

    if-lez p0, :cond_19

    cmpl-float p0, p1, v0

    if-lez p0, :cond_17

    goto :goto_18

    :cond_17
    move v2, v3

    :goto_18
    return v2

    .line 109
    :cond_19
    cmpl-float p0, p1, v0

    if-nez p0, :cond_1e

    goto :goto_1f

    :cond_1e
    move v2, v3

    :goto_1f
    return v2
.end method

.method static directionForVertical(FFF)F
    .registers 3

    .line 92
    cmpl-float p1, p0, p1

    if-nez p1, :cond_7

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 93
    :cond_7
    cmpl-float p0, p0, p2

    if-nez p0, :cond_e

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 94
    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method static interpolatedOffset(FFFFLcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;)F
    .registers 5

    .line 99
    sub-float/2addr p0, p1

    const/high16 p1, 0x40400000    # 3.0f

    div-float/2addr p0, p1

    .line 100
    invoke-static {p2, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->areOfTheSameSign(FF)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 101
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, p3

    invoke-interface {p4, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;->getInterpolation(F)F

    move-result p0

    mul-float/2addr p3, p0

    mul-float/2addr p1, p3

    return p1

    .line 103
    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private track(IF)V
    .registers 7

    .line 73
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_10

    goto :goto_40

    .line 76
    :cond_10
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1c

    .line 77
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->startPosition:Ljava/lang/Float;

    .line 78
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->sink:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;

    invoke-interface {p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;->animate(F)V

    .line 79
    return-void

    .line 81
    :cond_1c
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->startPosition:Ljava/lang/Float;

    .line 82
    nop

    .line 83
    if-nez p1, :cond_28

    .line 84
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->startPosition:Ljava/lang/Float;

    goto :goto_3f

    .line 86
    :cond_28
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->sink:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->maxDeviation:F

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->offsetInterpolator:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;

    invoke-static {p2, p1, v1, v2, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->interpolatedOffset(FFFFLcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;)F

    move-result p1

    invoke-interface {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;->move(F)V

    .line 89
    :goto_3f
    return-void

    .line 73
    :cond_40
    :goto_40
    return-void
.end method


# virtual methods
.method public onTouch(IF)V
    .registers 4

    .line 66
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchType:I

    if-ne p1, v0, :cond_e

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchY:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_e

    return-void

    .line 67
    :cond_e
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchType:I

    .line 68
    iput p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchY:F

    .line 69
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->track(IF)V

    .line 70
    return-void
.end method

.method public setSlider(FFF)V
    .registers 4

    .line 48
    invoke-static {p1, p2, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->directionForVertical(FFF)F

    move-result p1

    .line 49
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    if-eqz p2, :cond_13

    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    cmpl-float p2, p2, p1

    if-nez p2, :cond_13

    return-void

    .line 50
    :cond_13
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->direction:Ljava/lang/Float;

    .line 51
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->startPosition:Ljava/lang/Float;

    .line 52
    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_27

    .line 53
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->sink:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;

    invoke-interface {p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;->animate(F)V

    goto :goto_32

    .line 54
    :cond_27
    iget p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchType:I

    if-ltz p1, :cond_32

    .line 57
    iget p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchType:I

    iget p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->lastTouchY:F

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->track(IF)V

    .line 59
    :cond_32
    :goto_32
    return-void
.end method
