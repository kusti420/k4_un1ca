.class Lcom/android/systemui/recents/slim/SlimCardView$7;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V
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

    .line 348
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$7;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    .line 357
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$7;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmOptions(Lcom/android/systemui/recents/slim/SlimCardView;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 358
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    .line 353
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    .line 350
    return-void
.end method
