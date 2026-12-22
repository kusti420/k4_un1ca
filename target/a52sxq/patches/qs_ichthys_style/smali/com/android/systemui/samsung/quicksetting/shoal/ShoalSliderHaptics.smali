.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;
.super Ljava/lang/Object;
.source "ShoalSliderHaptics.java"


# instance fields
.field private atLower:Z

.field private atUpper:Z

.field private enabled:Z

.field private lastProgress:F

.field private lastTime:J

.field private lowTickMs:J

.field private primitives:Z

.field private vibrator:Landroid/os/Vibrator;

.field private final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 5

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-wide/16 v0, 0xc

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J

    .line 24
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 26
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    .line 29
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    .line 31
    :try_start_10
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v1, Landroid/os/Vibrator;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    .line 32
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    const/4 v1, 0x7

    const/16 v2, 0x8

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Vibrator;->areAllPrimitivesSupported([I)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 34
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->primitives:Z

    .line 35
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    filled-new-array {v2}, [I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Vibrator;->getPrimitiveDurations([I)[I

    move-result-object p1

    .line 36
    array-length v0, p1

    if-lez v0, :cond_4a

    const/4 v0, 0x0

    aget v1, p1, v0

    if-lez v1, :cond_4a

    aget p1, p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J
    :try_end_4a
    .catchall {:try_start_10 .. :try_end_4a} :catchall_4b

    .line 40
    :cond_4a
    goto :goto_53

    .line 38
    :catchall_4b
    move-exception p1

    .line 39
    const-string v0, "ShoalQs"

    const-string v1, "slider haptics: vibrator"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    :goto_53
    return-void
.end method

.method private play(IFI)V
    .registers 5

    .line 82
    :try_start_0
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->primitives:Z

    if-eqz v0, :cond_1c

    .line 83
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object p1

    .line 84
    const/16 p2, 0x12

    invoke-static {p2}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object p2

    .line 83
    invoke-virtual {p3, p1, p2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V

    goto :goto_21

    .line 86
    :cond_1c
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 90
    :goto_21
    goto :goto_2a

    .line 88
    :catchall_22
    move-exception p1

    .line 89
    const-string p2, "ShoalQs"

    const-string p3, "slider haptics"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :goto_2a
    return-void
.end method


# virtual methods
.method onProgress(FF)V
    .registers 16

    .line 53
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    if-nez v0, :cond_5

    return-void

    .line 54
    :cond_5
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    const/16 v1, 0x1a

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-gtz v0, :cond_1c

    .line 55
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    if-nez p1, :cond_1b

    .line 56
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 57
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->edgeScale(F)F

    move-result p1

    invoke-direct {p0, v2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 60
    :cond_1b
    return-void

    .line 62
    :cond_1c
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_30

    .line 63
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    if-nez p1, :cond_2f

    .line 64
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    .line 65
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->edgeScale(F)F

    move-result p1

    invoke-direct {p0, v2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 68
    :cond_2f
    return-void

    .line 70
    :cond_30
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    if-eqz v0, :cond_3a

    goto :goto_3c

    :cond_3a
    move v12, v1

    goto :goto_3d

    :cond_3c
    :goto_3c
    move v12, v3

    .line 71
    :goto_3d
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 73
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    iget v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    iget-wide v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J

    move v8, p1

    invoke-static/range {v4 .. v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->dragTick(JJFFJZ)Z

    move-result p1

    if-nez p1, :cond_53

    return-void

    .line 74
    :cond_53
    invoke-static {p2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->dragScale(FF)F

    move-result p1

    const/16 p2, 0x1b

    const/16 v0, 0x8

    invoke-direct {p0, v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 76
    iput-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    .line 77
    iput v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 78
    return-void
.end method

.method start()V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->sliderHaptics(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    .line 46
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    .line 47
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 49
    return-void
.end method
