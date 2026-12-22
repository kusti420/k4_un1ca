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
.field final manager:Landroid/telephony/TelephonyManager;

.field owner:Lcom/android/systemui/k4/K4Network$Session;

.field final sub:I


# direct methods
.method constructor <init>(Landroid/telephony/TelephonyManager;ILcom/android/systemui/k4/K4Network$Session;)V
    .registers 4

    .line 83
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->manager:Landroid/telephony/TelephonyManager;

    .line 85
    iput p2, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    .line 86
    iput-object p3, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    .line 87
    return-void
.end method


# virtual methods
.method public onUserMobileDataStateChanged(Z)V
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0, p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->policyChanged(Lcom/android/systemui/k4/K4Network$DataPolicy;Z)V

    .line 90
    :cond_9
    return-void
.end method

.method remove()Z
    .registers 3

    .line 92
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    .line 94
    :try_start_3
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataPolicy;->manager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_8} :catch_a

    .line 95
    const/4 v0, 0x1

    return v0

    .line 96
    :catch_a
    move-exception v0

    .line 97
    const-string v0, "K4Network"

    const-string v1, "Data policy cleanup failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    const/4 v0, 0x0

    return v0
.end method
