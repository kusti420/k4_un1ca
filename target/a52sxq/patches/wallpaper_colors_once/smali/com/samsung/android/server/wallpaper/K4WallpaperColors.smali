.class public final Lcom/samsung/android/server/wallpaper/K4WallpaperColors;
.super Ljava/lang/Object;
.source "K4WallpaperColors.java"


# static fields
.field private static final MAX:I = 0x8

.field private static final TAG:Ljava/lang/String; = "K4WallpaperColors"

.field private static final sCall:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/samsung/android/server/wallpaper/K4WallpaperColors;",
            ">;"
        }
    .end annotation
.end field

.field private static final sKept:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/server/wallpaper/K4WallpaperColors;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private colors:Landroid/app/SemWallpaperColors;

.field private config:Landroid/content/res/Configuration;

.field private density:F

.field private digest:[B

.field private height:I

.field private homeAreas:Ljava/lang/String;

.field private lockAreas:Ljava/lang/String;

.field private rotation:I

.field private user:I

.field private which:I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    .line 30
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin()V
    .registers 1

    .line 40
    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 41
    return-void
.end method

.method public static decode(Ljava/io/FileDescriptor;Landroid/content/Context;III)Landroid/graphics/Bitmap;
    .registers 7

    .line 47
    const-string v0, "K4WallpaperColors"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->read(Ljava/io/FileDescriptor;)[B

    move-result-object p0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_7} :catch_49

    .line 51
    nop

    .line 52
    nop

    .line 54
    :try_start_9
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->inputs([BLandroid/content/Context;III)Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_e

    .line 57
    goto :goto_15

    .line 55
    :catch_e
    move-exception p1

    .line 56
    const-string p2, "no key, analysing"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p1, v1

    .line 58
    :goto_15
    if-eqz p1, :cond_39

    .line 59
    invoke-static {p1}, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->find(Lcom/samsung/android/server/wallpaper/K4WallpaperColors;)Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    move-result-object p2

    .line 60
    if-eqz p2, :cond_39

    .line 61
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "same picture and areas, colours kept: which="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    sget-object p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, p2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 63
    return-object v1

    .line 66
    :cond_39
    const/4 p2, 0x0

    array-length p3, p0

    invoke-static {p0, p2, p3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 67
    if-eqz p0, :cond_48

    if-eqz p1, :cond_48

    sget-object p2, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {p2, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 68
    :cond_48
    return-object p0

    .line 48
    :catch_49
    move-exception p0

    .line 49
    const-string p1, "picture not read"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    return-object v1
.end method

.method private static find(Lcom/samsung/android/server/wallpaper/K4WallpaperColors;)Lcom/samsung/android/server/wallpaper/K4WallpaperColors;
    .registers 5

    .line 90
    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    monitor-enter v0

    .line 91
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_b
    if-ltz v1, :cond_2a

    .line 92
    sget-object v2, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    .line 93
    invoke-direct {v2, p0}, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->same(Lcom/samsung/android/server/wallpaper/K4WallpaperColors;)Z

    move-result v3

    if-eqz v3, :cond_27

    .line 94
    sget-object p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 95
    sget-object p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    monitor-exit v0

    return-object v2

    .line 91
    :cond_27
    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    .line 99
    :cond_2a
    monitor-exit v0

    .line 100
    const/4 p0, 0x0

    return-object p0

    .line 99
    :catchall_2d
    move-exception p0

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method public static hit()Landroid/app/SemWallpaperColors;
    .registers 2

    .line 72
    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    .line 73
    if-eqz v0, :cond_17

    iget-object v1, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->colors:Landroid/app/SemWallpaperColors;

    if-nez v1, :cond_f

    goto :goto_17

    .line 74
    :cond_f
    sget-object v1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 75
    iget-object v0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->colors:Landroid/app/SemWallpaperColors;

    return-object v0

    .line 73
    :cond_17
    :goto_17
    const/4 v0, 0x0

    return-object v0
.end method

.method private static inputs([BLandroid/content/Context;III)Lcom/samsung/android/server/wallpaper/K4WallpaperColors;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    new-instance v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    invoke-direct {v0}, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;-><init>()V

    .line 116
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    iput-object p0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->digest:[B

    .line 117
    iput p2, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->user:I

    .line 118
    iput p3, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->which:I

    .line 119
    iput p4, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->rotation:I

    .line 120
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 121
    const-string p3, "custom_wallpaper_color_areas_lock"

    invoke-static {p0, p3, p2}, Landroid/provider/Settings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->lockAreas:Ljava/lang/String;

    .line 122
    const-string p3, "custom_wallpaper_color_areas_home"

    invoke-static {p0, p3, p2}, Landroid/provider/Settings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->homeAreas:Ljava/lang/String;

    .line 123
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 124
    iget p2, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p2, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->width:I

    .line 125
    iget p2, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p2, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->height:I

    .line 126
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    iput p0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->density:F

    .line 127
    new-instance p0, Landroid/content/res/Configuration;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object p0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->config:Landroid/content/res/Configuration;

    .line 128
    return-object v0
.end method

.method public static keep(Landroid/app/SemWallpaperColors;)V
    .registers 3

    .line 79
    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;

    .line 80
    sget-object v1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sCall:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 81
    if-eqz v0, :cond_31

    if-nez p0, :cond_12

    goto :goto_31

    .line 82
    :cond_12
    iput-object p0, v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->colors:Landroid/app/SemWallpaperColors;

    .line 83
    sget-object p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    monitor-enter p0

    .line 84
    :try_start_17
    sget-object v1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_2c

    sget-object v0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->sKept:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 86
    :cond_2c
    monitor-exit p0

    .line 87
    return-void

    .line 86
    :catchall_2e
    move-exception v0

    monitor-exit p0
    :try_end_30
    .catchall {:try_start_17 .. :try_end_30} :catchall_2e

    throw v0

    .line 81
    :cond_31
    :goto_31
    return-void
.end method

.method private static read(Ljava/io/FileDescriptor;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 106
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    const/high16 v1, 0x100000

    invoke-direct {p0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 107
    const/high16 v1, 0x10000

    new-array v2, v1, [B

    .line 109
    :goto_10
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_1b

    invoke-virtual {p0, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_10

    .line 110
    :cond_1b
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private same(Lcom/samsung/android/server/wallpaper/K4WallpaperColors;)Z
    .registers 4

    .line 132
    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->user:I

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->user:I

    if-ne v0, v1, :cond_60

    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->which:I

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->which:I

    if-ne v0, v1, :cond_60

    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->rotation:I

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->rotation:I

    if-ne v0, v1, :cond_60

    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->width:I

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->width:I

    if-ne v0, v1, :cond_60

    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->height:I

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->height:I

    if-ne v0, v1, :cond_60

    iget v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->density:F

    iget v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->density:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_60

    iget-object v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->digest:[B

    iget-object v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->digest:[B

    .line 134
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->lockAreas:Ljava/lang/String;

    .line 135
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->lockAreas:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->homeAreas:Ljava/lang/String;

    .line 136
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->homeAreas:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->config:Landroid/content/res/Configuration;

    iget-object p1, p1, Lcom/samsung/android/server/wallpaper/K4WallpaperColors;->config:Landroid/content/res/Configuration;

    .line 137
    invoke-virtual {v0, p1}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_60

    const/4 p1, 0x1

    goto :goto_61

    :cond_60
    const/4 p1, 0x0

    .line 132
    :goto_61
    return p1
.end method
