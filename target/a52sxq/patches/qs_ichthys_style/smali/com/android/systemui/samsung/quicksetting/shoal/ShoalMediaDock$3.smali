.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;
.super Ljava/lang/Object;
.source "ShoalMediaDock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V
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

    .line 502
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$3()V
    .registers 3

    .line 504
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Z)V

    return-void
.end method

.method public run()V
    .registers 2

    .line 504
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetpendingRetry(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Ljava/lang/Runnable;

    move-result-object v0

    if-ne v0, p0, :cond_10

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 505
    :cond_10
    return-void
.end method
