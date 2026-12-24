.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.super Landroid/widget/LinearLayout;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;
    }
.end annotation


# static fields
.field static final APPEAR_MS:J = 0x12cL

.field static final ART_RADIUS:F = 14.0f

.field static final ART_SIZE:F = 44.0f

.field private static final BESIDE_ART:F = 40.0f

.field private static final CONTENT_PADDING:F = 8.0f

.field private static final CONTENT_SPACING:F = 10.0f

.field static final DISABLED_ALPHA:F = 0.4f

.field static final GLYPH:F = 16.0f

.field static final G_NEXT:I = 0x1

.field static final G_NOTE:I = 0x4

.field static final G_OUTPUT:I = 0x5

.field static final G_PAUSE:I = 0x3

.field static final G_PLAY:I = 0x2

.field static final G_PREV:I = 0x0

.field static final HAIRLINE:F = 1.0f

.field static final HEIGHT:F = 60.0f

.field private static final ICON:F = 18.0f

.field static final NOTE:F = 20.0f

.field private static final PLAY_BUTTON:F = 40.0f

.field private static final PROGRESS_HEIGHT:F = 2.0f

.field private static final PROGRESS_INSET:F = 22.0f

.field static final RADIUS:F = 22.0f

.field static final RESERVE_NEXT:Ljava/lang/String; = "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_NEXT"

.field static final RESERVE_PREV:Ljava/lang/String; = "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_PREVIOUS"

.field private static final ROW_BUTTON:F = 48.0f

.field static final SETTING_CUSTOM:Ljava/lang/String; = "ichthys_qs_media_dock_custom_action"

.field static final SETTING_RESERVE:Ljava/lang/String; = "ichthys_qs_media_dock_reserve"

.field private static final SIDE_BUTTON:F = 36.0f

.field private static final SUBTITLE_SP:F = 12.0f

.field private static final TITLE_SP:F = 14.0f

.field private static currentUserMethod:Ljava/lang/reflect/Method;


# instance fields
.field private appear:Landroid/animation/ValueAnimator;

.field private final art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

.field private final artist:Landroid/widget/TextView;

.field private beside:Z

.field private final controllerCallback:Landroid/media/session/MediaController$Callback;

.field private customButton:Z

.field private final density:F

.field private final dismissed:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/media/session/MediaSession$Token;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;",
            ">;"
        }
    .end annotation
.end field

.field private downX:F

.field private downY:F

.field private duration:J

.field private final extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private full:I

.field private fullLines:I

.field private final ground:Landroid/graphics/drawable/GradientDrawable;

.field private grown:F

.field private inRow:Z

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private mediaOwner:Landroid/os/UserHandle;

.field private mediaUser:I

.field private msm:Landroid/media/session/MediaSessionManager;

.field private final next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private offset:F

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private pendingRetry:Ljava/lang/Runnable;

.field private final playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private presenceAlpha:F

.field private present:Z

.field private final prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private progressAt:J

.field private progressFrom:F

.field private final progressPaint:Landroid/graphics/Paint;

.field private progressShown:F

.field private progressTo:F

.field private reserve:Z

.field private sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

.field private shown:Landroid/media/session/MediaController;

.field private slide:Landroid/animation/ValueAnimator;

.field private swiping:Z

.field private final texts:Landroid/widget/LinearLayout;

.field private final ticker:Ljava/lang/Runnable;

.field private final title:Landroid/widget/TextView;

.field private final touchSlop:I

.field private userSwitch:Landroid/content/BroadcastReceiver;

.field private velocity:Landroid/view/VelocityTracker;

