.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;
.super Landroid/widget/FrameLayout;
.source "ShoalBrightnessSlider.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;
    }
.end annotation


# static fields
.field private static final A11Y_STEP:F = 0.1f

.field static final BLOCK_HEIGHT:F = 94.0f

.field static final FLOOR:Ljava/lang/String; = "auto_brightness_min_floor"

.field static final FLOOR_ENABLED:Ljava/lang/String; = "auto_brightness_min_floor_enabled"

.field static final HEIGHT:F = 56.0f

.field private static final LABEL_GAP:F = 8.0f

.field private static final LABEL_SP:F = 13.0f

.field private static final MARKER_INSET:F = 7.0f

.field private static final MARKER_WIDTH:F = 4.0f

.field static final NIGHT_TILE:Ljava/lang/String; = "BlueLightFilter"

.field private static final PILL_GAP:F = 6.0f

.field static final ROW_GAP:F = 10.0f

.field static final ROW_HEIGHT:F = 28.0f

.field private static final ROW_PAD:F = 4.0f

.field static final SHAPE:Ljava/lang/String; = "qs_brightness_slider_shape"

.field static final SHOW_AUTO:Ljava/lang/String; = "qs_show_auto_brightness"

.field private static final SUN_SIZE:F = 18.0f

.field private static final SUN_START:F = 18.0f

.field private static final TOAST_MS:J = 0x7d0L

.field private static final VALUE_SP:F = 12.5f


# instance fields
.field private final auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

.field private autoLabel:Ljava/lang/CharSequence;

.field private autoMode:Z

.field private final belowPaint:Landroid/graphics/Paint;

.field private final controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

.field private final density:F

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private draggingFloor:Z

