.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
.super Landroid/view/ViewGroup;
.source "ShoalHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Restylable;
    }
.end annotation


# static fields
.field private static final ACTIVITY_STARTER:Ljava/lang/String; = "com.android.systemui.plugins.ActivityStarter"

.field private static final ACTIVITY_STARTER_CALLBACK:Ljava/lang/String; = "com.android.systemui.plugins.ActivityStarter$Callback"

.field private static final CLOCK_SP:F = 30.0f

.field private static final CLOCK_TRACKING_SP:F = -0.5f

.field private static final DATE_PATTERN:Ljava/lang/String; = "EEE, d MMMM"

.field private static final DATE_SP:F = 13.0f

.field private static final INTERNAL_RINGER_CHANGED:Ljava/lang/String; = "android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION"

.field private static final PAD_BOTTOM:F = 8.0f

.field private static final PAD_TOP:F = 10.0f

.field private static final PILL_DROP:F = 24.0f

.field private static final PILL_HEIGHT:F = 24.0f

.field private static final PILL_ICON:F = 15.0f

.field private static final PILL_SEGMENT:F = 34.0f

.field private static final SECONDS_SP:F = 18.0f

.field private static final SUI:Ljava/lang/String; = "com.android.systemui."

.field private static final WEATHER_END:F = 6.0f


# instance fields
.field private final audio:Landroid/media/AudioManager;

.field private clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

.field private clockH:F

.field private final clockPaint:Landroid/graphics/Paint;

.field private final clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

.field private final clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

.field private clockW:F

.field private final collapsed:Z

.field private dateH:F

.field private final datePaint:Landroid/graphics/Paint;

.field private final density:F

.field private final main:Landroid/os/Handler;

.field private final padBottom:F

.field private final padTop:F

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private receiversOn:Z

.field private final ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

