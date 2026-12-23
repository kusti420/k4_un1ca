.class Lcom/android/systemui/k4/K4RadioCall$1;
.super Ljava/lang/Object;
.source "K4RadioCall.java"

# interfaces
.implements Lcom/android/systemui/k4/K4Moments$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4RadioCall;->create(Landroid/content/Context;Ljava/util/function/BiConsumer;)Lcom/android/systemui/k4/K4Moments;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$record:Ljava/util/function/BiConsumer;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/function/BiConsumer;Landroid/os/Handler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$record:Ljava/util/function/BiConsumer;

    iput-object p3, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$main:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public airplane()Z
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    move v2, v1

    :cond_11
    return v2
.end method

.method public dataOn()Z
    .registers 5

    .line 43
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4RadioCall$1;->dataSub()I

    move-result v0

    .line 44
    const/4 v1, 0x1

    if-gez v0, :cond_8

    return v1

    .line 46
    :cond_8
    :try_start_8
    iget-object v2, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$context:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v0}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 47
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->isDataEnabledForReason(I)Z

    move-result v0
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_1b} :catch_1c

    .line 46
    return v0

    .line 48
    :catch_1c
    move-exception v0

    return v1
.end method

.method public dataSub()I
    .registers 2

    .line 38
    :try_start_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 39
    :catch_5
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method

.method public main(Ljava/lang/Runnable;)V
    .registers 3

    .line 53
    iget-object v0, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public now()J
    .registers 3

    .line 50
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public record(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 51
    iget-object v0, p0, Lcom/android/systemui/k4/K4RadioCall$1;->val$record:Ljava/util/function/BiConsumer;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public worker(Ljava/lang/Runnable;)V
    .registers 3

    .line 52
    invoke-static {}, Lcom/android/systemui/k4/K4RadioCall;->-$$Nest$smexecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
