.class public final synthetic Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telephony/TelephonyManager;

.field public final synthetic f$1:Lcom/android/systemui/k4/K4Steps$Calls;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Steps$Calls;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;->f$0:Landroid/telephony/TelephonyManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/k4/K4Steps$Calls;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;->f$0:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/k4/K4Steps$Calls;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Steps;->lambda$sims$1(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Steps$Calls;)V

    return-void
.end method
