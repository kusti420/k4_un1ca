.class Lcom/android/systemui/recents/slim/SlimPanel$23$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

.field final synthetic val$card:Lcom/android/systemui/recents/slim/SlimCardView;

.field final synthetic val$generation:I

.field final synthetic val$id:I

.field final synthetic val$killed:Z


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$23;ZIILcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1811
    iput-boolean p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$killed:Z

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$id:I

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$generation:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1815
    :try_start_0
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$killed:Z

    if-nez v0, :cond_5

    return-void

    .line 1816
    :cond_5
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 1817
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetTasks(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1818
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V

    .line 1819
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-nez v0, :cond_28

    return-void

    .line 1820
    :cond_28
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-eq v0, v1, :cond_3c

    .line 1821
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mload(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 1822
    return-void

    .line 1824
    :cond_3c
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmStates(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1825
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$id:I

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimThumbs;->remove(I)V

    .line 1826
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mremoveCard(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;Z)V
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_5d

    .line 1829
    goto :goto_65

    .line 1827
    :catchall_5d
    move-exception v0

    .line 1828
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$23;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1830
    :goto_65
    return-void
.end method