.field private final watched:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$eeUeZDZjCsGYz_EgvHcbVMKuMLM(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->openPlayer()V

    return-void
.end method

.method public static synthetic $r8$lambda$gfmHxWaJtIaDEO97Gwby9EpMPZI(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->tick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetappear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetart(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdismissed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingRetry(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpresent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsessionsListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/media/session/MediaController;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetslide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuserSwitch(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputappear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputoffset(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpresent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputslide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyDockAlpha(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfollowDismissed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->followDismissed()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforget(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/media/session/MediaSession$Token;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->forget(Landroid/media/session/MediaSession$Token;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadSettings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDockAlpha(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetGrown(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 15

    .line 221
    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    .line 107
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    .line 112
    new-instance v0, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    .line 123
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    .line 128
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 131
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    .line 136
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 147
    const/4 v7, -0x1

    iput v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 151
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    .line 935
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 222
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 223
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    .line 224
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->touchSlop:I

    .line 225
    const/4 v8, 0x0

    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOrientation(I)V

    .line 226
    const/16 v3, 0x10

    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGravity(I)V

    .line 227
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    .line 228
    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int v5, v4, v5

    invoke-virtual {p0, v4, v8, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPadding(IIII)V

    .line 229
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 230
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 231
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 232
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 233
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 234
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 235
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    const v10, 0x24ffffff

    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct {v5, v10, v11, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 236
    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setClipToOutline(Z)V

    .line 237
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setWillNotDraw(Z)V

    .line 239
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    invoke-direct {v4, p1, p2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    .line 240
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v11

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    invoke-direct {v5, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    .line 243
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 245
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    .line 246
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    .line 247
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 250
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 251
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    sub-int/2addr v0, v4

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 252
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 256
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 257
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 258
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 259
    const/4 v0, 0x4

    new-array v1, v0, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    aput-object v2, v1, v8

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    aput-object v2, v1, v6

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const/4 v2, 0x3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    aput-object v4, v1, v2

    move v2, v8

    :goto_163
    if-ge v2, v0, :cond_18c

    aget-object v4, v1, v2

    .line 260
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne v4, v5, :cond_16e

    const/high16 v5, 0x42200000    # 40.0f

    goto :goto_170

    :cond_16e
    const/high16 v5, 0x42100000    # 36.0f

    :goto_170
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setCircle(I)V

    .line 261
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->-$$Nest$fgetcircle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    mul-int/2addr v10, v3

    add-int/2addr v6, v10

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    add-int/lit8 v2, v2, 0x1

    goto :goto_163

    .line 263
    :cond_18c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 265
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutDirection(I)V

    .line 267
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_prev"

    const-string v3, "Previous track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 273
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_next"

    const-string v3, "Next track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 275
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 276
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 277
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 278
    return-void
.end method

.method static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    .line 792
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 794
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 795
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 796
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    return-object p0

    .line 797
    :catchall_12
    move-exception p0

    .line 798
    return-object v0
.end method

.method private applyDockAlpha()V
    .registers 5

    .line 981
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->dragAlpha(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 982
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 983
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 984
    instance-of v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v3, :cond_28

    invoke-virtual {v2}, Landroid/view/View;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_28

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    goto :goto_29

    :cond_28
    move v3, v0

    :goto_29
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 982
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 986
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 987
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 988
    return-void
.end method

.method static artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;
    .registers 2

    .line 784
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 785
    :cond_4
    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 786
    if-nez v0, :cond_12

    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 787
    :cond_12
    if-nez v0, :cond_1a

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 788
    :cond_1a
    return-object v0
.end method

.method private bind(Landroid/media/session/MediaController;)V
    .registers 20

    .line 711
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v2, :cond_25

    .line 712
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 713
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 714
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_17

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 715
    :cond_17
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 716
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 717
    return-void

    .line 719
    :cond_25
    nop

    .line 721
    :try_start_26
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2c

    .line 723
    move-object v5, v0

    goto :goto_2e

    .line 722
    :catchall_2c
    move-exception v0

    move-object v5, v3

    .line 724
    :goto_2e
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 725
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 726
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 727
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v9

    .line 728
    nop

    .line 730
    :try_start_43
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_48

    .line 732
    goto :goto_4a

    .line 731
    :catchall_48
    move-exception v0

    move-object v0, v3

    .line 733
    :goto_4a
    if-eqz v0, :cond_51

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v12

    goto :goto_53

    :cond_51
    const-wide/16 v12, 0x0

    .line 734
    :goto_53
    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v14

    .line 735
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v15

    iget-boolean v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    invoke-static {v15, v2, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    move-result-object v2

    .line 738
    const-wide/16 v16, 0x0

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->durationOf(Landroid/media/MediaMetadata;)J

    move-result-wide v10

    iput-wide v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->duration:J

    .line 739
    iget-wide v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->duration:J

    invoke-static {v0, v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/PlaybackState;J)F

    move-result v0

    .line 741
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v3

    if-nez v3, :cond_79

    .line 742
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 743
    return-void

    .line 745
    :cond_79
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 746
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    if-eqz v7, :cond_84

    move-object v5, v7

    goto :goto_86

    :cond_84
    const-string v5, ""

    :goto_86
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 747
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/16 v10, 0x8

    if-eqz v5, :cond_95

    move v5, v10

    goto :goto_96

    :cond_95
    move v5, v4

    :goto_96
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 748
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    if-eqz v8, :cond_a4

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_a4

    goto :goto_a5

    :cond_a4
    const/4 v8, 0x0

    :goto_a5
    invoke-virtual {v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 750
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v14, :cond_ae

    const/4 v5, 0x3

    goto :goto_af

    :cond_ae
    const/4 v5, 0x2

    :goto_af
    invoke-virtual {v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 751
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isBuffering(I)Z

    move-result v5

    invoke-virtual {v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBuffering(Z)V

    .line 752
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v14, :cond_c8

    const-string v5, "controls_media_button_pause"

    const-string v8, "Pause"

    invoke-direct {v1, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_d0

    .line 753
    :cond_c8
    const-string v5, "controls_media_button_play"

    const-string v8, "Play"

    invoke-direct {v1, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 752
    :goto_d0
    invoke-virtual {v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 755
    cmp-long v3, v12, v16

    const/4 v5, 0x1

    if-eqz v3, :cond_da

    move v3, v5

    goto :goto_db

    :cond_da
    move v3, v4

    .line 756
    :goto_db
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v3, :cond_ef

    if-eqz v14, :cond_e4

    const-wide/16 v14, 0x202

    goto :goto_e6

    .line 757
    :cond_e4
    const-wide/16 v14, 0x204

    :goto_e6
    and-long v11, v12, v14

    cmp-long v3, v11, v16

    if-eqz v3, :cond_ed

    goto :goto_ef

    :cond_ed
    move v3, v4

    goto :goto_f0

    :cond_ef
    :goto_ef
    move v3, v5

    .line 756
    :goto_f0
    invoke-virtual {v8, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 758
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_prev"

    const-string v9, "Previous track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v3, v4, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 759
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_next"

    const-string v9, "Next track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v3, v5, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 760
    iget-boolean v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    if-eqz v3, :cond_122

    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    if-eqz v3, :cond_122

    .line 761
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v8, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {v2, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 762
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    goto :goto_127

    .line 764
    :cond_122
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 766
    :goto_127
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12e

    goto :goto_14d

    :cond_12e
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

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

    move-result-object v6

    :goto_14d
    invoke-virtual {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 768
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->updateProgress(F)V

    .line 769
    invoke-direct {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 770
    return-void
.end method

.method private cancelRetry()V
    .registers 3

    .line 501
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 503
    return-void
.end method

.method private cancelSlide()V
    .registers 3

    .line 1074
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 1075
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 1076
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1077
    return-void
.end method

.method private clearMedia()V
    .registers 8

    .line 518
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 519
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 520
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unfollowDismissed()V

    .line 521
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 522
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_17

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 523
    :cond_17
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 524
    :cond_20
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 525
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 526
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 527
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 528
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 529
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 530
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/16 v3, 0x8

    if-eqz v1, :cond_47

    const/4 v1, 0x4

    goto :goto_48

    :cond_47
    move v1, v3

    :goto_48
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 531
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 532
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 535
    const/4 v1, 0x3

    new-array v4, v1, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    aput-object v5, v4, v2

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    aput-object v6, v4, v5

    :goto_6e
    if-ge v2, v1, :cond_7c

    aget-object v5, v4, v2

    .line 536
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 537
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 538
    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 535
    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    .line 542
    :cond_7c
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setVisibility(I)V

    .line 543
    :cond_8d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 544
    return-void
.end method

.method private dismissable()Z
    .registers 2

    .line 993
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 994
    if-eqz v0, :cond_10

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method static drawGlyph(Landroid/graphics/Canvas;IFILandroid/graphics/Paint;Landroid/graphics/Path;)V
    .registers 15

    .line 1506
    const/high16 v0, 0x41c00000    # 24.0f

    div-float/2addr p2, v0

    .line 1507
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1508
    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1509
    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1510
    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    .line 1511
    const p3, 0x3fe66666    # 1.8f

    const/high16 v0, 0x40800000    # 4.0f

    const/high16 v1, 0x41980000    # 19.0f

    const v2, 0x400ccccd    # 2.2f

    const v3, 0x3ff33333    # 1.9f

    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41100000    # 9.0f

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x41900000    # 18.0f

    packed-switch p1, :pswitch_data_100

    .line 1562
    :pswitch_2d
    mul-float/2addr v6, p2

    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1563
    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1564
    mul-float/2addr v1, p2

    mul-float/2addr v0, p2

    invoke-virtual {p5, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1565
    const/high16 p1, 0x41800000    # 16.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1566
    mul-float/2addr p3, p2

    invoke-static {p0, p5, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1567
    const/high16 p3, 0x40e00000    # 7.0f

    mul-float/2addr p3, p2

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p3, v8, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1568
    const/high16 p3, 0x41880000    # 17.0f

    mul-float/2addr p2, p3

    invoke-virtual {p0, p2, p1, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_fe

    .line 1548
    :pswitch_56
    mul-float/2addr v0, p2

    mul-float/2addr v6, p2

    invoke-virtual {p5, v0, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1549
    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1550
    mul-float/2addr v5, p2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, p2

    invoke-virtual {p5, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1551
    mul-float/2addr v1, p2

    invoke-virtual {p5, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1552
    mul-float/2addr v4, p2

    invoke-virtual {p5, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1553
    invoke-virtual {p5, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1554
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1555
    const/high16 p1, 0x41780000    # 15.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1556
    const/high16 v0, 0x418c0000    # 17.5f

    mul-float/2addr v0, p2

    invoke-virtual {p5, v0, v5, p1, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1557
    mul-float/2addr v8, p2

    const/high16 p1, 0x40d00000    # 6.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v8, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1558
    const/high16 p1, 0x41b00000    # 22.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v5, v8, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1559
    mul-float/2addr p2, p3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1560
    goto :goto_fe

    .line 1540
    :pswitch_94
    mul-float/2addr v6, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1541
    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1542
    mul-float/2addr v4, p2

    invoke-virtual {p5, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1543
    invoke-virtual {p5, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1544
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1545
    goto :goto_fe

    .line 1531
    :pswitch_a9
    const/high16 p1, 0x41080000    # 8.5f

    mul-float/2addr p1, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, p1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1532
    mul-float/2addr v8, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1533
    invoke-virtual {p5, p1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1534
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1535
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1536
    invoke-virtual {p0, p5, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1537
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1538
    goto :goto_fe

    .line 1522
    :pswitch_c8
    mul-float/2addr v7, p2

    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1523
    mul-float/2addr v4, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1524
    mul-float/2addr v8, p2

    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1525
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1526
    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1527
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1528
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1529
    goto :goto_fe

    .line 1513
    :pswitch_e3
    mul-float/2addr v8, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1514
    mul-float/2addr v6, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1515
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1516
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1517
    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1518
    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1519
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1520
    nop

    .line 1571
    :goto_fe
    return-void

    nop

    :pswitch_data_100
    .packed-switch 0x0
        :pswitch_e3
        :pswitch_c8
        :pswitch_a9
        :pswitch_94
        :pswitch_2d
        :pswitch_56
    .end packed-switch
.end method

.method private static durationOf(Landroid/media/MediaMetadata;)J
    .registers 4

    .line 804
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_d

    :try_start_4
    const-string v2, "android.media.metadata.DURATION"

    invoke-virtual {p0, v2}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_b

    goto :goto_d

    .line 805
    :catchall_b
    move-exception p0

    .line 806
    return-wide v0

    .line 804
    :cond_d
    :goto_d
    return-wide v0
.end method

.method private static exact(I)I
    .registers 2

    .line 1636
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0
.end method

.method private followDismissed()V
    .registers 5

    .line 198
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 199
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1d

    goto :goto_a

    .line 201
    :cond_1d
    :try_start_1d
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaSession$Token;

    invoke-direct {v2, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/media/session/MediaSession$Token;)V

    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2b
    .catchall {:try_start_1d .. :try_end_2b} :catchall_2c

    .line 204
    goto :goto_34

    .line 202
    :catchall_2c
    move-exception v1

    .line 203
    const-string v2, "ShoalQs"

    const-string v3, "media dock: follow dismissed session"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 205
    :goto_34
    goto :goto_a

    .line 206
    :cond_35
    return-void
.end method

.method private static foreground(Landroid/os/UserHandle;)Z
    .registers 6

    .line 1179
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 1180
    const/4 v1, 0x0

    if-eqz p0, :cond_2c

    if-gez v0, :cond_a

    goto :goto_2c

    .line 1182
    :cond_a
    :try_start_a
    const-class v2, Landroid/os/UserHandle;

    const-string v3, "of"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_29
    .catchall {:try_start_a .. :try_end_29} :catchall_2a

    return p0

    .line 1183
    :catchall_2a
    move-exception p0

    .line 1184
    return v1

    .line 1180
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static foregroundUser()I
    .registers 4

    .line 487
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->currentUserMethod:Ljava/lang/reflect/Method;

    .line 488
    const/4 v1, 0x0

    if-nez v0, :cond_11

    const-class v0, Landroid/app/ActivityManager;

    const-string v2, "getCurrentUser"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->currentUserMethod:Ljava/lang/reflect/Method;

    .line 489
    :cond_11
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return v0

    .line 490
    :catchall_1f
    move-exception v0

    .line 491
    const-string v1, "ShoalQs"

    const-string v2, "media dock: unknown foreground user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 492
    const/4 v0, -0x1

    return v0
.end method

.method private forget(Landroid/media/session/MediaSession$Token;)V
    .registers 3

    .line 216
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;

    .line 217
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->stop()V

    .line 218
    :cond_d
    return-void
.end method

.method static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 320
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 323
    goto :goto_c

    .line 321
    :catchall_4
    move-exception p0

    .line 322
    const-string v0, "ShoalQs"

    const-string v1, "media dock callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 324
    :goto_c
    return-void
.end method

.method static isBuffering(I)Z
    .registers 2

    .line 649
    const/4 v0, 0x6

    if-eq p0, v0, :cond_a

    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    goto :goto_a

    :cond_8
    const/4 p0, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 p0, 0x1

    :goto_b
    return p0
.end method

.method private isDismissed(Landroid/media/session/MediaController;)Z
    .registers 5

    .line 673
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 674
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    return v0

    .line 675
    :cond_e
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 676
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->forget(Landroid/media/session/MediaSession$Token;)V
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1e

    .line 677
    return v0

    .line 679
    :cond_1c
    const/4 p1, 0x1

    return p1

    .line 680
    :catchall_1e
    move-exception p1

    .line 681
    return v0
.end method

.method private isLaidOutOnce()Z
    .registers 2

    .line 971
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isLaidOut()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v0

    if-lez v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method static isPlaying(I)Z
    .registers 2

    .line 642
    const/4 v0, 0x3

    if-eq p0, v0, :cond_1f

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1f

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1f

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1f

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1f

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1f

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method static openApp(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/os/UserHandle;)V
    .registers 15

    .line 1194
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_bd

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_bd

    .line 1195
    :cond_c
    nop

    .line 1197
    const/4 v2, 0x0

    :try_start_e
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_14

    .line 1200
    move-object v4, v0

    goto :goto_1b

    .line 1198
    :catchall_14
    move-exception v0

    .line 1199
    const-string v3, "media dock: getSessionActivity"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v2

    .line 1201
    :goto_1b
    nop

    .line 1203
    :try_start_1c
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1204
    if-eqz v0, :cond_27

    const-class v3, Lcom/android/systemui/plugins/ActivityStarter;

    invoke-virtual {v0, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_28

    :cond_27
    move-object v0, v2

    .line 1205
    :goto_28
    instance-of v3, v0, Lcom/android/systemui/plugins/ActivityStarter;

    if-eqz v3, :cond_2f

    check-cast v0, Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_30

    move-object v2, v0

    .line 1208
    :cond_2f
    goto :goto_36

    .line 1206
    :catchall_30
    move-exception v0

    .line 1207
    const-string v3, "media dock: no ActivityStarter"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1209
    :goto_36
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_3d

    return-void

    .line 1210
    :cond_3d
    if-eqz v4, :cond_70

    .line 1211
    const/4 p1, 0x1

    if-eqz v2, :cond_4c

    .line 1213
    :try_start_42
    invoke-interface {v2, v4, p1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 1214
    return-void

    .line 1215
    :catchall_46
    move-exception v0

    .line 1216
    const-string v2, "media dock: ActivityStarter launch"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1220
    :cond_4c
    :try_start_4c
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1221
    invoke-virtual {v0, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 1222
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_5a

    return-void

    .line 1223
    :cond_5a
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v11

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, p0

    invoke-virtual/range {v4 .. v11}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_67
    .catchall {:try_start_4c .. :try_end_67} :catchall_68

    .line 1226
    goto :goto_6f

    .line 1224
    :catchall_68
    move-exception v0

    move-object p0, v0

    .line 1225
    const-string p1, "media dock: session activity send"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1227
    :goto_6f
    return-void

    .line 1230
    :cond_70
    move-object v5, p0

    :try_start_71
    const-class p0, Landroid/content/Context;

    const-string v0, "createContextAsUser"

    const-class v3, Landroid/os/UserHandle;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 1231
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 1232
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1233
    if-eqz p1, :cond_b4

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p2

    if-nez p2, :cond_a5

    goto :goto_b4

    .line 1234
    :cond_a5
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1235
    if-eqz v2, :cond_b0

    invoke-interface {v2, p1, v0}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    goto :goto_b3

    .line 1236
    :cond_b0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b3
    .catchall {:try_start_71 .. :try_end_b3} :catchall_b5

    .line 1239
    :goto_b3
    goto :goto_bc

    .line 1233
    :cond_b4
    :goto_b4
    return-void

    .line 1237
    :catchall_b5
    move-exception v0

    move-object p0, v0

    .line 1238
    const-string p1, "media dock: launcher intent"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1240
    :goto_bc
    return-void

    .line 1194
    :cond_bd
    :goto_bd
    return-void
.end method

.method private openPlayer()V
    .registers 4

    .line 1153
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v0, :cond_23

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_23

    .line 1154
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownerFor(Landroid/media/session/MediaController;)Landroid/os/UserHandle;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->openApp(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/os/UserHandle;)V

    .line 1155
    :cond_22
    return-void

    .line 1153
    :cond_23
    :goto_23
    return-void
.end method

.method private ownsMedia()Z
    .registers 3

    .line 497
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    if-ltz v0, :cond_12

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v1

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private pick()V
    .registers 6

    .line 687
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 688
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_f

    .line 689
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 690
    return-void

    .line 692
    :cond_f
    nop

    .line 693
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_13
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    if-nez v1, :cond_3f

    .line 694
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 695
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_3c

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isDismissed(Landroid/media/session/MediaController;)Z

    move-result v4

    if-nez v4, :cond_3c

    move-object v1, v3

    .line 693
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 697
    :cond_3f
    nop

    :goto_40
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_69

    if-nez v1, :cond_69

    .line 698
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 699
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_66

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_66

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isDismissed(Landroid/media/session/MediaController;)Z

    move-result v3

    if-nez v3, :cond_66

    move-object v1, v2

    .line 697
    :cond_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    .line 701
    :cond_69
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_73

    .line 702
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 703
    return-void

    .line 705
    :cond_73
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 706
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->bind(Landroid/media/session/MediaController;)V

    .line 707
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->sessionsChanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 708
    return-void
.end method

.method private static progressOf(Landroid/media/session/PlaybackState;J)F
    .registers 15

    .line 813
    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz p0, :cond_32

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-gtz v0, :cond_b

    goto :goto_32

    .line 814
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v4

    .line 815
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v6

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    move v7, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 814
    move-wide v10, p1

    invoke-static/range {v2 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->position(JJFZJJ)J

    move-result-wide p0

    .line 816
    invoke-static {p0, p1, v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->fraction(JJ)F

    move-result p0
    :try_end_2f
    .catchall {:try_start_b .. :try_end_2f} :catchall_30

    return p0

    .line 817
    :catchall_30
    move-exception v0

    .line 818
    return v1

    .line 813
    :cond_32
    :goto_32
    return v1
.end method

.method private px(F)I
    .registers 3

    .line 305
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readSettings()V
    .registers 5

    .line 403
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ichthys_qs_media_dock_reserve"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->secureInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    move v0, v1

    goto :goto_11

    :cond_10
    move v0, v2

    :goto_11
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    .line 404
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "ichthys_qs_media_dock_custom_action"

    invoke-static {v0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->secureInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_20

    move v2, v1

    :cond_20
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 407
    goto :goto_2b

    .line 405
    :catchall_23
    move-exception v0

    .line 406
    const-string v1, "ShoalQs"

    const-string v2, "media dock: settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 408
    :goto_2b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 409
    return-void
.end method

.method private refresh()V
    .registers 2

    .line 548
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V

    .line 549
    return-void
.end method

.method private refresh(Z)V
    .registers 10

    .line 553
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 554
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_11

    goto/16 :goto_ba

    .line 555
    :cond_11
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 556
    if-ltz v0, :cond_1b

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    if-eq v0, v1, :cond_3d

    .line 557
    :cond_1b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 558
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 559
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 560
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 561
    if-gez v0, :cond_3d

    .line 564
    if-eqz p1, :cond_3c

    .line 565
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 570
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 572
    :cond_3c
    return-void

    .line 576
    :cond_3d
    :try_start_3d
    const-class p1, Landroid/os/UserHandle;

    const-string v1, "of"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    .line 577
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 578
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    if-nez v0, :cond_8e

    .line 579
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 587
    const-class v2, Landroid/media/session/MediaSessionManager;

    const-string v3, "addOnActiveSessionsChangedListener"

    const-class v4, Landroid/content/ComponentName;

    const-class v5, Landroid/os/UserHandle;

    const-class v6, Ljava/util/concurrent/Executor;

    const-class v7, Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    .line 589
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;

    invoke-direct {v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;-><init>(Landroid/os/Handler;)V

    filled-new-array {v1, p1, v5, v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 592
    :cond_8e
    const-class v0, Landroid/media/session/MediaSessionManager;

    const-string v2, "getActiveSessionsForUser"

    const-class v3, Landroid/content/ComponentName;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 593
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 594
    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 595
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watch(Ljava/util/List;)V
    :try_end_ad
    .catchall {:try_start_3d .. :try_end_ad} :catchall_ae

    .line 599
    goto :goto_b9

    .line 596
    :catchall_ae
    move-exception p1

    .line 597
    const-string v0, "ShoalQs"

    const-string v1, "media dock: user sessions"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 598
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 600
    :goto_b9
    return-void

    .line 554
    :cond_ba
    :goto_ba
    return-void
.end method

.method private setDockAlpha(F)V
    .registers 2

    .line 976
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 977
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 978
    return-void
.end method

.method private setGrown(F)V
    .registers 4

    .line 956
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 957
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 958
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->standing()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 959
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-eqz v1, :cond_1b

    const/high16 v1, 0x42700000    # 60.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    goto :goto_1c

    :cond_1b
    move v1, p1

    :goto_1c
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeArt(I)V

    .line 960
    if-eqz v0, :cond_2c

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, p1, :cond_26

    goto :goto_2c

    .line 961
    :cond_26
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 962
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 963
    return-void

    .line 960
    :cond_2c
    :goto_2c
    return-void
.end method

.method private settle(Z)V
    .registers 7

    .line 1081
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 1082
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1083
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1084
    if-eqz p1, :cond_18

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 1085
    :goto_19
    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v1, v3, v4

    const/4 v1, 0x1

    aput v2, v3, v1

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 1086
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2f

    const-wide/16 v2, 0xb4

    goto :goto_31

    :cond_2f
    const-wide/16 v2, 0x15e

    :goto_31
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1087
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    if-eqz p1, :cond_3d

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_3f

    :cond_3d
    const/high16 v3, 0x40000000    # 2.0f

    :goto_3f
    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1088
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1093
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;ZLandroid/media/session/MediaController;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1116
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1117
    return-void
.end method

.method private show(Z)V
    .registers 13

    .line 872
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    const/4 v1, 0x4

    const/16 v2, 0x8

    if-ne p1, v0, :cond_29

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-nez v0, :cond_29

    .line 874
    :cond_f
    if-eqz p1, :cond_15

    .line 875
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    goto :goto_28

    .line 876
    :cond_15
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_28

    .line 877
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz p1, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    .line 878
    :goto_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_28

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 880
    :cond_28
    :goto_28
    return-void

    .line 882
    :cond_29
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 883
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 884
    :cond_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 885
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-nez v0, :cond_bc

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_bc

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isLaidOutOnce()Z

    move-result v0

    if-eqz v0, :cond_bc

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onScreen()Z

    move-result v0

    if-nez v0, :cond_61

    move-object v6, p0

    goto/16 :goto_bd

    .line 893
    :cond_61
    const/4 v0, 0x0

    if-eqz p1, :cond_6a

    .line 894
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 895
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 897
    :cond_6a
    if-eqz p1, :cond_6e

    move v7, v0

    goto :goto_71

    :cond_6e
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    move v7, v1

    :goto_71
    if-eqz p1, :cond_75

    move v8, v4

    goto :goto_76

    :cond_75
    move v8, v0

    .line 898
    :goto_76
    if-eqz p1, :cond_7a

    move v9, v0

    goto :goto_7d

    :cond_7a
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    move v9, v1

    :goto_7d
    if-eqz p1, :cond_81

    move v10, v4

    goto :goto_82

    :cond_81
    move v10, v0

    .line 899
    :goto_82
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_da

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    .line 900
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 901
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 902
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;FFFF)V

    invoke-virtual {p1, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 907
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 922
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 923
    return-void

    .line 885
    :cond_bc
    move-object v6, p0

    .line 887
    :goto_bd
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 888
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 889
    if-eqz p1, :cond_c7

    move v1, v3

    goto :goto_cd

    :cond_c7
    iget-boolean v0, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz v0, :cond_cc

    goto :goto_cd

    :cond_cc
    move v1, v2

    :goto_cd
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 890
    if-nez p1, :cond_d8

    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 891
    :cond_d8
    return-void

    nop

    :array_da
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static side(Landroid/view/View;IIIZ)V
    .registers 5

    .line 1665
    if-eqz p4, :cond_9

    sub-int/2addr p3, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    sub-int p1, p3, p1

    .line 1666
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    add-int/2addr p4, p2

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    .line 1667
    return-void
.end method

.method private sizeArt(I)V
    .registers 6

    .line 295
    const/high16 v0, 0x42300000    # 44.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    const/high16 v2, 0x42700000    # 60.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 296
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 297
    if-eqz v1, :cond_3e

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p1, :cond_3e

    .line 298
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 299
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    const/high16 v3, 0x41600000    # 14.0f

    int-to-float p1, p1

    mul-float/2addr p1, v3

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->radiusDp:F

    .line 300
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    :cond_3e
    return-void
.end method

.method private sizeLines()V
    .registers 6

    .line 1599
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1600
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1601
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLineHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLineHeight()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->fullLines:I

    .line 1602
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_27

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    if-nez v0, :cond_27

    return-void

    .line 1603
    :cond_27
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->fullLines:I

    int-to-float v0, v0

    .line 1604
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_37

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    goto :goto_49

    :cond_37
    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    sub-int/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    sub-int/2addr v1, v3

    :goto_49
    int-to-float v1, v1

    sub-float/2addr v1, v2

    .line 1605
    cmpg-float v2, v0, v1

    if-gtz v2, :cond_50

    return-void

    .line 1606
    :cond_50
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1607
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1608
    return-void
.end method

.method private slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V
    .registers 4

    .line 1139
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1140
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1141
    if-nez v0, :cond_c

    return-void

    .line 1142
    :cond_c
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    if-eqz v1, :cond_1b

    .line 1143
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_2c

    .line 1144
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_24

    .line 1145
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    goto :goto_2c

    .line 1146
    :cond_24
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_2c

    .line 1147
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    .line 1149
    :cond_2c
    :goto_2c
    return-void
.end method

.method private standing()I
    .registers 3

    .line 939
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->besideHeight()I

    move-result v0

    goto :goto_29

    :cond_9
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    if-eqz v0, :cond_14

    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    goto :goto_29

    :cond_14
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    if-lez v0, :cond_1b

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    goto :goto_21

    :cond_1b
    const/high16 v0, 0x42700000    # 60.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    :goto_21
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->textHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_29
    return v0
.end method

.method static stateOf(Landroid/media/session/MediaController;)I
    .registers 2

    .line 634
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 635
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    :cond_b
    return v0

    .line 636
    :catchall_c
    move-exception p0

    .line 637
    return v0
.end method

.method private stopSessions()V
    .registers 4

    .line 506
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 507
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 508
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 510
    if-eqz v1, :cond_18

    :try_start_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    goto :goto_18

    .line 511
    :catchall_f
    move-exception v0

    .line 512
    const-string v1, "ShoalQs"

    const-string v2, "media dock: remove sessions listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19

    .line 513
    :cond_18
    :goto_18
    nop

    .line 514
    :goto_19
    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 310
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 312
    if-eqz p1, :cond_19

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p1

    .line 314
    :cond_19
    goto :goto_1b

    .line 313
    :catchall_1a
    move-exception p1

    .line 315
    :goto_1b
    return-object p2
.end method

.method private static stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V
    .registers 5

    .line 1574
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1575
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1576
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1577
    return-void
.end method

.method static subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;
    .registers 5

    .line 773
    nop

    .line 774
    if-eqz p2, :cond_22

    .line 775
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 776
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 777
    :cond_15
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_23

    .line 774
    :cond_22
    const/4 v0, 0x0

    .line 779
    :cond_23
    :goto_23
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 780
    :cond_31
    return-object v0
.end method

.method private swipe(Landroid/view/MotionEvent;Z)Z
    .registers 8

    .line 1018
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p2, :pswitch_data_f0

    .line 1069
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    return p1

    .line 1035
    :pswitch_d
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1036
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    sub-float/2addr v0, v3

    .line 1037
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-nez v3, :cond_56

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->touchSlop:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_56

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v3

    cmpl-float p2, p2, v0

    if-lez p2, :cond_56

    .line 1038
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 1039
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1040
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 1042
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPressed(Z)V

    .line 1043
    return v1

    .line 1045
    :cond_56
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-eqz p2, :cond_74

    .line 1046
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p1, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->follow(FZ)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1047
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 1048
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 1049
    return v1

    .line 1051
    :cond_74
    return v2

    .line 1054
    :pswitch_75
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-nez p2, :cond_7a

    return v2

    .line 1055
    :cond_7a
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 1056
    nop

    .line 1057
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_9b

    .line 1058
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1059
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 1060
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 1061
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 1062
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 1064
    :cond_9b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_b8

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p1

    if-eqz p1, :cond_b8

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1065
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    invoke-static {p1, v0, p2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->dismisses(FFFF)Z

    move-result p1

    if-eqz p1, :cond_b8

    move v2, v1

    goto :goto_b9

    :cond_b8
    nop

    .line 1066
    :goto_b9
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    .line 1067
    return v1

    .line 1020
    :pswitch_bd
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 1021
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    .line 1022
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 1023
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_d4

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 1024
    :cond_d4
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 1025
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1026
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_ee

    .line 1028
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 1029
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1030
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 1031
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 1033
    :cond_ee
    return v2

    nop

    :pswitch_data_f0
    .packed-switch 0x0
        :pswitch_bd
        :pswitch_75
        :pswitch_d
        :pswitch_75
    .end packed-switch
.end method

.method private text(Landroid/content/Context;FZ)Landroid/widget/TextView;
    .registers 5

    .line 281
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 282
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 283
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 284
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 285
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 287
    if-eqz p3, :cond_1b

    const/16 p1, 0x258

    goto :goto_1d

    :cond_1b
    const/16 p1, 0x190

    :goto_1d
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 288
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 289
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 290
    return-object v0
.end method

.method private tick()V
    .registers 10

    .line 840
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 841
    if-eqz v0, :cond_85

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v1, :cond_a

    goto/16 :goto_85

    .line 842
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_14

    .line 843
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 844
    return-void

    .line 846
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 847
    nop

    .line 850
    const/4 v3, 0x0

    :try_start_1a
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2c

    .line 851
    if-eqz v0, :cond_2b

    :try_start_20
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v4
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_29

    const/4 v5, 0x3

    if-ne v4, v5, :cond_2b

    const/4 v3, 0x1

    goto :goto_2b

    .line 852
    :catchall_29
    move-exception v4

    goto :goto_2e

    .line 854
    :cond_2b
    :goto_2b
    goto :goto_2f

    .line 852
    :catchall_2c
    move-exception v0

    const/4 v0, 0x0

    .line 853
    :goto_2e
    nop

    .line 855
    :goto_2f
    if-eqz v3, :cond_38

    iget-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->duration:J

    invoke-static {v0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/PlaybackState;J)F

    move-result v0

    goto :goto_3a

    :cond_38
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 856
    :goto_3a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v4

    if-nez v4, :cond_44

    .line 857
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 858
    return-void

    .line 860
    :cond_44
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 861
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    cmpl-float v0, v0, v4

    const-wide/16 v4, 0x1f4

    if-nez v0, :cond_6d

    .line 862
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v7, v1, v7

    invoke-static {v0, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->glide(FFJ)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 863
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v6, v1, v6

    cmp-long v0, v6, v4

    if-ltz v0, :cond_6a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 864
    :cond_6a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 866
    :cond_6d
    if-nez v3, :cond_76

    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long/2addr v1, v6

    cmp-long v0, v1, v4

    if-gez v0, :cond_84

    :cond_76
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    if-eqz v3, :cond_7f

    const-wide/16 v2, 0xfa

    goto :goto_81

    :cond_7f
    const-wide/16 v2, 0x32

    :goto_81
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 867
    :cond_84
    return-void

    .line 841
    :cond_85
    :goto_85
    return-void
.end method

.method static titleOf(Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;
    .registers 4

    .line 662
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 663
    :cond_4
    :try_start_4
    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 664
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 665
    :cond_16
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_1f

    if-eqz p0, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v0, v1

    :goto_1e
    return-object v0

    .line 666
    :catchall_1f
    move-exception p0

    .line 667
    return-object v0
.end method

.method static titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;
    .registers 1

    .line 654
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    .line 655
    :catchall_9
    move-exception p0

    .line 656
    const/4 p0, 0x0

    return-object p0
.end method

.method private unfollowDismissed()V
    .registers 4

    .line 209
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 210
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->stop()V

    .line 211
    :cond_25
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    goto :goto_a

    .line 213
    :cond_2a
    return-void
.end method

.method private unwatchAll()V
    .registers 5

    .line 622
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 624
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    .line 627
    goto :goto_1f

    .line 625
    :catchall_17
    move-exception v1

    .line 626
    const-string v2, "ShoalQs"

    const-string v3, "media dock: unregisterCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 622
    :goto_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 629
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 630
    return-void
.end method

.method private updateProgress(F)V
    .registers 7

    .line 823
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 824
    cmpl-float v2, p1, p1

    if-eqz v2, :cond_f

    .line 825
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    goto :goto_31

    .line 826
    :cond_f
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_29

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_20

    goto :goto_29

    .line 830
    :cond_20
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 831
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 832
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    goto :goto_31

    .line 827
    :cond_29
    :goto_29
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 828
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    .line 834
    :goto_31
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 835
    if-nez v2, :cond_43

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 836
    :cond_43
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 837
    return-void
.end method

.method private watch(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 603
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 604
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 605
    if-eqz p1, :cond_32

    .line 606
    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 607
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 608
    if-nez v1, :cond_1a

    goto :goto_2f

    .line 610
    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 611
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_27

    .line 614
    goto :goto_2f

    .line 612
    :catchall_27
    move-exception v1

    .line 613
    const-string v2, "ShoalQs"

    const-string v3, "media dock: registerCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 606
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 617
    :cond_32
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->followDismissed()V

    .line 618
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 619
    return-void
.end method


# virtual methods
.method besideHeight()I
    .registers 3

    .line 1585
    const/high16 v0, 0x42200000    # 40.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    const/high16 v1, 0x425c0000    # 55.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 267
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 267
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 268
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 268
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 269
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 269
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 270
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 270
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 271
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 378
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 379
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setFull(I)V

    .line 380
    return-void
.end method

.method synthetic lambda$performAccessibilityAction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 1172
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    return-void
.end method

.method synthetic lambda$setListening$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 422
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setListening$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 423
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 424
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 425
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 426
    return-void
.end method

.method synthetic lambda$settle$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1088
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$settle$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1089
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1090
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 1091
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 1092
    return-void
.end method

.method synthetic lambda$show$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(FFFFLandroid/animation/ValueAnimator;)V
    .registers 13

    .line 902
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v2, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;FFFF)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$show$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;FFFF)V
    .registers 6

    .line 903
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 904
    sub-float/2addr p3, p2

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 905
    sub-float/2addr p5, p4

    mul-float/2addr p5, p1

    add-float/2addr p4, p5

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 906
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 376
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 377
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 381
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 382
    return-void
.end method

.method public onDrawForeground(Landroid/graphics/Canvas;)V
    .registers 10

    .line 387
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDrawForeground(Landroid/graphics/Canvas;)V

    .line 388
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 389
    cmpl-float v1, v0, v0

    if-eqz v1, :cond_a

    return-void

    .line 390
    :cond_a
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    int-to-float v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    int-to-float v2, v2

    .line 391
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    sub-float/2addr v4, v2

    .line 392
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v3

    sub-float/2addr v5, v1

    const/4 v1, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 393
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 394
    add-float v5, v3, v1

    add-float v6, v4, v2

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 395
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 396
    mul-float/2addr v1, v0

    add-float v5, v3, v1

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 397
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 1159
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1161
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1162
    const-string v1, "Open player"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1161
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1163
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1164
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1165
    const-string v1, "accessibility_dismiss_media"

    const-string v2, "Dismiss"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1164
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1167
    :cond_2b
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 1000
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p1

    .line 1001
    :catchall_6
    move-exception p1

    .line 1002
    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    .line 1641
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_8

    .line 1642
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 1643
    return-void

    .line 1645
    :cond_8
    move-object p1, p0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutDirection()I

    move-result p3

    const/4 p5, 0x0

    const/4 v0, 0x1

    if-ne p3, v0, :cond_12

    goto :goto_13

    :cond_12
    move v0, p5

    .line 1646
    :goto_13
    sub-int/2addr p4, p2

    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result p3

    .line 1647
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getMeasuredHeight()I

    move-result v1

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1648
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getMeasuredHeight()I

    move-result v3

    sub-int v3, v1, v3

    const/4 v4, 0x2

    div-int/2addr v3, v4

    add-int/2addr v3, p3

    invoke-static {v2, p2, v3, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->side(Landroid/view/View;IIIZ)V

    .line 1649
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    mul-int/2addr p2, v4

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getMeasuredWidth()I

    move-result v3

    add-int/2addr p2, v3

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    sub-int v3, v1, v3

    div-int/2addr v3, v4

    add-int/2addr v3, p3

    invoke-static {v2, p2, v3, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->side(Landroid/view/View;IIIZ)V

    .line 1650
    nop

    .line 1651
    move p2, v4

    :goto_59
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    const/16 v3, 0x8

    if-ge p2, v2, :cond_77

    .line 1652
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v2, v3, :cond_74

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr p5, v2

    .line 1651
    :cond_74
    add-int/lit8 p2, p2, 0x1

    goto :goto_59

    .line 1654
    :cond_77
    sub-int p2, p4, p5

    div-int/2addr p2, v4

    .line 1655
    nop

    :goto_7b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result p5

    if-ge v4, p5, :cond_99

    .line 1656
    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 1657
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-ne v2, v3, :cond_8c

    goto :goto_96

    .line 1658
    :cond_8c
    add-int v2, p3, v1

    invoke-static {p5, p2, v2, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->side(Landroid/view/View;IIIZ)V

    .line 1659
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p2, p5

    .line 1655
    :goto_96
    add-int/lit8 v4, v4, 0x1

    goto :goto_7b

    .line 1661
    :cond_99
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    .line 1621
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_8

    .line 1622
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 1623
    return-void

    .line 1625
    :cond_8
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    .line 1626
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v3

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->measure(II)V

    .line 1627
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    mul-int/lit8 v0, v0, 0x3

    sub-int v0, p1, v0

    sub-int/2addr v0, v1

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1628
    const/4 v0, 0x2

    :goto_39
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_65

    .line 1629
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1630
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_62

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    .line 1628
    :cond_62
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 1632
    :cond_65
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setMeasuredDimension(II)V

    .line 1633
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 1008
    nop

    .line 1010
    const/4 v0, 0x0

    :try_start_2
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    .line 1013
    goto :goto_10

    .line 1011
    :catchall_7
    move-exception v1

    .line 1012
    const-string v2, "ShoalQs"

    const-string v3, "media dock: swipe"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 1014
    :goto_10
    if-nez v1, :cond_18

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_19

    :cond_18
    const/4 v0, 0x1

    :cond_19
    return v0
.end method

.method ownerFor(Landroid/media/session/MediaController;)Landroid/os/UserHandle;
    .registers 6

    .line 343
    const/4 v0, 0x0

    if-eqz p1, :cond_36

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_36

    .line 345
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 346
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 347
    if-eq p1, v3, :cond_30

    if-eqz v1, :cond_2f

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    goto :goto_30

    .line 350
    :cond_2f
    goto :goto_14

    .line 348
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;
    :try_end_32
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    return-object p1

    .line 352
    :cond_33
    goto :goto_35

    .line 351
    :catchall_34
    move-exception p1

    .line 353
    :goto_35
    return-object v0

    .line 343
    :cond_36
    :goto_36
    return-object v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 1171
    const/high16 v0, 0x100000

    if-ne p1, v0, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1172
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1173
    const/4 p1, 0x1

    return p1

    .line 1175
    :cond_14
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method release()V
    .registers 4

    .line 469
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V

    .line 471
    :try_start_4
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    .line 474
    :cond_11
    goto :goto_1a

    .line 472
    :catchall_12
    move-exception v0

    .line 473
    const-string v1, "ShoalQs"

    const-string v2, "media dock: remove user receiver"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 475
    :goto_1a
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    .line 476
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 477
    :cond_26
    return-void
.end method

.method restyle()V
    .registers 5

    .line 360
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 361
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockSurface:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 362
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 363
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 364
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 365
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->invalidate()V

    .line 366
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 367
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 368
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 369
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 370
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 371
    return-void
.end method

.method sessions()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 332
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 333
    :cond_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_15
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 335
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eq v2, v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 336
    :cond_3a
    goto :goto_1b

    .line 337
    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_44

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 338
    :cond_44
    return-object v0
.end method

.method setForm(ZZ)V
    .registers 4

    .line 1611
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-ne v0, p1, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    if-ne v0, p2, :cond_9

    return-void

    .line 1612
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    .line 1613
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    .line 1614
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 1615
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setFull(I)V

    .line 1616
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->requestLayout()V

    .line 1617
    return-void
.end method

.method setFull(I)V
    .registers 5

    .line 943
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    .line 944
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_12

    .line 945
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 946
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 947
    return-void

    .line 950
    :cond_12
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->standing()I

    move-result v1

    const/high16 v2, 0x42700000    # 60.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    if-ge v1, v2, :cond_2e

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_2f

    :cond_2e
    move v1, v0

    :goto_2f
    invoke-virtual {p1, v0, v0, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 951
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 952
    return-void
.end method

.method setListening(Z)V
    .registers 10

    .line 415
    const-string v1, "ShoalQs"

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-ne v0, p1, :cond_7

    return-void

    .line 416
    :cond_7
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    .line 417
    if-eqz p1, :cond_89

    .line 419
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 421
    :try_start_13
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-nez p1, :cond_33

    .line 422
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    const-string p1, "ichthys_qs_media_dock_reserve"

    const-string v0, "ichthys_qs_media_dock_custom_action"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->NONE:[Ljava/lang/String;

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    .line 428
    :cond_33
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_39

    .line 431
    goto :goto_40

    .line 429
    :catchall_39
    move-exception v0

    move-object p1, v0

    .line 430
    const-string v0, "media dock: settings observer"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 433
    :goto_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 435
    :try_start_43
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_55

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/session/MediaSessionManager;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    .line 436
    :cond_55
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_5f

    .line 437
    const-string p1, "media dock: no MediaSessionManager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    return-void

    .line 440
    :cond_5f
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-nez p1, :cond_79

    .line 441
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 450
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_SWITCHED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 452
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;
    :try_end_79
    .catchall {:try_start_43 .. :try_end_79} :catchall_7e

    .line 458
    :cond_79
    nop

    .line 459
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh()V

    goto :goto_92

    .line 454
    :catchall_7e
    move-exception v0

    move-object p1, v0

    .line 455
    const-string v0, "media dock: cannot monitor user"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 456
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 457
    return-void

    .line 461
    :cond_89
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 462
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 463
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 465
    :goto_92
    return-void
.end method

.method shownController()Landroid/media/session/MediaController;
    .registers 2

    .line 327
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method takesRoom()Z
    .registers 2

    .line 967
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method textHeight()I
    .registers 4

    .line 930
    const/high16 v0, 0x42700000    # 60.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->fullLines:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    add-int/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method transport(I)V
    .registers 5

    .line 1122
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1123
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1124
    if-nez v0, :cond_c

    return-void

    .line 1125
    :cond_c
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 1126
    if-nez p1, :cond_16

    .line 1127
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_35

    .line 1128
    :cond_16
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1d

    .line 1129
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_35

    .line 1131
    :cond_1d
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    .line 1132
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_2c

    return-void

    .line 1133
    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_35

    .line 1134
    :cond_32
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 1136
    :goto_35
    return-void
.end method
