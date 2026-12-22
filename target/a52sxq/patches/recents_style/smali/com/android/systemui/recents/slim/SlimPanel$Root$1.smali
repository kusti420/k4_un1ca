.class Lcom/android/systemui/recents/slim/SlimPanel$Root$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel$Root;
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

    .line 2184
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .registers 3

    .line 2188
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    .line 2191
    goto :goto_11

    .line 2189
    :catchall_9
    move-exception v0

    .line 2190
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2192
    :goto_11
    return-void
.end method
