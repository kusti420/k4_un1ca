.class Lcom/android/systemui/k4/K4Network$Session$3;
.super Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Network$Session;->wifiRestarts()V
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

    .line 461
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$3;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubsystemRestarted()V
    .registers 4

    .line 463
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$3;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$3;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v1, "wifi_restart"

    const-string v2, "end"

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public onSubsystemRestarting()V
    .registers 4

    .line 462
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$3;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$3;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v1, "wifi_restart"

    const-string v2, "begin"

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method
