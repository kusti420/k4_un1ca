# K4_UN1CA auto-brightness minimum floor (generated from src/ by build.sh, do not edit).

.class public final Lcom/android/server/display/K4AutoBrightnessFloor;
.super Landroid/database/ContentObserver;
.source "K4AutoBrightnessFloor.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final FORCED_OFF:Ljava/lang/String; = "k4_shoal_forced_off"

.field static final KEY:Ljava/lang/String; = "auto_brightness_min_floor"

.field static final KEY_ENABLED:Ljava/lang/String; = "auto_brightness_min_floor_enabled"

.field private static final PROP_STYLE:Ljava/lang/String; = "persist.sys.qs_panel_style"

.field private static final RESTART_KEY:Ljava/lang/String; = "k4_qs_style_restart"

.field private static final RETRY_MS:J = 0x3e8L

.field private static final STYLE_ON:Ljava/lang/String; = "shoal"

.field private static final TAG:Ljava/lang/String; = "K4AutoBrightnessFloor"

.field private static final USER_ALL:I = -0x1

.field private static final USER_CURRENT:I = -0x2

.field private static sWatched:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lcom/android/server/display/AutomaticBrightnessController;",
            "Lcom/android/server/display/K4AutoBrightnessFloor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mAbc:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/server/display/AutomaticBrightnessController;",
            ">;"
        }
    .end annotation
.end field

.field private mFloor:F

.field private mNextTry:J

.field private mReadOk:Z

.field private mRegistered:Z

.field private final mResolver:Landroid/content/ContentResolver;

.field private mUserId:I


# direct methods
.method private constructor <init>(Lcom/android/server/display/AutomaticBrightnessController;Landroid/content/ContentResolver;)V
    .registers 4

    .line 58
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 49
    const/4 v0, -0x2

    iput v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    .line 59
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    .line 60
    iput-object p2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    .line 61
    return-void
.end method

