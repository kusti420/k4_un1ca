.class Lcom/android/systemui/recents/slim/SlimPanel$22;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->dismissed(Lcom/android/systemui/recents/slim/SlimCardView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$card:Lcom/android/systemui/recents/slim/SlimCardView;

.field final synthetic val$generation:I

.field final synthetic val$id:I

.field final synthetic val$ids:Ljava/util/Set;

.field final synthetic val$owner:I

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$settings:J

.field final synthetic val$survivors:Ljava/util/List;

.field final synthetic val$swipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/lang/String;ILjava/util/Set;Lcom/android/systemui/recents/slim/SlimPanel$Swipes;ILjava/util/List;JLcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 12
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1733
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$id:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$pkg:Ljava/lang/String;

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$owner:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$ids:Ljava/util/Set;

    iput-object p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$swipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    iput p7, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$generation:I

    iput-object p8, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$survivors:Ljava/util/List;

    iput-wide p9, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$settings:J

    iput-object p11, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-android-systemui-recents-slim-SlimPanel$22(Lcom/android/systemui/recents/slim/SlimPanel$Swipes;IILjava/util/List;JZILcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 11

    .line 1743
    iget v0, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->pending:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->pending:I

    .line 1745
    :try_start_6
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0, p2, p3, p4}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mcanReconcile(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;)Z

    move-result p3

    if-eqz p3, :cond_49

    iget-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmListSettingsVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide p3

    cmp-long p3, p3, p5

    if-eqz p3, :cond_19

    goto :goto_49

    .line 1747
    :cond_19
    if-nez p7, :cond_24

    iget-object p3, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->refused:Ljava/util/Set;

    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1748
    :cond_24
    iget p3, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->pending:I

    if-nez p3, :cond_41

    iget-object p3, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->refused:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_41

    .line 1749
    iget-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->refused:Ljava/util/Set;

    iget-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p4}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmRemovalVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide p4

    invoke-static {p3, p2, p1, p4, p5}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mreconcileRemovals(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/util/Set;J)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1751
    :cond_41
    if-eqz p7, :cond_48

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1, p9}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mannounceClosed(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;)V
    :try_end_48
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_48} :catch_4a

    .line 1754
    :cond_48
    goto :goto_52

    .line 1746
    :cond_49
    :goto_49
    return-void

    .line 1752
    :catch_4a
    move-exception p1

    .line 1753
    const-string p2, "SlimRecents"

    const-string p3, "Cannot finish swipe"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1755
    :goto_52
    return-void
.end method

.method public run()V
    .registers 16

    .line 1736
    nop

    .line 1738
    :try_start_1
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$id:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$pkg:Ljava/lang/String;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$owner:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimTasks;->remove(ILjava/lang/String;I)Z

    move-result v11
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_32

    .line 1740
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$ids:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1741
    nop

    .line 1742
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$swipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$owner:I

    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$generation:I

    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$survivors:Ljava/util/List;

    iget-wide v9, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$settings:J

    iget v12, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$id:I

    iget-object v13, p0, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;

    move-object v4, p0

    invoke-direct/range {v3 .. v13}, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$22;Lcom/android/systemui/recents/slim/SlimPanel$Swipes;IILjava/util/List;JZILcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1756
    nop

    .line 1757
    return-void

    .line 1740
    :catchall_32
    move-exception v0

    move-object v4, p0

    iget-object v1, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v2, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$ids:Ljava/util/Set;

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1741
    nop

    .line 1742
    iget-object v1, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v1

    iget-object v6, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$swipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    iget v7, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$owner:I

    iget v8, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$generation:I

    iget-object v9, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$survivors:Ljava/util/List;

    iget-wide v10, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$settings:J

    iget v13, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$id:I

    iget-object v14, v4, Lcom/android/systemui/recents/slim/SlimPanel$22;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    new-instance v4, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;

    const/4 v12, 0x0

    move-object v5, p0

    invoke-direct/range {v4 .. v14}, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$22;Lcom/android/systemui/recents/slim/SlimPanel$Swipes;IILjava/util/List;JZILcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1756
    throw v0
.end method
