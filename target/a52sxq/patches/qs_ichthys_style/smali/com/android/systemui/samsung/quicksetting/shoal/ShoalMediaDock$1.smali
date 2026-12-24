.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;
.super Landroid/media/session/MediaController$Callback;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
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

    .line 151
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method

.method static synthetic lambda$onMetadataChanged$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    .line 159
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mpick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    return-void
.end method

.method static synthetic lambda$onPlaybackStateChanged$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    .line 154
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mpick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    return-void
.end method

.method static synthetic lambda$onSessionDestroyed$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    .line 164
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 3

    .line 159
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 160
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 3

    .line 154
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 155
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 164
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 165
    return-void
.end method
