.class Lcom/android/systemui/recents/slim/SlimCardView$9;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->addSplitOption()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 446
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 450
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 451
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-interface {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->split(Lcom/android/systemui/recents/slim/SlimCardView;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 454
    goto :goto_1c

    .line 452
    :catchall_12
    move-exception p1

    .line 453
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$9;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 455
    :goto_1c
    return-void
.end method
