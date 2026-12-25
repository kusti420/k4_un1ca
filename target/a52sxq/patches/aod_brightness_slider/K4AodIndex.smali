# Goes into framework.jar, see steady_light.py (generated from src/ by build.sh, do not edit).

.class public final Lcom/samsung/android/hardware/context/K4AodIndex;
.super Ljava/lang/Object;
.source "K4AodIndex.java"


# static fields
.field public static volatile sink:Ljava/util/function/IntConsumer;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static event(Lcom/samsung/android/hardware/context/SemContextEvent;)V
    .registers 4

    .line 18
    sget-object v0, Lcom/samsung/android/hardware/context/K4AodIndex;->sink:Ljava/util/function/IntConsumer;

    .line 19
    if-eqz v0, :cond_3b

    if-eqz p0, :cond_3b

    iget-object v1, p0, Lcom/samsung/android/hardware/context/SemContextEvent;->semContext:Lcom/samsung/android/hardware/context/SemContext;

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/samsung/android/hardware/context/SemContextEvent;->semContext:Lcom/samsung/android/hardware/context/SemContext;

    invoke-virtual {v1}, Lcom/samsung/android/hardware/context/SemContext;->getType()I

    move-result v1

    const/16 v2, 0x33

    if-eq v1, v2, :cond_15

    goto :goto_3b

    .line 21
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/samsung/android/hardware/context/SemContextEvent;->getCarryingDetectionContext()Lcom/samsung/android/hardware/context/SemContextCarryingDetection;

    move-result-object p0

    .line 22
    invoke-virtual {p0}, Lcom/samsung/android/hardware/context/SemContextCarryingDetection;->getCarryingStatus()I

    move-result v1

    .line 23
    invoke-virtual {p0}, Lcom/samsung/android/hardware/context/SemContextCarryingDetection;->getCarryingReason()I

    move-result p0

    const/16 v2, 0xc

    if-ne p0, v2, :cond_31

    const/16 p0, 0x65

    if-lt v1, p0, :cond_31

    const/16 v2, 0x68

    if-gt v1, v2, :cond_31

    sub-int/2addr v1, p0

    invoke-interface {v0, v1}, Ljava/util/function/IntConsumer;->accept(I)V
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_31} :catch_32

    .line 26
    :cond_31
    goto :goto_3a

    .line 24
    :catch_32
    move-exception p0

    .line 25
    const-string v0, "K4AodIndex"

    const-string v1, "AOD light index lost"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 27
    :goto_3a
    return-void

    .line 19
    :cond_3b
    :goto_3b
    return-void
.end method
