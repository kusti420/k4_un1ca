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

    .line 273
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 271
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    .line 274
    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    .line 275
    iput p3, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    .line 276
    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 4

    .line 279
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 280
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-nez p1, :cond_22

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1e

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    invoke-virtual {p1, v1}, Lcom/android/systemui/k4/K4Network$Session;->finishLoss(Z)V

    .line 281
    :cond_22
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v1, "connected"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :cond_2b
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 6

    .line 285
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_98

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1a

    goto/16 :goto_98

    .line 286
    :cond_1a
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-nez p1, :cond_73

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object p1, p1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "airplane"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 287
    iget p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_56

    .line 288
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean v2, v2, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-nez v2, :cond_53

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v2, v2, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v3, "wifi"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "on"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_53

    move v0, v1

    :cond_53
    iput-boolean v0, p1, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    goto :goto_73

    .line 289
    :cond_56
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget v2, v2, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    if-lez v2, :cond_71

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v2, v2, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v3, "call"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "active"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_71

    move v0, v1

    :cond_71
    iput-boolean v0, p1, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    .line 293
    :cond_73
    :goto_73
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz p1, :cond_8e

    const-string p1, "data"

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8e

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget p1, p1, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    if-gez p1, :cond_8e

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    .line 294
    :cond_8e
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v1, "disconnected"

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    return-void

    .line 285
    :cond_98
    :goto_98
    return-void
.end method
