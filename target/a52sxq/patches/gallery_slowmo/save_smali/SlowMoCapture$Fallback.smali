.class final Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/media/slowmo/SlowMoCapture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Fallback"
.end annotation


# instance fields
.field blacklist capture:Ljava/lang/Object;

.field final synthetic blacklist this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;


# direct methods
.method constructor blacklist <init>(Lcom/samsung/android/media/slowmo/SlowMoCapture;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public blacklist run()V
    .registers 6

    const-string v0, "save: stock path did not start: "

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;

    invoke-static {v2}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->-$$Nest$mpending(Lcom/samsung/android/media/slowmo/SlowMoCapture;)Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    move-result-object v2

    if-eq v2, p0, :cond_f

    :cond_d
    :goto_d
    monitor-exit v1

    return-void

    :cond_f
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->-$$Nest$fputmPending(Lcom/samsung/android/media/slowmo/SlowMoCapture;Ljava/lang/ref/WeakReference;)V

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    iput-object v3, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    if-eqz v2, :cond_d

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->-$$Nest$smof(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v4

    iget-object p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->this$0:Lcom/samsung/android/media/slowmo/SlowMoCapture;
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_59

    if-eq v4, p0, :cond_25

    goto :goto_d

    :cond_25
    :try_start_25
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v4, "mWrapper"

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "startCapture"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_44
    .catchall {:try_start_25 .. :try_end_44} :catchall_45

    goto :goto_57

    :catchall_45
    move-exception p0

    :try_start_46
    const-string v2, "SlowMoRouter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_57
    monitor-exit v1

    return-void

    :catchall_59
    move-exception p0

    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_46 .. :try_end_5b} :catchall_59

    throw p0
.end method
