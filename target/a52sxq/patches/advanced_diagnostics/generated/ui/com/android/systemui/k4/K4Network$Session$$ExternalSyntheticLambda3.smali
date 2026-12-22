.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telephony/TelephonyManager;

.field public final synthetic f$1:Lcom/android/systemui/k4/K4Network$Session$Calls;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$0:Landroid/telephony/TelephonyManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$1:Lcom/android/systemui/k4/K4Network$Session$Calls;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$0:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;->f$1:Lcom/android/systemui/k4/K4Network$Session$Calls;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->lambda$observe$1(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V

    return-void
.end method
