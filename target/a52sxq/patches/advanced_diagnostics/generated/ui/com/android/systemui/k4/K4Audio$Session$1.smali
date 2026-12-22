.class Lcom/android/systemui/k4/K4Audio$Session$1;
.super Landroid/content/BroadcastReceiver;
.source "K4Audio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Audio$Session;->register()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Audio$Session;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Audio$Session;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$1;->this$1:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 145
    if-eqz p2, :cond_13

    .line 146
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.media.action.MICROPHONE_MUTE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$1;->this$1:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Audio$Session;->mute()V

    .line 147
    :cond_13
    return-void
.end method
