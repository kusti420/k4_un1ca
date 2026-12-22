.class Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->reconcileRemovals(ILjava/util/Set;J)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Refresh"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$finished:J

.field final synthetic val$generation:I

.field final synthetic val$owner:I

.field final synthetic val$remaining:Ljava/util/Set;

.field final synthetic val$settings:J

.field final synthetic val$survivors:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$37pQH__ONdLZ079-nNiDoNbDYsY(Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->request()V

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;JJLjava/util/Set;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1603
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$owner:I

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$generation:I

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$survivors:Ljava/util/List;

    iput-wide p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$finished:J

    iput-wide p7, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$settings:J

    iput-object p9, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$remaining:Ljava/util/Set;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private accept(Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V
    .registers 8

    .line 1623
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$owner:I

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$generation:I

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$survivors:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mcanReconcile(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_b9

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v1

    invoke-static {v0, p1, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mmatchesList(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z

    move-result v0

    if-eqz v0, :cond_b9

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBlacklist(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_b9

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBlacklist(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    .line 1624
    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mhiddenApps(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    goto/16 :goto_b9

    .line 1627
    :cond_38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1628
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$survivors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 1629
    :cond_59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1630
    iget-object v2, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_66
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_90

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1631
    iget v4, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8c

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$remaining:Ljava/util/Set;

    iget v5, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8f

    .line 1632
    :cond_8c
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1634
    :cond_8f
    goto :goto_66

    .line 1635
    :cond_90
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$survivors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gt v0, v2, :cond_a3

    goto :goto_b8

    .line 1636
    :cond_a3
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-wide v2, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->labelVersion:J

    invoke-static {v0, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;J)V

    .line 1637
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmLast(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V

    .line 1638
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$generation:I

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mpopulate(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;IZ)V

    .line 1639
    return-void

    .line 1635
    :cond_b8
    :goto_b8
    return-void

    .line 1624
    :cond_b9
    :goto_b9
    return-void
.end method

.method private request()V
    .registers 5

    .line 1611
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$owner:I

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$generation:I

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$survivors:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mcanReconcile(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmRemovalVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$finished:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmListSettingsVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$settings:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBlacklist(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_2f

    goto :goto_4b

    .line 1613
    :cond_2f
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mrefreshFavorites(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    .line 1614
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->val$owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_3d

    return-void

    .line 1615
    :cond_3d
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mstartLoad(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    move-result-object v0

    .line 1616
    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->consumer:Ljava/lang/Runnable;
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4a} :catch_4c

    .line 1619
    goto :goto_54

    .line 1612
    :cond_4b
    :goto_4b
    return-void

    .line 1617
    :catch_4c
    move-exception v0

    .line 1618
    const-string v1, "SlimRecents"

    const-string v2, "Cannot refresh protected tasks"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1620
    :goto_54
    return-void
.end method


# virtual methods
.method synthetic lambda$request$0$com-android-systemui-recents-slim-SlimPanel$1Refresh(Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V
    .registers 2

    .line 1616
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->accept(Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V

    return-void
.end method

.method public run()V
    .registers 3

    .line 1606
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1607
    return-void
.end method
