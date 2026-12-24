.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

.field final synthetic val$dismiss:Z

.field final synthetic val$target:Landroid/media/session/MediaController;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;ZLandroid/media/session/MediaController;)V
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

    .line 1093
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->val$dismiss:Z

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->val$target:Landroid/media/session/MediaController;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onAnimationEnd$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$6(Landroid/animation/Animator;ZLandroid/media/session/MediaController;)V
    .registers 5

    .line 1097
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetslide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_9

    return-void

    .line 1098
    :cond_9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fputslide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    .line 1099
    if-nez p2, :cond_12

    return-void

    .line 1100
    :cond_12
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fputoffset(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V

    .line 1101
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 1102
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mapplyDockAlpha(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 1103
    if-eqz p3, :cond_6b

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetshown(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/media/session/MediaController;

    move-result-object p1

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mdismissable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z

    move-result p1

    if-nez p1, :cond_35

    goto :goto_6b

    .line 1105
    :cond_35
    :try_start_35
    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetshown(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/media/session/MediaController;

    move-result-object p2

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4a

    return-void

    .line 1106
    :cond_4a
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetdismissed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1107
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mfollowDismissed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    :try_end_5c
    .catchall {:try_start_35 .. :try_end_5c} :catchall_69

    .line 1110
    nop

    .line 1111
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fputpresent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Z)V

    .line 1112
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mpick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 1113
    return-void

    .line 1108
    :catchall_69
    move-exception p1

    .line 1109
    return-void

    .line 1103
    :cond_6b
    :goto_6b
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    .line 1096
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->val$dismiss:Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;->val$target:Landroid/media/session/MediaController;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;Landroid/animation/Animator;ZLandroid/media/session/MediaController;)V

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1114
    return-void
.end method
