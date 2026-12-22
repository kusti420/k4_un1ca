.class Lcom/android/systemui/recents/slim/SlimPanel$9;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->removeWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 745
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$9;->val$root:Landroid/view/View;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$9;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 749
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$9;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWm(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$9;->val$root:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 752
    goto :goto_14

    .line 750
    :catchall_c
    move-exception v0

    .line 751
    const-string v1, "SlimRecents"

    const-string v2, "removeView"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 753
    :goto_14
    return-void
.end method
