.class Lcom/android/systemui/k4/K4Network$Session$1;
.super Landroid/content/BroadcastReceiver;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Network$Session;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Network$Session;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 361
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    .line 363
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-eqz p1, :cond_b2

    if-nez p2, :cond_c

    goto/16 :goto_b2

    .line 364
    :cond_c
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 365
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1, v1}, Lcom/android/systemui/k4/K4Network$Session;->screen(Z)V

    goto/16 :goto_b1

    .line 366
    :cond_20
    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_30

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {p1, v2}, Lcom/android/systemui/k4/K4Network$Session;->screen(Z)V

    goto/16 :goto_b1

    .line 367
    :cond_30
    const-string v0, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "unknown"

    if-eqz v0, :cond_52

    .line 368
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "state"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$smflag(Z)Ljava/lang/String;

    move-result-object v3

    :cond_4c
    const-string p2, "airplane"

    invoke-virtual {p1, p2, v3}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b1

    .line 369
    :cond_52
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 370
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "wifi_state"

    const/4 v1, 0x4

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->wifi(I)V

    goto :goto_b1

    .line 371
    :cond_67
    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b1

    .line 372
    const-string p1, "plugged"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 373
    iget-object v4, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    if-gez p1, :cond_7c

    move-object v2, v3

    goto :goto_84

    :cond_7c
    if-eqz p1, :cond_7f

    goto :goto_80

    :cond_7f
    move v2, v1

    :goto_80
    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$smflag(Z)Ljava/lang/String;

    move-result-object v2

    :goto_84
    const-string v5, "charging"

    invoke-virtual {v4, v5, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    iget-object v2, v2, Lcom/android/systemui/k4/K4Network$Session;->discharge:Lcom/android/systemui/k4/K4Discharge;

    const-string v4, "temperature"

    invoke-virtual {p2, v4, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v2, p1, v0}, Lcom/android/systemui/k4/K4Discharge;->battery(II)V

    .line 375
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$1;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v0, "battery_low"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a1

    goto :goto_ac

    .line 376
    :cond_a1
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_aa

    const-string v3, "low"

    goto :goto_ac

    :cond_aa
    const-string v3, "normal"

    .line 375
    :goto_ac
    const-string p2, "battery"

    invoke-virtual {p1, p2, v3}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    :cond_b1
    :goto_b1
    return-void

    .line 363
    :cond_b2
    :goto_b2
    return-void
.end method
