.class public final Lcom/android/systemupdater/InstallPower;
.super Ljava/lang/Object;
.source "InstallPower.java"


# static fields
.field public static final MIN_PERCENT:I = 0x1e


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ok(Landroid/content/Context;)Z
    .registers 3

    .line 14
    const-class v0, Landroid/os/BatteryManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    if-eqz p0, :cond_1b

    const/4 v0, 0x4

    .line 15
    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_19

    .line 16
    invoke-virtual {p0}, Landroid/os/BatteryManager;->isCharging()Z

    move-result p0

    if-eqz p0, :cond_1b

    :cond_19
    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method
