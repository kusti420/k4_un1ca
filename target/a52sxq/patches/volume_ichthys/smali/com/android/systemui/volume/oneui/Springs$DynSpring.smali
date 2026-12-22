.class final Lcom/android/systemui/volume/oneui/Springs$DynSpring;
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
    name = "DynSpring"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;
    }
.end annotation


# instance fields
.field private damping:F

.field private endListener:Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;

.field private finalPosition:F

.field private lastFrameNanos:J

.field private minimumVisibleChange:F

.field private pendingPosition:Ljava/lang/Float;

.field private running:Z

.field private final setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

.field private stiffness:F

.field private value:F

.field private velocity:F


# direct methods
.method constructor <init>(FFFLcom/android/systemui/volume/oneui/Springs$Setter;)V
    .registers 6

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->minimumVisibleChange:F

    .line 134
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    .line 135
    iput p2, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->stiffness:F

    .line 136
    iput p3, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->damping:F

    .line 137
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    .line 138
    return-void
.end method


# virtual methods
.method animateToFinalPosition(F)V
    .registers 4

    .line 163
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    if-eqz v0, :cond_b

    .line 164
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->pendingPosition:Ljava/lang/Float;

    goto :goto_1b

    .line 166
    :cond_b
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    .line 167
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    .line 168
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    .line 169
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 171
    :goto_1b
    return-void
.end method

.method cancel()V
    .registers 3

    .line 175
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    if-nez v0, :cond_5

    return-void

    .line 176
    :cond_5
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 177
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    .line 178
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    .line 179
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->endListener:Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;

    .line 180
    if-eqz v0, :cond_1b

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;->onEnd(Z)V

    .line 181
    :cond_1b
    return-void
.end method

.method public doFrame(J)V
    .registers 4

    .line 185
    new-instance v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;J)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 226
    return-void
.end method

.method isRunning()Z
    .registers 2

    .line 155
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    return v0
.end method

.method synthetic lambda$doFrame$0$com-android-systemui-volume-oneui-Springs$DynSpring(J)V
    .registers 23

    .line 186
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-boolean v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    if-nez v3, :cond_9

    return-void

    .line 187
    :cond_9
    iget-wide v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_22

    .line 189
    iput-wide v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    .line 190
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    iget v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    invoke-interface {v1, v2}, Lcom/android/systemui/volume/oneui/Springs$Setter;->set(F)V

    .line 191
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 192
    return-void

    .line 194
    :cond_22
    iget-wide v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    sub-long v3, v1, v3

    const-wide/32 v7, 0xf4240

    div-long/2addr v3, v7

    invoke-static {v3, v4}, Lcom/android/systemui/volume/oneui/Springs;->scaled(J)J

    move-result-wide v3

    .line 195
    iput-wide v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    .line 197
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->pendingPosition:Ljava/lang/Float;

    const/4 v2, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_6c

    .line 200
    iget v8, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    iget v9, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->stiffness:F

    iget v10, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->damping:F

    iget v11, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    iget v12, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    const-wide/16 v13, 0x2

    div-long/2addr v3, v13

    long-to-double v13, v3

    invoke-static/range {v8 .. v14}, Lcom/android/systemui/volume/oneui/SpringMath;->updateValues(FFFFFD)[F

    move-result-object v1

    .line 201
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->pendingPosition:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    iput v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    .line 202
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->pendingPosition:Ljava/lang/Float;

    .line 203
    move-wide/from16 v18, v13

    iget v13, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    iget v14, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->stiffness:F

    iget v15, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->damping:F

    aget v16, v1, v7

    aget v17, v1, v2

    invoke-static/range {v13 .. v19}, Lcom/android/systemui/volume/oneui/SpringMath;->updateValues(FFFFFD)[F

    move-result-object v1

    .line 204
    aget v3, v1, v7

    iput v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    .line 205
    aget v1, v1, v2

    iput v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    .line 206
    goto :goto_83

    .line 207
    :cond_6c
    iget v8, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    iget v9, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->stiffness:F

    iget v10, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->damping:F

    iget v11, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    iget v12, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    long-to-double v13, v3

    invoke-static/range {v8 .. v14}, Lcom/android/systemui/volume/oneui/SpringMath;->updateValues(FFFFFD)[F

    move-result-object v1

    .line 208
    aget v3, v1, v7

    iput v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    .line 209
    aget v1, v1, v2

    iput v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    .line 211
    :goto_83
    iget v1, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    iget v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    iget v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    iget v4, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->minimumVisibleChange:F

    invoke-static {v1, v2, v3, v4}, Lcom/android/systemui/volume/oneui/SpringMath;->dynAtEquilibrium(FFFF)Z

    move-result v1

    .line 212
    if-eqz v1, :cond_98

    .line 213
    iget v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->finalPosition:F

    iput v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    .line 214
    const/4 v2, 0x0

    iput v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->velocity:F

    .line 216
    :cond_98
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setter:Lcom/android/systemui/volume/oneui/Springs$Setter;

    iget v3, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    invoke-interface {v2, v3}, Lcom/android/systemui/volume/oneui/Springs$Setter;->set(F)V

    .line 217
    if-eqz v1, :cond_ad

    .line 218
    iput-boolean v7, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->running:Z

    .line 219
    iput-wide v5, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lastFrameNanos:J

    .line 220
    iget-object v0, v0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->endListener:Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;

    .line 221
    if-eqz v0, :cond_ac

    invoke-interface {v0, v7}, Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;->onEnd(Z)V

    .line 222
    :cond_ac
    goto :goto_b4

    .line 223
    :cond_ad
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 225
    :goto_b4
    return-void
.end method

.method setEndListener(Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;)V
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->endListener:Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;

    .line 160
    return-void
.end method

.method setHolderValue(F)V
    .registers 2

    .line 151
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    .line 152
    return-void
.end method

.method setMinimumVisibleChange(F)Lcom/android/systemui/volume/oneui/Springs$DynSpring;
    .registers 2

    .line 141
    iput p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->minimumVisibleChange:F

    .line 142
    return-object p0
.end method

.method value()F
    .registers 2

    .line 146
    iget v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value:F

    return v0
.end method
