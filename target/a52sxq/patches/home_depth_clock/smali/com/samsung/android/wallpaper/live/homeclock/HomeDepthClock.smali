.class public final Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;
.super Ljava/lang/Object;
.source "HomeDepthClock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock$PostDim;
    }
.end annotation


# static fields
.field public static final ACTION_RELOAD:Ljava/lang/String; = "com.samsung.android.wallpaper.live.homeclock.action.RELOAD"

.field private static final BUILT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lh3/a;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CLOCKS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lh3/a;",
            "Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;",
            ">;"
        }
    .end annotation
.end field

.field private static final ENGINES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lf3/a;",
            "Lcom/samsung/android/wallpaper/live/homeclock/EngineState;",
            ">;"
        }
    .end annotation
.end field

.field public static final EXTRA_WALLPAPER_PENDING:Ljava/lang/String; = "com.samsung.android.wallpaper.live.homeclock.extra.WALLPAPER_PENDING"

.field static final KEY_ON:Ljava/lang/String; = "sec_ext_home_clock_on"

.field private static final POST_DIM:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lf3/a;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP:Ljava/lang/String; = "persist.sys.home_depth_clock"

.field static final RELOAD_PERMISSION:Ljava/lang/String; = "android.permission.WRITE_SECURE_SETTINGS"

