.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;
.super Landroid/media/session/MediaController$Callback;
.source "ShoalMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 3

    .line 329
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 330
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 3

    .line 324
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 325
    return-void
.end method
