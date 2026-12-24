.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;
.super Landroid/media/session/MediaController$Callback;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Ended"
.end annotation


# instance fields
.field final controller:Landroid/media/session/MediaController;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

.field final token:Landroid/media/session/MediaSession$Token;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/media/session/MediaSession$Token;)V
    .registers 5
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

    .line 177
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    .line 178
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->token:Landroid/media/session/MediaSession$Token;

    .line 179
    new-instance v0, Landroid/media/session/MediaController;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->controller:Landroid/media/session/MediaController;

    .line 180
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->controller:Landroid/media/session/MediaController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 181
    return-void
.end method


# virtual methods
.method synthetic lambda$onSessionDestroyed$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$Ended()V
    .registers 3

    .line 185
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->token:Landroid/media/session/MediaSession$Token;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mforget(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/media/session/MediaSession$Token;)V

    return-void
.end method

.method public onSessionDestroyed()V
    .registers 2

    .line 185
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 186
    return-void
.end method

.method stop()V
    .registers 4

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p0}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 193
    goto :goto_e

    .line 191
    :catchall_6
    move-exception v0

    .line 192
    const-string v1, "ShoalQs"

    const-string v2, "media dock: unregister dismissed session"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 194
    :goto_e
    return-void
.end method
