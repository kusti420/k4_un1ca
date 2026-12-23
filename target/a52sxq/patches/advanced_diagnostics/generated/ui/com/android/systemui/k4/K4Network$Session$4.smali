.class Lcom/android/systemui/k4/K4Network$Session$4;
.super Landroid/content/BroadcastReceiver;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Network$Session;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Network$Session;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 687
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$4;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 689
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$4;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-eqz p1, :cond_1b

    if-eqz p2, :cond_1b

    const-string p1, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$4;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->card(Landroid/content/Intent;)V

    .line 690
    :cond_1b
    return-void
.end method
