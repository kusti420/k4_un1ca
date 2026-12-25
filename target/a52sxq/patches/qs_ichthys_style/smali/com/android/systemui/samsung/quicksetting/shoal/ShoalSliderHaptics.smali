.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;
.super Ljava/lang/Object;
.source "ShoalSliderHaptics.java"


# instance fields
.field private atLower:Z

.field private atUpper:Z

.field private dcMotor:Z

.field private enabled:Z

.field private lastProgress:F

.field private lastTap:J

.field private lastTime:J

.field private lowTickMs:J

.field private primitives:Z

.field private vibrator:Landroid/os/Vibrator;

.field private final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 6

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-wide/16 v0, 0xc

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J

    .line 25
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 27
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    .line 30
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    .line 32
    :try_start_10
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/os/Vibrator;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Vibrator;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    .line 33
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    if-eqz v1, :cond_4b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    const/4 v2, 0x7

    const/16 v3, 0x8

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Vibrator;->areAllPrimitivesSupported([I)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 35
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->primitives:Z

    .line 36
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    filled-new-array {v3}, [I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Vibrator;->getPrimitiveDurations([I)[I

    move-result-object p1

    .line 37
    array-length v0, p1

    if-lez v0, :cond_5c

    const/4 v0, 0x0

    aget v1, p1, v0

    if-lez v1, :cond_5c

    aget p1, p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J

    goto :goto_5c

    .line 38
    :cond_4b
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->dcMotor(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 39
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->dcMotor:Z

    .line 40
    const-wide/16 v0, 0x2d

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J
    :try_end_5b
    .catchall {:try_start_10 .. :try_end_5b} :catchall_5e

    goto :goto_5d

    .line 38
    :cond_5c
    :goto_5c
    nop

    .line 44
    :goto_5d
    goto :goto_66

    .line 42
    :catchall_5e
    move-exception p1

    .line 43
    const-string v0, "ShoalQs"

    const-string v1, "slider haptics: vibrator"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    :goto_66
    return-void
.end method

.method private play(IFI)V
    .registers 8

    .line 86
    :try_start_0
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->primitives:Z

    if-eqz v0, :cond_1c

    .line 87
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->vibrator:Landroid/os/Vibrator;

    invoke-static {}, Landroid/os/VibrationEffect;->startComposition()Landroid/os/VibrationEffect$Composition;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/os/VibrationEffect$Composition;->addPrimitive(IF)Landroid/os/VibrationEffect$Composition;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/VibrationEffect$Composition;->compose()Landroid/os/VibrationEffect;

    move-result-object p1

    .line 88
    const/16 p2, 0x12

    invoke-static {p2}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object p2

    .line 87
    invoke-virtual {p3, p1, p2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V

    goto :goto_38

    .line 90
    :cond_1c
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->dcMotor:Z

    if-eqz p1, :cond_33

    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    .line 92
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTap:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x78

    cmp-long v0, v0, v2

    if-gez v0, :cond_2f

    return-void

    .line 93
    :cond_2f
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTap:J

    .line 95
    :cond_33
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    invoke-static {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->tick(Landroid/view/View;I)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    .line 99
    :goto_38
    goto :goto_41

    .line 97
    :catchall_39
    move-exception p1

    .line 98
    const-string p2, "ShoalQs"

    const-string p3, "slider haptics"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    :goto_41
    return-void
.end method


# virtual methods
.method onProgress(FF)V
    .registers 16

    .line 57
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    if-nez v0, :cond_5

    return-void

    .line 58
    :cond_5
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    const/16 v1, 0x1a

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-gtz v0, :cond_1c

    .line 59
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    if-nez p1, :cond_1b

    .line 60
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 61
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->edgeScale(F)F

    move-result p1

    invoke-direct {p0, v2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 64
    :cond_1b
    return-void

    .line 66
    :cond_1c
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_30

    .line 67
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    if-nez p1, :cond_2f

    .line 68
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    .line 69
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->edgeScale(F)F

    move-result p1

    invoke-direct {p0, v2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 72
    :cond_2f
    return-void

    .line 74
    :cond_30
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->dcMotor:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    if-nez v0, :cond_3d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    if-eqz v0, :cond_3f

    :cond_3d
    move v12, v3

    goto :goto_40

    :cond_3f
    move v12, v1

    .line 75
    :goto_40
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 77
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    iget v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    iget-wide v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lowTickMs:J

    move v8, p1

    invoke-static/range {v4 .. v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->dragTick(JJFFJZ)Z

    move-result p1

    if-nez p1, :cond_56

    return-void

    .line 78
    :cond_56
    invoke-static {p2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->dragScale(FF)F

    move-result p1

    const/16 p2, 0x1b

    const/16 v0, 0x8

    invoke-direct {p0, v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->play(IFI)V

    .line 80
    iput-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    .line 81
    iput v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 82
    return-void
.end method

.method start()V
    .registers 3

    .line 49
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->sliderHaptics(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->enabled:Z

    .line 50
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastTime:J

    .line 51
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->lastProgress:F

    .line 52
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atUpper:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->atLower:Z

    .line 53
    return-void
.end method
