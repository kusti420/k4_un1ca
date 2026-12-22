.class final Lcom/android/systemui/k4/K4Network$Session$Calls;
.super Landroid/telephony/TelephonyCallback;
.source "K4Network.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CallStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Calls"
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

    .line 481
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$Calls;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(I)V
    .registers 8

    .line 483
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Calls;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    const-string v1, "unknown"

    const/4 v2, 0x2

    const-string v3, "idle"

    const/4 v4, 0x1

    if-nez p1, :cond_c

    move-object v5, v3

    goto :goto_17

    .line 484
    :cond_c
    if-ne p1, v4, :cond_11

    const-string v5, "ringing"

    goto :goto_17

    .line 485
    :cond_11
    if-ne p1, v2, :cond_16

    const-string v5, "offhook"

    goto :goto_17

    :cond_16
    move-object v5, v1

    .line 483
    :goto_17
    invoke-virtual {v0, v5}, Lcom/android/systemui/k4/K4Network$Session;->phase(Ljava/lang/String;)V

    .line 486
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$Calls;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    if-nez p1, :cond_20

    move-object v1, v3

    goto :goto_28

    .line 487
    :cond_20
    if-eq p1, v2, :cond_26

    if-ne p1, v4, :cond_25

    goto :goto_26

    .line 488
    :cond_25
    goto :goto_28

    :cond_26
    :goto_26
    const-string v1, "active"

    .line 486
    :goto_28
    const-string p1, "call"

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    return-void
.end method
