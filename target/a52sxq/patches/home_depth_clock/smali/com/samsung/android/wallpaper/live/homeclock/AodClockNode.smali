.class final Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;
.super Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;
.source "AodClockNode.java"


# instance fields
.field private final areaColor:I

.field private builtFor:Ljava/lang/String;

.field private clock:Landroid/view/View;

.field private volatile failed:Z

.field private final fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

.field private final fontColorType:I

.field private final h:I

.field private host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

.field private final item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

.field private left:F

.field private loggedPlacement:Z

.field private scale:F

.field private top:F

.field private final w:I

.field private weather:Z

.field private weatherApplied:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;IILcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;Landroid/graphics/Bitmap;Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;Li3/c;Lh3/a;Z)V
    .registers 16

    .line 53
    const-string v2, "AodClockNode"

    move-object v0, p0

    move-object v1, p1

    move-object v3, p7

    move-object v4, p8

    move v5, p9

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;-><init>(Landroid/content/Context;Ljava/lang/String;Li3/c;Lh3/a;Z)V

    .line 43
    const-string p1, ""

    iput-object p1, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->builtFor:Ljava/lang/String;

    .line 54
    iput-object p4, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    .line 55
    iput-object p6, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    .line 56
    iput p2, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    .line 57
    iput p3, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    .line 58
    invoke-static {v1, p2, p3}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->screenFactors(Landroid/content/Context;II)[F

    move-result-object p1

    .line 59
    int-to-float p2, p2

    const/4 p6, 0x0

    aget p7, p1, p6

    div-float/2addr p2, p7

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p3, p3

    const/4 p7, 0x1

    aget p8, p1, p7

    div-float/2addr p3, p8

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p4, p2, p3}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->project(II)Landroid/graphics/Rect;

    move-result-object p2

    .line 60
    iget p3, p2, Landroid/graphics/Rect;->left:I

    int-to-float p3, p3

    aget p8, p1, p6

    mul-float/2addr p3, p8

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 61
    iget p8, p2, Landroid/graphics/Rect;->top:I

    int-to-float p8, p8

    aget p9, p1, p7

    mul-float/2addr p8, p9

    invoke-static {p8}, Ljava/lang/Math;->round(F)I

    move-result p8

    .line 62
    iget p9, p2, Landroid/graphics/Rect;->right:I

    int-to-float p9, p9

    aget v1, p1, p6

    mul-float/2addr p9, v1

    invoke-static {p9}, Ljava/lang/Math;->round(F)I

    move-result p9

    .line 63
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    aget p1, p1, p7

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 64
    invoke-static {p5, p3, p8, p9, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->luminance(Landroid/graphics/Bitmap;IIII)F

    move-result p2

    .line 67
    iget-object v1, p4, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontColorType:Ljava/lang/Integer;

    if-eqz v1, :cond_67

    iget-object p2, p4, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontColorType:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p6

    goto :goto_6f

    :cond_67
    const p4, 0x3f19999a    # 0.6f

    cmpl-float p2, p2, p4

    if-lez p2, :cond_6f

    move p6, p7

    :cond_6f
    :goto_6f
    iput p6, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fontColorType:I

    .line 68
    invoke-static {p5, p3, p8, p9, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->meanColor(Landroid/graphics/Bitmap;IIII)I

    move-result p1

    iput p1, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->areaColor:I

    .line 69
    return-void
.end method

.method private applyWeather(Landroid/view/View;)V
    .registers 6

    .line 219
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 220
    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    if-eqz v1, :cond_7b

    if-eqz v0, :cond_7b

    iget-object v1, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherInfo:Ljava/lang/Object;

    if-eqz v1, :cond_7b

    iget-object v1, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weatherApplied:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_7b

    .line 224
    :cond_17
    :try_start_17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "updateWeatherInfo"

    const-string v3, "com.samsung.android.clockpack.plugins.clock.WeatherInfo"

    invoke-virtual {v0, v3}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherInfo:Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weatherApplied:Ljava/lang/String;
    :try_end_38
    .catchall {:try_start_17 .. :try_end_38} :catchall_39

    .line 231
    goto :goto_7a

    .line 226
    :catchall_39
    move-exception v0

    .line 227
    instance-of v1, v0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v1, :cond_48

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_48

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 228
    :cond_48
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock: updateWeatherInfo failed, date line without weather: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecHomeClock"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    .line 230
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "setShowWeatherInformation"

    invoke-static {p1, v2, v1, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 232
    :goto_7a
    return-void

    .line 221
    :cond_7b
    :goto_7b
    return-void
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 353
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 354
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private config()Ljava/lang/String;
    .registers 8

    .line 106
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 107
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 108
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->a:Landroid/content/Context;

    .line 109
    invoke-static {v5}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "x"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    return-object v0
.end method

.method private configure(Landroid/view/View;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    const-string v1, "com.samsung.android.clockpack.plugins.clock.ClockView"

    invoke-virtual {v0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 125
    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b8

    .line 129
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setDozing"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 130
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setDozeAmount"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 131
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setAnimationAllowed"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 132
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget-boolean v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setShowWeatherInformation"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 133
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weatherApplied:Ljava/lang/String;

    .line 134
    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->applyWeather(Landroid/view/View;)V

    .line 135
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontIndex:Ljava/lang/Integer;

    if-eqz v2, :cond_110

    .line 136
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    const-string v3, "com.samsung.android.clockpack.plugins.clock.extension.FontExtension"

    invoke-virtual {v2, v3}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 137
    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "setFontType"

    if-eqz v3, :cond_dd

    .line 138
    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    const-string v5, "com.samsung.android.clockpack.plugins.clock.ClockFontData"

    invoke-virtual {v3, v5}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 139
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const-class v7, Ljava/lang/Integer;

    const-class v8, Ljava/lang/Integer;

    const-class v9, Ljava/util/List;

    filled-new-array {v5, v6, v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v6, v6, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontIndex:Ljava/lang/Integer;

    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v7, v7, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontPath:Ljava/lang/String;

    .line 141
    iget-object v8, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v8, v8, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontWeight:Ljava/lang/Integer;

    const/4 v9, -0x1

    if-eqz v8, :cond_a8

    iget-object v8, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v8, v8, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontWeight:Ljava/lang/Integer;

    goto :goto_ac

    :cond_a8
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 142
    :goto_ac
    iget-object v10, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v10, v10, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontRounded:Ljava/lang/Integer;

    if-eqz v10, :cond_b7

    iget-object v9, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v9, v9, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontRounded:Ljava/lang/Integer;

    goto :goto_bb

    :cond_b7
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 143
    :goto_bb
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->stretchable()Z

    move-result v10

    if-eqz v10, :cond_c5

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontHeights:Ljava/util/List;

    :cond_c5
    filled-new-array {v6, v7, v8, v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 140
    invoke-virtual {v5, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 144
    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    goto :goto_110

    :cond_dd
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 146
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontIndex:Ljava/lang/Integer;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v4, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_110

    .line 148
    :cond_f9
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    filled-new-array {v0, v2}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontIndex:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v3, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontPath:Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v4, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    :cond_110
    :goto_110
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->a:Landroid/content/Context;

    iget v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    invoke-static {v0, v2, v3}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->screenFactors(Landroid/content/Context;II)[F

    move-result-object v0

    .line 152
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    int-to-float v3, v3

    aget v4, v0, v1

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    int-to-float v4, v4

    const/4 v5, 0x1

    aget v6, v0, v5

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->project(II)Landroid/graphics/Rect;

    move-result-object v2

    .line 153
    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    int-to-float v3, v3

    aget v0, v0, v1

    div-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 154
    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int v2, v0, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 155
    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->scale:F

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 156
    if-lez v0, :cond_16f

    .line 157
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "setClockMaxWidth"

    invoke-static {p1, v3, v2, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    :cond_16f
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-boolean v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->showDateFirst:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setShowDateInfoFirst"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 160
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->gravity:Ljava/lang/Integer;

    if-eqz v0, :cond_19f

    .line 163
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->gravity:Ljava/lang/Integer;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setClockGravity"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 165
    :cond_19f
    iget v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->areaColor:I

    if-eqz v0, :cond_1b8

    .line 166
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->areaColor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setClockAreaWallpaperColor"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 168
    :cond_1b8
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fontColorType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setFontColorType"

    invoke-static {p1, v3, v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 169
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->colorType:Ljava/lang/String;

    .line 170
    const-string v2, "Adaptive"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_273

    .line 171
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->color:Ljava/lang/Integer;

    if-eqz v0, :cond_1e8

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->color:Ljava/lang/Integer;

    :goto_1e3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_204

    :cond_1e8
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->adaptiveColor:Ljava/lang/Integer;

    if-eqz v0, :cond_1f3

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->adaptiveColor:Ljava/lang/Integer;

    goto :goto_1e3

    .line 172
    :cond_1f3
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->a:Landroid/content/Context;

    iget v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fontColorType:I

    if-ne v2, v5, :cond_1fd

    const v2, 0x1060041

    goto :goto_200

    :cond_1fd
    const v2, 0x106003a

    :goto_200
    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    .line 173
    :goto_204
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "setColorThemeAdaptiveColor"

    invoke-static {p1, v3, v2, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-boolean v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->hasShadow:Z

    if-eqz v0, :cond_272

    .line 175
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    const-string v2, "com.samsung.android.clockpack.plugins.clock.ShadowStyle"

    invoke-virtual {v0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 176
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 177
    const-string v2, "shadowColor"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v3, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->shadowColor:I

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 178
    const-string v2, "shadowRadius"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v3, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->shadowRadius:F

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 179
    const-string v2, "shadowDx"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v3, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->shadowDx:F

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 180
    const-string v2, "shadowDy"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v3, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->shadowDy:F

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 181
    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setShadowStyle"

    invoke-static {p1, v2, v0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 183
    :cond_272
    goto :goto_2b4

    :cond_273
    const-string v2, "StaticColorImpl"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_295

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->color:Ljava/lang/Integer;

    if-eqz v2, :cond_295

    .line 184
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v1, v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->color:Ljava/lang/Integer;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setCustomColor"

    invoke-static {p1, v2, v0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b4

    .line 186
    :cond_295
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "ClockPresetColorImpl"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a7

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v1, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->presetIndex:I

    :cond_2a7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setPaletteIndex"

    invoke-static {p1, v1, v2, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    :goto_2b4
    invoke-static {p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->noSecondHand(Landroid/view/View;)V

    .line 189
    return-void

    .line 126
    :cond_2b8
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not a ClockView: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static create(Landroid/content/Context;IILcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;Landroid/graphics/Bitmap;Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;Li3/c;Lh3/a;Z)Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    new-instance v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v1 .. v10}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;-><init>(Landroid/content/Context;IILcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;Landroid/graphics/Bitmap;Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;Li3/c;Lh3/a;Z)V

    .line 76
    :try_start_12
    invoke-static {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->acquire(Landroid/content/Context;)Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    move-result-object p0

    iput-object p0, v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 77
    iget-boolean p0, p3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->showWeather:Z

    const/4 p1, 0x1

    if-eqz p0, :cond_29

    iget-object p0, v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    iget p2, p3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->clockType:I

    invoke-virtual {p0, p2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->supportsWeather(I)Z

    move-result p0

    if-eqz p0, :cond_29

    move p0, p1

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    :goto_2a
    iput-boolean p0, v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    .line 78
    iget-boolean p0, v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    if-eqz p0, :cond_35

    .line 79
    iget-object p0, v1, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->startWeather()V

    .line 81
    :cond_35
    invoke-direct {v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->inflate()V

    .line 82
    invoke-direct {v1, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->place(Z)V
    :try_end_3b
    .catchall {:try_start_12 .. :try_end_3b} :catchall_3d

    .line 89
    nop

    .line 90
    return-object v1

    .line 83
    :catchall_3d
    move-exception v0

    move-object p0, v0

    .line 84
    invoke-virtual {v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->release()V

    .line 85
    instance-of p1, p0, Ljava/lang/Exception;

    if-eqz p1, :cond_49

    .line 86
    check-cast p0, Ljava/lang/Exception;

    throw p0

    .line 88
    :cond_49
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private inflate()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->config()Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->clockType:I

    invoke-virtual {v1, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->clockView(I)Landroid/view/View;

    move-result-object v1

    .line 115
    invoke-direct {p0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->configure(Landroid/view/View;)V

    .line 116
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->clock:Landroid/view/View;

    .line 117
    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->builtFor:Ljava/lang/String;

    .line 118
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fontColorType:I

    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->areaColor:I

    .line 119
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AOD clock view "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), fontColorType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", areaColor=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    const-string v1, "SecHomeClock"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    return-void
.end method

.method private static noSecondHand(Landroid/view/View;)V
    .registers 10

    .line 198
    const-string v0, "SecHomeClock"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".AnalogClockView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 199
    return-void

    .line 202
    :cond_13
    :try_start_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_1e
    if-ge v4, v2, :cond_51

    aget-object v5, v1, v4

    .line 203
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 204
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "setLiveClockState"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4e

    array-length v7, v6

    const/4 v8, 0x1

    if-ne v7, v8, :cond_4e

    aget-object v7, v6, v3

    invoke-virtual {v7}, Ljava/lang/Class;->isEnum()Z

    move-result v7

    if-eqz v7, :cond_4e

    .line 206
    aget-object v1, v6, v3

    const-string v2, "LIVE_CLOCK_DISABLED"

    invoke-static {v1, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    .line 207
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    return-void

    .line 202
    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 211
    :cond_51
    const-string p0, "AOD clock: no setLiveClockState, the second hand stays"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_13 .. :try_end_56} :catchall_57

    .line 214
    goto :goto_72

    .line 212
    :catchall_57
    move-exception p0

    .line 213
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock: second hand: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    :goto_72
    return-void
.end method

.method private static varargs opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 360
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 363
    goto :goto_2b

    .line 361
    :catchall_4
    move-exception p0

    .line 362
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "AOD clock: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SecHomeClock"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    :goto_2b
    return-void
.end method

.method private place(Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->clock:Landroid/view/View;

    .line 248
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "stopSpringAnimation"

    invoke-static {v0, v4, v2, v3}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->opt(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 249
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "forceRefresh"

    invoke-static {v0, v4, v2, v3}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 251
    invoke-virtual {v0, v2, v2}, Landroid/view/View;->measure(II)V

    .line 252
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    .line 253
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    .line 254
    const-string v4, "x"

    if-lez v2, :cond_11e

    if-lez v3, :cond_11e

    .line 257
    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    .line 258
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->a:Landroid/content/Context;

    iget v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    iget v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    invoke-static {v0, v5, v6}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->screenFactors(Landroid/content/Context;II)[F

    move-result-object v0

    .line 259
    iget-object v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    int-to-float v6, v6

    aget v7, v0, v1

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    int-to-float v7, v7

    const/4 v8, 0x1

    aget v9, v0, v8

    div-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->project(II)Landroid/graphics/Rect;

    move-result-object v5

    .line 260
    iget-object v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v6, v6, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->scale:F

    aget v7, v0, v1

    mul-float/2addr v6, v7

    iput v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->scale:F

    .line 261
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    aget v7, v0, v1

    mul-float/2addr v6, v7

    .line 262
    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v7, v7, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->gravityX:Ljava/lang/String;

    const-string v9, "Center"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_80

    const/high16 v7, 0x3f000000    # 0.5f

    goto :goto_90

    :cond_80
    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v7, v7, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->gravityX:Ljava/lang/String;

    const-string v9, "End"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8f

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_90

    :cond_8f
    const/4 v7, 0x0

    .line 263
    :goto_90
    iget v9, v5, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    aget v1, v0, v1

    mul-float/2addr v9, v1

    int-to-float v1, v2

    iget v10, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->scale:F

    mul-float/2addr v1, v10

    sub-float/2addr v6, v1

    mul-float/2addr v6, v7

    add-float/2addr v9, v6

    iput v9, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->left:F

    .line 264
    iget v1, v5, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    aget v0, v0, v8

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->top:F

    .line 265
    if-nez p1, :cond_ad

    iget-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->loggedPlacement:Z

    if-nez p1, :cond_11d

    .line 266
    :cond_ad
    iput-boolean v8, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->loggedPlacement:Z

    .line 267
    iget p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->scale:F

    iget v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->left:F

    iget v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->top:F

    .line 268
    invoke-virtual {v5}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->w:I

    iget v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->h:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AOD clock placed: measured "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " at "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (projected rect "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", surface "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 267
    const-string v0, "SecHomeClock"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    :cond_11d
    return-void

    .line 255
    :cond_11e
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AOD clock measured "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static screenFactors(Landroid/content/Context;II)[F
    .registers 7

    .line 334
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 336
    :try_start_5
    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 337
    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 338
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/Point;->set(II)V
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    .line 341
    goto :goto_25

    .line 339
    :catchall_21
    move-exception p0

    .line 340
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    .line 342
    :goto_25
    iget p0, v0, Landroid/graphics/Point;->x:I

    if-lez p0, :cond_2d

    iget p0, v0, Landroid/graphics/Point;->y:I

    if-gtz p0, :cond_30

    .line 343
    :cond_2d
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    .line 346
    :cond_30
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le p0, v1, :cond_3a

    move p0, v2

    goto :goto_3b

    :cond_3a
    move p0, v3

    :goto_3b
    if-le p1, p2, :cond_3f

    move v1, v2

    goto :goto_40

    :cond_3f
    move v1, v3

    :goto_40
    if-eq p0, v1, :cond_49

    .line 347
    iget p0, v0, Landroid/graphics/Point;->y:I

    iget v1, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p0, v1}, Landroid/graphics/Point;->set(II)V

    .line 349
    :cond_49
    int-to-float p0, p1

    iget p1, v0, Landroid/graphics/Point;->x:I

    int-to-float p1, p1

    div-float/2addr p0, p1

    int-to-float p1, p2

    iget p2, v0, Landroid/graphics/Point;->y:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/4 p2, 0x2

    new-array p2, p2, [F

    aput p0, p2, v3

    aput p1, p2, v2

    return-object p2
.end method

.method private stretchable()Z
    .registers 5

    .line 236
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->fontIndex:Ljava/lang/Integer;

    .line 237
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v1, v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->clockType:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_12

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->item:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;

    iget v1, v1, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockItem;->clockType:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_3b

    :cond_12
    if-eqz v0, :cond_3b

    .line 238
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_3c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x320

    if-lt v1, v3, :cond_2a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x325

    if-le v1, v3, :cond_3c

    :cond_2a
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x32c

    if-eq v1, v3, :cond_3c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x32d

    if-ne v0, v1, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v2, 0x0

    .line 237
    :cond_3c
    :goto_3c
    return v2
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;)V
    .registers 9

    .line 274
    const-string v0, "SecHomeClock"

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->failed:Z

    if-eqz v1, :cond_12

    .line 275
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    invoke-virtual {v0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;->a(Landroid/graphics/Canvas;)V

    .line 276
    iget-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    iget-object p1, p1, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;->lastDrawn:Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->lastDrawn:Ljava/lang/String;

    .line 277
    return-void

    .line 279
    :cond_12
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->showing()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 280
    const-string p1, ""

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->lastDrawn:Ljava/lang/String;

    .line 281
    return-void

    .line 284
    :cond_1d
    :try_start_1d
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_45

    .line 285
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AOD clock drawn off the main thread: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    :cond_45
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->text()Ljava/lang/String;

    move-result-object v1

    .line 288
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->builtFor:Ljava/lang/String;

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->config()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5d

    .line 289
    const-string v2, "AOD clock: configuration changed, new view"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->inflate()V

    .line 292
    :cond_5d
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->clock:Landroid/view/View;

    invoke-direct {p0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->applyWeather(Landroid/view/View;)V

    .line 293
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->place(Z)V

    .line 294
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 295
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->zoom()F

    move-result v3

    .line 296
    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-eqz v4, :cond_85

    .line 297
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    invoke-virtual {p1, v3, v3, v4, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 299
    :cond_85
    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->left:F

    iget v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->top:F

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 300
    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->scale:F

    iget v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->scale:F

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 301
    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->clock:Landroid/view/View;

    invoke-virtual {v3, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 302
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 303
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->lastDrawn:Ljava/lang/String;
    :try_end_9d
    .catchall {:try_start_1d .. :try_end_9d} :catchall_9e

    .line 311
    goto :goto_c3

    .line 304
    :catchall_9e
    move-exception v1

    .line 305
    instance-of v2, v1, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v2, :cond_ad

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_ad

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 306
    :cond_ad
    const-string v2, "AOD clock draw failed, plain clock from now on"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->failed:Z

    .line 308
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->release()V

    .line 309
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    invoke-virtual {v0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;->a(Landroid/graphics/Canvas;)V

    .line 310
    iget-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    iget-object p1, p1, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;->lastDrawn:Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->lastDrawn:Ljava/lang/String;

    .line 312
    :goto_c3
    return-void
.end method

.method expected()Ljava/lang/String;
    .registers 2

    .line 101
    iget-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->failed:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->fallback:Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;

    invoke-virtual {v0}, Lcom/samsung/android/wallpaper/live/homeclock/ClockNode;->expected()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_b
    invoke-super {p0}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->expected()Ljava/lang/String;

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method release()V
    .registers 3

    .line 324
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->clock:Landroid/view/View;

    .line 325
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 326
    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 327
    if-eqz v1, :cond_c

    .line 328
    invoke-virtual {v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->release()V

    .line 330
    :cond_c
    return-void
.end method

.method retryWeather(Ljava/lang/String;)V
    .registers 4

    .line 316
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 317
    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    if-eqz v1, :cond_f

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->failed:Z

    if-nez v1, :cond_f

    if-eqz v0, :cond_f

    .line 318
    invoke-virtual {v0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retryWeather(Ljava/lang/String;)V

    .line 320
    :cond_f
    return-void
.end method

.method text()Ljava/lang/String;
    .registers 6

    .line 95
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->host:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 96
    invoke-super {p0}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->text()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->config()Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodClockNode;->weather:Z

    const-string v4, "|"

    if-eqz v3, :cond_26

    if-eqz v0, :cond_26

    iget-object v0, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    :cond_26
    const-string v0, ""

    :goto_28
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
