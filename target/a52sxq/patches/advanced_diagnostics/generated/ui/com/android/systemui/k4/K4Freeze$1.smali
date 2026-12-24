.class Lcom/android/systemui/k4/K4Freeze$1;
.super Landroid/content/BroadcastReceiver;
.source "K4Freeze.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Freeze;->show(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 39
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->-$$Nest$smsave()V

    return-void
.end method
