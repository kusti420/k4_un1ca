.class Lcom/android/systemui/recents/slim/SlimPanel$13$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

.field final synthetic val$free:I

.field final synthetic val$generation:I

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$13;III)V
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

    .line 1075
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$free:I

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$total:I

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$generation:I

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1079
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$free:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmMemFree(Lcom/android/systemui/recents/slim/SlimPanel;I)V

    .line 1080
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$total:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmMemTotal(Lcom/android/systemui/recents/slim/SlimPanel;I)V

    .line 1081
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-ne v0, v1, :cond_25

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mshowMemory(Lcom/android/systemui/recents/slim/SlimPanel;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 1084
    :cond_25
    goto :goto_2e

    .line 1082
    :catchall_26
    move-exception v0

    .line 1083
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$13;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1085
    :goto_2e
    return-void
.end method
