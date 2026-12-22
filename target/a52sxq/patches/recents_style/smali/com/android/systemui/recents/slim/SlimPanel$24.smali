.class Lcom/android/systemui/recents/slim/SlimPanel$24;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->pinchEnded(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$content:Landroid/view/View;

.field final synthetic val$list:Landroid/view/View;

.field final synthetic val$warning:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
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

    .line 2149
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$content:Landroid/view/View;

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$warning:Landroid/view/View;

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$list:Landroid/view/View;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .line 2154
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$content:Landroid/view/View;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eq p1, v0, :cond_b

    return-void

    .line 2155
    :cond_b
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$warning:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1d

    .line 2156
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$warning:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2157
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$warning:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2159
    :cond_1d
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const-string v1, "pinch"

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mclearAll(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2c

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mupdateEmpty(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 2160
    :cond_2c
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$list:Landroid/view/View;

    if-eqz p1, :cond_35

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->val$list:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_36

    .line 2163
    :cond_35
    goto :goto_3c

    .line 2161
    :catchall_36
    move-exception p1

    .line 2162
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$24;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2164
    :goto_3c
    return-void
.end method
