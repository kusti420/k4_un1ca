.class final Lcom/android/systemui/k4/K4Network$DataPolicy;
.super Landroid/telephony/TelephonyCallback;
.source "K4Network.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$UserMobileDataStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DataPolicy"
.end annotation


# instance fields
.field cause:Lcom/android/systemui/k4/K4Network$DataCause;

.field final manager:Landroid/telephony/TelephonyManager;

.field owner:Lcom/android/systemui/k4/K4Network$Session;

.field final sub:I


# direct methods
.method constructor <init>(Landroid/telephony/TelephonyManager;ILcom/android/systemui/k4/K4Network$Session;)V
    .registers 4

    .line 85
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->manager:Landroid/telephony/TelephonyManager;

    .line 87
    iput p2, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    .line 88
    iput-object p3, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    .line 89
    return-void
.end method


# virtual methods
.method public onUserMobileDataStateChanged(Z)V
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0, p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->policyChanged(Lcom/android/systemui/k4/K4Network$DataPolicy;Z)V

    .line 92
    :cond_9
    return-void
.end method

.method remove()Z
    .registers 5

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    .line 96
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->cause:Lcom/android/systemui/k4/K4Network$DataCause;

    const-string v2, "K4Network"

    if-eqz v1, :cond_19

    .line 97
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->manager:Landroid/telephony/TelephonyManager;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->cause:Lcom/android/systemui/k4/K4Network$DataCause;

    invoke-virtual {v1, v3}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_10} :catch_11

    .line 98
    goto :goto_17

    :catch_11
    move-exception v1

    const-string v1, "Data cause cleanup failed"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :goto_17
    iput-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->cause:Lcom/android/systemui/k4/K4Network$DataCause;

    .line 102
    :cond_19
    :try_start_19
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->manager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_1e} :catch_20

    .line 103
    const/4 v0, 0x1

    return v0

    .line 104
    :catch_20
    move-exception v0

    .line 105
    const-string v0, "Data policy cleanup failed"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    const/4 v0, 0x0

    return v0
.end method
