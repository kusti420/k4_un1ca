.class Lcom/android/systemui/recents/slim/SlimRecents$2;
.super Ljava/lang/Object;
.source "SlimRecents.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimRecents;->started(Lcom/android/systemui/recents/Recents;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$recents:Lcom/android/systemui/recents/Recents;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/Recents;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimRecents$2;->val$recents:Lcom/android/systemui/recents/Recents;

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimRecents$2;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 148
    :try_start_0
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsBroken()Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "persist.sys.recents_style"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->enabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_34

    .line 149
    :cond_15
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimRecents$2;->val$recents:Lcom/android/systemui/recents/Recents;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfputsRecents(Ljava/lang/Object;)V

    .line 150
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v0

    if-nez v0, :cond_2c

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimRecents$2;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimRecents$2;->val$recents:Lcom/android/systemui/recents/Recents;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfputsPanel(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 151
    :cond_2c
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->warmUp()V
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_35

    .line 154
    goto :goto_39

    .line 148
    :cond_34
    :goto_34
    return-void

    .line 152
    :catchall_35
    move-exception v0

    .line 153
    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 155
    :goto_39
    return-void
.end method
