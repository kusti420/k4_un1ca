.class final Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;
.super Ljava/lang/Object;
.source "Springs.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/Springs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ComposeAnimatable"
.end annotation


# instance fields
.field private damping:F

.field private durationMs:J

.field private onEnd:Ljava/lang/Runnable;

.field private running:Z

.field private final setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

.field private startFrameNanos:J

.field private startValue:F

.field private startVelocity:F

.field private stiffness:F

.field private target:F

.field private value:F

.field private velocity:F


# direct methods
.method constructor <init>(FLcom/android/systemui/volume/oneui/Springs$Setter;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startFrameNanos:J

    .line 43
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    .line 44
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    .line 45
    return-void
.end method


# virtual methods
.method animateTo(FFFLjava/lang/Runnable;)V
    .registers 12

    .line 58
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 59
    iget v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    iput v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startValue:F

    .line 60
    iget v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->velocity:F

    iput v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startVelocity:F

    .line 61
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->target:F

    .line 62
    iput p3, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stiffness:F

    .line 63
    iput p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->damping:F

    .line 64
    iget v1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stiffness:F

    iget v2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->damping:F

    iget v3, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startValue:F

    iget v4, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->target:F

    iget v5, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startVelocity:F

    const v6, 0x3c23d70a    # 0.01f

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/volume/oneui/SpringMath;->composeDurationMillis(FFFFFF)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->durationMs:J

    .line 66
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->onEnd:Ljava/lang/Runnable;

    .line 67
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startFrameNanos:J

    .line 68
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    .line 69
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 70
    return-void
.end method

.method public doFrame(J)V
    .registers 4

    .line 92
    new-instance v0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;J)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 112
    return-void
.end method

.method isRunning()Z
    .registers 2

    .line 52
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    return v0
.end method

.method synthetic lambda$doFrame$0$com-android-systemui-volume-oneui-Springs$ComposeAnimatable(J)V
    .registers 12

    .line 93
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    if-nez v0, :cond_5

    return-void

    .line 94
    :cond_5
    iget-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startFrameNanos:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_f

    iput-wide p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startFrameNanos:J

    .line 95
    :cond_f
    iget-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startFrameNanos:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    invoke-static {p1, p2}, Lcom/android/systemui/volume/oneui/Springs;->scaled(J)J

    move-result-wide p1

    .line 96
    iget-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->durationMs:J

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_3c

    .line 97
    iget p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->target:F

    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    .line 98
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->velocity:F

    .line 99
    iput-boolean v1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    .line 100
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    iget p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    invoke-interface {p1, p2}, Lcom/android/systemui/volume/oneui/Springs$Setter;->set(F)V

    .line 101
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->onEnd:Ljava/lang/Runnable;

    .line 102
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->onEnd:Ljava/lang/Runnable;

    .line 103
    if-eqz p1, :cond_3b

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 104
    :cond_3b
    return-void

    .line 106
    :cond_3c
    iget v2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->target:F

    iget v3, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stiffness:F

    iget v4, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->damping:F

    iget v5, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startValue:F

    iget v6, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->startVelocity:F

    long-to-double v7, p1

    invoke-static/range {v2 .. v8}, Lcom/android/systemui/volume/oneui/SpringMath;->updateValues(FFFFFD)[F

    move-result-object p1

    .line 107
    aget p2, p1, v1

    iput p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    .line 108
    const/4 p2, 0x1

    aget p1, p1, p2

    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->velocity:F

    .line 109
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    iget p2, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    invoke-interface {p1, p2}, Lcom/android/systemui/volume/oneui/Springs$Setter;->set(F)V

    .line 110
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 111
    return-void
.end method

.method snapTo(F)V
    .registers 3

    .line 74
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->stop()V

    .line 75
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    .line 76
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->velocity:F

    .line 77
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    invoke-interface {v0, p1}, Lcom/android/systemui/volume/oneui/Springs$Setter;->set(F)V

    .line 78
    return-void
.end method

.method stop()V
    .registers 2

    .line 82
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    if-eqz v0, :cond_14

    .line 83
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->running:Z

    .line 85
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->velocity:F

    .line 86
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->onEnd:Ljava/lang/Runnable;

    .line 88
    :cond_14
    return-void
.end method

.method value()F
    .registers 2

    .line 48
    iget v0, p0, Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;->value:F

    return v0
.end method
