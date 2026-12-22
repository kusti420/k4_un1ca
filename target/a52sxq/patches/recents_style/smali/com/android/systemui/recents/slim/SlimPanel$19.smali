.class Lcom/android/systemui/recents/slim/SlimPanel$19;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->clearAll(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$gone:Ljava/util/Map;

.field final synthetic val$identifiers:Ljava/util/Map;

.field final synthetic val$ids:Ljava/util/Set;

.field final synthetic val$owner:I

.field final synthetic val$reconcile:Ljava/lang/Runnable;

.field final synthetic val$remaining:Ljava/util/Set;

.field final synthetic val$resolver:Landroid/content/ContentResolver;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/ContentResolver;ILjava/util/Map;Ljava/util/Map;Ljava/util/Set;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Runnable;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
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

    .line 1557
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$resolver:Landroid/content/ContentResolver;

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$owner:I

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$identifiers:Ljava/util/Map;

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$gone:Ljava/util/Map;

    iput-object p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    iput-object p7, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$why:Ljava/lang/String;

    iput-object p8, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$ids:Ljava/util/Set;

    iput-object p9, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$reconcile:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/content/ContentResolver;ILjava/util/Map;I)Z
    .registers 6

    .line 1565
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$smkeepOpenTasks()Ljava/util/List;

    move-result-object v0

    .line 1566
    if-eqz v0, :cond_29

    .line 1567
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 p0, 0x0

    return p0

    .line 1568
    :cond_12
    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$smreadFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimLogic;->favorites(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 1566
    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing Keep open reply"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1560
    const-string v0, "SlimRecents"

    .line 1564
    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$resolver:Landroid/content/ContentResolver;

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$owner:I

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$identifiers:Ljava/util/Map;

    new-instance v5, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;

    invoke-direct {v5, v2, v3, v4}, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;-><init>(Landroid/content/ContentResolver;ILjava/util/Map;)V

    .line 1570
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$gone:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1571
    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v6
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_a7

    if-eq v4, v6, :cond_41

    .line 1582
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$ids:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1583
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$reconcile:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1571
    :cond_40
    return-void

    .line 1572
    :cond_41
    :try_start_41
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1573
    invoke-interface {v5, v4}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result v6

    if-eqz v6, :cond_6a

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$owner:I

    invoke-static {v4, v3, v6, v5}, Lcom/android/systemui/recents/slim/SlimTasks;->remove(ILjava/lang/String;ILjava/util/function/IntPredicate;)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 1574
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1575
    add-int/lit8 v1, v1, 0x1

    .line 1577
    :cond_6a
    goto :goto_18

    .line 1578
    :cond_6b
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$why:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$gone:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": removed "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " of "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_97
    .catchall {:try_start_41 .. :try_end_97} :catchall_a7

    .line 1582
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$ids:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1583
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d8

    goto :goto_d3

    .line 1579
    :catchall_a7
    move-exception v2

    .line 1580
    :try_start_a8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stopping queued removals after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " tasks"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c4
    .catchall {:try_start_a8 .. :try_end_c4} :catchall_d9

    .line 1582
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$ids:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1583
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d8

    :goto_d3
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$reconcile:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1585
    :cond_d8
    return-void

    .line 1582
    :catchall_d9
    move-exception v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$ids:Ljava/util/Set;

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1583
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$remaining:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ee

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19;->val$reconcile:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1584
    :cond_ee
    throw v0
.end method
