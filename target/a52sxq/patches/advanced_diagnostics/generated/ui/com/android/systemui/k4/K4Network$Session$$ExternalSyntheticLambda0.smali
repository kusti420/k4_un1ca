.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/wifi/WifiManager;

.field public final synthetic f$1:Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->lambda$wifiRestarts$0(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V

    return-void
.end method
