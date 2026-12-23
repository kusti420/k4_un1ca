.class final Lcom/android/systemui/k4/K4Network$Session$Transport;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Transport"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final seen:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/net/Network;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/android/systemui/k4/K4Network$Session;

.field final type:I


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Network$Session;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 388
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 386
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    .line 389
    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    .line 390
    iput p3, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    .line 391
    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 4

    .line 394
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 395
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-nez p1, :cond_20

    iget p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_20

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->finishWifiLoss()V

    .line 396
    :cond_20
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v1, "connected"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    const-string p1, "data"

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "data_network"

    const-string v1, "available"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->moment(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    :cond_3c
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 402
    iget v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_37

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    goto :goto_37

    .line 403
    :cond_16
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi_valid"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->validity(Landroid/net/NetworkCapabilities;)Ljava/lang/String;

    move-result-object p2

    .line 404
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v1, v0, p2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 407
    :cond_36
    return-void

    .line 402
    :cond_37
    :goto_37
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 5

    .line 409
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_97

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_97

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1a

    goto/16 :goto_97

    .line 410
    :cond_1a
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    const/4 v0, 0x1

    if-nez p1, :cond_56

    iget p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    if-ne p1, v0, :cond_56

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v1, "airplane"

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "off"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_56

    .line 411
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean v1, v1, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-nez v1, :cond_53

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v1, v1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "on"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    move v1, v0

    goto :goto_54

    :cond_53
    const/4 v1, 0x0

    :goto_54
    iput-boolean v1, p1, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 414
    :cond_56
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz p1, :cond_71

    const-string p1, "data"

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_71

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget p1, p1, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    if-gez p1, :cond_71

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    .line 415
    :cond_71
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v2, "disconnected"

    invoke-virtual {p1, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    iget p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    if-ne p1, v0, :cond_96

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi_valid"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_96

    .line 417
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v1, "unknown"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 420
    :cond_96
    return-void

    .line 409
    :cond_97
    :goto_97
    return-void
.end method
