.class Lcom/android/systemui/recents/slim/SlimPanel$Root$2;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$Root;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$Root;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2245
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2249
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmRoot(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$Root;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 2252
    :cond_14
    goto :goto_1d

    .line 2250
    :catchall_15
    move-exception v0

    .line 2251
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2253
    :goto_1d
    return-void
.end method
