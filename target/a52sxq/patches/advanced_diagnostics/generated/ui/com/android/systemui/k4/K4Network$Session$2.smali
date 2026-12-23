.class Lcom/android/systemui/k4/K4Network$Session$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Network$Session;->defaultNetwork()V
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

    .line 439
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 441
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    .line 442
    :cond_9
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "default_net"

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->transport(Landroid/net/NetworkCapabilities;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/k4/K4Flow;->mobile(Z)V

    .line 444
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    const-string v0, "wifi"

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->transport(Landroid/net/NetworkCapabilities;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/k4/K4Flow;->wifi(Z)V

    .line 445
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4

    .line 447
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    .line 448
    :cond_9
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "default_net"

    const-string v1, "none"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$2;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/k4/K4Flow;->mobile(Z)V

    .line 450
    return-void
.end method
