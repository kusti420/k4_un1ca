.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/os/PowerManager;

.field public final synthetic f$1:Landroid/os/PowerManager$OnThermalStatusChangedListener;


# direct methods
.method public synthetic constructor <init>(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;->f$0:Landroid/os/PowerManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;->f$1:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;->f$0:Landroid/os/PowerManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;->f$1:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->lambda$observe$3(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    return-void
.end method
