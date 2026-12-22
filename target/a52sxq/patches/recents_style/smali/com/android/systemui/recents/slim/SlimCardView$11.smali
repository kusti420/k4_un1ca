.class Lcom/android/systemui/recents/slim/SlimCardView$11;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SlimCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->leave(F)V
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

    .line 584
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$11;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 588
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$11;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$11;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-interface {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->dismissed(Lcom/android/systemui/recents/slim/SlimCardView;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 591
    goto :goto_16

    .line 589
    :catchall_c
    move-exception p1

    .line 590
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$11;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 592
    :goto_16
    return-void
.end method