.field private final fillBounds:[F

.field private final fillPaint:Landroid/graphics/Paint;

.field private final fillPath:Landroid/graphics/Path;

.field private final fillRect:Landroid/graphics/Path;

.field private floorDragBaseline:F

.field private floorEnabled:Z

.field private floorLevel:F

.field private final floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

.field private floorPreview:Z

.field private gaveUp:Z

.field private final hairlinePaint:Landroid/graphics/Paint;

.field private final haptics:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

.field private inRow:Z

.field private known:Z

.field private label:Ljava/lang/CharSequence;

.field private labelLocale:Ljava/util/Locale;

.field private final labelPaint:Landroid/graphics/Paint;

.field private labelPercentText:Ljava/lang/String;

.field private lastLabelPercent:I

.field private lastToast:J

.field private level:F

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private final markerPaint:Landroid/graphics/Paint;

.field private final night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

.field private final nightCallback:Lcom/android/systemui/plugins/qs/QSTile$Callback;

.field private nightMode:I

.field private nightTile:Lcom/android/systemui/plugins/qs/QSTile;

.field private nightTinted:Z

.field private observer:Landroid/database/ContentObserver;

.field private overridden:Z

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private raySize:F

.field private rayX:F

.field private rayY:F

.field private final rect:Landroid/graphics/RectF;

.field private restrictedNow:Z

.field private rowAlpha:F

.field private final rowMetrics:Landroid/graphics/Paint$FontMetrics;

.field private rowSpace:F

.field private shape:I

.field private showAuto:Z

.field private final sunPaint:Landroid/graphics/Paint;

.field private final sunRays:[F

.field private title:Ljava/lang/CharSequence;

.field private final touchSlop:I

.field private final trackPaint:Landroid/graphics/Paint;

.field private final trackPath:Landroid/graphics/Path;

.field private user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field private userReceiver:Landroid/content/BroadcastReceiver;

.field private final valuePaint:Landroid/graphics/Paint;

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method static bridge synthetic -$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->listening:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetobserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/database/ContentObserver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/graphics/RectF;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rect:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuserReceiver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfitRowHeight(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/graphics/Paint;F)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fitRowHeight(Landroid/graphics/Paint;F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnightIcon(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightIcon(Lcom/android/systemui/plugins/qs/QSTile$State;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadSettings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->readSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrebindUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rebindUser()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msameUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msp(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;F)F
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sp(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smrowFit(FF)F
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowFit(FF)F

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 8

    .line 146
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 93
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->main:Landroid/os/Handler;

    .line 94
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPaint:Landroid/graphics/Paint;

    .line 95
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillPaint:Landroid/graphics/Paint;

    .line 96
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->belowPaint:Landroid/graphics/Paint;

    .line 97
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->markerPaint:Landroid/graphics/Paint;

    .line 98
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    .line 99
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    .line 102
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 103
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->lastLabelPercent:I

    .line 106
    const/4 v0, 0x2

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillBounds:[F

    .line 107
    const/16 v2, 0x20

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    .line 108
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->raySize:F

    .line 109
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPath:Landroid/graphics/Path;

    .line 110
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillRect:Landroid/graphics/Path;

    .line 111
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillPath:Landroid/graphics/Path;

    .line 112
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rect:Landroid/graphics/RectF;

    .line 130
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    .line 131
    const/4 v2, 0x0

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->shape:I

    .line 135
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    .line 143
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    .line 523
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightCallback:Lcom/android/systemui/plugins/qs/QSTile$Callback;

    .line 147
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 148
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->density:F

    .line 149
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->touchSlop:I

    .line 150
    nop

    .line 152
    :try_start_a7
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p2

    .line 153
    if-eqz p2, :cond_b2

    invoke-virtual {p2}, Landroid/view/Display;->getDisplayId()I

    move-result p2
    :try_end_b1
    .catchall {:try_start_a7 .. :try_end_b1} :catchall_b4

    goto :goto_b3

    :cond_b2
    move p2, v2

    .line 156
    :goto_b3
    goto :goto_b6

    .line 154
    :catchall_b4
    move-exception p2

    move p2, v2

    .line 157
    :goto_b6
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-direct {v3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    .line 158
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;)V

    .line 159
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->haptics:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

    .line 160
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 161
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    const/16 v3, 0x1f4

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 162
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    const/16 v3, 0x190

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 163
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setWillNotDraw(Z)V

    .line 164
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setClipChildren(Z)V

    .line 166
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-direct {p2, p0, p1, v2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/content/Context;IZ)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    .line 167
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    invoke-virtual {p2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    invoke-virtual {p2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 169
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/16 v3, 0x8

    invoke-virtual {p2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setVisibility(I)V

    .line 170
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-direct {p2, p0, p1, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/content/Context;IZ)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    .line 171
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    invoke-virtual {p2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-direct {p2, p0, p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/content/Context;IZ)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    .line 173
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setFocusable(Z)V

    .line 178
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setClickable(Z)V

    .line 179
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget-boolean p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-eqz p1, :cond_15c

    goto :goto_15d

    :cond_15c
    move v2, v3

    :goto_15d
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setVisibility(I)V

    .line 180
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restyle()V

    .line 181
    return-void
.end method

.method private acceptsInput()Z
    .registers 3

    .line 463
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->listening:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1e

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return v0
.end method

.method private applyNight()V
    .registers 6

    .line 578
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    move v0, v1

    goto :goto_17

    :cond_16
    move v0, v2

    .line 579
    :goto_17
    if-nez v0, :cond_21

    .line 580
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setVisibility(I)V

    .line 581
    return-void

    .line 583
    :cond_21
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    if-eqz v3, :cond_29

    move v3, v1

    goto :goto_2a

    :cond_29
    move v3, v2

    :goto_2a
    iput-boolean v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    .line 584
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTinted:Z

    iput-boolean v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->iconLit:Z

    .line 585
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->nightPillText(I)Ljava/lang/String;

    move-result-object v0

    .line 586
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    goto :goto_42

    :cond_3e
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_42
    iput-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    .line 587
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_67

    .line 588
    :cond_57
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "Eye comfort shield"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "quick_settings_eyecomfortshield_detail_title"

    invoke-static {v0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 589
    :goto_67
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_73

    .line 590
    const-string v1, "Scheduled"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_80

    .line 591
    :cond_73
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    if-ne v3, v1, :cond_7a

    const-string v1, "On"

    goto :goto_7c

    :cond_7a
    const-string v1, "Off"

    :goto_7c
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 592
    :goto_80
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 593
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_ad

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setVisibility(I)V

    .line 594
    :cond_ad
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->requestLayout()V

    .line 595
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->invalidate()V

    .line 596
    return-void
.end method

.method private static automatic(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 457
    const-string v0, "screen_brightness_mode"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    move v1, v0

    :cond_b
    return v1
.end method

.method private bindNight(Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 5

    .line 539
    const-string v0, "ShoalQs"

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    if-ne p1, v1, :cond_a

    .line 540
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->applyNight()V

    .line 541
    return-void

    .line 544
    :cond_a
    :try_start_a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightCallback:Lcom/android/systemui/plugins/qs/QSTile$Callback;

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    .line 547
    :cond_15
    goto :goto_1c

    .line 545
    :catchall_16
    move-exception v1

    .line 546
    const-string v2, "brightness: night unbind"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 548
    :goto_1c
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    .line 549
    nop

    .line 551
    const/4 v1, 0x0

    if-eqz p1, :cond_39

    .line 552
    :try_start_22
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightCallback:Lcom/android/systemui/plugins/qs/QSTile$Callback;

    invoke-interface {p1, v2}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 553
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v1

    .line 554
    if-eqz v1, :cond_39

    invoke-virtual {v1}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v1
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_32

    goto :goto_39

    .line 556
    :catchall_32
    move-exception p1

    .line 557
    const-string v2, "brightness: night bind"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3a

    .line 558
    :cond_39
    :goto_39
    nop

    .line 559
    :goto_3a
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightIcon(Lcom/android/systemui/plugins/qs/QSTile$State;)V

    .line 560
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->applyNight()V

    .line 561
    return-void
.end method

.method private canChange()Z
    .registers 3

    .line 937
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->acceptsInput()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_20

    .line 938
    :cond_c
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restricted()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 939
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAdminSupport()V

    .line 940
    return v1

    .line 942
    :cond_16
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->overridden:Z

    if-eqz v0, :cond_1e

    .line 943
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showOverrideToast()V

    .line 944
    return v1

    .line 946
    :cond_1e
    const/4 v0, 0x1

    return v0

    .line 937
    :cond_20
    :goto_20
    return v1
.end method

.method private canToggle()Z
    .registers 3

    .line 467
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->acceptsInput()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1a

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restricted()Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0
.end method

.method private corner()F
    .registers 3

    .line 736
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->shape:I

    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->cornerDp(IF)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v0

    return v0
.end method

.method private dp(F)F
    .registers 3

    .line 213
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawLabelRow(Landroid/graphics/Canvas;I)V
    .registers 21

    .line 768
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p2

    iget v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_e

    return-void

    .line 769
    :cond_e
    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v3

    .line 770
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v5

    .line 771
    iget v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->percent(F)I

    move-result v6

    .line 772
    iget v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->lastLabelPercent:I

    if-eq v6, v7, :cond_39

    .line 773
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "%"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPercentText:Ljava/lang/String;

    .line 774
    iput v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->lastLabelPercent:I

    .line 776
    :cond_39
    iget-object v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPercentText:Ljava/lang/String;

    .line 777
    iget-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->title:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 778
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getAlpha()I

    move-result v8

    iget-object v9, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getAlpha()I

    move-result v9

    .line 779
    iget-object v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    iget-object v11, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v11

    int-to-float v11, v11

    iget v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 780
    iget-object v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    iget-object v11, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessValue:I

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v11

    int-to-float v11, v11

    iget v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 781
    iget-object v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    iget-object v11, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    .line 782
    iget-object v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 783
    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v3, v12

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v13, v13, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v14, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v14, v14, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v13, v14

    div-float/2addr v13, v12

    sub-float v13, v3, v13

    .line 784
    iget-object v14, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    iget-object v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 785
    iget-object v14, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v14, v14, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v15, v15, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v14, v15

    div-float/2addr v14, v12

    sub-float/2addr v3, v14

    .line 786
    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v1, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v12

    .line 787
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 789
    :try_start_b9
    iget v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowSpace:F

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v16

    add-float v16, v10, v16

    add-float v4, v16, v11

    invoke-static {v15, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowFit(FF)F

    move-result v4

    if-eqz v5, :cond_ce

    int-to-float v15, v0

    sub-float/2addr v15, v12

    goto :goto_cf

    :cond_ce
    move v15, v12

    :goto_cf
    move/from16 v16, v5

    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v17, v10

    const/4 v10, 0x0

    invoke-virtual {v2, v4, v5, v15, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 790
    if-eqz v16, :cond_f2

    .line 791
    int-to-float v0, v0

    sub-float/2addr v0, v12

    sub-float v0, v0, v17

    iget-object v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v7, v0, v13, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 792
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v4

    sub-float/2addr v0, v4

    sub-float/2addr v0, v11

    iget-object v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_105

    .line 794
    :cond_f2
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v7, v12, v13, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 795
    add-float v12, v12, v17

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v0

    add-float/2addr v12, v0

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6, v12, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_105
    .catchall {:try_start_b9 .. :try_end_105} :catchall_114

    .line 798
    :goto_105
    invoke-virtual {v2, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 799
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 800
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 801
    nop

    .line 802
    return-void

    .line 798
    :catchall_114
    move-exception v0

    invoke-virtual {v2, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 799
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 800
    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 801
    throw v0
.end method

.method private drawSun(Landroid/graphics/Canvas;FFFII)V
    .registers 14

    .line 852
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 853
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    int-to-float p6, p6

    invoke-static {p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result p5

    int-to-float p5, p5

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p5, v1

    mul-float/2addr p6, p5

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 854
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 855
    const p5, 0x3e4ccccd    # 0.2f

    mul-float/2addr p5, p4

    iget-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 856
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 857
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    const p6, 0x3dcccccd    # 0.1f

    mul-float/2addr p6, p4

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 859
    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rayX:F

    cmpl-float p5, p2, p5

    if-nez p5, :cond_4a

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rayY:F

    cmpl-float p5, p3, p5

    if-nez p5, :cond_4a

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->raySize:F

    cmpl-float p5, p4, p5

    if-eqz p5, :cond_96

    .line 860
    :cond_4a
    const p5, 0x3eae147b    # 0.34f

    mul-float/2addr p5, p4

    const p6, 0x3ef5c28f    # 0.48f

    mul-float/2addr p6, p4

    .line 861
    const/4 v0, 0x0

    :goto_53
    const/16 v1, 0x8

    if-ge v0, v1, :cond_90

    .line 862
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    div-double/2addr v1, v3

    .line 863
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 864
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    mul-int/lit8 v4, v0, 0x4

    mul-float v5, v3, p5

    add-float/2addr v5, p2

    aput v5, v2, v4

    .line 865
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    add-int/lit8 v5, v4, 0x1

    mul-float v6, v1, p5

    add-float/2addr v6, p3

    aput v6, v2, v5

    .line 866
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    add-int/lit8 v5, v4, 0x2

    mul-float/2addr v3, p6

    add-float/2addr v3, p2

    aput v3, v2, v5

    .line 867
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    add-int/lit8 v4, v4, 0x3

    mul-float/2addr v1, p6

    add-float/2addr v1, p3

    aput v1, v2, v4

    .line 861
    add-int/lit8 v0, v0, 0x1

    goto :goto_53

    .line 869
    :cond_90
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rayX:F

    .line 870
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rayY:F

    .line 871
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->raySize:F

    .line 873
    :cond_96
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunRays:[F

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sunPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    .line 874
    return-void
.end method

.method private drawTrack(Landroid/graphics/Canvas;IFF)V
    .registers 26

    .line 809
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    if-lez v2, :cond_178

    const/4 v7, 0x0

    cmpg-float v3, p4, v7

    if-gtz v3, :cond_f

    goto/16 :goto_178

    .line 810
    :cond_f
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v8

    .line 811
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->enabledForUser()Z

    move-result v3

    if-eqz v3, :cond_1c

    const/16 v3, 0xff

    goto :goto_1e

    :cond_1c
    const/16 v3, 0x80

    :goto_1e
    move v9, v3

    .line 812
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v10, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 813
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPaint:Landroid/graphics/Paint;

    int-to-float v11, v9

    iget v4, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessTrack:I

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v4, v12

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 814
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillPaint:Landroid/graphics/Paint;

    iget v4, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessFill:I

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v12

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 815
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPath:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 816
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->edge()F

    move-result v13

    .line 817
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillBounds:[F

    .line 818
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    int-to-float v15, v2

    invoke-static {v3, v15, v13, v8, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fill(FFFZ[F)V

    .line 819
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 820
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 821
    const/16 v16, 0x1

    aget v2, v14, v16

    const/16 v17, 0x0

    aget v3, v14, v17

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7e

    aget v2, v14, v17

    aget v4, v14, v16

    add-float v5, p3, p4

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillPaint:Landroid/graphics/Paint;

    move/from16 v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 823
    :cond_7e
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showFloor()Z

    move-result v1

    const/high16 v18, 0x40000000    # 2.0f

    if-eqz v1, :cond_112

    .line 824
    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-static {v1, v15, v13, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->floorX(FFFZ)F

    move-result v1

    .line 825
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v13

    .line 826
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->corner()F

    move-result v3

    div-float v2, v2, v18

    add-float v4, v13, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 827
    sub-float v4, v15, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v19

    .line 828
    move v1, v2

    if-eqz v8, :cond_b8

    move/from16 v2, v19

    goto :goto_b9

    :cond_b8
    move v2, v7

    :goto_b9
    if-eqz v8, :cond_bd

    move v4, v15

    goto :goto_bf

    :cond_bd
    move/from16 v4, v19

    .line 829
    :goto_bf
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->belowPaint:Landroid/graphics/Paint;

    iget v5, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessBelowFloor:I

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v12

    mul-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 830
    cmpl-float v3, v4, v2

    if-lez v3, :cond_e4

    add-float v5, p3, p4

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->belowPaint:Landroid/graphics/Paint;

    move/from16 v3, p3

    move/from16 v20, v12

    move v12, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_e9

    :cond_e4
    move/from16 v20, v12

    move v12, v1

    move-object/from16 v1, p1

    .line 831
    :goto_e9
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->markerPaint:Landroid/graphics/Paint;

    iget v3, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v3

    int-to-float v3, v3

    div-float v3, v3, v20

    mul-float/2addr v11, v3

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 832
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rect:Landroid/graphics/RectF;

    sub-float v3, v19, v12

    add-float v4, p3, v13

    add-float v5, v19, v12

    add-float v6, p3, p4

    sub-float/2addr v6, v13

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 833
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->markerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_114

    .line 823
    :cond_112
    move-object/from16 v1, p1

    .line 835
    :goto_114
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 836
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v4

    .line 837
    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    if-eqz v8, :cond_129

    sub-float v2, v15, v2

    div-float v3, v4, v18

    sub-float/2addr v2, v3

    goto :goto_12c

    :cond_129
    div-float v3, v4, v18

    add-float/2addr v2, v3

    .line 842
    :goto_12c
    aget v3, v14, v16

    aget v5, v14, v17

    cmpl-float v3, v3, v5

    if-lez v3, :cond_141

    aget v3, v14, v17

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_141

    aget v3, v14, v16

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_141

    goto :goto_143

    :cond_141
    move/from16 v16, v17

    .line 843
    :goto_143
    div-float v3, p4, v18

    add-float v3, p3, v3

    iget-boolean v5, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->useAccent:Z

    if-nez v5, :cond_151

    if-eqz v16, :cond_14e

    goto :goto_151

    :cond_14e
    iget v5, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    goto :goto_153

    :cond_151
    :goto_151
    iget v5, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    :goto_153
    move v6, v9

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->drawSun(Landroid/graphics/Canvas;FFFII)V

    .line 845
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float v1, v1, v18

    .line 846
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->corner()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 847
    add-float v2, p3, v1

    sub-float v3, v15, v1

    add-float v4, p3, p4

    sub-float/2addr v4, v1

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    move v6, v5

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 848
    return-void

    .line 809
    :cond_178
    :goto_178
    return-void
.end method

.method private edge()F
    .registers 3

    .line 749
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->corner()F

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private enabledForUser()Z
    .registers 2

    .line 636
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restrictedNow:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private finishDrag()V
    .registers 6

    .line 265
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 266
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    .line 268
    :try_start_7
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->writeFloor()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_16

    .line 270
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    if-eqz v0, :cond_23

    .line 271
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    .line 272
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    goto :goto_23

    .line 270
    :catchall_16
    move-exception v0

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    if-eqz v2, :cond_22

    .line 271
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    .line 272
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 274
    :cond_22
    throw v0

    .line 276
    :cond_23
    :goto_23
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    if-eqz v0, :cond_40

    .line 277
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    .line 278
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->commit(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    goto :goto_40

    .line 279
    :cond_3b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 281
    :cond_40
    :goto_40
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    .line 282
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setBrightnessMirror(Z)V

    .line 283
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_54

    .line 284
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 285
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    .line 287
    :cond_54
    return-void
.end method

.method private fitRowHeight(Landroid/graphics/Paint;F)V
    .registers 6

    .line 676
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 677
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 678
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, v1

    .line 679
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    cmpl-float v2, v0, v2

    if-lez v2, :cond_24

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v1

    mul-float/2addr p2, v1

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 680
    :cond_24
    return-void
.end method

.method private fracAt(F)F
    .registers 5

    .line 987
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->edge()F

    move-result v1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v2

    invoke-static {p1, v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fracAt(FFFZ)F

    move-result p1

    return p1
.end method

.method private moveFloor(F)V
    .registers 4

    .line 963
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    .line 964
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorDragBaseline:F

    cmpl-float v0, p1, v0

    const/4 v1, 0x0

    if-lez v0, :cond_10

    .line 965
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    .line 966
    invoke-direct {p0, p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    goto :goto_20

    .line 967
    :cond_10
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    if-eqz p1, :cond_20

    .line 968
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    .line 969
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorDragBaseline:F

    invoke-direct {p0, p1, v1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    .line 970
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 972
    :cond_20
    :goto_20
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 973
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 974
    return-void
.end method

.method private nightIcon(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 4

    .line 564
    if-nez p1, :cond_3

    return-void

    .line 566
    :cond_3
    :try_start_3
    iget-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    iget-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/qs/QSTile$Icon;

    goto :goto_12

    :cond_11
    move-object v0, v1

    .line 567
    :goto_12
    if-nez v0, :cond_16

    iget-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    .line 568
    :cond_16
    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/plugins/qs/QSTile$Icon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->own(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 569
    :cond_28
    if-eqz v1, :cond_32

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_33

    .line 572
    :cond_32
    goto :goto_3b

    .line 570
    :catchall_33
    move-exception p1

    .line 571
    const-string v0, "ShoalQs"

    const-string v1, "brightness: night icon"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 573
    :goto_3b
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->invalidate()V

    .line 574
    return-void
.end method

.method private onNight(Z)Z
    .registers 8

    .line 599
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->acceptsInput()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_64

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_10

    goto :goto_64

    .line 601
    :cond_10
    const/4 v0, 0x1

    if-eqz p1, :cond_2d

    .line 602
    :try_start_13
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->nightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 603
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->tileHaptics(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 604
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longPressHaptic(Landroid/view/View;)V

    goto :goto_3c

    .line 608
    :cond_2d
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTile:Lcom/android/systemui/plugins/qs/QSTile;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    if-nez v4, :cond_36

    move v1, v0

    :cond_36
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    const/4 v5, 0x0

    invoke-static {v2, v3, v1, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V
    :try_end_3c
    .catchall {:try_start_13 .. :try_end_3c} :catchall_3d

    .line 612
    :cond_3c
    :goto_3c
    goto :goto_63

    .line 610
    :catchall_3d
    move-exception v1

    .line 611
    if-eqz p1, :cond_43

    const-string p1, "long "

    goto :goto_45

    :cond_43
    const-string p1, ""

    :goto_45
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "brightness: night "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "click"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "ShoalQs"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 613
    :goto_63
    return v0

    .line 599
    :cond_64
    :goto_64
    return v1
.end method

.method private static pillExtraScale(FFF)F
    .registers 4

    .line 672
    sub-float p2, p0, p2

    const v0, 0x3ee66666    # 0.45f

    mul-float/2addr p0, v0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowFit(FF)F

    move-result p0

    return p0
.end method

.method private progressVelocity()F
    .registers 4

    .line 992
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 993
    :cond_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 994
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->edge()F

    move-result v2

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 995
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    div-float/2addr v1, v0

    return v1
.end method

.method private readFloor()V
    .registers 4

    .line 425
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    if-nez v0, :cond_9

    goto :goto_3d

    .line 427
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 428
    const-string v1, "auto_brightness_min_floor_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v2, 0x1

    :cond_1b
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    .line 429
    const-string v1, "auto_brightness_min_floor"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    .line 430
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->levelOf(F)F

    move-result v0

    .line 431
    cmpl-float v1, v0, v0

    if-nez v1, :cond_30

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F
    :try_end_30
    .catchall {:try_start_9 .. :try_end_30} :catchall_31

    .line 434
    :cond_30
    goto :goto_39

    .line 432
    :catchall_31
    move-exception v0

    .line 433
    const-string v1, "ShoalQs"

    const-string v2, "brightness: floor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 435
    :goto_39
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 436
    return-void

    .line 425
    :cond_3d
    :goto_3d
    return-void
.end method

.method private readSettings()V
    .registers 5

    .line 403
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 405
    :try_start_8
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->automatic(Landroid/content/ContentResolver;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    .line 406
    const-string v1, "qs_show_auto_brightness"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_19

    goto :goto_1a

    :cond_19
    move v2, v3

    :goto_1a
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    .line 407
    const-string v1, "qs_brightness_slider_shape"

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 408
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->shape:I

    if-eq v1, v2, :cond_2b

    .line 409
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->shape:I

    .line 410
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rebuildTrack()V

    .line 412
    :cond_2b
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortMode(Landroid/content/ContentResolver;)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    .line 413
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTinted:Z
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_38

    .line 416
    goto :goto_40

    .line 414
    :catchall_38
    move-exception v0

    .line 415
    const-string v1, "ShoalQs"

    const-string v2, "brightness: settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 417
    :goto_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->readFloor()V

    .line 418
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->applyNight()V

    .line 419
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 420
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->requestLayout()V

    .line 421
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 422
    return-void
.end method

.method private rebindUser()V
    .registers 5

    .line 354
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 356
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    if-eqz v0, :cond_12

    :cond_d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 357
    :cond_12
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPreview:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    .line 358
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->finishDrag()V

    .line 362
    :cond_1b
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    .line 363
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refreshForUser()V

    .line 364
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->stopObserving()V

    .line 365
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 366
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightTinted:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    .line 367
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->nightMode:I

    .line 368
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    .line 369
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restrictedNow:Z

    .line 370
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v0

    if-nez v0, :cond_52

    .line 371
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 372
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->bindNight(Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 373
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 374
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 375
    return-void

    .line 377
    :cond_52
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restricted()Z

    .line 379
    :try_start_55
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 380
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$2;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->main:Landroid/os/Handler;

    invoke-direct {v2, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Landroid/os/Handler;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    .line 386
    const-string v2, "screen_brightness_mode"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 388
    const-string v2, "auto_brightness_min_floor"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 389
    const-string v2, "auto_brightness_min_floor_enabled"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 390
    const-string v2, "qs_brightness_slider_shape"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 391
    const-string v2, "qs_show_auto_brightness"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 392
    const-string v2, "blue_light_filter"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 393
    const-string v2, "blue_light_filter_scheduled"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 394
    const-string v2, "blue_light_filter_type"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_be
    .catchall {:try_start_55 .. :try_end_be} :catchall_bf

    .line 397
    goto :goto_c7

    .line 395
    :catchall_bf
    move-exception v0

    .line 396
    const-string v1, "ShoalQs"

    const-string v2, "brightness: settings observer"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_c7
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->readSettings()V

    .line 399
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const-string v1, "BlueLightFilter"

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->findTile(Ljava/lang/String;)Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->bindNight(Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 400
    return-void
.end method

.method private rebuildTrack()V
    .registers 10

    .line 740
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    .line 741
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackTop()F

    move-result v3

    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->corner()F

    move-result v6

    .line 742
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 743
    if-lez v0, :cond_26

    move v2, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPath:Landroid/graphics/Path;

    int-to-float v4, v0

    add-float v5, v3, v2

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 744
    :cond_26
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 745
    return-void
.end method

.method private refreshLabels()V
    .registers 5

    .line 185
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelLocale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    .line 187
    :cond_d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelLocale:Ljava/util/Locale;

    if-eqz v1, :cond_13

    const/4 v1, 0x1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    .line 188
    :goto_14
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelLocale:Ljava/util/Locale;

    .line 189
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 190
    const-string v2, "Display brightness"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "accessibility_brightness"

    invoke-static {v0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->label:Ljava/lang/CharSequence;

    .line 191
    const-string v2, "Brightness"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "quick_settings_brightness_dialog_title"

    invoke-static {v0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->title:Ljava/lang/CharSequence;

    .line 193
    const-string v2, "Adaptive brightness"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sec_brightness_auto_brightness_title"

    invoke-static {v0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoLabel:Ljava/lang/CharSequence;

    .line 194
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->label:Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 195
    if-eqz v1, :cond_4e

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->applyNight()V

    .line 196
    :cond_4e
    return-void
.end method

.method private refreshModes()V
    .registers 4

    .line 472
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 474
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->automatic(Landroid/content/ContentResolver;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_16

    .line 477
    goto :goto_1e

    .line 475
    :catchall_16
    move-exception v0

    .line 476
    const-string v1, "ShoalQs"

    const-string v2, "brightness: auto read"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 478
    :goto_1e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->readFloor()V

    .line 479
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    if-eqz v0, :cond_28

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 480
    :cond_28
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 481
    return-void
.end method

.method private restricted()Z
    .registers 5

    .line 921
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 922
    if-eqz v1, :cond_19

    const-string v2, "no_config_brightness"

    invoke-virtual {v1, v2}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v1
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_1a

    if-eqz v1, :cond_18

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 926
    :cond_19
    :goto_19
    goto :goto_23

    .line 923
    :catchall_1a
    move-exception v1

    .line 924
    const-string v2, "ShoalQs"

    const-string v3, "brightness: restriction check"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 925
    nop

    .line 927
    :goto_23
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restrictedNow:Z

    if-eq v0, v1, :cond_2f

    .line 928
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restrictedNow:Z

    .line 929
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 930
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 932
    :cond_2f
    return v0
.end method

.method private static rowFit(FF)F
    .registers 3

    .line 666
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

.method private rtl()Z
    .registers 3

    .line 753
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method private sameUser()Z
    .registers 2

    .line 305
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private setLevel(FZZ)V
    .registers 6

    .line 950
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clamp01(F)F

    move-result p1

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showFloor()Z

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->clampToFloor(FFZ)F

    move-result p1

    .line 951
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1c

    .line 952
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    .line 953
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updateState()V

    .line 954
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 958
    :cond_1c
    if-eqz p2, :cond_33

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    if-nez v1, :cond_2f

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    if-eqz v1, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v1, 0x0

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    :goto_30
    invoke-virtual {p1, p2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setTemporary(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    .line 959
    :cond_33
    if-eqz p3, :cond_40

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    invoke-virtual {p1, p2, p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->commit(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    .line 960
    :cond_40
    return-void
.end method

.method private showAdminSupport()V
    .registers 4

    .line 907
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SHOW_ADMIN_SUPPORT_DETAILS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.app.extra.RESTRICTION"

    const-string v2, "no_config_brightness"

    .line 908
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 909
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 910
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 911
    if-eqz v1, :cond_20

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 914
    :cond_20
    goto :goto_29

    .line 912
    :catchall_21
    move-exception v0

    .line 913
    const-string v1, "ShoalQs"

    const-string v2, "brightness: admin support"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 915
    :goto_29
    return-void
.end method

.method private showFloor()Z
    .registers 3

    .line 225
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->showFloor(ZZ)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private showOverrideToast()V
    .registers 8

    .line 889
    const-string v0, "ShoalQs"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 890
    iget-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->lastToast:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-gez v3, :cond_11

    return-void

    .line 891
    :cond_11
    iput-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->lastToast:J

    .line 893
    :try_start_13
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "brightness_unable_adjust_msg"

    const-string v3, "string"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 894
    if-nez v1, :cond_29

    .line 895
    const-string v1, "brightness: overridden by the top app (no framework string)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    return-void

    .line 898
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_35
    .catchall {:try_start_13 .. :try_end_35} :catchall_36

    .line 901
    goto :goto_3c

    .line 899
    :catchall_36
    move-exception v1

    .line 900
    const-string v2, "brightness: override toast"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 902
    :goto_3c
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 217
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private stopObserving()V
    .registers 6

    .line 336
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    if-eqz v0, :cond_24

    .line 338
    const/4 v0, 0x3

    new-array v1, v0, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    aput-object v4, v1, v2

    move v2, v3

    :goto_17
    if-ge v2, v0, :cond_24

    aget-object v4, v1, v2

    .line 339
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->cancelPendingInputEvents()V

    .line 340
    invoke-virtual {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setPressed(Z)V

    .line 338
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 344
    :cond_24
    :try_start_24
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_35
    .catchall {:try_start_24 .. :try_end_35} :catchall_36

    .line 347
    :cond_35
    goto :goto_3e

    .line 345
    :catchall_36
    move-exception v0

    .line 346
    const-string v1, "ShoalQs"

    const-string v2, "brightness: observer off"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 348
    :goto_3e
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->observer:Landroid/database/ContentObserver;

    .line 349
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 350
    return-void
.end method

.method private static string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 200
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 201
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 204
    :cond_19
    goto :goto_1b

    .line 202
    :catchall_1a
    move-exception p0

    .line 205
    :goto_1b
    return-object p2
.end method

.method private toggleAuto()V
    .registers 5

    .line 484
    const-string v0, "ShoalQs"

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->canToggle()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    .line 486
    :cond_9
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "screen_brightness_mode"

    .line 487
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    if-eqz v3, :cond_19

    const/4 v3, 0x0

    goto :goto_1a

    .line 488
    :cond_19
    const/4 v3, 0x1

    .line 486
    :goto_1a
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 489
    const-string v1, "brightness: auto toggle rejected"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catchall {:try_start_9 .. :try_end_25} :catchall_26

    goto :goto_2c

    .line 491
    :catchall_26
    move-exception v1

    .line 492
    :try_start_27
    const-string v2, "brightness: auto toggle"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_31

    .line 494
    :cond_2c
    :goto_2c
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 495
    nop

    .line 496
    return-void

    .line 494
    :catchall_31
    move-exception v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 495
    throw v0
.end method

.method private toggleFloor()V
    .registers 6

    .line 499
    const-string v0, "ShoalQs"

    const-string v1, "auto_brightness_min_floor"

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->canToggle()Z

    move-result v2

    if-eqz v2, :cond_81

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    if-nez v2, :cond_10

    goto/16 :goto_81

    .line 501
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 502
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->automatic(Landroid/content/ContentResolver;)Z

    move-result v3
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_71

    if-nez v3, :cond_22

    .line 517
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 502
    return-void

    .line 504
    :cond_22
    :try_start_22
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    if-nez v3, :cond_52

    invoke-static {v2, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_52

    .line 505
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z
    :try_end_2e
    .catchall {:try_start_22 .. :try_end_2e} :catchall_71

    if-nez v3, :cond_34

    .line 517
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 505
    return-void

    .line 506
    :cond_34
    :try_start_34
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    invoke-virtual {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->linearOf(F)F

    move-result v3

    .line 507
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_4e

    invoke-static {v2, v1, v3}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 508
    invoke-static {v2, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_4c
    .catchall {:try_start_34 .. :try_end_4c} :catchall_71

    if-nez v1, :cond_52

    .line 517
    :cond_4e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 508
    return-void

    .line 510
    :cond_52
    :try_start_52
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v1
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_71

    if-nez v1, :cond_5c

    .line 517
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 510
    return-void

    .line 511
    :cond_5c
    :try_start_5c
    const-string v1, "auto_brightness_min_floor_enabled"

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    if-eqz v3, :cond_64

    const/4 v3, 0x0

    goto :goto_65

    :cond_64
    const/4 v3, 0x1

    :goto_65
    invoke-static {v2, v1, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_77

    .line 512
    const-string v1, "brightness: floor toggle rejected"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_70
    .catchall {:try_start_5c .. :try_end_70} :catchall_71

    goto :goto_77

    .line 514
    :catchall_71
    move-exception v1

    .line 515
    :try_start_72
    const-string v2, "brightness: floor toggle"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_77
    .catchall {:try_start_72 .. :try_end_77} :catchall_7c

    .line 517
    :cond_77
    :goto_77
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 518
    nop

    .line 519
    return-void

    .line 517
    :catchall_7c
    move-exception v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 518
    throw v0

    .line 499
    :cond_81
    :goto_81
    return-void
.end method

.method private touch(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 999
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1000
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x42000000    # 32.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_1d8

    .line 1083
    return v3

    .line 1080
    :pswitch_15
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->finishDrag()V

    .line 1081
    return v3

    .line 1014
    :pswitch_19
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->inRow:Z

    if-eqz v0, :cond_4e

    .line 1016
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downY:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 1017
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    if-nez v1, :cond_4d

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->touchSlop:I

    int-to-float v1, v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4d

    cmpl-float p1, v0, p1

    if-lez p1, :cond_4d

    .line 1018
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    .line 1019
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 1020
    if-eqz p1, :cond_4d

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1022
    :cond_4d
    return v3

    .line 1024
    :cond_4e
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    if-eqz v0, :cond_65

    .line 1025
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fracAt(F)F

    move-result p1

    .line 1026
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_63

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->moveFloor(F)V

    .line 1027
    :cond_63
    goto/16 :goto_13c

    :cond_65
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    if-eqz v0, :cond_87

    .line 1028
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fracAt(F)F

    move-result p1

    .line 1029
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_13b

    .line 1030
    invoke-direct {p0, p1, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    .line 1031
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->haptics:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->progressVelocity()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->onProgress(FF)V

    goto/16 :goto_13b

    .line 1033
    :cond_87
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    if-nez v0, :cond_13b

    .line 1034
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downX:F

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downY:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 1035
    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->touchSlop:I

    int-to-float v5, v5

    cmpl-float v5, v0, v5

    if-lez v5, :cond_130

    cmpl-float v0, v0, v4

    if-lez v0, :cond_130

    .line 1036
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showFloor()Z

    move-result v0

    if-eqz v0, :cond_cf

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downX:F

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    int-to-float v6, v0

    .line 1037
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->edge()F

    move-result v7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v8

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v9

    .line 1036
    invoke-static/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->grabsFloor(FFFFZF)Z

    move-result v0

    if-eqz v0, :cond_cf

    move v0, v3

    goto :goto_d0

    :cond_cf
    move v0, v2

    .line 1038
    :goto_d0
    if-nez v0, :cond_db

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->canChange()Z

    move-result v1

    if-nez v1, :cond_db

    .line 1039
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    .line 1040
    return v3

    .line 1042
    :cond_db
    if-eqz v0, :cond_f0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->acceptsInput()Z

    move-result v1

    if-eqz v1, :cond_ed

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restricted()Z

    move-result v1

    if-nez v1, :cond_ed

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    if-nez v1, :cond_f0

    .line 1043
    :cond_ed
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    .line 1044
    return v3

    .line 1046
    :cond_f0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 1047
    if-eqz v1, :cond_f9

    invoke-interface {v1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1048
    :cond_f9
    if-eqz v0, :cond_10d

    .line 1049
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    .line 1050
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorDragBaseline:F

    .line 1051
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fracAt(F)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->moveFloor(F)V

    goto :goto_13a

    .line 1053
    :cond_10d
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    .line 1054
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->haptics:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->start()V

    .line 1055
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setBrightnessMirror(Z)V

    .line 1056
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fracAt(F)F

    move-result p1

    invoke-direct {p0, p1, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    .line 1057
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->haptics:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->progressVelocity()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSliderHaptics;->onProgress(FF)V

    goto :goto_13a

    .line 1059
    :cond_130
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->touchSlop:I

    int-to-float p1, p1

    cmpl-float p1, v4, p1

    if-lez p1, :cond_13a

    .line 1060
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    goto :goto_13c

    .line 1059
    :cond_13a
    :goto_13a
    goto :goto_13c

    .line 1033
    :cond_13b
    :goto_13b
    nop

    .line 1063
    :goto_13c
    return v3

    .line 1065
    :pswitch_13d
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->inRow:Z

    if-eqz v0, :cond_142

    return v3

    .line 1066
    :cond_142
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    if-nez v0, :cond_187

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    if-eqz v0, :cond_14b

    goto :goto_187

    .line 1068
    :cond_14b
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    if-nez v0, :cond_18a

    .line 1069
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showFloor()Z

    move-result v0

    if-eqz v0, :cond_173

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    int-to-float v6, v0

    .line 1070
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->edge()F

    move-result v7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v8

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v9

    .line 1069
    invoke-static/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->grabsFloor(FFFFZF)Z

    move-result v0

    if-eqz v0, :cond_173

    move v2, v3

    .line 1072
    :cond_173
    if-nez v2, :cond_18a

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->canChange()Z

    move-result v0

    if-eqz v0, :cond_18a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fracAt(F)F

    move-result p1

    invoke-direct {p0, p1, v3, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    goto :goto_18a

    .line 1067
    :cond_187
    :goto_187
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->finishDrag()V

    .line 1074
    :cond_18a
    :goto_18a
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_196

    .line 1075
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 1076
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    .line 1078
    :cond_196
    return v3

    .line 1002
    :pswitch_197
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->draggingFloor:Z

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    .line 1003
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->gaveUp:Z

    .line 1004
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downX:F

    .line 1005
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downY:F

    .line 1006
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->downY:F

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackTop()F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1b5

    move v0, v3

    goto :goto_1b6

    :cond_1b5
    move v0, v2

    :goto_1b6
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->inRow:Z

    .line 1008
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->acceptsInput()Z

    move-result v0

    if-nez v0, :cond_1bf

    return v2

    .line 1009
    :cond_1bf
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    if-nez v0, :cond_1c8

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V

    .line 1010
    :cond_1c8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_1d2

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    .line 1011
    :cond_1d2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1012
    return v3

    :pswitch_data_1d8
    .packed-switch 0x0
        :pswitch_197
        :pswitch_13d
        :pswitch_19
        :pswitch_15
    .end packed-switch
.end method

.method private trackTop()F
    .registers 2

    .line 221
    const/high16 v0, 0x42180000    # 38.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method private updatePills()V
    .registers 6

    .line 640
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->enabledForUser()Z

    move-result v0

    .line 641
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    iput-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    .line 642
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iput-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    .line 643
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setEnabled(Z)V

    .line 644
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoLabel:Ljava/lang/CharSequence;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    if-eqz v3, :cond_22

    const-string v3, "On"

    goto :goto_24

    :cond_22
    const-string v3, "Off"

    :goto_24
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 645
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setSelected(Z)V

    .line 646
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    iput-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->active:Z

    .line 647
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    if-eqz v2, :cond_6f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->percent(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_70

    :cond_6f
    const/4 v2, 0x0

    :goto_70
    iput-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->text:Ljava/lang/String;

    .line 648
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_7c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->autoMode:Z

    if-eqz v0, :cond_7c

    move v0, v1

    goto :goto_7d

    :cond_7c
    move v0, v2

    .line 649
    :goto_7d
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iput-boolean v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    .line 650
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setEnabled(Z)V

    .line 651
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorEnabled:Z

    if-eqz v3, :cond_93

    .line 652
    const-string v3, "Minimum brightness on"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_99

    .line 653
    :cond_93
    const-string v3, "Minimum brightness off"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 651
    :goto_99
    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 654
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->showAuto:Z

    if-eqz v0, :cond_a1

    goto :goto_a3

    :cond_a1
    const/16 v2, 0x8

    .line 655
    :goto_a3
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getVisibility()I

    move-result v0

    if-eq v0, v2, :cond_b0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setVisibility(I)V

    .line 656
    :cond_b0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getVisibility()I

    move-result v0

    if-eq v0, v2, :cond_bd

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setVisibility(I)V

    .line 657
    :cond_bd
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iput-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->enabledLook:Z

    .line 658
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->requestLayout()V

    .line 659
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->requestLayout()V

    .line 660
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->invalidate()V

    .line 661
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->invalidate()V

    .line 662
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->invalidate()V

    .line 663
    return-void
.end method

.method private updateState()V
    .registers 3

    .line 1090
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->percent(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 1091
    return-void
.end method

.method private watch(Z)V
    .registers 7

    .line 309
    const/4 v0, 0x0

    const-string v1, "ShoalQs"

    if-eqz p1, :cond_2a

    .line 310
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 317
    :try_start_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.USER_SWITCHED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x4

    invoke-virtual {p1, v2, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_1d
    .catchall {:try_start_c .. :try_end_1d} :catchall_1e

    .line 322
    goto :goto_26

    .line 319
    :catchall_1e
    move-exception p1

    .line 320
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 321
    const-string v0, "brightness: user receiver"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 323
    :goto_26
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rebindUser()V

    goto :goto_43

    .line 325
    :cond_2a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->stopObserving()V

    .line 327
    :try_start_2d
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_3a

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3a
    .catchall {:try_start_2d .. :try_end_3a} :catchall_3b

    .line 330
    :cond_3a
    goto :goto_41

    .line 328
    :catchall_3b
    move-exception p1

    .line 329
    const-string v2, "brightness: user receiver off"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 331
    :goto_41
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->userReceiver:Landroid/content/BroadcastReceiver;

    .line 333
    :goto_43
    return-void
.end method

.method private writeFloor()V
    .registers 5

    .line 441
    const-string v0, "ShoalQs"

    :try_start_2
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sameUser()Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_4a

    if-nez v1, :cond_c

    .line 452
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 441
    return-void

    .line 443
    :cond_c
    :try_start_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 444
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restricted()Z

    move-result v2

    if-nez v2, :cond_46

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->automatic(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_46

    const-string v2, "auto_brightness_min_floor_enabled"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_46

    .line 445
    :cond_2a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorLevel:F

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->linearOf(F)F

    move-result v2

    .line 446
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_50

    const-string v3, "auto_brightness_min_floor"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    move-result v1

    if-nez v1, :cond_50

    .line 447
    const-string v1, "brightness: floor write rejected"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_c .. :try_end_45} :catchall_4a

    goto :goto_50

    .line 452
    :cond_46
    :goto_46
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 444
    return-void

    .line 449
    :catchall_4a
    move-exception v1

    .line 450
    :try_start_4b
    const-string v2, "brightness: floor write"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_50
    .catchall {:try_start_4b .. :try_end_50} :catchall_55

    .line 452
    :cond_50
    :goto_50
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 453
    nop

    .line 454
    return-void

    .line 452
    :catchall_55
    move-exception v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshModes()V

    .line 453
    throw v0
.end method


# virtual methods
.method available()Z
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    return v0
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 1095
    const-string v0, "android.widget.SeekBar"

    return-object v0
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 878
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessSlider(Landroid/view/View;)V
    .registers 2

    .line 167
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->onNight(Z)Z

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessSlider(Landroid/view/View;)Z
    .registers 2

    .line 168
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->onNight(Z)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessSlider(Landroid/view/View;)V
    .registers 2

    .line 171
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->toggleFloor()V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessSlider(Landroid/view/View;)V
    .registers 2

    .line 173
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->toggleAuto()V

    return-void
.end method

.method public onBrightness(FZ)V
    .registers 4

    .line 292
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    .line 293
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->overridden:Z

    .line 294
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dragging:Z

    if-nez p2, :cond_14

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    cmpl-float p2, p1, p2

    if-eqz p2, :cond_14

    .line 295
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    .line 296
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updateState()V

    .line 298
    :cond_14
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->readFloor()V

    .line 299
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 300
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 759
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->drawLabelRow(Landroid/graphics/Canvas;I)V

    .line 760
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackTop()F

    move-result v1

    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->drawTrack(Landroid/graphics/Canvas;IFF)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 763
    goto :goto_21

    .line 761
    :catchall_19
    move-exception p1

    .line 762
    const-string v0, "ShoalQs"

    const-string v1, "brightness: draw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 764
    :goto_21
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 7

    .line 1100
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1103
    :try_start_3
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;-><init>(IFFF)V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 1105
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->known:Z

    if-eqz v0, :cond_2f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->overridden:Z

    if-nez v0, :cond_2f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->enabledForUser()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1106
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1107
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1108
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_30

    .line 1112
    :cond_2f
    goto :goto_38

    .line 1110
    :catchall_30
    move-exception p1

    .line 1111
    const-string v0, "ShoalQs"

    const-string v1, "brightness: accessibility info"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1113
    :goto_38
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 23

    .line 698
    move-object/from16 v0, p0

    sub-int v1, p4, p2

    .line 699
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 700
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rtl()Z

    move-result v3

    .line 701
    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int v5, v1, v5

    .line 702
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 703
    const/4 v7, 0x3

    new-array v8, v7, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const/4 v9, 0x1

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    aput-object v11, v8, v9

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    const/4 v11, 0x2

    aput-object v9, v8, v11

    .line 704
    const/high16 v9, 0x42100000    # 36.0f

    invoke-direct {v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 705
    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    sub-int v12, v5, v12

    .line 706
    move v13, v10

    move v14, v13

    :goto_50
    const/16 v15, 0x8

    if-ge v13, v7, :cond_6a

    aget-object v16, v8, v13

    .line 707
    invoke-virtual/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getVisibility()I

    move-result v10

    if-ne v10, v15, :cond_5d

    goto :goto_66

    .line 708
    :cond_5d
    add-int v10, v9, v6

    sub-int/2addr v12, v10

    .line 709
    invoke-virtual/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getMeasuredWidth()I

    move-result v10

    sub-int/2addr v10, v9

    add-int/2addr v14, v10

    .line 706
    :goto_66
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x0

    goto :goto_50

    .line 711
    :cond_6a
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->title:Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v13

    add-float/2addr v10, v13

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    move/from16 p2, v11

    const-string v11, "100%"

    invoke-virtual {v13, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    add-float/2addr v10, v11

    .line 712
    int-to-float v11, v12

    int-to-float v12, v14

    invoke-static {v11, v12, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->pillExtraScale(FFF)F

    move-result v10

    .line 713
    const/4 v11, 0x0

    :goto_8f
    if-ge v11, v7, :cond_c9

    aget-object v12, v8, v11

    .line 714
    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getVisibility()I

    move-result v13

    if-ne v13, v15, :cond_9a

    goto :goto_c1

    .line 715
    :cond_9a
    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getMeasuredWidth()I

    move-result v13

    sub-int/2addr v13, v9

    int-to-float v13, v13

    mul-float/2addr v13, v10

    float-to-int v13, v13

    add-int/2addr v13, v9

    .line 716
    if-eqz v3, :cond_a8

    sub-int v14, v1, v5

    goto :goto_aa

    :cond_a8
    sub-int v14, v5, v13

    .line 717
    :goto_aa
    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getMeasuredHeight()I

    move-result v16

    sub-int v16, v2, v16

    div-int/lit8 v7, v16, 0x2

    add-int v15, v14, v13

    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->getMeasuredHeight()I

    move-result v16

    add-int v16, v2, v16

    div-int/lit8 v4, v16, 0x2

    invoke-virtual {v12, v14, v7, v15, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->layout(IIII)V

    .line 718
    add-int/2addr v13, v6

    sub-int/2addr v5, v13

    .line 713
    :goto_c1
    add-int/lit8 v11, v11, 0x1

    const/high16 v4, 0x40800000    # 4.0f

    const/4 v7, 0x3

    const/16 v15, 0x8

    goto :goto_8f

    .line 720
    :cond_c9
    int-to-float v1, v5

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowSpace:F

    .line 721
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 685
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentWidthPx(I)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 686
    const/high16 p2, 0x41e00000    # 28.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 687
    const/high16 v0, -0x80000000

    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 688
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v1, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->measure(II)V

    .line 689
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v1, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->measure(II)V

    .line 690
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v1, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->measure(II)V

    .line 691
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41500000    # 13.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sp(F)F

    move-result v0

    invoke-direct {p0, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fitRowHeight(Landroid/graphics/Paint;F)V

    .line 692
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41480000    # 12.5f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->sp(F)F

    move-result v0

    invoke-direct {p0, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fitRowHeight(Landroid/graphics/Paint;F)V

    .line 693
    const/high16 p2, 0x42bc0000    # 94.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setMeasuredDimension(II)V

    .line 694
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .line 725
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 726
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rebuildTrack()V

    .line 729
    :try_start_6
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackTop()F

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    const/4 v0, 0x0

    invoke-direct {p3, v0, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setSystemGestureExclusionRects(Ljava/util/List;)V
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1c

    .line 732
    goto :goto_1d

    .line 730
    :catchall_1c
    move-exception p1

    .line 733
    :goto_1d
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 979
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->touch(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p1

    .line 980
    :catchall_5
    move-exception p1

    .line 981
    const-string v0, "ShoalQs"

    const-string v1, "brightness: touch"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 982
    const/4 p1, 0x0

    return p1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 6

    .line 1119
    const/16 v0, 0x1000

    const/4 v1, 0x0

    const v2, 0x3dcccccd    # 0.1f

    if-ne p1, v0, :cond_e

    .line 1120
    :try_start_8
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    add-float/2addr p1, v2

    goto :goto_29

    .line 1131
    :catchall_c
    move-exception p1

    goto :goto_3a

    .line 1121
    :cond_e
    const/16 v0, 0x2000

    if-ne p1, v0, :cond_16

    .line 1122
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    sub-float/2addr p1, v2

    goto :goto_29

    .line 1123
    :cond_16
    const v0, 0x102003d

    if-ne p1, v0, :cond_35

    if-eqz p2, :cond_35

    .line 1124
    const-string p1, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->level:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    invoke-virtual {p2, p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    div-float/2addr p1, v2

    .line 1128
    :goto_29
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->canChange()Z

    move-result p2

    if-nez p2, :cond_30

    return v1

    .line 1129
    :cond_30
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLevel(FZZ)V

    .line 1130
    return p2

    .line 1126
    :cond_35
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1
    :try_end_39
    .catchall {:try_start_8 .. :try_end_39} :catchall_c

    return p1

    .line 1132
    :goto_3a
    const-string p2, "ShoalQs"

    const-string v0, "brightness: accessibility action"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1133
    return v1
.end method

.method release()V
    .registers 2

    .line 256
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->finishDrag()V

    .line 257
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->release()V

    .line 258
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->listening:Z

    .line 259
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->watch(Z)V

    .line 260
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->bindNight(Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 261
    return-void
.end method

.method restyle()V
    .registers 5

    .line 620
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->refreshLabels()V

    .line 621
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 622
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->trackPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessTrack:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 623
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->fillPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessFill:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 624
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->belowPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessBelowFloor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->markerPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 626
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 627
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->dp(F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 628
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->hairlinePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessHairline:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 629
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->labelPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 630
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->valuePaint:Landroid/graphics/Paint;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessValue:I

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 631
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->updatePills()V

    .line 632
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 633
    return-void
.end method

.method setListening(Z)V
    .registers 3

    .line 242
    if-nez p1, :cond_6

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->finishDrag()V

    goto :goto_b

    .line 243
    :cond_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;)V

    .line 244
    :goto_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->controller:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setListening(Z)V

    .line 245
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->listening:Z

    if-ne v0, p1, :cond_15

    return-void

    .line 246
    :cond_15
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->listening:Z

    .line 247
    if-eqz p1, :cond_1e

    .line 248
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->watch(Z)V

    goto :goto_26

    .line 250
    :cond_1e
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->watch(Z)V

    .line 251
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->bindNight(Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 253
    :goto_26
    return-void
.end method

.method setRowAlpha(F)V
    .registers 3

    .line 230
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    return-void

    .line 231
    :cond_7
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->rowAlpha:F

    .line 232
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->night:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setAlpha(F)V

    .line 233
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->floorPill:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setAlpha(F)V

    .line 234
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->auto:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$Pill;->setAlpha(F)V

    .line 235
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->invalidate()V

    .line 236
    return-void
.end method
