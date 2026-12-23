.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 835
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onAnimationEnd$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$5(Landroid/animation/Animator;)V
    .registers 4

    .line 839
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetappear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_9

    return-void

    .line 840
    :cond_9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fputappear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    .line 841
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$msetGrown(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V

    .line 842
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$msetDockAlpha(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V

    .line 843
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetpresent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z

    move-result p1

    if-nez p1, :cond_33

    .line 844
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 845
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetart(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 847
    :cond_33
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 838
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;Landroid/animation/Animator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 848
    return-void
.end method
