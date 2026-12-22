.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor$1;
.super Landroid/content/BroadcastReceiver;
.source "ShoalEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->watchBoundary(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 45
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->-$$Nest$sfgetboundary()Landroid/content/BroadcastReceiver;

    move-result-object p1

    if-eq p1, p0, :cond_7

    return-void

    .line 46
    :cond_7
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->-$$Nest$sfputpending(Ljava/lang/ref/WeakReference;)V

    .line 47
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->-$$Nest$sfgetsPanel()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 48
    if-nez p1, :cond_18

    return-void

    .line 50
    :cond_18
    :try_start_18
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 51
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditTransition()V
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_1f

    .line 54
    goto :goto_27

    .line 52
    :catchall_1f
    move-exception p1

    .line 53
    const-string p2, "ShoalQs"

    const-string v0, "editor: close at lock or user switch"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    :goto_27
    return-void
.end method
