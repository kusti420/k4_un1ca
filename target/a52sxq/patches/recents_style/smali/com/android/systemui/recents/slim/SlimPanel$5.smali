.class Lcom/android/systemui/recents/slim/SlimPanel$5;
.super Landroid/content/BroadcastReceiver;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 338
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$5;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 342
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 343
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$5;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    invoke-static {p2, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 346
    goto :goto_1a

    .line 344
    :catchall_12
    move-exception p1

    .line 345
    const-string p2, "SlimRecents"

    const-string v0, "package change"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 347
    :goto_1a
    return-void
.end method
