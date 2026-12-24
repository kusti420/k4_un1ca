.class Lcom/android/systemui/k4/K4Watch$Session$1;
.super Landroid/media/AudioManager$AudioPlaybackCallback;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Watch$Session;->listen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Watch$Session;

.field final synthetic val$audio:Landroid/media/AudioManager;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/media/AudioManager;)V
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

    .line 223
    iput-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->val$audio:Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-direct {p0}, Landroid/media/AudioManager$AudioPlaybackCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackConfigChanged(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 225
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    if-ne p1, v0, :cond_1a

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->val$audio:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result p1

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    .line 226
    :cond_1a
    return-void
.end method
