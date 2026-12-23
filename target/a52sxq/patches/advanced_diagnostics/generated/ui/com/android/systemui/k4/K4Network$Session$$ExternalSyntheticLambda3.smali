.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/ConnectivityManager;

.field public final synthetic f$1:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$0:Landroid/net/ConnectivityManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$1:Landroid/net/ConnectivityManager$NetworkCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$0:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$1:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->lambda$defaultNetwork$0(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method
