.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;
.super Ljava/lang/Object;
.source "ShoalMediaDock.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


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

    .line 495
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onActiveSessionsChanged$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    .line 499
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    return-void
.end method


# virtual methods
.method public onActiveSessionsChanged(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 497
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetsessionsListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    move-result-object p1

    if-ne p0, p1, :cond_1c

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_1c

    .line 499
    :cond_11
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 500
    return-void

    .line 497
    :cond_1c
    :goto_1c
    return-void
.end method
