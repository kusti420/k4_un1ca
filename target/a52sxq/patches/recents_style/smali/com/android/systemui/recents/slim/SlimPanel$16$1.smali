.class Lcom/android/systemui/recents/slim/SlimPanel$16$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

.field final synthetic val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

.field final synthetic val$result:Lcom/android/systemui/recents/slim/SlimTasks$Result;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$16;Lcom/android/systemui/recents/slim/SlimPanel$Pending;Lcom/android/systemui/recents/slim/SlimTasks$Result;)V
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

    .line 1254
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1258
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    .line 1259
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->done:Z

    .line 1260
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->consumer:Ljava/lang/Runnable;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->consumer:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_4d

    .line 1261
    :cond_19
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-nez v0, :cond_4d

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mmatchesList(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 1262
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$p:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-wide v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->labelVersion:J

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;J)V

    .line 1263
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->val$result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLast(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V
    :try_end_4d
    .catchall {:try_start_0 .. :try_end_4d} :catchall_4e

    .line 1267
    :cond_4d
    :goto_4d
    goto :goto_56

    .line 1265
    :catchall_4e
    move-exception v0

    .line 1266
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$16$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$16;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$16;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1268
    :goto_56
    return-void
.end method
