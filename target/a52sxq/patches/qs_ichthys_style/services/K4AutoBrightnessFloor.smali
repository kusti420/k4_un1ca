# K4_UN1CA auto-brightness minimum floor (generated from src/ by build.sh, do not edit).

.class public final Lcom/android/server/display/K4AutoBrightnessFloor;
.super Landroid/database/ContentObserver;
.source "K4AutoBrightnessFloor.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final KEY:Ljava/lang/String; = "auto_brightness_min_floor"

.field static final KEY_ENABLED:Ljava/lang/String; = "auto_brightness_min_floor_enabled"

.field private static final RETRY_MS:J = 0x3e8L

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

    .line 50
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 41
    const/4 v0, -0x2

    iput v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    .line 51
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    .line 52
    iput-object p2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    .line 53
    return-void
.end method

.method public static apply(Lcom/android/server/display/AutomaticBrightnessController;Lcom/android/server/display/BrightnessRangeController;F)F
    .registers 4

    .line 58
    :try_start_0
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->watch(Lcom/android/server/display/AutomaticBrightnessController;)F

    move-result p0

    .line 59
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-gtz v0, :cond_a

    return p2

    .line 60
    :cond_a
    iget-object v0, p1, Lcom/android/server/display/BrightnessRangeController;->mHbmController:Lcom/android/server/display/HighBrightnessModeController;

    iget v0, v0, Lcom/android/server/display/HighBrightnessModeController;->mBrightnessMin:F

    invoke-virtual {p1}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result p1

    invoke-static {p0, p2, v0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->clamp(FFFF)F

    move-result p0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return p0

    .line 61
    :catchall_17
    move-exception p0

    .line 62
    return p2
.end method

.method static clamp(FFFF)F
    .registers 5

    .line 195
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

    .line 196
    :cond_18
    cmpg-float v0, p0, p2

    if-gez v0, :cond_1e

    move p0, p2

    goto :goto_23

    :cond_1e
    cmpl-float p2, p0, p3

    if-lez p2, :cond_23

    move p0, p3

    .line 197
    :cond_23
    :goto_23
    cmpg-float p2, p1, p0

    if-gez p2, :cond_28

    move p1, p0

    :cond_28
    return p1

    .line 195
    :cond_29
    :goto_29
    return p1
.end method

.method static floor(ZFFFF)F
    .registers 5

    .line 201
    invoke-static {p0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->sanitize(ZF)F

    move-result p0

    invoke-static {p0, p2, p3, p4}, Lcom/android/server/display/K4AutoBrightnessFloor;->clamp(FFFF)F

    move-result p0

    return p0
.end method

.method private read()V
    .registers 5

    .line 147
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->readFloor()F

    move-result v0

    .line 148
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

    .line 149
    :cond_26
    iput v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F

    .line 150
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 154
    goto :goto_39

    .line 151
    :catchall_2c
    move-exception v0

    .line 152
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    .line 155
    :goto_39
    return-void
.end method

.method private readFloor()F
    .registers 4

    .line 135
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "auto_brightness_min_floor_enabled"

    invoke-direct {p0, v1}, Lcom/android/server/display/K4AutoBrightnessFloor;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    if-eqz v1, :cond_24

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_10

    goto :goto_24

    .line 137
    :cond_10
    const-string v1, "auto_brightness_min_floor"

    invoke-direct {p0, v1}, Lcom/android/server/display/K4AutoBrightnessFloor;->setting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 138
    if-nez v1, :cond_19

    :goto_18
    goto :goto_23

    :cond_19
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lcom/android/server/display/K4AutoBrightnessFloor;->sanitize(ZF)F

    move-result v0
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_22} :catch_25

    goto :goto_18

    :goto_23
    return v0

    .line 136
    :cond_24
    :goto_24
    return v0

    .line 139
    :catch_25
    move-exception v1

    .line 140
    return v0
.end method

.method static sanitize(ZF)F
    .registers 3

    .line 189
    const/4 v0, 0x0

    if-eqz p0, :cond_18

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_18

    .line 190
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

    .line 189
    :cond_18
    :goto_18
    return v0
.end method

.method private setting(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 120
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 121
    const-string v1, "_user"

    iget v2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 123
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 125
    :try_start_10
    iget-object v3, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "GET_system"

    invoke-virtual {v3, v4, v5, p1, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 126
    if-eqz p1, :cond_28

    .line 127
    const-string v0, "value"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_24
    .catchall {:try_start_10 .. :try_end_24} :catchall_30

    .line 129
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 127
    return-object p1

    .line 126
    :cond_28
    :try_start_28
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Settings unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 129
    :catchall_30
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 130
    throw p1
.end method

.method private static state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;
    .registers 3

    .line 67
    sget-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    .line 68
    :cond_b
    sget-object v0, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    .line 69
    if-nez v0, :cond_25

    .line 70
    new-instance v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    iget-object v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/display/K4AutoBrightnessFloor;-><init>(Lcom/android/server/display/AutomaticBrightnessController;Landroid/content/ContentResolver;)V

    .line 71
    sget-object v1, Lcom/android/server/display/K4AutoBrightnessFloor;->sWatched:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    :cond_25
    return-object v0
.end method

.method public static userSwitched(Lcom/android/server/display/AutomaticBrightnessController;I)V
    .registers 5

    .line 103
    :try_start_0
    const-class v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_28

    .line 104
    if-eqz p0, :cond_23

    if-gez p1, :cond_8

    goto :goto_23

    .line 105
    :cond_8
    :try_start_8
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;

    move-result-object p0

    .line 106
    iput p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mUserId:I

    .line 107
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F

    .line 108
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    .line 109
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    .line 110
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v1, :cond_1e

    monitor-exit v0

    return-void

    .line 111
    :cond_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_25

    .line 112
    :try_start_1f
    invoke-virtual {p0, p1}, Lcom/android/server/display/K4AutoBrightnessFloor;->onChange(Z)V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_28

    .line 114
    goto :goto_29

    .line 104
    :cond_23
    :goto_23
    :try_start_23
    monitor-exit v0

    return-void

    .line 111
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_25

    :try_start_27
    throw p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    .line 113
    :catchall_28
    move-exception p0

    .line 115
    :goto_29
    return-void
.end method

.method private static declared-synchronized watch(Lcom/android/server/display/AutomaticBrightnessController;)F
    .registers 6

    const-class v0, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v0

    .line 77
    :try_start_3
    invoke-static {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->state(Lcom/android/server/display/AutomaticBrightnessController;)Lcom/android/server/display/K4AutoBrightnessFloor;

    move-result-object p0

    .line 78
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mReadOk:Z

    if-nez v1, :cond_4e

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_16

    goto :goto_4e

    .line 79
    :cond_16
    iget-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v1, :cond_47

    .line 80
    iget-object v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_52

    .line 82
    :try_start_1c
    const-string v2, "auto_brightness_min_floor_enabled"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 83
    const-string v2, "auto_brightness_min_floor"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v4, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_35

    .line 91
    nop

    .line 92
    const/4 v1, 0x1

    :try_start_32
    iput-boolean v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z
    :try_end_34
    .catchall {:try_start_32 .. :try_end_34} :catchall_52

    goto :goto_47

    .line 84
    :catchall_35
    move-exception v2

    .line 86
    :try_start_36
    invoke-virtual {v1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    .line 88
    goto :goto_3b

    .line 87
    :catchall_3a
    move-exception v1

    .line 89
    :goto_3b
    :try_start_3b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mNextTry:J
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_52

    .line 90
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 94
    :cond_47
    :goto_47
    :try_start_47
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->read()V

    .line 95
    iget p0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F
    :try_end_4c
    .catchall {:try_start_47 .. :try_end_4c} :catchall_52

    monitor-exit v0

    return p0

    .line 78
    :cond_4e
    :goto_4e
    :try_start_4e
    iget p0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mFloor:F
    :try_end_50
    .catchall {:try_start_4e .. :try_end_50} :catchall_52

    monitor-exit v0

    return p0

    .line 76
    :catchall_52
    move-exception p0

    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    throw p0
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 160
    :try_start_0
    iget-object p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/display/AutomaticBrightnessController;

    .line 161
    if-nez p1, :cond_10

    .line 162
    iget-object p1, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 163
    return-void

    .line 165
    :cond_10
    iget-object p1, p1, Lcom/android/server/display/AutomaticBrightnessController;->mHandler:Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;

    invoke-virtual {p1, p0}, Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 167
    goto :goto_17

    .line 166
    :catchall_16
    move-exception p1

    .line 168
    :goto_17
    return-void
.end method

.method public run()V
    .registers 4

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mAbc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/AutomaticBrightnessController;

    .line 175
    if-nez v0, :cond_b

    return-void

    .line 176
    :cond_b
    const-class v1, Lcom/android/server/display/K4AutoBrightnessFloor;

    monitor-enter v1
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_24

    .line 177
    :try_start_e
    iget-boolean v2, p0, Lcom/android/server/display/K4AutoBrightnessFloor;->mRegistered:Z

    if-nez v2, :cond_14

    monitor-exit v1

    return-void

    .line 178
    :cond_14
    invoke-direct {p0}, Lcom/android/server/display/K4AutoBrightnessFloor;->read()V

    .line 179
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_21

    .line 180
    :try_start_18
    iget-boolean v1, v0, Lcom/android/server/display/AutomaticBrightnessController;->mLightSensorEnabled:Z

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/display/AutomaticBrightnessController;->updateAutoBrightness(Z)V
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_24

    .line 182
    :cond_20
    goto :goto_25

    .line 179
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

    .line 181
    :catchall_24
    move-exception v0

    .line 183
    :goto_25
    return-void
.end method
