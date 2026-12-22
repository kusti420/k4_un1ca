.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$10;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .registers 3

    .line 341
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$sfgetsStateHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 342
    return-void
.end method
