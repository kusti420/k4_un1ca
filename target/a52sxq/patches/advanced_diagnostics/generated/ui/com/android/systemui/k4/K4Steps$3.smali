.class Lcom/android/systemui/k4/K4Steps$3;
.super Landroid/content/BroadcastReceiver;
.source "K4Steps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Steps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/k4/K4Steps;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Steps;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    .line 207
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetlive(Lcom/android/systemui/k4/K4Steps;)Z

    move-result p1

    if-eqz p1, :cond_110

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Steps$3;->isInitialStickyBroadcast()Z

    move-result p1

    if-nez p1, :cond_110

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_16

    goto/16 :goto_110

    .line 208
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 210
    :try_start_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_112

    :cond_27
    goto :goto_6e

    :sswitch_28
    const-string v0, "android.nfc.action.ADAPTER_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x6

    goto :goto_6f

    :sswitch_32
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x1

    goto :goto_6f

    :sswitch_3c
    const-string v0, "android.intent.action.USER_PRESENT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    move p1, v1

    goto :goto_6f

    :sswitch_46
    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x2

    goto :goto_6f

    :sswitch_50
    const-string v0, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x5

    goto :goto_6f

    :sswitch_5a
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x4

    goto :goto_6f

    :sswitch_64
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x3

    goto :goto_6f

    :goto_6e
    move p1, v2

    :goto_6f
    packed-switch p1, :pswitch_data_130

    .line 223
    const-string p1, "android.bluetooth.device.extra.DEVICE"

    goto :goto_e3

    .line 221
    :pswitch_75
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object p1

    const-string v0, "android.nfc.extra.ADAPTER_STATE"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->nfc(IJ)V

    goto/16 :goto_10e

    .line 217
    :pswitch_86
    const-string p1, "networkInfo"

    const-class v0, Landroid/net/NetworkInfo;

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 218
    if-eqz p1, :cond_10e

    iget-object p2, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object p2

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkInfo$DetailedState;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->wifi(Ljava/lang/String;J)V

    goto :goto_10e

    .line 215
    :pswitch_a4
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object p1

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->bluetoothSwitch(IJ)V

    goto :goto_10e

    .line 214
    :pswitch_b4
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object p1

    const-string v0, "wifi_state"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->wifiSwitch(IJ)V

    goto :goto_10e

    .line 213
    :pswitch_c4
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1, v4, v5}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$mclock(Lcom/android/systemui/k4/K4Steps;J)V

    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$msave(Lcom/android/systemui/k4/K4Steps;)V

    goto :goto_10e

    .line 212
    :pswitch_cf
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    const-string p2, "mark"

    const-string v0, "user"

    invoke-static {p1, v4, v5, p2, v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$mline(Lcom/android/systemui/k4/K4Steps;JLjava/lang/String;Ljava/lang/String;)V

    goto :goto_10e

    .line 211
    :pswitch_d9
    iget-object p1, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->unlocked(J)V

    goto :goto_10e

    .line 223
    :goto_e3
    const-class v0, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 224
    if-eqz p1, :cond_10e

    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$3;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object v0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "a2dp"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_100

    const-string v1, "bt_audio"

    goto :goto_102

    :cond_100
    const-string v1, "bt_call"

    :goto_102
    const-string v3, "android.bluetooth.profile.extra.STATE"

    .line 225
    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 224
    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->bluetooth(Ljava/lang/String;Ljava/lang/Object;IJ)V
    :try_end_10c
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_10c} :catch_10d
    .catch Ljava/lang/LinkageError; {:try_start_1a .. :try_end_10c} :catch_10d

    goto :goto_10e

    .line 227
    :catch_10d
    move-exception v0

    :cond_10e
    :goto_10e
    nop

    .line 228
    return-void

    .line 207
    :cond_110
    :goto_110
    return-void

    nop

    :sswitch_data_112
    .sparse-switch
        -0x6fcd6bbb -> :sswitch_64
        -0x5b36f014 -> :sswitch_5a
        -0x147b62d9 -> :sswitch_50
        0x1e1f7f95 -> :sswitch_46
        0x311a1d6c -> :sswitch_3c
        0x392cb822 -> :sswitch_32
        0x73d08300 -> :sswitch_28
    .end sparse-switch

    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_d9
        :pswitch_cf
        :pswitch_c4
        :pswitch_b4
        :pswitch_a4
        :pswitch_86
        :pswitch_75
    .end packed-switch
.end method
