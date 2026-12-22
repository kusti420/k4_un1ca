.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;
.super Ljava/lang/Object;
.source "ShoalHaptics.java"


# static fields
.field static final SLIDER:Ljava/lang/String; = "qs_brightness_slider_haptic"

.field static final TILE:Ljava/lang/String; = "qs_tile_haptic"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static on(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 12

    .line 30
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    const-class v2, Landroid/app/ActivityManager;

    const-string v3, "getCurrentUser"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 31
    if-ltz v2, :cond_4d

    .line 32
    const-class v3, Landroid/provider/Settings$System;

    const-string v5, "getIntForUser"

    const-class v6, Landroid/content/ContentResolver;

    const-class v7, Ljava/lang/String;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v5, p1, v6, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 32
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_49
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_49} :catch_4e
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_49} :catch_4e

    if-eqz p0, :cond_4c

    move v0, v1

    :cond_4c
    return v0

    .line 37
    :cond_4d
    goto :goto_4f

    .line 35
    :catch_4e
    move-exception v2

    .line 39
    :goto_4f
    :try_start_4f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_5b

    if-eqz p0, :cond_5a

    move v0, v1

    :cond_5a
    return v0

    .line 40
    :catchall_5b
    move-exception p0

    .line 41
    return v1
.end method

.method static sliderHaptics(Landroid/content/Context;)Z
    .registers 2

    .line 24
    const-string v0, "qs_brightness_slider_haptic"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static tileHaptics(Landroid/content/Context;)Z
    .registers 2

    .line 20
    const-string v0, "qs_tile_haptic"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
