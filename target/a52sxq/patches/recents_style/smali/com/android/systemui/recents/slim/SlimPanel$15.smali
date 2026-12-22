.class Lcom/android/systemui/recents/slim/SlimPanel$15;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$generation:I

.field final synthetic val$preloaded:Z

.field final synthetic val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;ILcom/android/systemui/recents/slim/SlimPanel$Pending;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 1168
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$generation:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iput-boolean p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$preloaded:Z

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1172
    :try_start_0
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-ne v0, v1, :cond_bf

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_bf

    .line 1173
    :cond_14
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLate(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1174
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSettingsUser(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    if-ltz v0, :cond_b9

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSettingsUser(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_39

    goto/16 :goto_b9

    .line 1178
    :cond_39
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mmatchesList(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 1179
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mload(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 1180
    return-void

    .line 1182
    :cond_4f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1183
    const-string v2, "SlimRecents"

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-wide v3, v3, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->started:J

    sub-long/2addr v0, v3

    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$preloaded:Z
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_c0

    const-string v4, ""

    if-eqz v3, :cond_63

    :try_start_60
    const-string v3, " (preloaded on touch-down)"

    goto :goto_64

    :cond_63
    move-object v3, v4

    .line 1184
    :goto_64
    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v5}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmAdded(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v5

    if-eqz v5, :cond_6e

    const-string v4, ", the panel was already up"

    :cond_6e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "list in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1183
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1185
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-wide v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->labelVersion:J

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;J)V

    .line 1186
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLast(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V

    .line 1187
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$use:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->val$generation:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mpopulate(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;I)V

    .line 1188
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$maddWindow(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 1191
    goto :goto_c6

    .line 1175
    :cond_b9
    :goto_b9
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileChanged(Lcom/android/systemui/recents/slim/SlimPanel;)V
    :try_end_be
    .catchall {:try_start_60 .. :try_end_be} :catchall_c0

    .line 1176
    return-void

    .line 1172
    :cond_bf
    :goto_bf
    return-void

    .line 1189
    :catchall_c0
    move-exception v0

    .line 1190
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$15;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1192
    :goto_c6
    return-void
.end method
