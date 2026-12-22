.class final Lcom/android/systemui/recents/slim/SlimMedia;
.super Ljava/lang/Object;
.source "SlimMedia.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SlimRecents"


# instance fields
.field art:Landroid/graphics/Bitmap;

.field color:I

.field private final controller:Landroid/media/session/MediaController;

.field final pkg:Ljava/lang/String;

.field track:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/media/session/MediaController;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimMedia;->controller:Landroid/media/session/MediaController;

    .line 35
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimMedia;->pkg:Ljava/lang/String;

    .line 36
    return-void
.end method

.method private static artColor(Landroid/graphics/Bitmap;)I
    .registers 4

    .line 90
    nop

    .line 91
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_10

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 92
    :cond_10
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/16 v2, 0x70

    if-gt v1, v2, :cond_1e

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-le v1, v2, :cond_23

    :cond_1e
    const/4 v1, 0x1

    invoke-static {p0, v2, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 93
    :cond_23
    invoke-static {p0}, Landroid/app/WallpaperColors;->fromBitmap(Landroid/graphics/Bitmap;)Landroid/app/WallpaperColors;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/WallpaperColors;->getPrimaryColor()Landroid/graphics/Color;

    move-result-object p0

    .line 94
    if-eqz p0, :cond_34

    invoke-virtual {p0}, Landroid/graphics/Color;->toArgb()I

    move-result p0
    :try_end_31
    .catchall {:try_start_2 .. :try_end_31} :catchall_35

    const/high16 v0, -0x1000000

    or-int/2addr v0, p0

    :cond_34
    return v0

    .line 95
    :catchall_35
    move-exception p0

    .line 96
    const-string v1, "SlimRecents"

    const-string v2, "album art colour"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    return v0
.end method

.method static playing(Landroid/content/Context;)Lcom/android/systemui/recents/slim/SlimMedia;
    .registers 5

    .line 41
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/session/MediaSessionManager;

    .line 42
    if-nez p0, :cond_c

    return-object v0

    .line 43
    :cond_c
    invoke-virtual {p0, v0}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object p0

    .line 44
    if-nez p0, :cond_13

    return-object v0

    .line 45
    :cond_13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 46
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 47
    if-eqz v2, :cond_17

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_31

    goto :goto_17

    .line 48
    :cond_31
    new-instance p0, Lcom/android/systemui/recents/slim/SlimMedia;

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimMedia;-><init>(Landroid/media/session/MediaController;)V
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_38

    return-object p0

    .line 52
    :cond_37
    goto :goto_40

    .line 50
    :catchall_38
    move-exception p0

    .line 51
    const-string v1, "SlimRecents"

    const-string v2, "media sessions"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    :goto_40
    return-object v0
.end method

.method private static text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 84
    invoke-virtual {p0, p1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 85
    if-eqz p0, :cond_11

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_11

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return-object p0
.end method


# virtual methods
.method readMetadata()Z
    .registers 10

    .line 59
    const-string v1, "SlimRecents"

    :try_start_2
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimMedia;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 60
    if-eqz v0, :cond_5e

    .line 61
    const-string v2, "android.media.metadata.ARTIST"

    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimMedia;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "android.media.metadata.ALBUM"

    .line 62
    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimMedia;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v2, "android.media.metadata.TITLE"

    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimMedia;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "android.media.metadata.DURATION"

    .line 63
    invoke-virtual {v0, v2}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v2, "android.media.metadata.DISPLAY_TITLE"

    .line 64
    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimMedia;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 65
    invoke-static {v0, v8}, Lcom/android/systemui/recents/slim/SlimMedia;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 64
    invoke-static {v2, v8}, Lcom/android/systemui/recents/slim/SlimLogic;->joinTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 61
    invoke-static/range {v3 .. v8}, Lcom/android/systemui/recents/slim/SlimLogic;->trackInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/recents/slim/SlimMedia;->track:Ljava/lang/String;

    .line 66
    const-string v2, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 67
    if-nez v2, :cond_46

    const-string v2, "android.media.metadata.ART"

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 68
    :cond_46
    if-nez v2, :cond_4e

    const-string v2, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 69
    :cond_4e
    if-eqz v2, :cond_5e

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 70
    iput-object v2, p0, Lcom/android/systemui/recents/slim/SlimMedia;->art:Landroid/graphics/Bitmap;

    .line 71
    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimMedia;->artColor(Landroid/graphics/Bitmap;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimMedia;->color:I

    .line 74
    :cond_5e
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimMedia;->pkg:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimMedia;->track:Ljava/lang/String;
    :try_end_62
    .catchall {:try_start_2 .. :try_end_62} :catchall_a9

    const-string v3, ""

    if-eqz v2, :cond_82

    :try_start_66
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimMedia;->track:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_83

    :cond_82
    move-object v2, v3

    .line 75
    :goto_83
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimMedia;->art:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_89

    const-string v3, ", art"

    :cond_89
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "now playing: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a7
    .catchall {:try_start_66 .. :try_end_a7} :catchall_a9

    .line 76
    const/4 v0, 0x1

    return v0

    .line 77
    :catchall_a9
    move-exception v0

    .line 78
    const-string v2, "media sessions"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    const/4 v0, 0x0

    return v0
.end method
