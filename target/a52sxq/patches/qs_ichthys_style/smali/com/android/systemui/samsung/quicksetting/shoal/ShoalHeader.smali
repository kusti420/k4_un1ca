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

.field private static final LOW_LINES:F = 62.0f

.field private static final PAD_BOTTOM:F = 8.0f

.field private static final PAD_TOP:F = 10.0f

.field private static final PILL_DROP:F = 24.0f

.field private static final PILL_HEIGHT:F = 24.0f

.field private static final PILL_ICON:F = 15.0f

.field private static final PILL_SEGMENT:F = 34.0f

.field private static final PILL_SIDE_BOTTOM:F = 4.0f

.field private static final PILL_SIDE_GAP:F = 12.0f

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

.field private dateW:F

.field private final density:F

.field private final main:Landroid/os/Handler;

.field private final padBottom:F

.field private final padTop:F

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private pillBeside:Z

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

    .line 191
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    .line 104
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    .line 105
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    .line 106
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    .line 129
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->tick:Ljava/lang/Runnable;

    .line 143
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    .line 163
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    const-class v1, Lcom/android/systemui/settings/UserTracker;

    .line 164
    invoke-virtual {v0, v1}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/settings/UserTrackerImpl;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    .line 165
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

    .line 192
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 193
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    .line 194
    const/4 v0, 0x0

    if-eqz p3, :cond_4e

    move v1, v0

    goto :goto_50

    :cond_4e
    const/high16 v1, 0x41200000    # 10.0f

    :goto_50
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    .line 195
    if-eqz p3, :cond_55

    goto :goto_57

    :cond_55
    const/high16 v0, 0x41000000    # 8.0f

    :goto_57
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padBottom:F

    .line 196
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    .line 197
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->audio:Landroid/media/AudioManager;

    .line 198
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const/16 v1, 0x1f4

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 199
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 200
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    const/16 v1, 0x190

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 201
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setWillNotDraw(Z)V

    .line 202
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setClipChildren(Z)V

    .line 204
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    .line 205
    if-nez p3, :cond_a3

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->addView(Landroid/view/View;)V

    .line 206
    :cond_a3
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-direct {p3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    .line 207
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->addView(Landroid/view/View;)V

    .line 211
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 213
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 214
    return-void
.end method

.method private static clockLine(F)F
    .registers 2

    .line 457
    const v0, 0x3fa8f5c2    # 1.3199999f

    mul-float/2addr p0, v0

    return p0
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

    .line 829
    const/4 v0, 0x0

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->loader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method private static collapseFallback(Landroid/content/Context;)V
    .registers 5

    .line 969
    const-string v0, "collapsePanels"

    :try_start_2
    const-string v1, "statusbar"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 970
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

    .line 973
    :cond_1a
    goto :goto_21

    .line 971
    :catchall_1b
    move-exception p0

    .line 972
    const-string v1, "ShoalQs"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 974
    :goto_21
    return-void
.end method

.method private contentHeight()I
    .registers 3

    .line 480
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

    .line 173
    :try_start_0
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 174
    :catchall_7
    move-exception p0

    .line 175
    const-string p1, "ShoalQs"

    const-string v0, "header failed, panel without header"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    const/4 p0, 0x0

    return-object p0
.end method

.method static createCollapsed(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
    .registers 4

    .line 183
    :try_start_0
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 184
    :catchall_7
    move-exception p0

    .line 185
    const-string p1, "ShoalQs"

    const-string v0, "collapsed header failed, Samsung\'s clock stays"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 186
    const/4 p0, 0x0

    return-object p0
.end method

.method static createFooter(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;
    .registers 15

    .line 609
    nop

    .line 611
    const/4 v7, 0x0

    :try_start_2
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const-string v4, "ic_settings"

    const-string v0, "accessibility_quick_settings_settings"

    const-string v3, "Settings"

    .line 612
    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v5, 0x1080049

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_44

    move-object v8, v1

    .line 613
    :try_start_17
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v8, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 614
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const-string v4, "ic_qs_footer_power"

    const-string v0, "accessibility_quick_settings_power_menu"

    const-string v3, "Power menu"

    .line 615
    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v5, 0x1080030

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_33
    .catchall {:try_start_17 .. :try_end_33} :catchall_40

    .line 616
    :try_start_33
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3e

    .line 619
    move-object v6, v8

    move-object v7, v1

    goto :goto_4f

    .line 617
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

    .line 618
    :goto_46
    const-string v2, "ShoalQs"

    const-string v3, "footer failed, panel without Settings / Power"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v6, v7

    move-object v7, v1

    .line 620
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

.method private static dateLine(F)F
    .registers 2

    .line 461
    const v0, 0x3f9c28f6    # 1.22f

    mul-float/2addr p0, v0

    return p0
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

    .line 834
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 835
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

    .line 416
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

    .line 226
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 229
    goto :goto_23

    .line 227
    :catchall_4
    move-exception p1

    .line 228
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

    .line 230
    :goto_23
    return-void
.end method

.method private static icon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 977
    const-string v0, "ShoalQs"

    .line 979
    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 980
    if-eqz v2, :cond_18

    invoke-virtual {p0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1a

    goto :goto_19

    :cond_18
    move-object v2, v1

    .line 983
    :goto_19
    goto :goto_32

    .line 981
    :catchall_1a
    move-exception v2

    .line 982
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

    .line 984
    :goto_32
    if-nez v2, :cond_52

    if-eqz p2, :cond_52

    .line 986
    :try_start_36
    invoke-virtual {p0, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_3b

    .line 989
    goto :goto_52

    .line 987
    :catchall_3b
    move-exception p0

    .line 988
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

    .line 991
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

    .line 613
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda3;-><init>(Landroid/view/View;)V

    const-string p0, "settings"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$createFooter$1(Landroid/view/View;)V
    .registers 1

    .line 613
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openSettings(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$createFooter$2(Landroid/view/View;)V
    .registers 2

    .line 616
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;)V

    const-string p0, "power"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$createFooter$3(Landroid/view/View;)V
    .registers 1

    .line 616
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->openPowerMenu(Landroid/view/View;)V

    return-void
.end method

.method private static loader()Ljava/lang/ClassLoader;
    .registers 1

    .line 825
    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method private openClock()V
    .registers 4

    .line 244
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 245
    const/4 v1, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;

    move-result-object v0

    goto :goto_15

    :cond_14
    move-object v0, v1

    .line 246
    :goto_15
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/app/AlarmManager$AlarmClockInfo;->getShowIntent()Landroid/app/PendingIntent;

    move-result-object v0

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 247
    :goto_1d
    if-eqz v0, :cond_2a

    .line 248
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 249
    if-eqz v1, :cond_2a

    .line 250
    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2b

    .line 251
    return-void

    .line 256
    :cond_2a
    goto :goto_33

    .line 254
    :catchall_2b
    move-exception v0

    .line 255
    const-string v1, "ShoalQs"

    const-string v2, "header: next alarm"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 257
    :goto_33
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SHOW_ALARMS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->startDismissingKeyguard(Landroid/view/View;Landroid/content/Intent;)V

    .line 258
    return-void
.end method

.method private static openPowerMenu(Landroid/view/View;)V
    .registers 8

    .line 911
    const-string p0, "GLOBALACTIONS_BLUR"

    const-string v0, "handleShowGlobalActionsMenu"

    const-string v1, "setIgnoreNSSLVisible"

    const-string v2, "footer: power"

    const-string v3, "ShoalQs"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    :try_start_d
    const-string v2, "com.android.systemui.globalactions.presentation.view.SamsungGlobalActionsDialog"

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->loader()Ljava/lang/ClassLoader;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v2, v5, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_18

    .line 916
    goto :goto_1e

    .line 914
    :catchall_18
    move-exception v2

    .line 915
    const-string v4, "SamsungGlobalActionsDialog init"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 918
    :goto_1e
    const/4 v2, 0x0

    :try_start_1f
    const-string v4, "com.android.systemui.shade.QuickSettingsController"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 919
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    .line 920
    if-eqz v5, :cond_36

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_1f .. :try_end_36} :catchall_37

    .line 923
    :cond_36
    goto :goto_3b

    .line 921
    :catchall_37
    move-exception v4

    .line 922
    invoke-static {v3, v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 924
    :goto_3b
    nop

    .line 925
    nop

    .line 927
    const/4 v1, 0x0

    :try_start_3e
    const-string v4, "com.android.systemui.globalactions.GlobalActionsComponent"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_4b

    .line 928
    :try_start_44
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_49

    .line 931
    goto :goto_53

    .line 929
    :catchall_49
    move-exception v5

    goto :goto_4d

    :catchall_4b
    move-exception v5

    move-object v4, v1

    .line 930
    :goto_4d
    const-string v6, "GlobalActionsComponent"

    invoke-static {v3, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v1

    .line 932
    :goto_53
    if-eqz v4, :cond_fe

    if-nez v5, :cond_59

    goto/16 :goto_fe

    .line 937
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

    .line 941
    nop

    .line 942
    nop

    .line 944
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

    .line 947
    goto :goto_85

    .line 945
    :catchall_80
    move-exception v0

    .line 946
    invoke-static {v3, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p0, v2

    .line 948
    :goto_85
    if-nez p0, :cond_88

    return-void

    .line 950
    :cond_88
    :try_start_88
    const-string p0, "com.android.systemui.plugins.statusbar.StatusBarStateController"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 951
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    .line 952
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

    .line 953
    :goto_aa
    if-eqz p0, :cond_da

    .line 954
    const-string p0, "com.android.systemui.statusbar.phone.CentralSurfaces"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    .line 955
    const-string v0, "com.android.systemui.statusbar.phone.CentralSurfacesImpl"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mShadeSurface"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 956
    const-string v0, "com.android.systemui.shade.ShadeViewController"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "closeQsIfPossible"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 957
    goto :goto_f1

    .line 958
    :cond_da
    const-string p0, "com.android.systemui.shade.ShadeController"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 959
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

    .line 963
    :goto_f1
    goto :goto_f8

    .line 961
    :catchall_f2
    move-exception p0

    .line 962
    const-string v0, "power menu collapse"

    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 964
    :goto_f8
    return-void

    .line 938
    :catchall_f9
    move-exception p0

    .line 939
    invoke-static {v3, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 940
    return-void

    .line 933
    :cond_fe
    :goto_fe
    const-string p0, "no GlobalActionsComponent: power menu unavailable"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    return-void
.end method

.method private static openSettings(Landroid/view/View;)V
    .registers 4

    .line 899
    const-string v0, "ShoalQs"

    const-string v1, "footer: settings"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 901
    const/4 v1, 0x0

    const-string v2, "footer settings"

    invoke-static {p0, v1, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->startIntent(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->startDismissingKeyguard(Landroid/view/View;Landroid/content/Intent;)V

    .line 902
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

    .line 866
    move-object/from16 v1, p2

    invoke-static/range {p1 .. p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->launchIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v2

    .line 867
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

    .line 869
    :try_start_26
    const-string v0, "com.android.systemui.plugins.ActivityStarter"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 870
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    .line 871
    if-eqz v12, :cond_9d

    .line 873
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v11

    .line 874
    const/4 v3, 0x0

    invoke-virtual {v11, v3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 875
    const-string v4, "com.android.systemui.plugins.ActivityStartOptions"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    .line 876
    const-class v14, Landroid/content/Intent;

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v4, "com.android.systemui.plugins.ActivityStarter$Callback"

    .line 877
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

    .line 876
    invoke-virtual {v13, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v14

    .line 879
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

    .line 880
    const-string v4, "startActivityDismissingKeyguard"

    filled-new-array {v13}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 881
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

    .line 882
    :cond_9c
    return-void

    .line 886
    :cond_9d
    goto :goto_a6

    .line 884
    :catchall_9e
    move-exception v0

    .line 885
    const-string v3, "ShoalQs"

    const-string v4, "weather: ActivityStarter path failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 888
    :goto_a6
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    return-void

    .line 889
    :cond_b1
    const-class v0, Landroid/content/Context;

    const-class v3, Landroid/content/Intent;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "startActivityAsUser"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 890
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapseFallback(Landroid/content/Context;)V

    .line 891
    invoke-static/range {p0 .. p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    filled-new-array {v2, v10}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 892
    :cond_d7
    return-void
.end method

.method private pillClear(I)I
    .registers 3

    .line 387
    const/high16 v0, 0x43960000    # 300.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    if-ge p1, v0, :cond_f

    const/high16 p1, 0x40a00000    # 5.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return p1
.end method

.method private px(F)I
    .registers 3

    .line 217
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private resetFormats()V
    .registers 8

    .line 265
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    invoke-virtual {v0}, Lcom/android/systemui/settings/UserTrackerImpl;->getUserContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 268
    goto :goto_d

    .line 266
    :catchall_b
    move-exception v0

    .line 267
    const/4 v0, 0x1

    .line 270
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

    .line 271
    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalClockFormat;->stripAmPm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 272
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    :try_end_31
    .catchall {:try_start_e .. :try_end_31} :catchall_32

    .line 275
    goto :goto_34

    .line 273
    :catchall_32
    move-exception v2

    .line 274
    move-object v3, v1

    .line 276
    :goto_34
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    .line 279
    :try_start_38
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "MMMMEEEd"

    invoke-static {v2, v5}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 280
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_4a} :catch_4b

    .line 284
    goto :goto_53

    .line 281
    :catch_4b
    move-exception v4

    .line 283
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "EEE, d MMMM"

    invoke-direct {v4, v5, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 285
    :goto_53
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsLocale:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5f

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsUse24:Z

    if-eq v5, v0, :cond_88

    .line 287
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

    .line 288
    const-string v6, "ms"

    invoke-static {v2, v6}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 289
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalClockFormat;->stripAmPm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels(Ljava/text/SimpleDateFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)[Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_7a} :catch_7b

    .line 292
    goto :goto_84

    .line 290
    :catch_7b
    move-exception v5

    .line 291
    const-string v5, "mm:ss"

    invoke-static {v1, v5, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels(Ljava/text/SimpleDateFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;

    .line 293
    :goto_84
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsLocale:Ljava/util/Locale;

    .line 294
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsUse24:Z

    .line 296
    :cond_88
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondLabels:[Ljava/lang/String;

    invoke-direct {v1, v0, v3, v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;-><init>(ZLjava/text/SimpleDateFormat;Ljava/text/SimpleDateFormat;[Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    .line 297
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->requestLayout()V

    .line 298
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 299
    return-void
.end method

.method private scheduleTick()V
    .registers 9

    .line 302
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    if-eqz v0, :cond_5

    return-void

    .line 303
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    .line 304
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 305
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

    .line 306
    return-void
.end method

.method private shareLines(F)V
    .registers 7

    .line 466
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockLine(F)F

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateLine(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 467
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockLine(F)F

    move-result v1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    const/high16 v4, 0x41500000    # 13.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateLine(F)F

    move-result v3

    add-float/2addr v1, v3

    .line 468
    cmpg-float v3, v0, p1

    if-lez v3, :cond_54

    cmpg-float v3, v0, v1

    if-gtz v3, :cond_31

    goto :goto_54

    .line 469
    :cond_31
    const/4 v3, 0x0

    sub-float/2addr p1, v1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    .line 470
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shrink(Landroid/graphics/Paint;FF)V

    .line 471
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shrink(Landroid/graphics/Paint;FF)V

    .line 472
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->density:F

    mul-float/2addr v1, v4

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shrink(Landroid/graphics/Paint;FF)V

    .line 473
    return-void

    .line 468
    :cond_54
    :goto_54
    return-void
.end method

.method private static shrink(Landroid/graphics/Paint;FF)V
    .registers 4

    .line 476
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    sub-float/2addr v0, p1

    mul-float/2addr v0, p2

    add-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 477
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 221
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

    .line 845
    const-string v1, "ShoalQs"

    :try_start_2
    const-string v0, "com.android.systemui.plugins.ActivityStarter"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 846
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dep(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    .line 847
    if-eqz v2, :cond_3f

    .line 848
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v7

    .line 849
    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 850
    const-string v3, "startActivityDismissingKeyguard"

    const-class v8, Landroid/content/Intent;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    const-class v12, Landroid/app/ActivityOptions;

    const-string v4, "com.android.systemui.plugins.ActivityStarter$Callback"

    .line 851
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Class;

    move-result-object v4

    .line 850
    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 852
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

    .line 853
    return-void

    .line 855
    :cond_3f
    move-object v3, p1

    const-string p1, "no ActivityStarter, plain start"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_37 .. :try_end_45} :catchall_46

    .line 858
    goto :goto_50

    .line 856
    :catchall_46
    move-exception v0

    goto :goto_4a

    :catchall_48
    move-exception v0

    move-object v3, p1

    :goto_4a
    move-object p1, v0

    .line 857
    const-string v0, "ActivityStarter path failed, plain start"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 859
    :goto_50
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapseFallback(Landroid/content/Context;)V

    .line 860
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 861
    return-void
.end method

.method private stopTick()V
    .registers 3

    .line 309
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 310
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ticking:Z

    .line 311
    return-void
.end method

.method private static string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 754
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 755
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 758
    :cond_19
    goto :goto_1b

    .line 756
    :catchall_1a
    move-exception p0

    .line 759
    :goto_1b
    return-object p2
.end method

.method private syncTicking()V
    .registers 3

    .line 314
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 315
    :goto_d
    if-eqz v0, :cond_16

    .line 316
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 317
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->scheduleTick()V

    goto :goto_19

    .line 319
    :cond_16
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->stopTick()V

    .line 321
    :goto_19
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setWatching(Z)V

    .line 322
    return-void
.end method

.method private static weatherWidth(FFF)F
    .registers 4

    .line 382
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

    .line 595
    const/4 v0, 0x1

    return v0
.end method

.method heightWith(IZ)I
    .registers 5

    .line 412
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->contentHeight()I

    move-result v1

    add-int/2addr v0, v1

    if-eqz p2, :cond_14

    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p1

    goto :goto_29

    :cond_14
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p2

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillClear(I)I

    move-result p1

    add-int/2addr v1, p1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_29
    add-int/2addr v0, p1

    return v0
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader(Landroid/view/View;)V
    .registers 3

    .line 211
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v0, "clock"

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 4

    .line 341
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

    .line 343
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    if-nez v0, :cond_2d

    .line 344
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 345
    const-string v0, "android.intent.action.TIME_TICK"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 346
    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 347
    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 348
    const-string v0, "android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 349
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->main:Landroid/os/Handler;

    const/4 v6, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 350
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    .line 352
    :cond_2d
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 353
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->refresh()V

    .line 354
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->syncTicking()V

    .line 355
    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 3

    .line 360
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUsers:Lcom/android/systemui/settings/UserTrackerImpl;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockUserChanged:Lcom/android/systemui/settings/UserTracker$Callback;

    invoke-virtual {v0, v1}, Lcom/android/systemui/settings/UserTrackerImpl;->removeCallback(Lcom/android/systemui/settings/UserTracker$Callback;)V

    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader()V
    .registers 3

    .line 362
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->stopTick()V

    .line 363
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setWatching(Z)V

    .line 364
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    if-eqz v0, :cond_18

    .line 365
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiversOn:Z

    .line 366
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 368
    :cond_18
    return-void
.end method

.method synthetic lambda$onVisibilityAggregated$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader(Z)V
    .registers 3

    .line 328
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    .line 329
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shownNow:Z

    .line 330
    if-eqz p1, :cond_10

    if-nez v0, :cond_10

    .line 331
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->resetFormats()V

    .line 332
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->refresh()V

    .line 334
    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->syncTicking()V

    .line 335
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 340
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 341
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "clock attach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 342
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "attach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 356
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 374
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 375
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v0, "config"

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 376
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 360
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "clock detach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 361
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string v1, "detach"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 369
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 370
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 525
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 526
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->update(J)V

    .line 527
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->seconds:Ljava/lang/String;

    .line 528
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1f

    move v3, v5

    goto :goto_20

    :cond_1f
    move v3, v4

    .line 530
    :goto_20
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v8

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    .line 531
    invoke-virtual {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v9

    int-to-float v9, v9

    .line 530
    invoke-static {v6, v7, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->headerLines(FFFF)[F

    move-result-object v6

    .line 532
    aget v4, v6, v4

    .line 534
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    .line 535
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    .line 536
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    .line 537
    if-eqz v3, :cond_63

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getWidth()I

    move-result v11

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v12

    sub-int/2addr v11, v12

    int-to-float v11, v11

    goto :goto_68

    :cond_63
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v11

    int-to-float v11, v11

    .line 538
    :goto_68
    iget-object v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerText:I

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 539
    iget-object v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerSeconds:I

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 540
    iget-object v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerMuted:I

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 543
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0
    :try_end_81
    .catchall {:try_start_0 .. :try_end_81} :catchall_e8

    .line 545
    :try_start_81
    iget v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    add-float v13, v7, v8

    invoke-static {v12, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v12

    .line 546
    invoke-virtual {p1, v12, v12, v11, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 547
    if-eqz v3, :cond_92

    sub-float v12, v11, v7

    sub-float/2addr v12, v8

    goto :goto_93

    :cond_92
    move v12, v11

    :goto_93
    iget-object v13, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v12, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 548
    if-eqz v3, :cond_9d

    sub-float v1, v11, v8

    goto :goto_9f

    :cond_9d
    add-float v1, v11, v7

    :goto_9f
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v4, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_a4
    .catchall {:try_start_81 .. :try_end_a4} :catchall_e3

    .line 550
    :try_start_a4
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 551
    nop

    .line 552
    aget v0, v6, v5

    .line 553
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_ae
    .catchall {:try_start_a4 .. :try_end_ae} :catchall_e8

    .line 555
    :try_start_ae
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    invoke-static {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v2

    .line 556
    invoke-virtual {p1, v2, v2, v11, v0}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 557
    if-eqz v3, :cond_ba

    sub-float/2addr v11, v10

    :cond_ba
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v11, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_bf
    .catchall {:try_start_ae .. :try_end_bf} :catchall_de

    .line 559
    :try_start_bf
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 560
    nop

    .line 561
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->description:Ljava/lang/String;

    .line 562
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_d2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_d4

    :cond_d2
    const-string v0, ""

    :goto_d4
    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_dd

    .line 563
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 567
    :cond_dd
    goto :goto_f0

    .line 559
    :catchall_de
    move-exception v0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 560
    throw v0

    .line 550
    :catchall_e3
    move-exception v1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 551
    throw v1
    :try_end_e8
    .catchall {:try_start_bf .. :try_end_e8} :catchall_e8

    .line 565
    :catchall_e8
    move-exception p1

    .line 566
    const-string v0, "ShoalQs"

    const-string v1, "header draw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 568
    :goto_f0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 486
    sub-int/2addr p4, p2

    .line 487
    :try_start_1
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p1

    .line 488
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->contentHeight()I

    move-result p2

    .line 489
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result p3

    const/4 p5, 0x1

    const/4 v0, 0x0

    if-ne p3, p5, :cond_14

    goto :goto_15

    :cond_14
    move p5, v0

    .line 491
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

    .line 492
    :goto_27
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredHeight()I

    move-result v1

    .line 493
    const/high16 v2, 0x40c00000    # 6.0f

    if-lez p3, :cond_38

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    goto :goto_39

    :cond_38
    move v3, v0

    .line 494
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

    .line 495
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    add-float/2addr v3, v4

    int-to-float v4, p3

    invoke-static {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weatherWidth(FFF)F

    move-result v3

    .line 496
    sub-float/2addr v0, v3

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    .line 498
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    if-eqz p5, :cond_5d

    const/4 v5, 0x0

    goto :goto_5e

    :cond_5d
    move v5, v4

    :goto_5e
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setPivotX(F)V

    .line 499
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->fitWidth(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setScaleX(F)V

    .line 500
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getScaleX()F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setScaleY(F)V

    .line 501
    sub-int v0, p2, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p1

    .line 502
    if-eqz p5, :cond_86

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    add-int/2addr v3, v2

    goto :goto_91

    :cond_86
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v3

    sub-int v3, p4, v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    sub-int/2addr v3, v2

    .line 503
    :goto_91
    if-eqz p5, :cond_9b

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    add-int/2addr p3, v3

    add-int/2addr v1, v0

    invoke-virtual {v2, v3, v0, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->layout(IIII)V

    goto :goto_a3

    :cond_9b
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    sub-int p3, v3, p3

    add-int/2addr v1, v0

    invoke-virtual {v2, p3, v0, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->layout(IIII)V

    .line 504
    :goto_a3
    iget-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-eqz p3, :cond_a8

    return-void

    .line 506
    :cond_a8
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredWidth()I

    move-result p3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredHeight()I

    move-result v0

    .line 507
    add-int v1, p1, p2

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillClear(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 508
    sub-int v2, p4, p3

    div-int/lit8 v2, v2, 0x2

    .line 509
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillBeside:Z

    if-eqz v3, :cond_f2

    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillFits(I)Z

    move-result p4

    if-eqz p4, :cond_f2

    .line 510
    add-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    add-int v1, p1, p2

    .line 512
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p2

    sub-int p2, v2, p2

    if-eqz p5, :cond_e6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result p4

    goto :goto_ea

    :cond_e6
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result p4

    :goto_ea
    sub-int/2addr p2, p4

    int-to-float p2, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    .line 514
    :cond_f2
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    sub-int p2, v1, v0

    add-int/2addr p3, v2

    invoke-virtual {p1, v2, p2, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->layout(IIII)V
    :try_end_fa
    .catchall {:try_start_1 .. :try_end_fa} :catchall_fb

    .line 517
    goto :goto_103

    .line 515
    :catchall_fb
    move-exception p1

    .line 516
    const-string p2, "ShoalQs"

    const-string p3, "header layout"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    :goto_103
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    .line 421
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 422
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    const/high16 v0, 0x41c00000    # 24.0f

    const/4 v1, 0x0

    if-eqz p2, :cond_d

    move p2, v1

    goto :goto_18

    :cond_d
    const/high16 p2, 0x41200000    # 10.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result p2

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    add-int/2addr p2, v2

    .line 424
    :goto_18
    :try_start_18
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 425
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const v3, -0x43777777

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 426
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 427
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 428
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->sp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 429
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-nez v2, :cond_62

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_62

    .line 430
    const/high16 v2, 0x42780000    # 62.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->shareLines(F)V

    .line 433
    :cond_62
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    const-string v3, "00:00"

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    .line 434
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    invoke-virtual {v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondsAt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    .line 435
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->update(J)V

    .line 436
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateW:F

    .line 439
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockLine(F)F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockH:F

    .line 440
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->datePaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateLine(F)F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateH:F

    .line 441
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockH:F

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateH:F

    add-float/2addr v2, v3

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textBlockH:F

    .line 443
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-nez v2, :cond_cd

    .line 444
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 445
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 444
    invoke-virtual {v2, v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->measure(II)V

    .line 447
    :cond_cd
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 448
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 447
    invoke-virtual {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->measure(II)V

    .line 449
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->collapsed:Z

    if-eqz v0, :cond_e3

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->contentHeight()I

    move-result p2

    goto :goto_f2

    :cond_e3
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillBeside:Z

    if-eqz v0, :cond_ee

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillFits(I)Z

    move-result v0

    if-eqz v0, :cond_ee

    const/4 v1, 0x1

    :cond_ee
    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->heightWith(IZ)I

    move-result p2
    :try_end_f2
    .catchall {:try_start_18 .. :try_end_f2} :catchall_f3

    .line 452
    :goto_f2
    goto :goto_fb

    .line 450
    :catchall_f3
    move-exception v0

    .line 451
    const-string v1, "ShoalQs"

    const-string v2, "header measure"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 453
    :goto_fb
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setMeasuredDimension(II)V

    .line 454
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 576
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_6b

    .line 577
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->textWidth:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 578
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->padTop:F

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontSpacing()F

    move-result v2

    add-float/2addr v1, v2

    .line 579
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    cmpl-float v1, v2, v1

    const/4 v2, 0x0

    if-lez v1, :cond_29

    return v2

    .line 580
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getLayoutDirection()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_31

    goto :goto_32

    :cond_31
    move v3, v2

    .line 581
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

    .line 582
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

    .line 584
    :cond_6b
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onVisibilityAggregated(Z)V
    .registers 3

    .line 326
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onVisibilityAggregated(Z)V

    .line 327
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Z)V

    const-string p1, "visibility"

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 336
    return-void
.end method

.method pillFits(I)Z
    .registers 6

    .line 402
    const/high16 v0, 0x42080000    # 34.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    sub-int/2addr p1, v0

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 403
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->clockW:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->secondsW:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->dateW:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 404
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3a

    const/4 v1, 0x0

    goto :goto_55

    .line 405
    :cond_3a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getMeasuredWidth()I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->px(F)I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getPaddingRight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    .line 406
    :goto_55
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_5f

    const/4 p1, 0x1

    goto :goto_60

    :cond_5f
    const/4 p1, 0x0

    :goto_60
    return p1
.end method

.method restyle()V
    .registers 2

    .line 234
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->restyle()V

    .line 235
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->weather:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->invalidate()V

    .line 236
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 237
    return-void
.end method

.method setNotesFraction(F)V
    .registers 4

    .line 1006
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    if-nez v0, :cond_5

    return-void

    .line 1007
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ringerAlpha(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setAlpha(F)V

    .line 1008
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ringerHidden(F)Z

    move-result p1

    .line 1009
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setEnabled(Z)V

    .line 1010
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->ringer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    if-eqz p1, :cond_1f

    const/4 p1, 0x4

    goto :goto_20

    .line 1011
    :cond_1f
    const/4 p1, 0x1

    .line 1010
    :goto_20
    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setImportantForAccessibility(I)V

    .line 1012
    return-void
.end method

.method setPillBeside(Z)V
    .registers 3

    .line 392
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillBeside:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 393
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillBeside:Z

    .line 394
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->requestLayout()V

    .line 395
    return-void
.end method
