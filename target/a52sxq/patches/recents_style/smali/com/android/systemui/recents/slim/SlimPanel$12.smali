.class Lcom/android/systemui/recents/slim/SlimPanel$12;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->build(ZLjava/lang/String;)V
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

    .line 977
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$12;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .line 983
    const/4 p1, 0x0

    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$12;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMemClear(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$12;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const-string v1, "RAM bar long press"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mclearAll(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)Z

    move-result v0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_15

    if-eqz v0, :cond_14

    const/4 p1, 0x1

    :cond_14
    return p1

    .line 984
    :catchall_15
    move-exception v0

    .line 985
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$12;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 986
    return p1
.end method
