.class public final Lcom/samsung/android/server/audio/BtHeadSar;
.super Landroid/os/Handler;
.source "BtHeadSar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;
    }
.end annotation


# static fields
.field private static final MSG_EAR:I = 0x1

.field private static final TAG:Ljava/lang/String; = "BtHeadSar"

.field private static sInstance:Lcom/samsung/android/server/audio/BtHeadSar;


# instance fields
.field private mBtOn:Z

.field private mEar:Z


# direct methods
.method private constructor <init>(Landroid/os/Looper;)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 36
    return-void
.end method

.method private send()V
    .registers 6

    .line 69
    const-string v0, "HCI FC2D 26 0"

    const-string v1, "BtHeadSar"

    iget-boolean v2, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mEar:Z

    .line 71
    :try_start_6
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    .line 72
    if-eqz v3, :cond_14

    invoke-virtual {v3, v2}, Landroid/bluetooth/BluetoothAdapter;->setBtSarBackOff(I)Z

    move-result v3

    if-eqz v3, :cond_14

    const/4 v3, 0x1

    goto :goto_15

    :cond_14
    const/4 v3, 0x0

    .line 74
    :goto_15
    if-eqz v3, :cond_1a

    const-string v3, " sent"

    goto :goto_1c

    :cond_1a
    const-string v3, " not sent, Bluetooth is not on"

    :goto_1c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_34} :catch_35
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_34} :catch_35

    .line 78
    goto :goto_50

    .line 75
    :catch_35
    move-exception v3

    .line 77
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " failed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    :goto_50
    return-void
.end method

.method public static setEar(Z)V
    .registers 4

    .line 51
    sget-object v0, Lcom/samsung/android/server/audio/BtHeadSar;->sInstance:Lcom/samsung/android/server/audio/BtHeadSar;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, p0, v1}, Lcom/samsung/android/server/audio/BtHeadSar;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 52
    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .registers 9

    .line 40
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BtHeadSar"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 42
    new-instance v6, Lcom/samsung/android/server/audio/BtHeadSar;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/samsung/android/server/audio/BtHeadSar;-><init>(Landroid/os/Looper;)V

    .line 44
    new-instance v3, Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v3, v6}, Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;-><init>(Lcom/samsung/android/server/audio/BtHeadSar;)V

    new-instance v4, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v7, 0x4

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 46
    sput-object v6, Lcom/samsung/android/server/audio/BtHeadSar;->sInstance:Lcom/samsung/android/server/audio/BtHeadSar;

    .line 47
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 56
    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 57
    :goto_7
    iget-boolean p1, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mEar:Z

    if-ne v0, p1, :cond_c

    return-void

    .line 58
    :cond_c
    iput-boolean v0, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mEar:Z

    .line 59
    iget-boolean p1, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mBtOn:Z

    if-eqz p1, :cond_15

    invoke-direct {p0}, Lcom/samsung/android/server/audio/BtHeadSar;->send()V

    .line 60
    :cond_15
    return-void
.end method

.method onBluetooth(Z)V
    .registers 3

    .line 63
    iget-boolean v0, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mBtOn:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 64
    :cond_5
    iput-boolean p1, p0, Lcom/samsung/android/server/audio/BtHeadSar;->mBtOn:Z

    .line 65
    if-eqz p1, :cond_c

    invoke-direct {p0}, Lcom/samsung/android/server/audio/BtHeadSar;->send()V

    .line 66
    :cond_c
    return-void
.end method
