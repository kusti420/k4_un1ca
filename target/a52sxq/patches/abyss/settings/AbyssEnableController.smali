# K4_UN1CA Settings controller for the Abyss master switch (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/AbyssEnableController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "AbyssEnableController.java"


# static fields
.field static final PROP:Ljava/lang/String; = "persist.abyss.enabled"

.field private static final TAG:Ljava/lang/String; = "AbyssEnable"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 27
    return-void
.end method

.method static checked(Ljava/lang/String;)Z
    .registers 2

    .line 49
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private owner()Z
    .registers 5

    .line 33
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/AbyssEnableController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 34
    if-eqz v1, :cond_21

    invoke-virtual {v1}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-virtual {v1}, Landroid/os/UserManager;->isUserForeground()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 35
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1d} :catch_23

    if-nez v1, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    nop

    .line 34
    :goto_22
    return v0

    .line 36
    :catch_23
    move-exception v1

    .line 37
    const-string v2, "AbyssEnable"

    const-string v3, "user check failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    return v0
.end method

.method static valueFor(ZLjava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 57
    if-eqz p0, :cond_5

    const-string p0, "1"

    return-object p0

    .line 58
    :cond_5
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_11

    :cond_e
    const-string p0, "0"

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x0

    :goto_12
    return-object p0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 44
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/AbyssEnableController;->owner()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x5

    :goto_9
    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 63
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/AbyssEnableController;->owner()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 65
    :cond_8
    :try_start_8
    const-string v0, "persist.abyss.enabled"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/AbyssEnableController;->checked(Ljava/lang/String;)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_13

    return v0

    .line 66
    :catchall_13
    move-exception v0

    .line 67
    return v1
.end method

.method public setChecked(Z)Z
    .registers 5

    .line 73
    const-string v0, "persist.abyss.enabled"

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/AbyssEnableController;->owner()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 75
    :cond_a
    :try_start_a
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/samsung/android/settings/extended/AbyssEnableController;->valueFor(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 77
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/AbyssEnableController;->owner()Z

    move-result v1

    if-nez v1, :cond_19

    return v2

    .line 78
    :cond_19
    if-eqz p1, :cond_1e

    invoke-static {v0, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_a .. :try_end_1e} :catchall_20

    .line 79
    :cond_1e
    const/4 p1, 0x1

    return p1

    .line 80
    :catchall_20
    move-exception p1

    .line 82
    const-string v0, "AbyssEnable"

    const-string v1, "could not set persist.abyss.enabled"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    return v2
.end method
