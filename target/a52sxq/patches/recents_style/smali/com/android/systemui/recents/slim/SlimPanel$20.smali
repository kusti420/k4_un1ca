.class Lcom/android/systemui/recents/slim/SlimPanel$20;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->clearAll(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$card:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;)V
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

    .line 1590
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 1594
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1595
    :cond_13
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mupdateEmpty(Lcom/android/systemui/recents/slim/SlimPanel;)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 1598
    goto :goto_1f

    .line 1596
    :catchall_19
    move-exception p1

    .line 1597
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$20;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1599
    :goto_1f
    return-void
.end method
