.class final Lcom/android/systemui/k4/K4Sims$Active;
.super Landroid/telephony/TelephonyCallback;
.source "K4Sims.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ActiveDataSubscriptionIdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Sims;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Active"
.end annotation


# instance fields
.field final manager:Landroid/telephony/TelephonyManager;

.field final synthetic this$0:Lcom/android/systemui/k4/K4Sims;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Sims;Landroid/telephony/TelephonyManager;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lcom/android/systemui/k4/K4Sims$Active;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    iput-object p2, p0, Lcom/android/systemui/k4/K4Sims$Active;->manager:Landroid/telephony/TelephonyManager;

    return-void
.end method


# virtual methods
.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 4

    .line 221
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Active;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetactive(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Active;

    move-result-object v0

    if-eq v0, p0, :cond_9

    return-void

    .line 223
    :cond_9
    const/4 v0, -0x1

    if-gez p1, :cond_d

    goto :goto_11

    :cond_d
    :try_start_d
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_11} :catch_12

    .line 224
    :goto_11
    goto :goto_14

    :catch_12
    move-exception p1

    goto :goto_11

    .line 225
    :goto_14
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims$Active;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object p1

    if-eqz v0, :cond_23

    const/4 v1, 0x1

    if-ne v0, v1, :cond_20

    goto :goto_23

    :cond_20
    const-string v0, "unknown"

    goto :goto_27

    :cond_23
    :goto_23
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_27
    const-string v1, "data_slot"

    invoke-interface {p1, v1, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    return-void
.end method
