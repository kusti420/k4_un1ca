.class Lcom/android/systemui/recents/slim/SlimPanel$10$2;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field labelStamp:J

.field pack:Ljava/lang/String;

.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$generation:I

.field final synthetic val$owner:I

.field final synthetic val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

.field final synthetic val$userContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$10;Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/recents/slim/SlimSidebar;I)V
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

    .line 819
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$userContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$content:Ljava/lang/String;

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$generation:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    iput p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$owner:I

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 820
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmIconPack(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->pack:Ljava/lang/String;

    .line 821
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->labelStamp:J

    .line 819
    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 823
    nop

    .line 824
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$userContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$content:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$userContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->pack:Ljava/lang/String;

    iget-wide v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->labelStamp:J

    .line 825
    invoke-static {v2, v3, v4, v5}, Lcom/android/systemui/recents/slim/SlimIcons;->load(Landroid/content/Context;Ljava/lang/String;J)Lcom/android/systemui/recents/slim/SlimIcons;

    move-result-object v2

    .line 824
    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->load(Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/recents/slim/SlimIcons;)Ljava/util/List;

    move-result-object v9

    .line 826
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$10;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;

    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$generation:I

    iget-object v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$sidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel$10$2;->val$owner:I

    move-object v8, p0

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/android/systemui/recents/slim/SlimPanel$10$2$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$10$2;ILcom/android/systemui/recents/slim/SlimSidebar;ILjava/lang/Runnable;Ljava/util/List;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 843
    return-void
.end method
