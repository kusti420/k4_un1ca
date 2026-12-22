.class Lcom/android/systemui/recents/slim/SlimPanel$21;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->open(Lcom/android/systemui/recents/slim/SlimCardView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

.field final synthetic val$owner:I


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimTasks$Item;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1694
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->val$item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->val$owner:I

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1697
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->val$item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$21;->val$owner:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimTasks;->start(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;I)V

    .line 1698
    return-void
.end method
