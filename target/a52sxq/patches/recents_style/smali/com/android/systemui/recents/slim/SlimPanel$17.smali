.class Lcom/android/systemui/recents/slim/SlimPanel$17;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 1323
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1327
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmAdded(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_8e

    .line 1328
    :cond_12
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSettingsUser(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    if-ltz v0, :cond_88

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSettingsUser(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_27

    goto :goto_88

    .line 1332
    :cond_27
    const-string v0, "SlimRecents"

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3c

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    :goto_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "list late, panel opens with the last one ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cards)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1333
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_82

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_82

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mpopulate(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;I)V

    .line 1334
    :cond_82
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$maddWindow(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 1337
    goto :goto_95

    .line 1329
    :cond_88
    :goto_88
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileChanged(Lcom/android/systemui/recents/slim/SlimPanel;)V
    :try_end_8d
    .catchall {:try_start_0 .. :try_end_8d} :catchall_8f

    .line 1330
    return-void

    .line 1327
    :cond_8e
    :goto_8e
    return-void

    .line 1335
    :catchall_8f
    move-exception v0

    .line 1336
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$17;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1338
    :goto_95
    return-void
.end method
