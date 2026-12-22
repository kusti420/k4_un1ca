.class final Lcom/android/systemui/k4/K4Network$DataCause;
.super Landroid/telephony/TelephonyCallback;
.source "K4Network.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$PreciseDataConnectionStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DataCause"
.end annotation


# instance fields
.field final bound:Lcom/android/systemui/k4/K4Network$DataPolicy;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Network$DataPolicy;)V
    .registers 2

    .line 120
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 121
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$DataCause;->bound:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 122
    return-void
.end method


# virtual methods
.method public onPreciseDataConnectionStateChanged(Landroid/telephony/PreciseDataConnectionState;)V
    .registers 6

    .line 124
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$DataCause;->bound:Lcom/android/systemui/k4/K4Network$DataPolicy;

    iget-object v0, v0, Lcom/android/systemui/k4/K4Network$DataPolicy;->owner:Lcom/android/systemui/k4/K4Network$Session;

    .line 126
    if-eqz v0, :cond_53

    iget-object v1, v0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$DataCause;->bound:Lcom/android/systemui/k4/K4Network$DataPolicy;

    if-eq v1, v2, :cond_d

    goto :goto_53

    .line 127
    :cond_d
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    .line 128
    if-eqz v1, :cond_52

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v1

    const/16 v2, 0x11

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_1d

    goto :goto_52

    .line 129
    :cond_1d
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getLastCauseCode()I

    move-result v1

    .line 130
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2e

    const-string p1, "ok"

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->cause(Ljava/lang/String;)V

    goto :goto_51

    .line 131
    :cond_2e
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getState()I

    move-result p1

    if-nez p1, :cond_51

    if-lez v1, :cond_51

    const p1, 0xf423f

    if-gt v1, p1, :cond_51

    .line 132
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cause_"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->cause(Ljava/lang/String;)V

    .line 134
    :cond_51
    :goto_51
    return-void

    .line 128
    :cond_52
    :goto_52
    return-void

    .line 126
    :cond_53
    :goto_53
    return-void
.end method