.method public static apply(Lcom/android/server/display/AutomaticBrightnessController;Lcom/android/server/display/BrightnessRangeController;F)F
    .registers 6

    .line 66
    :try_start_0
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->watch(Lcom/android/server/display/AutomaticBrightnessController;)F

    move-result p0

    .line 68
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_27

    const-string v0, "shoal"

    const-string v1, "persist.sys.qs_panel_style"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_27

    .line 69
    :cond_1a
    iget-object v0, p1, Lcom/android/server/display/BrightnessRangeController;->mHbmController:Lcom/android/server/display/HighBrightnessModeController;

    iget v0, v0, Lcom/android/server/display/HighBrightnessModeController;->mBrightnessMin:F

    invoke-virtual {p1}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result p1

    invoke-static {p0, p2, v0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->clamp(FFFF)F

    move-result p0
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_28

    return p0

    .line 68
    :cond_27
    :goto_27
    return p2

    .line 70
    :catchall_28
    move-exception p0

    .line 71
    return p2
.end method

.method static clamp(FFFF)F
    .registers 5

    .line 211
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_29

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_29

    .line 212
    :cond_18
    cmpg-float v0, p0, p2

    if-gez v0, :cond_1e

    move p0, p2

    goto :goto_23

    :cond_1e
    cmpl-float p2, p0, p3

    if-lez p2, :cond_23

    move p0, p3

    .line 213
    :cond_23
    :goto_23
    cmpg-float p2, p1, p0

    if-gez p2, :cond_28

    move p1, p0

    :cond_28
    return p1

    .line 211
    :cond_29
    :goto_29
    return p1
.end method

.method static floor(ZFFFF)F
    .registers 5

    .line 217
    invoke-static {p0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->sanitize(ZF)F

    move-result p0

    invoke-static {p0, p2, p3, p4}, Lcom/android/server/display/K4AutoBrightnessFloor;->clamp(FFFF)F

    move-result p0

    return p0
.end method

.method private query(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 135
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 136
    const-string v1, "_user"

    iget v2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 138
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 140
    :try_start_10
    iget-object v3, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {v3, p1, p2, p3, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 141
    if-eqz p1, :cond_22

    .line 142
    const-string p2, "value"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1e
    .catchall {:try_start_10 .. :try_end_1e} :catchall_2a

    .line 144
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    return-object p1

    .line 141
    :cond_22
    :try_start_22
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Settings unavailable"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2a

    .line 144
    :catchall_2a
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    throw p1
.end method

.method private read()V
    .registers 5

    .line 163
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->readFloor()F

    move-result v0

    .line 164
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    if-eqz v1, :cond_e

    iget v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_26

    :cond_e
    const-string v1, "K4AutoBrightnessFloor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "floor "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    :cond_26
    iput v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F

    .line 166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 170
    goto :goto_39

    .line 167
    :catchall_2c
    move-exception v0

    .line 168
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    .line 169
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    .line 171
    :goto_39
    return-void
.end method

.method private readFloor()F
    .registers 6

    .line 150
    const-string v0, "k4_shoal_forced_off"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "auto_brightness_min_floor_enabled"

    invoke-direct {p0, v2}, Lcom/android/server/display/K4AutoBrightnessFloor;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 151
    if-eqz v2, :cond_39

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_12

    goto :goto_39

    .line 152
    :cond_12
    const-string v2, "1"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "GET_global"

    invoke-direct {p0, v3, v4, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;->query(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    return v1

    .line 153
    :cond_25
    const-string v0, "auto_brightness_min_floor"

    invoke-direct {p0, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    if-nez v0, :cond_2e

    :goto_2d
    goto :goto_38

    :cond_2e
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v2, 0x1

    invoke-static {v2, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;->sanitize(ZF)F

    move-result v1
    :try_end_37
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_37} :catch_3a

    goto :goto_2d

    :goto_38
    return v1

    .line 151
    :cond_39
    :goto_39
    return v1

    .line 155
    :catch_3a
    move-exception v0

    .line 156
    return v1
.end method

.method static sanitize(ZF)F
    .registers 3

    .line 205
    const/4 v0, 0x0

    if-eqz p0, :cond_18

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_18

    .line 206
    :cond_a
    cmpg-float p0, p1, v0

    if-gez p0, :cond_10

    move p1, v0

    goto :goto_17

    :cond_10
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_17

    move p1, p0

    :cond_17
    :goto_17
    return p1

    .line 205
    :cond_18
    :goto_18
    return v0
.end method

.method private setting(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 131
    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "GET_system"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->query(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;
    .registers 3

    .line 76
    sget-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    .line 77
    :cond_b
    sget-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    .line 78
    if-nez v0, :cond_25

    .line 79
    new-instance v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    iget-object v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/display/K4AutoBrightnessFloor;-><init>(Lcom/android/server/display/AutomaticBrightnessController;Landroid/content/ContentResolver;)V

    .line 80
    sget-object v1, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_25
    return-object v0
.end method

.method public static userSwitched(Lcom/android/server/display/AutomaticBrightnessController;I)V
    .registers 5

    .line 114
    :try_start_0
    const-class v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_28

    .line 115
    if-eqz p0, :cond_23

    if-gez p1, :cond_8

    goto :goto_23

    .line 116
    :cond_8
    :try_start_8
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;

    move-result-object p0

    .line 117
    iput p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    .line 118
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F

    .line 119
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    .line 120
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    .line 121
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v1, :cond_1e

    monitor-exit v0

    return-void

    .line 122
    :cond_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_25

    .line 123
    :try_start_1f
    invoke-virtual {p0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->onChange(Z)V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_28

    .line 125
    goto :goto_29

    .line 115
    :cond_23
    :goto_23
    :try_start_23
    monitor-exit v0

    return-void

    .line 122
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_25

    :try_start_27
    throw p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    .line 124
    :catchall_28
    move-exception p0

    .line 126
    :goto_29
    return-void
.end method

.method private static declared-synchronized watch(Lcom/android/server/display/AutomaticBrightnessController;)F
    .registers 6

    const-class v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v0

    .line 86
    :try_start_3
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;

    move-result-object p0

    .line 87
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    if-nez v1, :cond_60

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_16

    goto :goto_60

    .line 88
    :cond_16
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v1, :cond_59

    .line 89
    iget-object v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_64

    .line 91
    :try_start_1c
    const-string v2, "auto_brightness_min_floor_enabled"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 92
    const-string v2, "auto_brightness_min_floor"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 93
    const-string v2, "k4_shoal_forced_off"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 94
    const-string v2, "k4_qs_style_restart"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V
    :try_end_42
    .catchall {:try_start_1c .. :try_end_42} :catchall_47

    .line 102
    nop

    .line 103
    const/4 v1, 0x1

    :try_start_44
    iput-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z
    :try_end_46
    .catchall {:try_start_44 .. :try_end_46} :catchall_64

    goto :goto_59

    .line 95
    :catchall_47
    move-exception v2

    .line 97
    :try_start_48
    invoke-virtual {v1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    .line 99
    goto :goto_4d

    .line 98
    :catchall_4c
    move-exception v1

    .line 100
    :goto_4d
    :try_start_4d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J
    :try_end_56
    .catchall {:try_start_4d .. :try_end_56} :catchall_64

    .line 101
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 105
    :cond_59
    :goto_59
    :try_start_59
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->read()V

    .line 106
    iget p0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F
    :try_end_5e
    .catchall {:try_start_59 .. :try_end_5e} :catchall_64

    monitor-exit v0

    return p0

    .line 87
    :cond_60
    :goto_60
    :try_start_60
    iget p0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F
    :try_end_62
    .catchall {:try_start_60 .. :try_end_62} :catchall_64

    monitor-exit v0

    return p0

    .line 85
    :catchall_64
    move-exception p0

    :try_start_65
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_64

    throw p0
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 176
    :try_start_0
    iget-object p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/display/AutomaticBrightnessController;

    .line 177
    if-nez p1, :cond_10

    .line 178
    iget-object p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 179
    return-void

    .line 181
    :cond_10
    iget-object p1, p1, Lcom/android/server/display/AutomaticBrightnessController;->mHandler:Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;

    invoke-virtual {p1, p0}, Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 183
    goto :goto_17

    .line 182
    :catchall_16
    move-exception p1

    .line 184
    :goto_17
    return-void
.end method

.method public run()V
    .registers 4

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/AutomaticBrightnessController;

    .line 191
    if-nez v0, :cond_b

    return-void

    .line 192
    :cond_b
    const-class v1, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v1
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_24

    .line 193
    :try_start_e
    iget-boolean v2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v2, :cond_14

    monitor-exit v1

    return-void

    .line 194
    :cond_14
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->read()V

    .line 195
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_21

    .line 196
    :try_start_18
    iget-boolean v1, v0, Lcom/android/server/display/AutomaticBrightnessController;->mLightSensorEnabled:Z

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/display/AutomaticBrightnessController;->updateAutoBrightness(Z)V
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_24

    .line 198
    :cond_20
    goto :goto_25

    .line 195
    :catchall_21
    move-exception v0

    :try_start_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    :try_start_23
    throw v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 197
    :catchall_24
    move-exception v0

    .line 199
    :goto_25
    return-void
.end method
