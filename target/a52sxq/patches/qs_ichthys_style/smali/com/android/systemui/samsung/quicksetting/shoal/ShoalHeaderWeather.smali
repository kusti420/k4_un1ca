.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;
.super Landroid/view/View;
.source "ShoalHeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;
    }
.end annotation


# static fields
.field private static final CURRENT_KEY:Ljava/lang/String; = "cityId:current"

.field private static final DATABASE:Ljava/lang/String; = "weather-data"

.field private static final DETAIL_LINE_SP:F = 13.0f

.field private static final DETAIL_SP:F = 11.0f

.field private static final DOCUMENT_ID:Ljava/lang/String; = "publish_weather_data_document_id_1"

.field private static final ICON:F = 24.0f

.field private static final ICONS:[Ljava/lang/String;

.field private static final ICON_GAP:F = 6.0f

.field private static final NAMESPACE:Ljava/lang/String; = "ContextualWeatherData"

.field static final SETTING_ENABLED:Ljava/lang/String; = "ichthys_qs_header_weather"

.field private static final TEMP_LINE_SP:F = 22.0f

.field private static final TEMP_SP:F = 20.0f

.field private static final WEATHER_PKG:Ljava/lang/String; = "com.sec.android.daemonapp"

.field private static sExecutor:Ljava/util/concurrent/Executor;


# instance fields
.field private volatile binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

.field private final density:F

.field private final detailPaint:Landroid/graphics/Paint;

.field private final main:Landroid/os/Handler;

.field private observer:Landroid/app/appsearch/observer/ObserverCallback;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private request:J

.field private session:Landroid/app/appsearch/GlobalSearchSession;

.field private state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

.field private final tempPaint:Landroid/graphics/Paint;

.field private userReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$x9FVTb3ulhBbDWSGjG1uI9FzhsY(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->stop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrequest(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->request:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetuserReceiver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpublish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mread(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Landroid/content/Context;Landroid/app/appsearch/GenericDocument;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->read(Landroid/content/Context;Landroid/app/appsearch/GenericDocument;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrebind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->rebind()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->refresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 31

    .line 61
    const-string v29, "rain_and_sleet"

    const-string v30, "hail"

    const-string v1, "sunny"

    const-string v2, "clear"

    const-string v3, "partly_cloud"

    const-string v4, "partly_cloud_night"

    const-string v5, "cloudy"

    const-string v6, "fog"

    const-string v7, "rain"

    const-string v8, "shower"

    const-string v9, "partly_sunny_with_shower"

    const-string v10, "thunderstorm"

    const-string v11, "partly_sunny_with_thunder"

    const-string v12, "light_snow"

    const-string v13, "partly_sunny_with_flurries"

    const-string v14, "snow"

    const-string v15, "rain_and_snow"

    const-string v16, "ice"

    const-string v17, "hot"

    const-string v18, "cold"

    const-string v19, "wind"

    const-string v20, "rain_and_thunder"

    const-string v21, "heavy_rain"

    const-string v22, "sand_storm"

    const-string v23, "hurricane"

    const-string v24, "mostly_sunny"

    const-string v25, "mostly_clear"

    const-string v26, "mostly_cloudy"

    const-string v27, "mostly_cloudy_night"

    const-string v28, "heavy_snow"

    filled-new-array/range {v1 .. v30}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->ICONS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 5

    .line 110
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 99
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->main:Landroid/os/Handler;

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    .line 111
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 112
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->density:F

    .line 113
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    const/16 p2, 0x258

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 114
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    const/16 p2, 0x190

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 115
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setClickable(Z)V

    .line 116
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setFocusable(Z)V

    .line 117
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setVisibility(I)V

    .line 128
    return-void
.end method

.method private apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V
    .registers 6

    .line 402
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    .line 403
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    const/4 v0, 0x0

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    move p1, v0

    .line 404
    :goto_a
    if-eqz p1, :cond_11

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->description:Ljava/lang/String;

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 405
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eqz p1, :cond_1f

    move v3, v0

    goto :goto_20

    :cond_1f
    move v3, v2

    :goto_20
    if-eq v1, v3, :cond_29

    if-eqz p1, :cond_25

    goto :goto_26

    :cond_25
    move v0, v2

    :goto_26
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setVisibility(I)V

    .line 406
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->requestLayout()V

    .line 407
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->invalidate()V

    .line 408
    return-void
.end method

.method private static baseline(FFLandroid/graphics/Paint;)F
    .registers 4

    .line 460
    invoke-virtual {p2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    .line 461
    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    add-float/2addr p0, p1

    iget p1, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p1, p2

    div-float/2addr p1, v0

    sub-float/2addr p0, p1

    return p0
.end method

.method private dp(F)F
    .registers 3

    .line 135
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private enabled(Landroid/content/Context;)Z
    .registers 4

    .line 231
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "ichthys_qs_header_weather"

    invoke-static {p1, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 232
    if-eqz p1, :cond_19

    const-string v1, "0"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1b

    if-nez p1, :cond_1a

    :cond_19
    const/4 v0, 0x1

    :cond_1a
    return v0

    .line 233
    :catchall_1b
    move-exception p1

    .line 234
    return v0
.end method

.method private static declared-synchronized executor()Ljava/util/concurrent/Executor;
    .registers 2

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    monitor-enter v0

    .line 93
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sExecutor:Ljava/util/concurrent/Executor;

    if-nez v1, :cond_d

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sExecutor:Ljava/util/concurrent/Executor;

    .line 94
    :cond_d
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sExecutor:Ljava/util/concurrent/Executor;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    monitor-exit v0

    return-object v1

    .line 92
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private icon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .registers 9

    .line 380
    const-string v0, "com.sec.android.daemonapp"

    const/4 v1, 0x0

    if-ltz p2, :cond_5e

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->ICONS:[Ljava/lang/String;

    array-length v2, v2

    if-lt p2, v2, :cond_b

    goto :goto_5e

    .line 382
    :cond_b
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    .line 383
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 384
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->ICONS:[Ljava/lang/String;

    aget-object v3, v3, p2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "weather_ic_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {v2, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 385
    if-eqz v0, :cond_3c

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_3d

    :cond_3c
    move-object p1, v1

    .line 386
    :goto_3d
    if-eqz p1, :cond_43

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_43
    .catchall {:try_start_c .. :try_end_43} :catchall_44

    :cond_43
    return-object v1

    .line 387
    :catchall_44
    move-exception p1

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "weather: icon "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ShoalQs"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    return-object v1

    .line 380
    :cond_5e
    :goto_5e
    return-object v1
.end method

.method static launchIntent(Landroid/content/Context;)Landroid/content/Intent;
    .registers 3

    .line 139
    const-string v0, "com.sec.android.daemonapp"

    .line 141
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    .line 144
    goto :goto_d

    .line 142
    :catchall_b
    move-exception p0

    .line 143
    const/4 p0, 0x0

    .line 145
    :goto_d
    if-nez p0, :cond_1c

    .line 147
    new-instance p0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.sec.android.daemonapp.app.MainActivity"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 149
    :cond_1c
    const/high16 v0, 0x10000000

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static number(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 374
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyDoubleArray(Ljava/lang/String;)[D

    move-result-object p0

    .line 375
    if-eqz p0, :cond_1d

    array-length p1, p0

    if-lez p1, :cond_1d

    const/4 p1, 0x0

    aget-wide v0, p0, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1d

    aget-wide p0, p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    goto :goto_1e

    :cond_1d
    const/4 p0, 0x0

    :goto_1e
    return-object p0
.end method

.method private publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V
    .registers 5

    .line 394
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 397
    return-void
.end method

.method private read(Landroid/content/Context;Landroid/app/appsearch/GenericDocument;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;
    .registers 15

    .line 339
    const-string v0, "\u00b0"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "weathers"

    invoke-virtual {p2, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;

    move-result-object v2

    .line 340
    if-eqz v2, :cond_f8

    array-length v3, v2

    if-nez v3, :cond_10

    goto/16 :goto_f8

    .line 341
    :cond_10
    const-string v3, "settings"

    invoke-virtual {p2, v3}, Landroid/app/appsearch/GenericDocument;->getPropertyDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;

    move-result-object p2

    .line 342
    if-eqz p2, :cond_1f

    const-string v3, "favoriteKey"

    invoke-virtual {p2, v3}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_20

    :cond_1f
    move-object p2, v1

    .line 343
    :goto_20
    nop

    .line 344
    array-length v3, v2

    const/4 v4, 0x0

    move-object v6, v1

    move-object v7, v6

    move-object v8, v7

    move v5, v4

    :goto_27
    if-ge v5, v3, :cond_56

    aget-object v9, v2, v5

    .line 345
    if-eqz v9, :cond_34

    const-string v10, "forecast"

    invoke-virtual {v9, v10}, Landroid/app/appsearch/GenericDocument;->getPropertyDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;

    move-result-object v9

    goto :goto_35

    :cond_34
    move-object v9, v1

    .line 346
    :goto_35
    if-nez v9, :cond_38

    goto :goto_53

    .line 347
    :cond_38
    if-nez v8, :cond_3b

    move-object v8, v9

    .line 348
    :cond_3b
    const-string v10, "key"

    invoke-virtual {v9, v10}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 349
    const-string v11, "cityId:current"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4a

    move-object v6, v9

    .line 350
    :cond_4a
    if-eqz p2, :cond_53

    invoke-virtual {p2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_53

    move-object v7, v9

    .line 344
    :cond_53
    :goto_53
    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    .line 352
    :cond_56
    if-nez v6, :cond_5d

    if-eqz v7, :cond_5c

    move-object v6, v7

    goto :goto_5d

    :cond_5c
    move-object v6, v8

    .line 353
    :cond_5d
    :goto_5d
    if-nez v6, :cond_60

    return-object v1

    .line 354
    :cond_60
    const-string p2, "currentTemp"

    invoke-static {v6, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->number(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 355
    if-nez p2, :cond_69

    return-object v1

    .line 356
    :cond_69
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 357
    const-string v2, "highTemp"

    invoke-static {v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->number(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "lowTemp"

    invoke-static {v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->number(Landroid/app/appsearch/GenericDocument;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 358
    const-string v5, "weatherText"

    invoke-virtual {v6, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 359
    if-eqz v2, :cond_ac

    if-eqz v3, :cond_ac

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "\u00b0 / "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b5

    .line 360
    :cond_ac
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b4

    move-object v0, v5

    goto :goto_b5

    :cond_b4
    move-object v0, v1

    .line 361
    :goto_b5
    const-string v2, "name"

    invoke-virtual {v6, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 362
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c7

    const-string v2, "location"

    invoke-virtual {v6, v2}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 363
    :cond_c7
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 364
    filled-new-array {v2, v5, p2}, [Ljava/lang/String;

    move-result-object v2

    :goto_d0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_e1

    aget-object v5, v2, v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_de

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_de
    add-int/lit8 v4, v4, 0x1

    goto :goto_d0

    .line 365
    :cond_e1
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    const-string v4, "iconNum"

    invoke-virtual {v6, v4}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {p0, p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->icon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const-string v4, ", "

    .line 366
    invoke-static {v4, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p2, p1, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f7
    .catchall {:try_start_3 .. :try_end_f7} :catchall_f9

    .line 365
    return-object v2

    .line 340
    :cond_f8
    :goto_f8
    return-object v1

    .line 367
    :catchall_f9
    move-exception p1

    .line 368
    const-string p2, "ShoalQs"

    const-string v0, "weather: document"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 369
    return-object v1
.end method

.method private rebind()V
    .registers 7

    .line 204
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    .line 205
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    .line 206
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 207
    const-string v1, "ShoalQs"

    if-eqz v0, :cond_28

    .line 208
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->executor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 210
    :try_start_18
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_22

    .line 213
    goto :goto_28

    .line 211
    :catchall_22
    move-exception v0

    .line 212
    const-string v2, "weather: unregister setting"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 215
    :cond_28
    :goto_28
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_2d

    return-void

    .line 216
    :cond_2d
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    .line 217
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->userContext(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Landroid/content/Context;

    move-result-object v2

    .line 218
    if-nez v2, :cond_40

    return-void

    .line 219
    :cond_40
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    invoke-direct {v3, p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Landroid/content/Context;)V

    .line 220
    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    .line 222
    :try_start_47
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "ichthys_qs_header_weather"

    invoke-static {v4}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_55
    .catchall {:try_start_47 .. :try_end_55} :catchall_56

    .line 225
    goto :goto_5c

    .line 223
    :catchall_56
    move-exception v0

    .line 224
    const-string v4, "weather: observe setting"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    :goto_5c
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->executor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 227
    :cond_6e
    return-void
.end method

.method private refresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 10

    .line 308
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    .line 309
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-ne v1, p1, :cond_46

    if-nez v0, :cond_9

    goto :goto_46

    .line 310
    :cond_9
    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->request:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->request:J

    .line 312
    :try_start_10
    new-instance v3, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    const-string v4, "ContextualWeatherData"

    invoke-direct {v3, v4}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    const-string v4, "publish_weather_data_document_id_1"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addIds([Ljava/lang/String;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v3

    .line 313
    move-wide v4, v1

    const-string v1, "com.sec.android.daemonapp"

    const-string v2, "weather-data"

    move-wide v5, v4

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->executor()Ljava/util/concurrent/Executor;

    move-result-object v4

    move-wide v6, v5

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;

    invoke-direct {v5, p0, p1, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;J)V

    invoke-virtual/range {v0 .. v5}, Landroid/app/appsearch/GlobalSearchSession;->getByDocumentId(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V
    :try_end_38
    .catchall {:try_start_10 .. :try_end_38} :catchall_39

    .line 333
    goto :goto_45

    .line 329
    :catchall_39
    move-exception v0

    .line 331
    const-string v1, "ShoalQs"

    const-string v2, "weather: read"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 332
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 334
    :goto_45
    return-void

    .line 309
    :cond_46
    :goto_46
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 131
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private start(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 6

    .line 240
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-eq v0, p1, :cond_5

    return-void

    .line 242
    :cond_5
    const/4 v0, 0x0

    :try_start_6
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    const-class v2, Landroid/app/appsearch/AppSearchManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/appsearch/AppSearchManager;

    .line 243
    if-nez v1, :cond_16

    .line 244
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 245
    return-void

    .line 247
    :cond_16
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->executor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/appsearch/AppSearchManager;->createGlobalSearchSession(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_23

    .line 286
    goto :goto_2e

    .line 283
    :catchall_23
    move-exception v1

    .line 284
    const-string v2, "ShoalQs"

    const-string v3, "weather: start"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 287
    :goto_2e
    return-void
.end method

.method private stop()V
    .registers 6

    .line 291
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    .line 292
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    .line 294
    const-string v2, "ShoalQs"

    if-eqz v0, :cond_1c

    :try_start_9
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    if-eqz v3, :cond_1c

    const-string v3, "com.sec.android.daemonapp"

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    invoke-virtual {v0, v3, v4}, Landroid/app/appsearch/GlobalSearchSession;->unregisterObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverCallback;)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_15

    goto :goto_1c

    .line 295
    :catchall_15
    move-exception v3

    .line 296
    const-string v4, "weather: unregister"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1d

    .line 297
    :cond_1c
    :goto_1c
    nop

    .line 298
    :goto_1d
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 300
    if-eqz v0, :cond_2c

    :try_start_21
    invoke-virtual {v0}, Landroid/app/appsearch/GlobalSearchSession;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_2c

    .line 301
    :catchall_25
    move-exception v0

    .line 302
    const-string v1, "weather: close"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2d

    .line 303
    :cond_2c
    :goto_2c
    nop

    .line 304
    :goto_2d
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Landroid/view/View;)V
    .registers 4

    .line 119
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    .line 120
    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->current()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 121
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openWeather(Landroid/content/Context;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    .line 125
    :cond_1d
    goto :goto_26

    .line 123
    :catchall_1e
    move-exception p1

    .line 124
    const-string v0, "ShoalQs"

    const-string v1, "weather: tap"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    :goto_26
    return-void
.end method

.method synthetic lambda$publish$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V
    .registers 4

    .line 395
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-ne v0, p1, :cond_17

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->current()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    const/4 p2, 0x0

    :goto_14
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 396
    :cond_17
    return-void
.end method

.method synthetic lambda$rebind$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 2

    .line 226
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->start(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    return-void
.end method

.method synthetic lambda$start$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Landroid/app/appsearch/AppSearchResult;)V
    .registers 9

    .line 248
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "ShoalQs"

    if-eqz v0, :cond_5c

    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_10

    goto :goto_5c

    .line 253
    :cond_10
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->binding:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-ne v0, p1, :cond_4b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    if-eqz v0, :cond_19

    goto :goto_4b

    .line 262
    :cond_19
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/appsearch/GlobalSearchSession;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    .line 264
    :try_start_21
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 275
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->session:Landroid/app/appsearch/GlobalSearchSession;

    const-string v0, "com.sec.android.daemonapp"

    new-instance v3, Landroid/app/appsearch/observer/ObserverSpec$Builder;

    invoke-direct {v3}, Landroid/app/appsearch/observer/ObserverSpec$Builder;-><init>()V

    invoke-virtual {v3}, Landroid/app/appsearch/observer/ObserverSpec$Builder;->build()Landroid/app/appsearch/observer/ObserverSpec;

    move-result-object v3

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->executor()Ljava/util/concurrent/Executor;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    invoke-virtual {p2, v0, v3, v4, v5}, Landroid/app/appsearch/GlobalSearchSession;->registerObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;Ljava/util/concurrent/Executor;Landroid/app/appsearch/observer/ObserverCallback;)V
    :try_end_3e
    .catchall {:try_start_21 .. :try_end_3e} :catchall_3f

    .line 280
    goto :goto_47

    .line 277
    :catchall_3f
    move-exception p2

    .line 278
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 279
    const-string v0, "weather: no observer (read on open only)"

    invoke-static {v2, v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 281
    :goto_47
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->refresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    .line 282
    return-void

    .line 256
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/appsearch/GlobalSearchSession;

    invoke-virtual {p1}, Landroid/app/appsearch/GlobalSearchSession;->close()V
    :try_end_54
    .catchall {:try_start_4b .. :try_end_54} :catchall_55

    .line 259
    goto :goto_5b

    .line 257
    :catchall_55
    move-exception p1

    .line 258
    const-string p2, "weather: close late session"

    invoke-static {v2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    :goto_5b
    return-void

    .line 249
    :cond_5c
    :goto_5c
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "weather: no search session: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 251
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 428
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    .line 429
    if-nez v0, :cond_5

    return-void

    .line 431
    :cond_5
    :try_start_5
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 432
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getLayoutDirection()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_12

    goto :goto_13

    :cond_12
    move v4, v3

    .line 433
    :goto_13
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getHeight()I

    move-result v5

    .line 434
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    const/high16 v7, 0x41c00000    # 24.0f

    const/4 v8, 0x0

    if-eqz v6, :cond_2e

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v6

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v9

    add-float/2addr v6, v9

    goto :goto_2f

    :cond_2e
    move v6, v8

    .line 435
    :goto_2f
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v9, :cond_57

    .line 436
    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 437
    if-eqz v4, :cond_3f

    sub-int v3, v2, v7

    :cond_3f
    sub-int v9, v5, v7

    div-int/lit8 v9, v9, 0x2

    .line 438
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    add-int v11, v3, v7

    add-int/2addr v7, v9

    invoke-virtual {v10, v3, v9, v11, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 439
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    iget v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerText:I

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 440
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 442
    :cond_57
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v7

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    const/high16 v10, 0x41500000    # 13.0f

    if-eqz v9, :cond_67

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v8

    :cond_67
    add-float/2addr v7, v8

    .line 443
    int-to-float v5, v5

    sub-float/2addr v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    .line 444
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    iget v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerText:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 445
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerMuted:I

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 446
    if-eqz v4, :cond_89

    int-to-float v1, v2

    sub-float/2addr v1, v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->temperature:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    sub-float/2addr v1, v7

    goto :goto_8a

    :cond_89
    move v1, v6

    .line 447
    :goto_8a
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->temperature:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v8

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    invoke-static {v5, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->baseline(FFLandroid/graphics/Paint;)F

    move-result v8

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v1, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 448
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    if-eqz v1, :cond_c3

    .line 449
    if-eqz v4, :cond_ad

    int-to-float v1, v2

    sub-float/2addr v1, v6

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v6, v1, v2

    .line 450
    :cond_ad
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v1

    add-float/2addr v5, v1

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    invoke-static {v5, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->baseline(FFLandroid/graphics/Paint;)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_c3
    .catchall {:try_start_5 .. :try_end_c3} :catchall_c4

    .line 455
    :cond_c3
    goto :goto_cc

    .line 453
    :catchall_c4
    move-exception p1

    .line 454
    const-string v0, "ShoalQs"

    const-string v1, "weather: draw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 456
    :goto_cc
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    .line 412
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->state:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    .line 413
    if-nez v0, :cond_9

    .line 414
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setMeasuredDimension(II)V

    .line 415
    return-void

    .line 417
    :cond_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 418
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 419
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->tempPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->temperature:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 420
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->detailPaint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    goto :goto_36

    :cond_35
    move v2, v3

    .line 419
    :goto_36
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 421
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    const/high16 v4, 0x41c00000    # 24.0f

    if-eqz v2, :cond_4c

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v5

    add-float/2addr v2, v5

    goto :goto_4d

    :cond_4c
    move v2, v3

    :goto_4d
    add-float/2addr v2, v1

    .line 422
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_57

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->dp(F)F

    move-result v1

    goto :goto_58

    :cond_57
    move v1, v3

    :goto_58
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v4

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    if-eqz v0, :cond_68

    const/high16 v0, 0x41500000    # 13.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->sp(F)F

    move-result v3

    :cond_68
    add-float/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 423
    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->resolveSize(II)I

    move-result p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setMeasuredDimension(II)V

    .line 424
    return-void
.end method

.method setWatching(Z)V
    .registers 7

    .line 176
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    if-ne p1, v0, :cond_a

    return-void

    .line 177
    :cond_a
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    if-eqz p1, :cond_31

    .line 178
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 184
    :try_start_16
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.USER_SWITCHED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x4

    invoke-virtual {p1, v2, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_28

    .line 190
    goto :goto_43

    .line 186
    :catchall_28
    move-exception p1

    .line 187
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 188
    const-string v1, "weather: user receiver"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    return-void

    .line 192
    :cond_31
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 193
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 195
    :try_start_35
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3c
    .catchall {:try_start_35 .. :try_end_3c} :catchall_3d

    .line 198
    goto :goto_43

    .line 196
    :catchall_3d
    move-exception p1

    .line 197
    const-string v1, "weather: unregister user receiver"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    :goto_43
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->rebind()V

    .line 201
    return-void
.end method
