.class Lcom/android/systemui/recents/slim/SlimCardView$8;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimCardView;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;Ljava/lang/Runnable;)V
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

    .line 377
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->val$action:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 381
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_10

    .line 382
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 383
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_16

    .line 385
    :cond_10
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 389
    :goto_16
    goto :goto_21

    .line 387
    :catchall_17
    move-exception p1

    .line 388
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$8;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 390
    :goto_21
    return-void
.end method
