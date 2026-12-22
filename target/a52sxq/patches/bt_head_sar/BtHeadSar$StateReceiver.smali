.class final Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BtHeadSar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/audio/BtHeadSar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "StateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/server/audio/BtHeadSar;


# direct methods
.method constructor <init>(Lcom/samsung/android/server/audio/BtHeadSar;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;->this$0:Lcom/samsung/android/server/audio/BtHeadSar;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 84
    iget-object p1, p0, Lcom/samsung/android/server/audio/BtHeadSar$StateReceiver;->this$0:Lcom/samsung/android/server/audio/BtHeadSar;

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    const/high16 v1, -0x80000000

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const/16 v0, 0xc

    if-ne p2, v0, :cond_10

    const/4 p2, 0x1

    goto :goto_11

    :cond_10
    const/4 p2, 0x0

    :goto_11
    invoke-virtual {p1, p2}, Lcom/samsung/android/server/audio/BtHeadSar;->onBluetooth(Z)V

    .line 86
    return-void
.end method
