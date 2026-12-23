.class public final synthetic Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/media/AudioManager;

.field public final synthetic f$1:Landroid/media/AudioManager$AudioPlaybackCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/media/AudioManager;Landroid/media/AudioManager$AudioPlaybackCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;->f$0:Landroid/media/AudioManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;->f$1:Landroid/media/AudioManager$AudioPlaybackCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;->f$0:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;->f$1:Landroid/media/AudioManager$AudioPlaybackCallback;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->lambda$listen$2(Landroid/media/AudioManager;Landroid/media/AudioManager$AudioPlaybackCallback;)V

    return-void
.end method
