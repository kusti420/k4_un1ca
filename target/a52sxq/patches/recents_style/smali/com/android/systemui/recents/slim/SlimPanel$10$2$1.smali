.class Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$10$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

.field final synthetic val$entries:Ljava/util/List;

.field final synthetic val$generation:I

.field final synthetic val$owner:I

.field final synthetic val$retry:Ljava/lang/Runnable;

.field final synthetic val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$10$2;ILcom/android/systemui/recents/slim/SlimSidebar;ILjava/lang/Runnable;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 826
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$generation:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$owner:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$retry:Ljava/lang/Runnable;

    iput-object p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$entries:Ljava/util/List;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 829
    :try_start_0
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-ne v0, v1, :cond_9b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebar(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimSidebar;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    if-ne v0, v1, :cond_9b

    .line 830
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$owner:I

    if-eq v0, v1, :cond_25

    goto :goto_9b

    .line 831
    :cond_25
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v0

    .line 832
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-wide v2, v2, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->labelStamp:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_59

    .line 833
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v3, v3, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v3, v3, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmIconPack(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->pack:Ljava/lang/String;

    .line 834
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iput-wide v0, v2, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->labelStamp:J

    .line 835
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLoader(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$retry:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 836
    return-void

    .line 838
    :cond_59
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$entries:Ljava/util/List;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWm(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->setEntries(Ljava/util/List;I)V

    .line 839
    const-string v0, "SlimRecents"

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->val$entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app sidebar: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " apps"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9a
    .catchall {:try_start_0 .. :try_end_9a} :catchall_9c

    .line 840
    goto :goto_a6

    .line 830
    :cond_9b
    :goto_9b
    return-void

    .line 840
    :catchall_9c
    move-exception v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;->this$2:Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 841
    :goto_a6
    return-void
.end method
