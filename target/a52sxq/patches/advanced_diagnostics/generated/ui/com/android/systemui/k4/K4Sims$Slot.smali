.class final Lcom/android/systemui/k4/K4Sims$Slot;
.super Landroid/telephony/TelephonyCallback;
.source "K4Sims.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;
.implements Landroid/telephony/TelephonyCallback$DataConnectionStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Sims;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Slot"
.end annotation


# instance fields
.field final index:I

.field final manager:Landroid/telephony/TelephonyManager;

.field final sub:I

.field final synthetic this$0:Lcom/android/systemui/k4/K4Sims;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Sims;Landroid/telephony/TelephonyManager;II)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 174
    iput-object p2, p0, Lcom/android/systemui/k4/K4Sims$Slot;->manager:Landroid/telephony/TelephonyManager;

    .line 175
    iput p3, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    .line 176
    iput p4, p0, Lcom/android/systemui/k4/K4Sims$Slot;->sub:I

    .line 177
    return-void
.end method


# virtual methods
.method public onDataConnectionStateChanged(II)V
    .registers 5

    .line 203
    iget-object p2, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetslots(Lcom/android/systemui/k4/K4Sims;)[Lcom/android/systemui/k4/K4Sims$Slot;

    move-result-object p2

    iget v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    aget-object p2, p2, v0

    if-eq p2, p0, :cond_d

    return-void

    .line 204
    :cond_d
    const-string p2, "pdn"

    packed-switch p1, :pswitch_data_90

    .line 210
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object p1

    iget v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "unknown"

    invoke-interface {p1, p2, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 206
    :pswitch_31
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object p1

    iget v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "suspended"

    invoke-interface {p1, p2, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 205
    :pswitch_50
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object p1

    iget v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "connected"

    invoke-interface {p1, p2, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 209
    :pswitch_6f
    goto :goto_8e

    .line 207
    :pswitch_70
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object p1

    iget v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "disconnected"

    invoke-interface {p1, p2, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    :goto_8e
    return-void

    nop

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_70
        :pswitch_6f
        :pswitch_50
        :pswitch_31
        :pswitch_6f
        :pswitch_6f
    .end packed-switch
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 11

    .line 183
    const-string v0, "unknown"

    const-string v1, "in"

    iget-object v2, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetslots(Lcom/android/systemui/k4/K4Sims;)[Lcom/android/systemui/k4/K4Sims$Slot;

    move-result-object v2

    iget v3, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    aget-object v2, v2, v3

    if-ne v2, p0, :cond_108

    if-nez p1, :cond_14

    goto/16 :goto_108

    .line 186
    :cond_14
    :try_start_14
    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->service(Landroid/telephony/ServiceState;)Ljava/lang/String;

    move-result-object v2

    .line 187
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    const-string v3, "on"

    goto :goto_27

    :cond_21
    iget-object v3, p0, Lcom/android/systemui/k4/K4Sims$Slot;->manager:Landroid/telephony/TelephonyManager;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Sims;->radio(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v3

    .line 188
    :goto_27
    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->reject(Landroid/telephony/ServiceState;)Ljava/lang/String;

    move-result-object v4

    .line 189
    const/4 v5, 0x2

    invoke-static {p1, v5}, Lcom/android/systemui/k4/K4Sims;->cellular(Landroid/telephony/ServiceState;I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v5

    .line 190
    if-nez v5, :cond_34

    move-object v1, v0

    goto :goto_3d

    :cond_34
    invoke-virtual {v5}, Landroid/telephony/NetworkRegistrationInfo;->isRegistered()Z

    move-result v6

    if-eqz v6, :cond_3b

    goto :goto_3d

    :cond_3b
    const-string v1, "out"

    .line 191
    :goto_3d
    invoke-static {v5}, Lcom/android/systemui/k4/K4Sims;->generation(Landroid/telephony/NetworkRegistrationInfo;)Ljava/lang/String;

    move-result-object v5

    .line 192
    const/4 v6, 0x1

    invoke-static {p1, v6}, Lcom/android/systemui/k4/K4Sims;->cellular(Landroid/telephony/ServiceState;I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/k4/K4Sims;->generation(Landroid/telephony/NetworkRegistrationInfo;)Ljava/lang/String;

    move-result-object v0
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_4a} :catch_4d

    .line 193
    move-object p1, v0

    move-object v0, v3

    goto :goto_53

    :catch_4d
    move-exception p1

    move-object p1, v0

    move-object v1, p1

    move-object v2, v1

    move-object v4, v2

    move-object v5, v4

    .line 194
    :goto_53
    iget-object v3, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v3

    iget v6, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "radio"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v0

    iget v3, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "svc"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v0

    iget v2, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ps"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rej"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v4}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rat"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v5}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->this$0:Lcom/android/systemui/k4/K4Sims;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/k4/K4Sims$Slot;->index:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "vrat"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    return-void

    .line 183
    :cond_108
    :goto_108
    return-void
.end method

.method remove()V
    .registers 2

    .line 179
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims$Slot;->manager:Landroid/telephony/TelephonyManager;

    invoke-static {v0, p0}, Lcom/android/systemui/k4/K4Sims;->-$$Nest$smunregister(Landroid/telephony/TelephonyManager;Landroid/telephony/TelephonyCallback;)V

    return-void
.end method