.field static final TAG:Ljava/lang/String; = "SecHomeClock"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    .line 200
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    .line 275
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static afterBuild(Lh3/a;)V
    .registers 16

    .line 115
    const-string v1, "SecHomeClock"

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v2, Lh3/b;

    if-eq v0, v2, :cond_b

    .line 116
    return-void

    .line 121
    :cond_b
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->setClock(Lh3/a;Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;)V

    .line 122
    invoke-static {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->built(Lh3/a;Ljava/lang/String;)V

    .line 123
    iget v2, p0, Lh3/a;->c:I

    const/4 v3, 0x3

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_dc

    iget-object v2, p0, Lh3/a;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_dc

    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->sharedEnabled()Z

    move-result v2

    if-nez v2, :cond_28

    goto/16 :goto_dc

    .line 126
    :cond_28
    iget-object v2, p0, Lh3/a;->e:Lg0/a;

    .line 127
    if-nez v2, :cond_2d

    .line 128
    return-void

    .line 130
    :cond_2d
    iget-object v3, p0, Lh3/a;->f:Li3/k;

    iget-object v3, v3, Li3/k;->c:Ljava/util/ArrayList;

    .line 131
    iget-object v4, v2, Lg0/a;->d:Ljava/lang/Object;

    if-nez v4, :cond_37

    const/4 v4, -0x1

    goto :goto_3d

    :cond_37
    iget-object v4, v2, Lg0/a;->d:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 132
    :goto_3d
    if-gez v4, :cond_43

    .line 133
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 136
    :cond_43
    iget-object v5, p0, Lh3/a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->ensure(Landroid/content/Context;)Z

    move-result v5
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_dd

    const-string v6, "shared home+lock wallpaper (which="

    if-nez v5, :cond_6a

    .line 137
    :try_start_4d
    iget p0, p0, Lh3/a;->c:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "): keyguard state unavailable, no clock"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    return-void

    .line 140
    :cond_6a
    iget-object v5, v2, Lg0/a;->d:Ljava/lang/Object;

    instance-of v5, v5, Li3/c;

    if-eqz v5, :cond_75

    iget-object v5, v2, Lg0/a;->d:Ljava/lang/Object;

    check-cast v5, Li3/c;

    goto :goto_76

    :cond_75
    move-object v5, v0

    .line 141
    :goto_76
    iget-object v7, v2, Lg0/a;->c:Ljava/lang/Object;

    instance-of v7, v7, Li3/c;

    if-eqz v7, :cond_80

    iget-object v0, v2, Lg0/a;->c:Ljava/lang/Object;

    check-cast v0, Li3/c;

    :cond_80
    move-object v12, v0

    .line 142
    iget-object v0, p0, Lh3/a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->fingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 144
    iget v2, p0, Lh3/a;->g:I

    iget v7, p0, Lh3/a;->h:I

    invoke-static {v12, v2, v7}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->surfaceBitmap(Li3/c;II)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 145
    iget-object v7, p0, Lh3/a;->a:Landroid/content/Context;

    iget v8, p0, Lh3/a;->g:I

    iget v9, p0, Lh3/a;->h:I

    invoke-static {v5}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;->subjectTop(Li3/c;)F

    move-result v10

    const/4 v14, 0x1

    move-object v13, p0

    invoke-static/range {v7 .. v14}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->makeClock(Landroid/content/Context;IIFLandroid/graphics/Bitmap;Li3/c;Lh3/a;Z)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    move-result-object p0

    .line 146
    if-eqz v11, :cond_a4

    .line 147
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 149
    :cond_a4
    invoke-virtual {v3, v4, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 150
    invoke-static {v13, p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->setClock(Lh3/a;Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;)V

    .line 151
    invoke-static {v13, v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->built(Lh3/a;Ljava/lang/String;)V

    .line 152
    iget p0, v13, Lh3/a;->c:I

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "): gated clock at layer "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_db
    .catchall {:try_start_4d .. :try_end_db} :catchall_dd

    .line 155
    goto :goto_e4

    .line 124
    :cond_dc
    :goto_dc
    return-void

    .line 153
    :catchall_dd
    move-exception v0

    move-object p0, v0

    .line 154
    const-string v0, "afterBuild"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    :goto_e4
    return-void
.end method

.method static built(Lh3/a;Ljava/lang/String;)V
    .registers 4

    .line 223
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    monitor-enter v0

    .line 224
    if-nez p1, :cond_b

    .line 225
    :try_start_5
    sget-object p1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 227
    :cond_b
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    :goto_10
    monitor-exit v0

    .line 230
    return-void

    .line 229
    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_12

    throw p0
.end method

.method static builtFrom(Lh3/a;)Ljava/lang/String;
    .registers 3

    .line 233
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    monitor-enter v0

    .line 234
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->BUILT:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 235
    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method static clockOf(Lf3/a;)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;
    .registers 3

    .line 253
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    monitor-enter v0

    .line 254
    :try_start_3
    iget-object v1, p0, Lf3/a;->g:Lh3/a;

    if-nez v1, :cond_9

    const/4 p0, 0x0

    goto :goto_13

    :cond_9
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    iget-object p0, p0, Lf3/a;->g:Lh3/a;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    :goto_13
    monitor-exit v0

    return-object p0

    .line 255
    :catchall_15
    move-exception p0

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p0
.end method

.method static dimOf(Lf3/a;)F
    .registers 2

    .line 301
    iget-object p0, p0, Lf3/a;->j:Li3/e;

    .line 302
    if-eqz p0, :cond_17

    iget-boolean v0, p0, Li3/e;->c:Z

    if-eqz v0, :cond_17

    iget v0, p0, Li3/e;->d:I

    if-eqz v0, :cond_17

    iget p0, p0, Li3/e;->d:I

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p0, v0

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    return p0
.end method

.method public static enabled(Landroid/content/Context;)Z
    .registers 4

    .line 75
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->switchValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_18

    .line 79
    nop

    .line 80
    const-string v1, "1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    :cond_16
    const/4 v0, 0x1

    :cond_17
    return v0

    .line 76
    :catchall_18
    move-exception p0

    .line 77
    const-string v1, "SecHomeClock"

    const-string v2, "clock switch not readable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 78
    return v0
.end method

.method static engineOf(Lh3/a;)Lf3/a;
    .registers 5

    .line 259
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    monitor-enter v0

    .line 260
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf3/a;

    .line 261
    if-eqz v2, :cond_21

    iget-object v3, v2, Lf3/a;->g:Lh3/a;

    if-ne v3, p0, :cond_21

    .line 262
    monitor-exit v0

    return-object v2

    .line 264
    :cond_21
    goto :goto_d

    .line 265
    :cond_22
    monitor-exit v0

    .line 266
    const/4 p0, 0x0

    return-object p0

    .line 265
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw p0
.end method

.method static fingerprint(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 209
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 210
    const-string v1, "sec_ext_home_clock_item"

    .line 211
    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v1, "sec_ext_home_clock_item_rect"

    .line 212
    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "sec_ext_home_clock_bundle"

    .line 213
    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 214
    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->switchValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    const-string p0, "persist.sys.home_depth_clock_shared"

    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string p0, "persist.sys.home_depth_clock_y"

    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p0, "persist.sys.home_depth_clock_color"

    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object p0

    .line 210
    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy;->fingerprint([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    return-object p0

    .line 215
    :catchall_35
    move-exception v0

    move-object p0, v0

    .line 216
    const-string v0, "SecHomeClock"

    const-string v1, "clock settings fingerprint"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    const/4 p0, 0x0

    return-object p0
.end method

.method static homeCapable(I)Z
    .registers 2

    .line 95
    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method static makeClock(Landroid/content/Context;IIFLandroid/graphics/Bitmap;Li3/c;Lh3/a;Z)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;
    .registers 18

    .line 184
    new-instance v1, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;-><init>(Landroid/content/Context;IIFLandroid/graphics/Bitmap;Li3/c;Lh3/a;Z)V

    .line 185
    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->read(Landroid/content/Context;)Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    move-result-object v3

    .line 186
    const-string p3, "SecHomeClock"

    if-nez v3, :cond_1d

    .line 187
    const-string p0, "no saved home clock item: plain clock"

    invoke-static {p3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-object v1

    .line 191
    :cond_1d
    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object v5, v1

    move v1, p1

    :try_start_27
    invoke-static/range {v0 .. v8}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->create(Landroid/content/Context;IILcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;Landroid/graphics/Bitmap;Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;Li3/c;Lh3/a;Z)Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2c

    return-object p0

    .line 192
    :catchall_2c
    move-exception v0

    move-object v1, v5

    move-object p0, v0

    .line 193
    instance-of p1, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 194
    :cond_3d
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "AOD clock unavailable, plain clock ("

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    return-object v1
.end method

.method public static onCreate(Lf3/a;)V
    .registers 4

    .line 326
    :try_start_0
    invoke-virtual {p0}, Lf3/a;->getWhich()I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->homeCapable(I)Z

    move-result v0

    if-nez v0, :cond_b

    .line 327
    return-void

    .line 329
    :cond_b
    iget-object v0, p0, Lf3/a;->g:Lh3/a;

    instance-of v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_77

    if-eqz v0, :cond_62

    .line 335
    :try_start_11
    invoke-virtual {p0}, Lf3/a;->d()Z
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    .line 338
    goto :goto_1d

    .line 336
    :catchall_15
    move-exception v0

    .line 337
    :try_start_16
    const-string v1, "SecHomeClock"

    const-string v2, "dark mode dim"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_77

    .line 340
    :goto_1d
    :try_start_1d
    iget-object v0, p0, Lf3/a;->h:Li3/k;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lf3/a;->h:Li3/k;

    iget-object v0, v0, Li3/k;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lf3/a;->j:Li3/e;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lf3/a;->h:Li3/k;

    iget-object v0, v0, Li3/k;->c:Ljava/util/ArrayList;

    iget-object v1, p0, Lf3/a;->j:Li3/e;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 341
    iget-object v0, p0, Lf3/a;->h:Li3/k;

    iget-object v0, v0, Li3/k;->c:Ljava/util/ArrayList;

    new-instance v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock$PostDim;

    invoke-direct {v1, p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock$PostDim;-><init>(Lf3/a;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 342
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    monitor-enter v0
    :try_end_46
    .catchall {:try_start_1d .. :try_end_46} :catchall_5a

    .line 343
    :try_start_46
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    monitor-exit v0

    goto :goto_59

    :catchall_4f
    move-exception v1

    monitor-exit v0
    :try_end_51
    .catchall {:try_start_46 .. :try_end_51} :catchall_4f

    :try_start_51
    throw v1

    .line 346
    :cond_52
    const-string v0, "SecHomeClock"

    const-string v1, "no DarkModeNode in the engine\'s node list: clock drawn under the dark mode dim"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_51 .. :try_end_59} :catchall_5a

    .line 350
    :goto_59
    goto :goto_62

    .line 348
    :catchall_5a
    move-exception v0

    .line 349
    :try_start_5b
    const-string v1, "SecHomeClock"

    const-string v2, "post-dim node"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 352
    :cond_62
    :goto_62
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;-><init>(Lf3/a;)V

    .line 353
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    monitor-enter v1
    :try_end_6a
    .catchall {:try_start_5b .. :try_end_6a} :catchall_77

    .line 354
    :try_start_6a
    sget-object v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    monitor-exit v1
    :try_end_70
    .catchall {:try_start_6a .. :try_end_70} :catchall_74

    .line 356
    :try_start_70
    invoke-virtual {v0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->start()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_77

    .line 359
    goto :goto_7f

    .line 355
    :catchall_74
    move-exception p0

    :try_start_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    :try_start_76
    throw p0
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_77

    .line 357
    :catchall_77
    move-exception p0

    .line 358
    const-string v0, "SecHomeClock"

    const-string v1, "onCreate"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 360
    :goto_7f
    return-void
.end method

.method public static onDestroy(Lf3/a;)V
    .registers 4

    .line 379
    :try_start_0
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_2d

    .line 380
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    .line 381
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_2a

    .line 382
    :try_start_c
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    monitor-enter v0
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_2d

    .line 383
    :try_start_f
    sget-object v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_27

    .line 385
    if-eqz v1, :cond_1a

    .line 386
    :try_start_17
    invoke-virtual {v1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->stop()V

    .line 391
    :cond_1a
    iget-object p0, p0, Lf3/a;->g:Lh3/a;

    .line 392
    if-eqz p0, :cond_26

    instance-of v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    if-nez v0, :cond_26

    .line 393
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->setClock(Lh3/a;Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;)V
    :try_end_26
    .catchall {:try_start_17 .. :try_end_26} :catchall_2d

    .line 397
    :cond_26
    goto :goto_35

    .line 384
    :catchall_27
    move-exception p0

    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    :try_start_29
    throw p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_2d

    .line 381
    :catchall_2a
    move-exception p0

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    :try_start_2c
    throw p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2d

    .line 395
    :catchall_2d
    move-exception p0

    .line 396
    const-string v0, "SecHomeClock"

    const-string v1, "onDestroy"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_35
    return-void
.end method

.method public static onVisibility(Lf3/a;Z)V
    .registers 4

    .line 365
    :try_start_0
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_15

    .line 366
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    .line 367
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_12

    .line 368
    if-eqz p0, :cond_11

    .line 369
    :try_start_e
    invoke-virtual {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->setVisible(Z)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_15

    .line 373
    :cond_11
    goto :goto_1d

    .line 367
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    :try_start_14
    throw p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_15

    .line 371
    :catchall_15
    move-exception p0

    .line 372
    const-string p1, "SecHomeClock"

    const-string v0, "onVisibility"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 374
    :goto_1d
    return-void
.end method

.method static postDimInstalled(Lh3/a;)Z
    .registers 4

    .line 307
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    monitor-enter v0

    .line 308
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->POST_DIM:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf3/a;

    .line 309
    if-eqz v2, :cond_22

    iget-object v2, v2, Lf3/a;->g:Lh3/a;

    if-ne v2, p0, :cond_22

    .line 310
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 312
    :cond_22
    goto :goto_d

    .line 313
    :cond_23
    monitor-exit v0

    .line 314
    const/4 p0, 0x0

    return p0

    .line 313
    :catchall_26
    move-exception p0

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public static presenter(Lh3/a;Landroid/content/Context;ILcom/samsung/android/wallpaper/live/unified/engines/layered/source/b;)Lh3/a;
    .registers 7

    .line 100
    const-string v0, "SecHomeClock"

    and-int/lit8 v1, p2, 0x3

    const/4 v2, 0x1

    if-ne v1, v2, :cond_37

    invoke-static {p1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_37

    .line 104
    :cond_e
    :try_start_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "home layered wallpaper (which="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): depth clock presenter"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    new-instance v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    invoke-direct {v1, p1, p2, p3}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;-><init>(Landroid/content/Context;ILcom/samsung/android/wallpaper/live/unified/engines/layered/source/b;)V
    :try_end_2f
    .catchall {:try_start_e .. :try_end_2f} :catchall_30

    return-object v1

    .line 106
    :catchall_30
    move-exception p1

    .line 107
    const-string p2, "presenter: falling back to stock"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    return-object p0

    .line 101
    :cond_37
    :goto_37
    return-object p0
.end method

.method static prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 52
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 53
    if-nez p0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_e

    :goto_d
    return-object v0

    .line 54
    :catchall_e
    move-exception p0

    .line 55
    return-object v0
.end method

.method static redrawStale(Ljava/lang/String;)V
    .registers 5

    .line 319
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->states()[Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_10

    aget-object v3, v0, v2

    .line 320
    invoke-virtual {v3, p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->redrawIfStale(Ljava/lang/String;)V

    .line 319
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 322
    :cond_10
    return-void
.end method

.method static setClock(Lh3/a;Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;)V
    .registers 4

    .line 240
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    monitor-enter v0

    .line 241
    if-nez p1, :cond_c

    :try_start_5
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_12

    :cond_c
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->CLOCKS:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_12
    check-cast p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    .line 242
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_26

    .line 243
    if-eqz p0, :cond_25

    if-eq p0, p1, :cond_25

    .line 245
    :try_start_19
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->release()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    .line 248
    goto :goto_25

    .line 246
    :catchall_1d
    move-exception p0

    .line 247
    const-string p1, "SecHomeClock"

    const-string v0, "release"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :cond_25
    :goto_25
    return-void

    .line 242
    :catchall_26
    move-exception p0

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method static sharedEnabled()Z
    .registers 2

    .line 89
    const-string v0, "persist.sys.home_depth_clock_shared"

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method static states()[Lcom/samsung/android/wallpaper/live/homeclock/EngineState;
    .registers 3

    .line 270
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    monitor-enter v0

    .line 271
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->ENGINES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    monitor-exit v0

    return-object v1

    .line 272
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method private static surfaceBitmap(Li3/c;II)Landroid/graphics/Bitmap;
    .registers 6

    .line 161
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    :try_start_3
    iget-object v1, p0, Li3/c;->c:Landroid/graphics/drawable/Drawable;

    instance-of v1, v1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_42

    if-lez p1, :cond_42

    if-gtz p2, :cond_e

    goto :goto_42

    .line 164
    :cond_e
    iget-object v1, p0, Li3/c;->c:Landroid/graphics/drawable/Drawable;

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 165
    if-eqz v1, :cond_38

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_38

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_27

    goto :goto_38

    .line 168
    :cond_27
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 169
    iget-object p0, p0, Li3/c;->c:Landroid/graphics/drawable/Drawable;

    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_37} :catch_39
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_37} :catch_39

    .line 170
    return-object p1

    .line 166
    :cond_38
    :goto_38
    return-object v0

    .line 171
    :catch_39
    move-exception p0

    .line 172
    const-string p1, "SecHomeClock"

    const-string p2, "background not readable, clock colour without it"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    return-object v0

    .line 162
    :cond_42
    :goto_42
    return-object v0
.end method

.method static switchValue(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 65
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const v1, 0x186a0

    div-int/2addr v0, v1

    if-nez v0, :cond_11

    .line 66
    const-string p0, "persist.sys.home_depth_clock"

    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 68
    :cond_11
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "sec_ext_home_clock_on"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 69
    if-nez p0, :cond_20

    const-string p0, ""

    goto :goto_24

    :cond_20
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_24
    return-object p0
.end method
