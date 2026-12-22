.class Lcom/android/systemui/recents/slim/SlimRecents$1;
.super Ljava/lang/Object;
.source "SlimRecents.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimRecents;->preload(Lcom/android/systemui/recents/Recents;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimRecents$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 122
    :try_start_0
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsBroken()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 123
    :cond_7
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v0

    if-nez v0, :cond_1b

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimRecents$1;->val$c:Landroid/content/Context;

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsRecents()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfputsPanel(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 124
    :cond_1b
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->preload()V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 127
    goto :goto_27

    .line 125
    :catchall_23
    move-exception v0

    .line 126
    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 128
    :goto_27
    return-void
.end method
