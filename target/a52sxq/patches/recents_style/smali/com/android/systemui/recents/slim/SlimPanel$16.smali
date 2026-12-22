.class Lcom/android/systemui/recents/slim/SlimPanel$16;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

.field final synthetic val$rq:Lcom/android/systemui/recents/slim/SlimTasks$Request;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimTasks$Request;Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1259
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$rq:Lcom/android/systemui/recents/slim/SlimTasks$Request;

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1264
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$rq:Lcom/android/systemui/recents/slim/SlimTasks$Request;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->blacklist:Ljava/util/Set;

    if-nez v0, :cond_c

    new-instance v0, Lcom/android/systemui/recents/slim/SlimTasks$Result;

    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimTasks$Result;-><init>()V

    goto :goto_18

    :cond_c
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$rq:Lcom/android/systemui/recents/slim/SlimTasks$Request;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimTasks;->load(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Request;)Lcom/android/systemui/recents/slim/SlimTasks$Result;

    move-result-object v0

    .line 1265
    :goto_18
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->removing:Ljava/util/Set;

    if-eqz v1, :cond_27

    iget-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->removing:Ljava/util/Set;

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$smremoveIds(Ljava/util/List;Ljava/util/Set;)V
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_28

    .line 1269
    :cond_27
    goto :goto_35

    .line 1266
    :catchall_28
    move-exception v0

    .line 1267
    const-string v1, "SlimRecents"

    const-string v2, "loading the task list"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1268
    new-instance v0, Lcom/android/systemui/recents/slim/SlimTasks$Result;

    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimTasks$Result;-><init>()V

    .line 1270
    :goto_35
    nop

    .line 1271
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$16$1;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$16;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    invoke-direct {v2, p0, v3, v0}, Lcom/android/systemui/recents/slim/SlimPanel$16$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$16;Lcom/android/systemui/recents/slim/SlimPanel$Pending;Lcom/android/systemui/recents/slim/SlimTasks$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1287
    return-void
.end method
