.class final Lcom/android/systemui/volume/oneui/Springs;
.super Ljava/lang/Object;
.source "Springs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/Springs$DynSpring;,
        Lcom/android/systemui/volume/oneui/Springs$ComposeAnimatable;,
        Lcom/android/systemui/volume/oneui/Springs$Setter;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static scaled(J)J
    .registers 4

    .line 18
    invoke-static {}, Landroid/animation/ValueAnimator;->getDurationScale()F

    move-result v0

    .line 19
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_d

    const-wide/32 p0, 0x7fffffff

    goto :goto_10

    :cond_d
    long-to-float p0, p0

    div-float/2addr p0, v0

    float-to-long p0, p0

    :goto_10
    return-wide p0
.end method
