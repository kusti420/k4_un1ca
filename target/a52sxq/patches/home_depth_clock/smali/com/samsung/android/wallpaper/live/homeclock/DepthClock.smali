.class abstract Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;
.super Li3/j;
.source "DepthClock.java"


# instance fields
.field private displayedMinute:J

.field private displayedText:Ljava/lang/String;

.field private format24:Z

.field private formatLocale:Ljava/util/Locale;

.field private formatZone:Ljava/util/TimeZone;

.field private formatter:Ljava/text/SimpleDateFormat;

.field final gated:Z

.field volatile lastDrawn:Ljava/lang/String;

.field private final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lh3/a;",
            ">;"
        }
    .end annotation
.end field

.field final scaleRef:Li3/c;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Li3/c;Lh3/a;Z)V
    .registers 6

    .line 30
    invoke-direct {p0, p1, p2}, Li3/j;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 27
    const-string p1, ""

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->lastDrawn:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->scaleRef:Li3/c;

    .line 32
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->owner:Ljava/lang/ref/WeakReference;

    .line 33
    iput-boolean p5, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->gated:Z

    .line 34
    return-void
.end method

.method static luminance(Landroid/graphics/Bitmap;IIII)F
    .registers 15

    .line 115
    const/high16 v0, -0x40800000    # -1.0f

    if-eqz p0, :cond_81

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_81

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_14

    goto/16 :goto_81

    .line 118
    :cond_14
    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 119
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 120
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 121
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 122
    if-le p3, p1, :cond_80

    if-gt p4, p2, :cond_36

    goto :goto_80

    .line 125
    :cond_36
    nop

    .line 126
    nop

    .line 127
    const/4 v0, 0x0

    move v2, v1

    move v3, v2

    :goto_3b
    const/16 v4, 0x8

    if-ge v2, v4, :cond_7d

    .line 128
    sub-int v4, p4, p2

    mul-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x7

    add-int/2addr v4, p2

    .line 129
    move v5, v1

    :goto_46
    const/16 v6, 0x18

    if-ge v5, v6, :cond_7a

    .line 130
    sub-int v6, p3, p1

    mul-int/2addr v6, v5

    div-int/lit8 v6, v6, 0x17

    add-int/2addr v6, p1

    invoke-virtual {p0, v6, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 131
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v7

    int-to-float v7, v7

    const v8, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v7, v8

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v8

    int-to-float v8, v8

    const v9, 0x3f371759    # 0.7152f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    int-to-float v6, v6

    const v8, 0x3d93dd98    # 0.0722f

    mul-float/2addr v6, v8

    add-float/2addr v7, v6

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v7, v6

    add-float/2addr v0, v7

    .line 132
    add-int/lit8 v3, v3, 0x1

    .line 129
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 127
    :cond_7a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    .line 135
    :cond_7d
    int-to-float p0, v3

    div-float/2addr v0, p0

    return v0

    .line 123
    :cond_80
    :goto_80
    return v0

    .line 116
    :cond_81
    :goto_81
    return v0
.end method

.method static meanColor(Landroid/graphics/Bitmap;IIII)I
    .registers 22

    .line 140
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_98

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_98

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v2, v3, :cond_17

    move/from16 v16, v1

    goto/16 :goto_9a

    .line 143
    :cond_17
    move/from16 v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 144
    move/from16 v3, p2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 145
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move/from16 v5, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 146
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    move/from16 v6, p4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 147
    if-le v4, v2, :cond_95

    if-gt v5, v3, :cond_42

    move/from16 v16, v1

    goto :goto_97

    .line 150
    :cond_42
    nop

    .line 151
    nop

    .line 152
    const-wide/16 v6, 0x0

    move v12, v1

    move v13, v12

    move-wide v8, v6

    move-wide v10, v8

    :goto_4a
    const/16 v14, 0x8

    if-ge v12, v14, :cond_89

    .line 153
    sub-int v14, v5, v3

    mul-int/2addr v14, v12

    div-int/lit8 v14, v14, 0x7

    add-int/2addr v14, v3

    .line 154
    move v15, v1

    :goto_55
    move/from16 v16, v1

    const/16 v1, 0x18

    if-ge v15, v1, :cond_82

    .line 155
    sub-int v1, v4, v2

    mul-int/2addr v1, v15

    div-int/lit8 v1, v1, 0x17

    add-int/2addr v1, v2

    invoke-virtual {v0, v1, v14}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v1

    .line 156
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    move/from16 p1, v1

    int-to-long v0, v0

    add-long/2addr v6, v0

    .line 157
    invoke-static/range {p1 .. p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v8, v0

    .line 158
    invoke-static/range {p1 .. p1}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v10, v0

    .line 159
    add-int/lit8 v13, v13, 0x1

    .line 154
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v16

    goto :goto_55

    .line 152
    :cond_82
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v16

    goto :goto_4a

    .line 162
    :cond_89
    int-to-long v0, v13

    div-long/2addr v6, v0

    long-to-int v2, v6

    div-long/2addr v8, v0

    long-to-int v3, v8

    div-long/2addr v10, v0

    long-to-int v0, v10

    invoke-static {v2, v3, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    return v0

    .line 147
    :cond_95
    move/from16 v16, v1

    .line 148
    :goto_97
    return v16

    .line 140
    :cond_98
    move/from16 v16, v1

    .line 141
    :goto_9a
    return v16
.end method


# virtual methods
.method expected()Ljava/lang/String;
    .registers 2

    .line 96
    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->showing()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_b
    const-string v0, ""

    :goto_d
    return-object v0
.end method

.method release()V
    .registers 1

    .line 105
    return-void
.end method

.method retryWeather(Ljava/lang/String;)V
    .registers 2

    .line 101
    return-void
.end method

.method showing()Z
    .registers 5

    .line 79
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/a;

    .line 80
    if-nez v1, :cond_d

    const/4 v1, 0x0

    goto :goto_11

    :cond_d
    invoke-static {v1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->engineOf(Lh3/a;)Lf3/a;

    move-result-object v1

    .line 81
    :goto_11
    iget-boolean v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->gated:Z

    const/4 v3, 0x0

    if-nez v2, :cond_29

    .line 82
    if-eqz v1, :cond_28

    invoke-virtual {v1}, Lf3/a;->getWhich()I

    move-result v2

    and-int/lit8 v2, v2, 0x3

    if-ne v2, v0, :cond_27

    invoke-virtual {v1}, Lf3/a;->isPreview()Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_28

    :cond_27
    move v0, v3

    :cond_28
    :goto_28
    return v0

    .line 84
    :cond_29
    sget-boolean v2, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    if-nez v2, :cond_56

    if-eqz v1, :cond_56

    invoke-virtual {v1}, Lf3/a;->isPreview()Z

    move-result v2

    if-nez v2, :cond_56

    invoke-virtual {v1}, Lf3/a;->getWhich()I

    move-result v2

    and-int/2addr v2, v0

    if-nez v2, :cond_3d

    goto :goto_56

    .line 87
    :cond_3d
    invoke-virtual {v1}, Lf3/a;->getDisplayState()LB2/a;

    move-result-object v1

    .line 88
    instance-of v2, v1, Ljava/lang/Enum;

    if-eqz v2, :cond_54

    const-string v2, "ON"

    check-cast v1, Ljava/lang/Enum;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_57

    if-eqz v1, :cond_54

    goto :goto_55

    :cond_54
    move v0, v3

    :goto_55
    return v0

    .line 85
    :cond_56
    :goto_56
    return v3

    .line 89
    :catchall_57
    move-exception v1

    .line 90
    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->gated:Z

    xor-int/2addr v0, v1

    return v0
.end method

.method declared-synchronized text()Ljava/lang/String;
    .registers 10

    monitor-enter p0

    .line 45
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    .line 46
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 47
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 49
    invoke-virtual {v2, v3, v4}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v5, v3

    const-wide/32 v7, 0xea60

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v5

    .line 50
    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatter:Ljava/text/SimpleDateFormat;

    if-eqz v7, :cond_38

    iget-boolean v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->format24:Z

    if-ne v7, v0, :cond_38

    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatLocale:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_38

    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatZone:Ljava/util/TimeZone;

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_54

    .line 51
    :cond_38
    new-instance v7, Ljava/text/SimpleDateFormat;

    if-eqz v0, :cond_3f

    const-string v8, "HH:mm"

    goto :goto_41

    :cond_3f
    const-string v8, "h:mm"

    :goto_41
    invoke-direct {v7, v8, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatter:Ljava/text/SimpleDateFormat;

    .line 52
    iget-object v7, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatter:Ljava/text/SimpleDateFormat;

    invoke-virtual {v7, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 53
    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->format24:Z

    .line 54
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatLocale:Ljava/util/Locale;

    .line 55
    iput-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatZone:Ljava/util/TimeZone;

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedText:Ljava/lang/String;

    .line 58
    :cond_54
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedText:Ljava/lang/String;

    if-eqz v0, :cond_5e

    iget-wide v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedMinute:J

    cmp-long v0, v5, v0

    if-eqz v0, :cond_6d

    .line 59
    :cond_5e
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->formatter:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedText:Ljava/lang/String;

    .line 60
    iput-wide v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedMinute:J

    .line 62
    :cond_6d
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->displayedText:Ljava/lang/String;
    :try_end_6f
    .catchall {:try_start_1 .. :try_end_6f} :catchall_71

    monitor-exit p0

    return-object v0

    .line 44
    :catchall_71
    move-exception v0

    :try_start_72
    monitor-exit p0
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    throw v0
.end method

.method zoom()F
    .registers 4

    .line 109
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->scaleRef:Li3/c;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->scaleRef:Li3/c;

    iget v0, v0, Li3/c;->e:F

    goto :goto_c

    :cond_b
    move v0, v1

    .line 110
    :goto_c
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-lez v2, :cond_12

    move v1, v0

    :cond_12
    return v1
.end method