.field private secondLabels:[Ljava/lang/String;

.field private secondsLocale:Ljava/util/Locale;

.field private final secondsPaint:Landroid/graphics/Paint;

.field private secondsUse24:Z

.field private secondsW:F

.field private shownNow:Z

.field private textBlockH:F

.field private textWidth:F

.field private final tick:Ljava/lang/Runnable;

.field private ticking:Z

.field private final weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;


# direct methods
.method public static synthetic $r8$lambda$KWMLdtkI7pshcuLX29FkYQWlMkg(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    return-void
.end method

.method public static synthetic $r8$lambda$O-TwXB2uXUGtbv4qwVw2nLrrUGA(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openClock()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->audio:Landroid/media/AudioManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetringer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshownNow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputticking(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;F)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mresetFormats(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleTick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->scheduleTick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smguarded(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smicon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->icon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z)V
    .registers 7

    .line 177
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    .line 99
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    .line 115
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->tick:Ljava/lang/Runnable;

    .line 129
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    .line 149
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    const-class v1, Lcom/android/systemui/settings/UserTracker;

    .line 150
    invoke-virtual {v0, v1}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/settings/UserTrackerImpl;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    .line 151
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

    .line 178
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 179
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    .line 180
    const/4 v0, 0x0

    if-eqz p3, :cond_4e

    move v1, v0

    goto :goto_50

    :cond_4e
    const/high16 v1, 0x41200000    # 10.0f

    :goto_50
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    .line 181
    if-eqz p3, :cond_55

    goto :goto_57

    :cond_55
    const/high16 v0, 0x41000000    # 8.0f

    :goto_57
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padBottom:F

    .line 182
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    .line 183
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->audio:Landroid/media/AudioManager;

    .line 184
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const/16 v1, 0x1f4

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 185
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 186
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    const/16 v1, 0x190

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 187
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setWillNotDraw(Z)V

    .line 188
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setClipChildren(Z)V

    .line 190
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    .line 191
    if-nez p3, :cond_a3

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->addView(Landroid/view/View;)V

    .line 192
    :cond_a3
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-direct {p3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    .line 193
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->addView(Landroid/view/View;)V

    .line 197
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 199
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 200
    return-void
.end method

.method private static cls(Ljava/lang/String;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 701
    const/4 v0, 0x0

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->loader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method private static collapseFallback(Landroid/content/Context;)V
    .registers 5

    .line 841
    const-string v0, "collapsePanels"

    :try_start_2
    const-string v1, "statusbar"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 842
    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1b

    .line 845
    :cond_1a
    goto :goto_21

    .line 843
    :catchall_1b
    move-exception p0

    .line 844
    const-string v1, "ShoalQs"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 846
    :goto_21
    return-void
.end method

.method private contentHeight()I
    .registers 3

    .line 410
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textBlockH:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static create(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
    .registers 4

    .line 159
    :try_start_0
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 160
    :catchall_7
    move-exception p0

    .line 161
    const-string p1, "ShoalQs"

    const-string v0, "header failed, panel without header"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 162
    const/4 p0, 0x0

    return-object p0
.end method

.method static createCollapsed(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
    .registers 4

    .line 169
    :try_start_0
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 170
    :catchall_7
    move-exception p0

    .line 171
    const-string p1, "ShoalQs"

    const-string v0, "collapsed header failed, Samsung\'s clock stays"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    const/4 p0, 0x0

    return-object p0
.end method

.method static createFooter(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;
    .registers 15

    .line 531
    nop

    .line 533
    const/4 v7, 0x0

    :try_start_2
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const-string v4, "ic_settings"

    const-string v0, "accessibility_quick_settings_settings"

    const-string v3, "Settings"

    .line 534
    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v5, 0x1080049

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_44

    move-object v8, v1

    .line 535
    :try_start_17
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v8, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 536
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const-string v4, "ic_qs_footer_power"

    const-string v0, "accessibility_quick_settings_power_menu"

    const-string v3, "Power menu"

    .line 537
    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v5, 0x1080030

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_33
    .catchall {:try_start_17 .. :try_end_33} :catchall_40

    .line 538
    :try_start_33
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3e

    .line 541
    move-object v6, v8

    move-object v7, v1

    goto :goto_4f

    .line 539
    :catchall_3e
    move-exception v0

    goto :goto_42

    :catchall_40
    move-exception v0

    move-object v1, v7

    :goto_42
    move-object v7, v8

    goto :goto_46

    :catchall_44
    move-exception v0

    move-object v1, v7

    .line 540
    :goto_46
    const-string v2, "ShoalQs"

    const-string v3, "footer failed, panel without Settings / Power"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v6, v7

    move-object v7, v1

    .line 542
    :goto_4f
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;-><init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;)V

    return-object v0
.end method

.method private static dep(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 706
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 707
    if-eqz v0, :cond_9

    invoke-virtual {v0, p0}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return-object p0
.end method

.method private static fitWidth(FF)F
    .registers 3

    .line 372
    cmpg-float v0, p1, p0

    if-gtz v0, :cond_7

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_7
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p0, p1

    :goto_d
    return p0
.end method

.method private static guarded(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 212
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 215
    goto :goto_23

    .line 213
    :catchall_4
    move-exception p1

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "header "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " failed"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ShoalQs"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 216
    :goto_23
    return-void
.end method

.method private static icon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 849
    const-string v0, "ShoalQs"

    .line 851
    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 852
    if-eqz v2, :cond_18

    invoke-virtual {p0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1a

    goto :goto_19

    :cond_18
    move-object v2, v1

    .line 855
    :goto_19
    goto :goto_32

    .line 853
    :catchall_1a
    move-exception v2

    .line 854
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "icon "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v2, v1

    .line 856
    :goto_32
    if-nez v2, :cond_52

    if-eqz p2, :cond_52

    .line 858
    :try_start_36
    invoke-virtual {p0, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_3b

    .line 861
    goto :goto_52

    .line 859
    :catchall_3b
    move-exception p0

    .line 860
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "icon fallback "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 863
    :cond_52
    :goto_52
    if-eqz v2, :cond_58

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_58
    return-object v1
.end method

.method static synthetic lambda$createFooter$0(Landroid/view/View;)V
    .registers 2

    .line 535
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda3;-><init>(Landroid/view/View;)V

    const-string p0, "settings"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$createFooter$1(Landroid/view/View;)V
    .registers 1

    .line 535
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openSettings(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$createFooter$2(Landroid/view/View;)V
    .registers 2

    .line 538
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;)V

    const-string p0, "power"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$createFooter$3(Landroid/view/View;)V
    .registers 1

    .line 538
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openPowerMenu(Landroid/view/View;)V

    return-void
.end method

.method private static loader()Ljava/lang/ClassLoader;
    .registers 1

    .line 697
    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method private openClock()V
    .registers 4

    .line 230
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 231
    const/4 v1, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;

    move-result-object v0

    goto :goto_15

    :cond_14
    move-object v0, v1

    .line 232
    :goto_15
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/app/AlarmManager$AlarmClockInfo;->getShowIntent()Landroid/app/PendingIntent;

    move-result-object v0

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 233
    :goto_1d
    if-eqz v0, :cond_2a

    .line 234
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 235
    if-eqz v1, :cond_2a

    .line 236
    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2b

    .line 237
    return-void

    .line 242
    :cond_2a
    goto :goto_33

    .line 240
    :catchall_2b
    move-exception v0

    .line 241
    const-string v1, "ShoalQs"

    const-string v2, "header: next alarm"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    :goto_33
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SHOW_ALARMS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->startDismissingKeyguard(Landroid/view/View;Landroid/content/Intent;)V

    .line 244
    return-void
.end method

.method private static openPowerMenu(Landroid/view/View;)V
    .registers 8

    .line 783
    const-string p0, "GLOBALACTIONS_BLUR"

    const-string v0, "handleShowGlobalActionsMenu"

    const-string v1, "setIgnoreNSSLVisible"

    const-string v2, "footer: power"

    const-string v3, "ShoalQs"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    :try_start_d
    const-string v2, "com.android.systemui.globalactions.presentation.view.SamsungGlobalActionsDialog"

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->loader()Ljava/lang/ClassLoader;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v2, v5, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_18

    .line 788
    goto :goto_1e

    .line 786
    :catchall_18
    move-exception v2

    .line 787
    const-string v4, "SamsungGlobalActionsDialog init"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 790
    :goto_1e
    const/4 v2, 0x0

    :try_start_1f
    const-string v4, "com.android.systemui.shade.QuickSettingsController"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 791
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    .line 792
    if-eqz v5, :cond_36

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_1f .. :try_end_36} :catchall_37

    .line 795
    :cond_36
    goto :goto_3b

    .line 793
    :catchall_37
    move-exception v4

    .line 794
    invoke-static {v3, v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 796
    :goto_3b
    nop

    .line 797
    nop

    .line 799
    const/4 v1, 0x0

    :try_start_3e
    const-string v4, "com.android.systemui.globalactions.GlobalActionsComponent"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_4b

    .line 800
    :try_start_44
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_49

    .line 803
    goto :goto_53

    .line 801
    :catchall_49
    move-exception v5

    goto :goto_4d

    :catchall_4b
    move-exception v5

    move-object v4, v1

    .line 802
    :goto_4d
    const-string v6, "GlobalActionsComponent"

    invoke-static {v3, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v1

    .line 804
    :goto_53
    if-eqz v4, :cond_fe

    if-nez v5, :cond_59

    goto/16 :goto_fe

    .line 809
    :cond_59
    :try_start_59
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catchall {:try_start_59 .. :try_end_6f} :catchall_f9

    .line 813
    nop

    .line 814
    nop

    .line 816
    :try_start_71
    const-string v0, "com.android.systemui.BasicRune"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_7f
    .catchall {:try_start_71 .. :try_end_7f} :catchall_80

    .line 819
    goto :goto_85

    .line 817
    :catchall_80
    move-exception v0

    .line 818
    invoke-static {v3, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p0, v2

    .line 820
    :goto_85
    if-nez p0, :cond_88

    return-void

    .line 822
    :cond_88
    :try_start_88
    const-string p0, "com.android.systemui.plugins.statusbar.StatusBarStateController"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 823
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    .line 824
    if-eqz v0, :cond_a9

    const-string v1, "getState"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_aa

    :cond_a9
    move p0, v2

    .line 825
    :goto_aa
    if-eqz p0, :cond_da

    .line 826
    const-string p0, "com.android.systemui.statusbar.phone.CentralSurfaces"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    .line 827
    const-string v0, "com.android.systemui.statusbar.phone.CentralSurfacesImpl"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mShadeSurface"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 828
    const-string v0, "com.android.systemui.shade.ShadeViewController"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "closeQsIfPossible"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    goto :goto_f1

    .line 830
    :cond_da
    const-string p0, "com.android.systemui.shade.ShadeController"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 831
    const-string v0, "animateCollapseShadeForcedDelayed"

    new-array v1, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f1
    .catchall {:try_start_88 .. :try_end_f1} :catchall_f2

    .line 835
    :goto_f1
    goto :goto_f8

    .line 833
    :catchall_f2
    move-exception p0

    .line 834
    const-string v0, "power menu collapse"

    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 836
    :goto_f8
    return-void

    .line 810
    :catchall_f9
    move-exception p0

    .line 811
    invoke-static {v3, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 812
    return-void

    .line 805
    :cond_fe
    :goto_fe
    const-string p0, "no GlobalActionsComponent: power menu unavailable"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    return-void
.end method

.method private static openSettings(Landroid/view/View;)V
    .registers 4

    .line 771
    const-string v0, "ShoalQs"

    const-string v1, "footer: settings"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 773
    const/4 v1, 0x0

    const-string v2, "footer settings"

    invoke-static {p0, v1, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->startIntent(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->startDismissingKeyguard(Landroid/view/View;Landroid/content/Intent;)V

    .line 774
    :cond_20
    return-void
.end method

.method static openWeather(Landroid/content/Context;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 738
    move-object/from16 v1, p2

    invoke-static/range {p1 .. p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->launchIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v2

    .line 739
    const-class v0, Landroid/os/UserHandle;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "of"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/os/UserHandle;

    .line 741
    :try_start_26
    const-string v0, "com.android.systemui.plugins.ActivityStarter"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 742
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    .line 743
    if-eqz v12, :cond_9d

    .line 745
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v11

    .line 746
    const/4 v3, 0x0

    invoke-virtual {v11, v3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 747
    const-string v4, "com.android.systemui.plugins.ActivityStartOptions"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    .line 748
    const-class v14, Landroid/content/Intent;

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v4, "com.android.systemui.plugins.ActivityStarter$Callback"

    .line 749
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v17

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v4, "com.android.systemui.animation.ActivityTransitionAnimator$Controller"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v19

    const-class v20, Ljava/lang/String;

    sget-object v21, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v22, Landroid/os/UserHandle;

    const-class v23, Landroid/app/ActivityOptions;

    filled-new-array/range {v14 .. v23}, [Ljava/lang/Class;

    move-result-object v4

    .line 748
    invoke-virtual {v13, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v14

    .line 751
    const/4 v4, 0x1

    move v5, v3

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    filled-new-array/range {v2 .. v11}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 752
    const-string v4, "startActivityDismissingKeyguard"

    filled-new-array {v13}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 753
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9c

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v12, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9c
    .catchall {:try_start_26 .. :try_end_9c} :catchall_9e

    .line 754
    :cond_9c
    return-void

    .line 758
    :cond_9d
    goto :goto_a6

    .line 756
    :catchall_9e
    move-exception v0

    .line 757
    const-string v3, "ShoalQs"

    const-string v4, "weather: ActivityStarter path failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 760
    :goto_a6
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    return-void

    .line 761
    :cond_b1
    const-class v0, Landroid/content/Context;

    const-class v3, Landroid/content/Intent;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "startActivityAsUser"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 762
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapseFallback(Landroid/content/Context;)V

    .line 763
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    filled-new-array {v2, v10}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 764
    :cond_d7
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 203
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private resetFormats()V
    .registers 8

    .line 251
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    invoke-virtual {v0}, Lcom/android/systemui/settings/UserTrackerImpl;->getUserContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 254
    goto :goto_d

    .line 252
    :catchall_b
    move-exception v0

    .line 253
    const/4 v0, 0x1

    .line 256
    :goto_d
    const/4 v1, 0x0

    :try_start_e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    if-eqz v0, :cond_17

    const-string v3, "Hm"

    goto :goto_19

    :cond_17
    const-string v3, "hm"

    :goto_19
    invoke-static {v2, v3}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 257
    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalClockFormat;->stripAmPm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 258
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    :try_end_31
    .catchall {:try_start_e .. :try_end_31} :catchall_32

    .line 261
    goto :goto_34

    .line 259
    :catchall_32
    move-exception v2

    .line 260
    move-object v3, v1

    .line 262
    :goto_34
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    .line 265
    :try_start_38
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "MMMMEEEd"

    invoke-static {v2, v5}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 266
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_4a} :catch_4b

    .line 270
    goto :goto_53

    .line 267
    :catch_4b
    move-exception v4

    .line 269
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "EEE, d MMMM"

    invoke-direct {v4, v5, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 271
    :goto_53
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsLocale:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5f

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsUse24:Z

    if-eq v5, v0, :cond_88

    .line 273
    :cond_5f
    if-eqz v0, :cond_64

    :try_start_61
    const-string v5, "Hms"

    goto :goto_66

    :cond_64
    const-string v5, "hms"

    :goto_66
    invoke-static {v2, v5}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 274
    const-string v6, "ms"

    invoke-static {v2, v6}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 275
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalClockFormat;->stripAmPm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels(Ljava/text/SimpleDateFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)[Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_7a} :catch_7b

    .line 278
    goto :goto_84

    .line 276
    :catch_7b
    move-exception v5

    .line 277
    const-string v5, "mm:ss"

    invoke-static {v1, v5, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels(Ljava/text/SimpleDateFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;

    .line 279
    :goto_84
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsLocale:Ljava/util/Locale;

    .line 280
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsUse24:Z

    .line 282
    :cond_88
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;

    invoke-direct {v1, v0, v3, v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;-><init>(ZLjava/text/SimpleDateFormat;Ljava/text/SimpleDateFormat;[Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    .line 283
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->requestLayout()V

    .line 284
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 285
    return-void
.end method

.method private scheduleTick()V
    .registers 9

    .line 288
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    if-eqz v0, :cond_5

    return-void

    .line 289
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    .line 290
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 291
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->tick:Ljava/lang/Runnable;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    rem-long/2addr v0, v6

    sub-long/2addr v6, v0

    add-long/2addr v4, v6

    const-wide/16 v0, 0x5

    add-long/2addr v4, v0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 292
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 207
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method static startDismissingKeyguard(Landroid/view/View;Landroid/content/Intent;)V
    .registers 16

    .line 717
    const-string v1, "ShoalQs"

    :try_start_2
    const-string v0, "com.android.systemui.plugins.ActivityStarter"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 718
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    .line 719
    if-eqz v2, :cond_3f

    .line 720
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v7

    .line 721
    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 722
    const-string v3, "startActivityDismissingKeyguard"

    const-class v8, Landroid/content/Intent;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    const-class v12, Landroid/app/ActivityOptions;

    const-string v4, "com.android.systemui.plugins.ActivityStarter$Callback"

    .line 723
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Class;

    move-result-object v4

    .line 722
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 724
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_34
    .catchall {:try_start_2 .. :try_end_34} :catchall_48

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, p1

    :try_start_37
    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    return-void

    .line 727
    :cond_3f
    move-object v3, p1

    const-string p1, "no ActivityStarter, plain start"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_37 .. :try_end_45} :catchall_46

    .line 730
    goto :goto_50

    .line 728
    :catchall_46
    move-exception v0

    goto :goto_4a

    :catchall_48
    move-exception v0

    move-object v3, p1

    :goto_4a
    move-object p1, v0

    .line 729
    const-string v0, "ActivityStarter path failed, plain start"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 731
    :goto_50
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapseFallback(Landroid/content/Context;)V

    .line 732
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 733
    return-void
.end method

.method private stopTick()V
    .registers 3

    .line 295
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 296
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    .line 297
    return-void
.end method

.method private static string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 626
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 627
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 630
    :cond_19
    goto :goto_1b

    .line 628
    :catchall_1a
    move-exception p0

    .line 631
    :goto_1b
    return-object p2
.end method

.method private syncTicking()V
    .registers 3

    .line 300
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 301
    :goto_d
    if-eqz v0, :cond_16

    .line 302
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 303
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->scheduleTick()V

    goto :goto_19

    .line 305
    :cond_16
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->stopTick()V

    .line 307
    :goto_19
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setWatching(Z)V

    .line 308
    return-void
.end method

.method private static weatherWidth(FFF)F
    .registers 4

    .line 368
    sub-float p1, p0, p1

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p0, v0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method public hasOverlappingRendering()Z
    .registers 2

    .line 517
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader(Landroid/view/View;)V
    .registers 3

    .line 197
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v0, "clock"

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 4

    .line 327
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/settings/UserTrackerImpl;->addCallback(Lcom/android/systemui/settings/UserTracker$Callback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 8

    .line 329
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    if-nez v0, :cond_2d

    .line 330
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 331
    const-string v0, "android.intent.action.TIME_TICK"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 332
    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 333
    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 334
    const-string v0, "android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 335
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    const/4 v6, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 336
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    .line 338
    :cond_2d
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 339
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->refresh()V

    .line 340
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->syncTicking()V

    .line 341
    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 3

    .line 346
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

    invoke-virtual {v0, v1}, Lcom/android/systemui/settings/UserTrackerImpl;->removeCallback(Lcom/android/systemui/settings/UserTracker$Callback;)V

    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 3

    .line 348
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->stopTick()V

    .line 349
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setWatching(Z)V

    .line 350
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    if-eqz v0, :cond_18

    .line 351
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    .line 352
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 354
    :cond_18
    return-void
.end method

.method synthetic lambda$onVisibilityAggregated$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader(Z)V
    .registers 3

    .line 314
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    .line 315
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    .line 316
    if-eqz p1, :cond_10

    if-nez v0, :cond_10

    .line 317
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 318
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->refresh()V

    .line 320
    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->syncTicking()V

    .line 321
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 326
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 327
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "clock attach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 328
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "attach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 342
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 360
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 361
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v0, "config"

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 362
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 346
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "clock detach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 347
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "detach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 355
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 356
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    .line 449
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :try_start_4
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 450
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->update(J)V

    .line 451
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->seconds:Ljava/lang/String;

    .line 452
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v5, v7, :cond_23

    move v5, v7

    goto :goto_24

    :cond_23
    move v5, v6

    .line 454
    :goto_24
    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    .line 455
    invoke-virtual {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v11

    int-to-float v11, v11

    .line 454
    invoke-static {v8, v9, v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->headerLines(FFFF)[F

    move-result-object v8

    .line 456
    aget v6, v8, v6

    .line 458
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    .line 459
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    .line 460
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    .line 461
    if-eqz v5, :cond_67

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getWidth()I

    move-result v13

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v14

    sub-int/2addr v13, v14

    int-to-float v13, v13

    goto :goto_6c

    :cond_67
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v13

    int-to-float v13, v13

    .line 462
    :goto_6c
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    iget v15, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerText:I

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 463
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    iget v15, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerSeconds:I

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 464
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerMuted:I

    invoke-virtual {v14, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 467
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2
    :try_end_85
    .catchall {:try_start_4 .. :try_end_85} :catchall_f0

    .line 469
    :try_start_85
    iget v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    add-float v15, v9, v10

    invoke-static {v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v14

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v1, v14, v15, v13, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 470
    if-eqz v5, :cond_98

    sub-float v14, v13, v9

    sub-float/2addr v14, v10

    goto :goto_99

    :cond_98
    move v14, v13

    :goto_99
    move/from16 v16, v7

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v14, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 471
    if-eqz v5, :cond_a5

    sub-float v3, v13, v10

    goto :goto_a7

    :cond_a5
    add-float v3, v13, v9

    :goto_a7
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_ac
    .catchall {:try_start_85 .. :try_end_ac} :catchall_eb

    .line 473
    :try_start_ac
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 474
    nop

    .line 475
    aget v2, v8, v16

    .line 476
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v3
    :try_end_b6
    .catchall {:try_start_ac .. :try_end_b6} :catchall_f0

    .line 478
    :try_start_b6
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    invoke-static {v4, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v4

    invoke-virtual {v1, v4, v15, v13, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 479
    if-eqz v5, :cond_c2

    sub-float/2addr v13, v12

    :cond_c2
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v13, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_c7
    .catchall {:try_start_b6 .. :try_end_c7} :catchall_e6

    .line 481
    :try_start_c7
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 482
    nop

    .line 483
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->description:Ljava/lang/String;

    .line 484
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_da

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_dc

    :cond_da
    const-string v2, ""

    :goto_dc
    invoke-virtual {v1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e5

    .line 485
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 489
    :cond_e5
    goto :goto_f8

    .line 481
    :catchall_e6
    move-exception v0

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 482
    throw v0

    .line 473
    :catchall_eb
    move-exception v0

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 474
    throw v0
    :try_end_f0
    .catchall {:try_start_c7 .. :try_end_f0} :catchall_f0

    .line 487
    :catchall_f0
    move-exception v0

    .line 488
    const-string v1, "ShoalQs"

    const-string v2, "header draw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 490
    :goto_f8
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 416
    sub-int/2addr p4, p2

    .line 417
    :try_start_1
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p1

    .line 418
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->contentHeight()I

    move-result p2

    .line 419
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result p3

    const/4 p5, 0x1

    const/4 v0, 0x0

    if-ne p3, p5, :cond_14

    goto :goto_15

    :cond_14
    move p5, v0

    .line 421
    :goto_15
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getVisibility()I

    move-result p3

    const/16 v1, 0x8

    if-ne p3, v1, :cond_21

    move p3, v0

    goto :goto_27

    :cond_21
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredWidth()I

    move-result p3

    .line 422
    :goto_27
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v1

    .line 423
    const/high16 v2, 0x40c00000    # 6.0f

    if-lez p3, :cond_38

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    goto :goto_39

    :cond_38
    move v3, v0

    .line 424
    :goto_39
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v4

    sub-int v4, p4, v4

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v4, v3

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 425
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    add-float/2addr v3, v4

    int-to-float v4, p3

    invoke-static {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weatherWidth(FFF)F

    move-result v3

    .line 426
    sub-float/2addr v0, v3

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    .line 428
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    if-eqz p5, :cond_5d

    const/4 v5, 0x0

    goto :goto_5e

    :cond_5d
    move v5, v4

    :goto_5e
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setPivotX(F)V

    .line 429
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setScaleX(F)V

    .line 430
    sub-int v0, p2, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p1

    .line 431
    if-eqz p5, :cond_7b

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    add-int/2addr v3, v2

    goto :goto_86

    :cond_7b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v3

    sub-int v3, p4, v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    sub-int/2addr v3, v2

    .line 432
    :goto_86
    if-eqz p5, :cond_90

    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    add-int/2addr p3, v3

    add-int/2addr v1, v0

    invoke-virtual {p5, v3, v0, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->layout(IIII)V

    goto :goto_98

    :cond_90
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    sub-int p3, v3, p3

    add-int/2addr v1, v0

    invoke-virtual {p5, p3, v0, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->layout(IIII)V

    .line 433
    :goto_98
    iget-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-eqz p3, :cond_9d

    return-void

    .line 435
    :cond_9d
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredWidth()I

    move-result p3

    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredHeight()I

    move-result p5

    .line 436
    add-int/2addr p1, p2

    const/high16 p2, 0x41c00000    # 24.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p2

    add-int/2addr p1, p2

    .line 437
    sub-int/2addr p4, p3

    div-int/lit8 p4, p4, 0x2

    .line 438
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    sub-int p5, p1, p5

    add-int/2addr p3, p4

    invoke-virtual {p2, p4, p5, p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->layout(IIII)V
    :try_end_bc
    .catchall {:try_start_1 .. :try_end_bc} :catchall_bd

    .line 441
    goto :goto_c5

    .line 439
    :catchall_bd
    move-exception p1

    .line 440
    const-string p2, "ShoalQs"

    const-string p3, "header layout"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    :goto_c5
    return-void
.end method

.method protected onMeasure(II)V
    .registers 10

    .line 377
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 378
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    const/high16 v0, 0x41200000    # 10.0f

    const/high16 v1, 0x41c00000    # 24.0f

    const/4 v2, 0x0

    if-eqz p2, :cond_f

    move p2, v2

    goto :goto_18

    :cond_f
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v3

    add-int/2addr p2, v3

    .line 380
    :goto_18
    :try_start_18
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 381
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const v4, -0x43777777

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 382
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 383
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 384
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 386
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const-string v4, "00:00"

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    .line 387
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    invoke-virtual {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondsAt(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    .line 390
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    const v4, 0x3fa8f5c2    # 1.3199999f

    mul-float/2addr v3, v4

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockH:F

    .line 391
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    const v4, 0x3f9c28f6    # 1.22f

    mul-float/2addr v3, v4

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateH:F

    .line 392
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockH:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateH:F

    add-float/2addr v3, v4

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textBlockH:F

    .line 394
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-nez v3, :cond_9d

    .line 395
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    const/high16 v4, 0x42080000    # 34.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 396
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v6

    invoke-static {v6, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 395
    invoke-virtual {v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->measure(II)V

    .line 398
    :cond_9d
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 399
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 398
    invoke-virtual {v3, v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->measure(II)V

    .line 400
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textBlockH:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 402
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-eqz v3, :cond_c2

    move p2, v2

    goto :goto_d7

    :cond_c2
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    add-int/2addr v0, v2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2
    :try_end_d5
    .catchall {:try_start_18 .. :try_end_d5} :catchall_d8

    add-int/2addr v0, p2

    move p2, v0

    .line 405
    :goto_d7
    goto :goto_e0

    .line 403
    :catchall_d8
    move-exception v0

    .line 404
    const-string v1, "ShoalQs"

    const-string v2, "header measure"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 406
    :goto_e0
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setMeasuredDimension(II)V

    .line 407
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_6b

    .line 499
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 500
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontSpacing()F

    move-result v2

    add-float/2addr v1, v2

    .line 501
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    cmpl-float v1, v2, v1

    const/4 v2, 0x0

    if-lez v1, :cond_29

    return v2

    .line 502
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_31

    goto :goto_32

    :cond_31
    move v3, v2

    .line 503
    :goto_32
    if-eqz v3, :cond_43

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    goto :goto_4c

    :cond_43
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v3

    int-to-float v3, v3

    :goto_4c
    sub-float/2addr v1, v3

    .line 504
    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-ltz v3, :cond_6a

    cmpl-float v0, v1, v0

    if-gtz v0, :cond_6a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->contentHeight()I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6b

    :cond_6a
    return v2

    .line 506
    :cond_6b
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onVisibilityAggregated(Z)V
    .registers 3

    .line 312
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onVisibilityAggregated(Z)V

    .line 313
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Z)V

    const-string p1, "visibility"

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 322
    return-void
.end method

.method restyle()V
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->restyle()V

    .line 221
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->invalidate()V

    .line 222
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 223
    return-void
.end method

.method setNotesFraction(F)V
    .registers 4

    .line 878
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    if-nez v0, :cond_5

    return-void

    .line 879
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ringerAlpha(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setAlpha(F)V

    .line 880
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ringerHidden(F)Z

    move-result p1

    .line 881
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setEnabled(Z)V

    .line 882
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    if-eqz p1, :cond_1f

    const/4 p1, 0x4

    goto :goto_20

    .line 883
    :cond_1f
    const/4 p1, 0x1

    .line 882
    :goto_20
    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setImportantForAccessibility(I)V

    .line 884
    return-void
.end method
