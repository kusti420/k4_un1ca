.class Lcom/android/systemui/recents/slim/SlimPanel$23;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->kill(Lcom/android/systemui/recents/slim/SlimCardView;)V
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

.field final synthetic val$owner:I

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/lang/String;ILcom/android/systemui/recents/slim/SlimCardView;I)V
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

    .line 1822
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$owner:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$pkg:Ljava/lang/String;

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$id:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$generation:I

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 1826
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_9

    return-void

    .line 1827
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$pkg:Ljava/lang/String;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$id:I

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v3, v3, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$owner:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/systemui/recents/slim/SlimSystem;->forceStop(Landroid/content/Context;Ljava/lang/String;III)Z

    move-result v7

    .line 1828
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    new-instance v5, Lcom/android/systemui/recents/slim/SlimPanel$23$1;

    iget v8, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$id:I

    iget v9, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$generation:I

    iget-object v10, p0, Lcom/android/systemui/recents/slim/SlimPanel$23;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/recents/slim/SlimPanel$23$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$23;ZIILcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1849
    return-void
.end method
