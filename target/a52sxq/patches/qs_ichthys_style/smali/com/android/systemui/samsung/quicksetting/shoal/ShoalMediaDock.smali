.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.super Landroid/widget/LinearLayout;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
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

.field private final dismissed:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/media/session/MediaSession$Token;",
            ">;"
        }
    .end annotation
.end field

.field private downX:F

.field private downY:F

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

.method static bridge synthetic -$$Nest$fgetdismissed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Ljava/util/HashSet;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    return p0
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

    .line 164
    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    .line 106
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    .line 111
    new-instance v0, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    .line 119
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    .line 124
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 126
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    .line 131
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 142
    const/4 v7, -0x1

    iput v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 146
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    .line 863
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 165
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 166
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    .line 167
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->touchSlop:I

    .line 168
    const/4 v8, 0x0

    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOrientation(I)V

    .line 169
    const/16 v3, 0x10

    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGravity(I)V

    .line 170
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    .line 171
    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int v5, v4, v5

    invoke-virtual {p0, v4, v8, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPadding(IIII)V

    .line 172
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 173
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 174
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 176
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 177
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 178
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    const v10, 0x24ffffff

    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct {v5, v10, v11, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setClipToOutline(Z)V

    .line 180
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setWillNotDraw(Z)V

    .line 182
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    invoke-direct {v4, p1, p2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    .line 183
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v11

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    invoke-direct {v5, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    .line 186
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 187
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    .line 189
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    .line 190
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 193
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 194
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    sub-int/2addr v0, v4

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 195
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 199
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 200
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 201
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 202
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

    .line 203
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

    .line 204
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->-$$Nest$fgetcircle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    mul-int/2addr v10, v3

    add-int/2addr v6, v10

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    add-int/lit8 v2, v2, 0x1

    goto :goto_163

    .line 206
    :cond_18c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 208
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutDirection(I)V

    .line 210
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_prev"

    const-string v3, "Previous track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_next"

    const-string v3, "Next track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 218
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 219
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 220
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 221
    return-void
.end method

.method static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    .line 718
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 720
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 721
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 722
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    return-object p0

    .line 723
    :catchall_12
    move-exception p0

    .line 724
    return-object v0
.end method

.method private applyDockAlpha()V
    .registers 5

    .line 909
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->dragAlpha(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 910
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 911
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 912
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

    .line 910
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 914
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 915
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 916
    return-void
.end method

.method static artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;
    .registers 2

    .line 710
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 711
    :cond_4
    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 712
    if-nez v0, :cond_12

    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 713
    :cond_12
    if-nez v0, :cond_1a

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 714
    :cond_1a
    return-object v0
.end method

.method private bind(Landroid/media/session/MediaController;)V
    .registers 19

    .line 640
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v2, :cond_25

    .line 641
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 642
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 643
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_17

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 644
    :cond_17
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 645
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 646
    return-void

    .line 648
    :cond_25
    nop

    .line 650
    :try_start_26
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2b

    .line 652
    goto :goto_2d

    .line 651
    :catchall_2b
    move-exception v0

    move-object v0, v3

    .line 653
    :goto_2d
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 654
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 655
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 656
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v8

    .line 657
    nop

    .line 659
    :try_start_42
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_47

    .line 661
    goto :goto_49

    .line 660
    :catchall_47
    move-exception v0

    move-object v0, v3

    .line 662
    :goto_49
    const-wide/16 v9, 0x0

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v11

    goto :goto_53

    :cond_52
    move-wide v11, v9

    .line 663
    :goto_53
    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v13

    .line 664
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-boolean v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    invoke-static {v14, v2, v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    move-result-object v14

    .line 665
    invoke-static {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    .line 667
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v2

    if-nez v2, :cond_6f

    .line 668
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 669
    return-void

    .line 671
    :cond_6f
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 672
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    if-eqz v6, :cond_7a

    move-object v15, v6

    goto :goto_7c

    :cond_7a
    const-string v15, ""

    :goto_7c
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 673
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    const/16 v3, 0x8

    if-eqz v15, :cond_8b

    move v15, v3

    goto :goto_8c

    :cond_8b
    move v15, v4

    :goto_8c
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 674
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    if-eqz v7, :cond_9a

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v15

    if-nez v15, :cond_9a

    goto :goto_9b

    :cond_9a
    const/4 v7, 0x0

    :goto_9b
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 676
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_a4

    const/4 v7, 0x3

    goto :goto_a5

    :cond_a4
    const/4 v7, 0x2

    :goto_a5
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 677
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isBuffering(I)Z

    move-result v7

    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBuffering(Z)V

    .line 678
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_be

    const-string v7, "controls_media_button_pause"

    const-string v8, "Pause"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_c6

    .line 679
    :cond_be
    const-string v7, "controls_media_button_play"

    const-string v8, "Play"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 678
    :goto_c6
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 681
    cmp-long v2, v11, v9

    const/4 v7, 0x1

    if-eqz v2, :cond_d0

    move v2, v7

    goto :goto_d1

    :cond_d0
    move v2, v4

    .line 682
    :goto_d1
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v2, :cond_e4

    if-eqz v13, :cond_da

    const-wide/16 v15, 0x202

    goto :goto_dc

    .line 683
    :cond_da
    const-wide/16 v15, 0x204

    :goto_dc
    and-long/2addr v11, v15

    cmp-long v2, v11, v9

    if-eqz v2, :cond_e2

    goto :goto_e4

    :cond_e2
    move v2, v4

    goto :goto_e5

    :cond_e4
    :goto_e4
    move v2, v7

    .line 682
    :goto_e5
    invoke-virtual {v8, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 684
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_prev"

    const-string v9, "Previous track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v4, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 685
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_next"

    const-string v9, "Next track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v7, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 686
    iget-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    if-eqz v2, :cond_117

    iget-object v2, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    if-eqz v2, :cond_117

    .line 687
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v3, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {v14, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 688
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    goto :goto_11c

    .line 690
    :cond_117
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 692
    :goto_11c
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_123

    goto :goto_142

    :cond_123
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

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

    move-result-object v5

    :goto_142
    invoke-virtual {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 694
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->updateProgress(F)V

    .line 695
    invoke-direct {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 696
    return-void
.end method

.method private cancelRetry()V
    .registers 3

    .line 439
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 440
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 441
    return-void
.end method

.method private cancelSlide()V
    .registers 3

    .line 1002
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 1003
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 1004
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1005
    return-void
.end method

.method private clearMedia()V
    .registers 8

    .line 456
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 457
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 458
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 459
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 460
    :cond_14
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 461
    :cond_1d
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 462
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 463
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 464
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 465
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 466
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 467
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/16 v3, 0x8

    if-eqz v1, :cond_44

    const/4 v1, 0x4

    goto :goto_45

    :cond_44
    move v1, v3

    :goto_45
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 468
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 469
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 472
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

    :goto_6b
    if-ge v2, v1, :cond_79

    aget-object v5, v4, v2

    .line 473
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 474
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 475
    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 472
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    .line 479
    :cond_79
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setVisibility(I)V

    .line 480
    :cond_8a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 481
    return-void
.end method

.method private dismissable()Z
    .registers 2

    .line 921
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 922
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

    .line 1433
    const/high16 v0, 0x41c00000    # 24.0f

    div-float/2addr p2, v0

    .line 1434
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1435
    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1436
    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1437
    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    .line 1438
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

    .line 1489
    :pswitch_2d
    mul-float/2addr v6, p2

    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1490
    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1491
    mul-float/2addr v1, p2

    mul-float/2addr v0, p2

    invoke-virtual {p5, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1492
    const/high16 p1, 0x41800000    # 16.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1493
    mul-float/2addr p3, p2

    invoke-static {p0, p5, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1494
    const/high16 p3, 0x40e00000    # 7.0f

    mul-float/2addr p3, p2

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p3, v8, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1495
    const/high16 p3, 0x41880000    # 17.0f

    mul-float/2addr p2, p3

    invoke-virtual {p0, p2, p1, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_fe

    .line 1475
    :pswitch_56
    mul-float/2addr v0, p2

    mul-float/2addr v6, p2

    invoke-virtual {p5, v0, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1476
    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1477
    mul-float/2addr v5, p2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, p2

    invoke-virtual {p5, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1478
    mul-float/2addr v1, p2

    invoke-virtual {p5, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1479
    mul-float/2addr v4, p2

    invoke-virtual {p5, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1480
    invoke-virtual {p5, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1481
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1482
    const/high16 p1, 0x41780000    # 15.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1483
    const/high16 v0, 0x418c0000    # 17.5f

    mul-float/2addr v0, p2

    invoke-virtual {p5, v0, v5, p1, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1484
    mul-float/2addr v8, p2

    const/high16 p1, 0x40d00000    # 6.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v8, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1485
    const/high16 p1, 0x41b00000    # 22.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v5, v8, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1486
    mul-float/2addr p2, p3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1487
    goto :goto_fe

    .line 1467
    :pswitch_94
    mul-float/2addr v6, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1468
    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1469
    mul-float/2addr v4, p2

    invoke-virtual {p5, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1470
    invoke-virtual {p5, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1471
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1472
    goto :goto_fe

    .line 1458
    :pswitch_a9
    const/high16 p1, 0x41080000    # 8.5f

    mul-float/2addr p1, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, p1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1459
    mul-float/2addr v8, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1460
    invoke-virtual {p5, p1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1461
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1462
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1463
    invoke-virtual {p0, p5, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1464
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1465
    goto :goto_fe

    .line 1449
    :pswitch_c8
    mul-float/2addr v7, p2

    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1450
    mul-float/2addr v4, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1451
    mul-float/2addr v8, p2

    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1452
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1453
    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1454
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1455
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1456
    goto :goto_fe

    .line 1440
    :pswitch_e3
    mul-float/2addr v8, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1441
    mul-float/2addr v6, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1442
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1443
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1444
    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1445
    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1446
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1447
    nop

    .line 1498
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

.method private static exact(I)I
    .registers 2

    .line 1563
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0
.end method

.method private static foreground(Landroid/os/UserHandle;)Z
    .registers 6

    .line 1106
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 1107
    const/4 v1, 0x0

    if-eqz p0, :cond_2c

    if-gez v0, :cond_a

    goto :goto_2c

    .line 1109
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

    .line 1110
    :catchall_2a
    move-exception p0

    .line 1111
    return v1

    .line 1107
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static foregroundUser()I
    .registers 4

    .line 425
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->currentUserMethod:Ljava/lang/reflect/Method;

    .line 426
    const/4 v1, 0x0

    if-nez v0, :cond_11

    const-class v0, Landroid/app/ActivityManager;

    const-string v2, "getCurrentUser"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->currentUserMethod:Ljava/lang/reflect/Method;

    .line 427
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

    .line 428
    :catchall_1f
    move-exception v0

    .line 429
    const-string v1, "ShoalQs"

    const-string v2, "media dock: unknown foreground user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 430
    const/4 v0, -0x1

    return v0
.end method

.method static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 263
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 266
    goto :goto_c

    .line 264
    :catchall_4
    move-exception p0

    .line 265
    const-string v0, "ShoalQs"

    const-string v1, "media dock callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    :goto_c
    return-void
.end method

.method static isBuffering(I)Z
    .registers 2

    .line 585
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

    .line 602
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 603
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    return v0

    .line 604
    :cond_e
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 605
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_20

    .line 606
    return v0

    .line 608
    :cond_1e
    const/4 p1, 0x1

    return p1

    .line 609
    :catchall_20
    move-exception p1

    .line 610
    return v0
.end method

.method private isLaidOutOnce()Z
    .registers 2

    .line 899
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

    .line 578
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

    .line 1121
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_bd

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_bd

    .line 1122
    :cond_c
    nop

    .line 1124
    const/4 v2, 0x0

    :try_start_e
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_14

    .line 1127
    move-object v4, v0

    goto :goto_1b

    .line 1125
    :catchall_14
    move-exception v0

    .line 1126
    const-string v3, "media dock: getSessionActivity"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v2

    .line 1128
    :goto_1b
    nop

    .line 1130
    :try_start_1c
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1131
    if-eqz v0, :cond_27

    const-class v3, Lcom/android/systemui/plugins/ActivityStarter;

    invoke-virtual {v0, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_28

    :cond_27
    move-object v0, v2

    .line 1132
    :goto_28
    instance-of v3, v0, Lcom/android/systemui/plugins/ActivityStarter;

    if-eqz v3, :cond_2f

    check-cast v0, Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_30

    move-object v2, v0

    .line 1135
    :cond_2f
    goto :goto_36

    .line 1133
    :catchall_30
    move-exception v0

    .line 1134
    const-string v3, "media dock: no ActivityStarter"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1136
    :goto_36
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_3d

    return-void

    .line 1137
    :cond_3d
    if-eqz v4, :cond_70

    .line 1138
    const/4 p1, 0x1

    if-eqz v2, :cond_4c

    .line 1140
    :try_start_42
    invoke-interface {v2, v4, p1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 1141
    return-void

    .line 1142
    :catchall_46
    move-exception v0

    .line 1143
    const-string v2, "media dock: ActivityStarter launch"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1147
    :cond_4c
    :try_start_4c
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1148
    invoke-virtual {v0, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 1149
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_5a

    return-void

    .line 1150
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

    .line 1153
    goto :goto_6f

    .line 1151
    :catchall_68
    move-exception v0

    move-object p0, v0

    .line 1152
    const-string p1, "media dock: session activity send"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1154
    :goto_6f
    return-void

    .line 1157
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

    .line 1158
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 1159
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1160
    if-eqz p1, :cond_b4

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p2

    if-nez p2, :cond_a5

    goto :goto_b4

    .line 1161
    :cond_a5
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1162
    if-eqz v2, :cond_b0

    invoke-interface {v2, p1, v0}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    goto :goto_b3

    .line 1163
    :cond_b0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b3
    .catchall {:try_start_71 .. :try_end_b3} :catchall_b5

    .line 1166
    :goto_b3
    goto :goto_bc

    .line 1160
    :cond_b4
    :goto_b4
    return-void

    .line 1164
    :catchall_b5
    move-exception v0

    move-object p0, v0

    .line 1165
    const-string p1, "media dock: launcher intent"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1167
    :goto_bc
    return-void

    .line 1121
    :cond_bd
    :goto_bd
    return-void
.end method

.method private openPlayer()V
    .registers 4

    .line 1080
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v0, :cond_23

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_23

    .line 1081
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

    .line 1082
    :cond_22
    return-void

    .line 1080
    :cond_23
    :goto_23
    return-void
.end method

.method private ownsMedia()Z
    .registers 3

    .line 435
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

    .line 616
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 617
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_f

    .line 618
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 619
    return-void

    .line 621
    :cond_f
    nop

    .line 622
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_13
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    if-nez v1, :cond_3f

    .line 623
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 624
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

    .line 622
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 626
    :cond_3f
    nop

    :goto_40
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_69

    if-nez v1, :cond_69

    .line 627
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 628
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

    .line 626
    :cond_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    .line 630
    :cond_69
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_73

    .line 631
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 632
    return-void

    .line 634
    :cond_73
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 635
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->bind(Landroid/media/session/MediaController;)V

    .line 636
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->sessionsChanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 637
    return-void
.end method

.method static progressOf(Landroid/media/session/MediaController;)F
    .registers 2

    .line 731
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    .line 732
    :catchall_9
    move-exception p0

    .line 733
    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0
.end method

.method private static progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F
    .registers 18

    .line 739
    const/high16 v1, 0x7fc00000    # Float.NaN

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 740
    const-wide/16 v2, 0x0

    if-eqz v0, :cond_12

    const-string v4, "android.media.metadata.DURATION"

    invoke-virtual {v0, v4}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    move-wide v14, v4

    goto :goto_13

    :cond_12
    move-wide v14, v2

    .line 741
    :goto_13
    if-eqz p1, :cond_3e

    cmp-long v0, v14, v2

    if-gtz v0, :cond_1a

    goto :goto_3e

    .line 742
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v6

    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v8

    .line 743
    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v10

    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    move v11, v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 742
    invoke-static/range {v6 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->position(JJFZJJ)J

    move-result-wide v2

    .line 744
    invoke-static {v2, v3, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->fraction(JJ)F

    move-result v0
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3f

    return v0

    .line 741
    :cond_3e
    :goto_3e
    return v1

    .line 745
    :catchall_3f
    move-exception v0

    .line 746
    return v1
.end method

.method private px(F)I
    .registers 3

    .line 248
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readSettings()V
    .registers 5

    .line 346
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

    .line 347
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

    .line 350
    goto :goto_2b

    .line 348
    :catchall_23
    move-exception v0

    .line 349
    const-string v1, "ShoalQs"

    const-string v2, "media dock: settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 351
    :goto_2b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 352
    return-void
.end method

.method private refresh()V
    .registers 2

    .line 485
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V

    .line 486
    return-void
.end method

.method private refresh(Z)V
    .registers 10

    .line 490
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 491
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_11

    goto/16 :goto_ba

    .line 492
    :cond_11
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 493
    if-ltz v0, :cond_1b

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    if-eq v0, v1, :cond_3d

    .line 494
    :cond_1b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 495
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 496
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 497
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 498
    if-gez v0, :cond_3d

    .line 501
    if-eqz p1, :cond_3c

    .line 502
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 507
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 509
    :cond_3c
    return-void

    .line 513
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

    .line 514
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 515
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    if-nez v0, :cond_8e

    .line 516
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 524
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

    .line 526
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;

    invoke-direct {v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;-><init>(Landroid/os/Handler;)V

    filled-new-array {v1, p1, v5, v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 529
    :cond_8e
    const-class v0, Landroid/media/session/MediaSessionManager;

    const-string v2, "getActiveSessionsForUser"

    const-class v3, Landroid/content/ComponentName;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 530
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 531
    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 532
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watch(Ljava/util/List;)V
    :try_end_ad
    .catchall {:try_start_3d .. :try_end_ad} :catchall_ae

    .line 536
    goto :goto_b9

    .line 533
    :catchall_ae
    move-exception p1

    .line 534
    const-string v0, "ShoalQs"

    const-string v1, "media dock: user sessions"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 535
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 537
    :goto_b9
    return-void

    .line 491
    :cond_ba
    :goto_ba
    return-void
.end method

.method private setDockAlpha(F)V
    .registers 2

    .line 904
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 905
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 906
    return-void
.end method

.method private setGrown(F)V
    .registers 4

    .line 884
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 885
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 886
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->standing()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 887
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

    .line 888
    if-eqz v0, :cond_2c

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, p1, :cond_26

    goto :goto_2c

    .line 889
    :cond_26
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 890
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 891
    return-void

    .line 888
    :cond_2c
    :goto_2c
    return-void
.end method

.method private settle(Z)V
    .registers 7

    .line 1009
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 1010
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1011
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1012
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

    .line 1013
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

    .line 1014
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2f

    const-wide/16 v2, 0xb4

    goto :goto_31

    :cond_2f
    const-wide/16 v2, 0x15e

    :goto_31
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1015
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

    .line 1016
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1021
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;ZLandroid/media/session/MediaController;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1043
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1044
    return-void
.end method

.method private show(Z)V
    .registers 13

    .line 800
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    const/4 v1, 0x4

    const/16 v2, 0x8

    if-ne p1, v0, :cond_29

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-nez v0, :cond_29

    .line 802
    :cond_f
    if-eqz p1, :cond_15

    .line 803
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    goto :goto_28

    .line 804
    :cond_15
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_28

    .line 805
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz p1, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    .line 806
    :goto_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_28

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 808
    :cond_28
    :goto_28
    return-void

    .line 810
    :cond_29
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 811
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 812
    :cond_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 813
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

    .line 821
    :cond_61
    const/4 v0, 0x0

    if-eqz p1, :cond_6a

    .line 822
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 823
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 825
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

    .line 826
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

    .line 827
    :goto_82
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_da

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    .line 828
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 829
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 830
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;FFFF)V

    invoke-virtual {p1, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 835
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 850
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 851
    return-void

    .line 813
    :cond_bc
    move-object v6, p0

    .line 815
    :goto_bd
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 816
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 817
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

    .line 818
    if-nez p1, :cond_d8

    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 819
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

    .line 1592
    if-eqz p4, :cond_9

    sub-int/2addr p3, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    sub-int p1, p3, p1

    .line 1593
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    add-int/2addr p4, p2

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    .line 1594
    return-void
.end method

.method private sizeArt(I)V
    .registers 6

    .line 238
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

    .line 239
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 240
    if-eqz v1, :cond_3e

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p1, :cond_3e

    .line 241
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 242
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    const/high16 v3, 0x41600000    # 14.0f

    int-to-float p1, p1

    mul-float/2addr p1, v3

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->radiusDp:F

    .line 243
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    :cond_3e
    return-void
.end method

.method private sizeLines()V
    .registers 6

    .line 1526
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1527
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1528
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLineHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLineHeight()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->fullLines:I

    .line 1529
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_27

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    if-nez v0, :cond_27

    return-void

    .line 1530
    :cond_27
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->fullLines:I

    int-to-float v0, v0

    .line 1531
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

    .line 1532
    cmpg-float v2, v0, v1

    if-gtz v2, :cond_50

    return-void

    .line 1533
    :cond_50
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1534
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1535
    return-void
.end method

.method private slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V
    .registers 4

    .line 1066
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1067
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1068
    if-nez v0, :cond_c

    return-void

    .line 1069
    :cond_c
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    if-eqz v1, :cond_1b

    .line 1070
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_2c

    .line 1071
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_24

    .line 1072
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    goto :goto_2c

    .line 1073
    :cond_24
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_2c

    .line 1074
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    .line 1076
    :cond_2c
    :goto_2c
    return-void
.end method

.method private standing()I
    .registers 3

    .line 867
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

    .line 570
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 571
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    :cond_b
    return v0

    .line 572
    :catchall_c
    move-exception p0

    .line 573
    return v0
.end method

.method private stopSessions()V
    .registers 4

    .line 444
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 445
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 446
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 448
    if-eqz v1, :cond_18

    :try_start_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    goto :goto_18

    .line 449
    :catchall_f
    move-exception v0

    .line 450
    const-string v1, "ShoalQs"

    const-string v2, "media dock: remove sessions listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19

    .line 451
    :cond_18
    :goto_18
    nop

    .line 452
    :goto_19
    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 253
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 254
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 255
    if-eqz p1, :cond_19

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p1

    .line 257
    :cond_19
    goto :goto_1b

    .line 256
    :catchall_1a
    move-exception p1

    .line 258
    :goto_1b
    return-object p2
.end method

.method private static stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V
    .registers 5

    .line 1501
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1502
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1503
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1504
    return-void
.end method

.method static subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;
    .registers 5

    .line 699
    nop

    .line 700
    if-eqz p2, :cond_22

    .line 701
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 702
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 703
    :cond_15
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_23

    .line 700
    :cond_22
    const/4 v0, 0x0

    .line 705
    :cond_23
    :goto_23
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 706
    :cond_31
    return-object v0
.end method

.method private swipe(Landroid/view/MotionEvent;Z)Z
    .registers 8

    .line 946
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p2, :pswitch_data_f0

    .line 997
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    return p1

    .line 963
    :pswitch_d
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 964
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    sub-float/2addr v0, v3

    .line 965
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

    .line 966
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 967
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 968
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 970
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPressed(Z)V

    .line 971
    return v1

    .line 973
    :cond_56
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-eqz p2, :cond_74

    .line 974
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p1, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->follow(FZ)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 975
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 976
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 977
    return v1

    .line 979
    :cond_74
    return v2

    .line 982
    :pswitch_75
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-nez p2, :cond_7a

    return v2

    .line 983
    :cond_7a
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 984
    nop

    .line 985
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_9b

    .line 986
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 987
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 988
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 989
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 990
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 992
    :cond_9b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_b8

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p1

    if-eqz p1, :cond_b8

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 993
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

    .line 994
    :goto_b9
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    .line 995
    return v1

    .line 948
    :pswitch_bd
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 949
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    .line 950
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 951
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_d4

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 952
    :cond_d4
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 953
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 954
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_ee

    .line 956
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 957
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 958
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 959
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 961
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

    .line 224
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 225
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 226
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 227
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 228
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 230
    if-eqz p3, :cond_1b

    const/16 p1, 0x258

    goto :goto_1d

    :cond_1b
    const/16 p1, 0x190

    :goto_1d
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 231
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 232
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 233
    return-object v0
.end method

.method private tick()V
    .registers 10

    .line 768
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 769
    if-eqz v0, :cond_83

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v1, :cond_a

    goto/16 :goto_83

    .line 770
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_14

    .line 771
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 772
    return-void

    .line 774
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 775
    nop

    .line 778
    const/4 v3, 0x0

    :try_start_1a
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v4
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2c

    .line 779
    if-eqz v4, :cond_2b

    :try_start_20
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_29

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2b

    const/4 v3, 0x1

    goto :goto_2b

    .line 780
    :catchall_29
    move-exception v5

    goto :goto_2e

    .line 782
    :cond_2b
    :goto_2b
    goto :goto_2f

    .line 780
    :catchall_2c
    move-exception v4

    const/4 v4, 0x0

    .line 781
    :goto_2e
    nop

    .line 783
    :goto_2f
    if-eqz v3, :cond_36

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    goto :goto_38

    :cond_36
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 784
    :goto_38
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v4

    if-nez v4, :cond_42

    .line 785
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 786
    return-void

    .line 788
    :cond_42
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 789
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    cmpl-float v0, v0, v4

    const-wide/16 v4, 0x1f4

    if-nez v0, :cond_6b

    .line 790
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v7, v1, v7

    invoke-static {v0, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->glide(FFJ)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 791
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v6, v1, v6

    cmp-long v0, v6, v4

    if-ltz v0, :cond_68

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 792
    :cond_68
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 794
    :cond_6b
    if-nez v3, :cond_74

    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long/2addr v1, v6

    cmp-long v0, v1, v4

    if-gez v0, :cond_82

    :cond_74
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    if-eqz v3, :cond_7d

    const-wide/16 v2, 0xfa

    goto :goto_7f

    :cond_7d
    const-wide/16 v2, 0x32

    :goto_7f
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 795
    :cond_82
    return-void

    .line 769
    :cond_83
    :goto_83
    return-void
.end method

.method static titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;
    .registers 4

    .line 590
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p0

    .line 591
    if-nez p0, :cond_8

    return-object v0

    .line 592
    :cond_8
    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 593
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 594
    :cond_1a
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_23

    if-eqz p0, :cond_21

    goto :goto_22

    :cond_21
    move-object v0, v1

    :goto_22
    return-object v0

    .line 595
    :catchall_23
    move-exception p0

    .line 596
    return-object v0
.end method

.method private unwatchAll()V
    .registers 5

    .line 558
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 560
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    .line 563
    goto :goto_1f

    .line 561
    :catchall_17
    move-exception v1

    .line 562
    const-string v2, "ShoalQs"

    const-string v3, "media dock: unregisterCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 558
    :goto_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 565
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 566
    return-void
.end method

.method private updateProgress(F)V
    .registers 7

    .line 751
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 752
    cmpl-float v2, p1, p1

    if-eqz v2, :cond_f

    .line 753
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    goto :goto_31

    .line 754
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

    .line 758
    :cond_20
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 759
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 760
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    goto :goto_31

    .line 755
    :cond_29
    :goto_29
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 756
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    .line 762
    :goto_31
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 763
    if-nez v2, :cond_43

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 764
    :cond_43
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 765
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

    .line 540
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 541
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 542
    if-eqz p1, :cond_32

    .line 543
    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 544
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 545
    if-nez v1, :cond_1a

    goto :goto_2f

    .line 547
    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 548
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_27

    .line 551
    goto :goto_2f

    .line 549
    :catchall_27
    move-exception v1

    .line 550
    const-string v2, "ShoalQs"

    const-string v3, "media dock: registerCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 543
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 554
    :cond_32
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 555
    return-void
.end method


# virtual methods
.method besideHeight()I
    .registers 3

    .line 1512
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

    .line 210
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 210
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 211
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 211
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 212
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 213
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 214
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda21;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 321
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 322
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setFull(I)V

    .line 323
    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 416
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V

    return-void
.end method

.method synthetic lambda$performAccessibilityAction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 1099
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    return-void
.end method

.method synthetic lambda$setListening$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 365
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setListening$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 1

    .line 366
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 367
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 368
    return-void
.end method

.method synthetic lambda$settle$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1016
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$settle$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1017
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 1018
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 1019
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 1020
    return-void
.end method

.method synthetic lambda$show$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(FFFFLandroid/animation/ValueAnimator;)V
    .registers 13

    .line 830
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v2, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;FFFF)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$show$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;FFFF)V
    .registers 6

    .line 831
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 832
    sub-float/2addr p3, p2

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 833
    sub-float/2addr p5, p4

    mul-float/2addr p5, p1

    add-float/2addr p4, p5

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 834
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 319
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 320
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 324
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 325
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 416
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 417
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 418
    return-void
.end method

.method public onDrawForeground(Landroid/graphics/Canvas;)V
    .registers 10

    .line 330
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDrawForeground(Landroid/graphics/Canvas;)V

    .line 331
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 332
    cmpl-float v1, v0, v0

    if-eqz v1, :cond_a

    return-void

    .line 333
    :cond_a
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    int-to-float v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    int-to-float v2, v2

    .line 334
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    sub-float/2addr v4, v2

    .line 335
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v3

    sub-float/2addr v5, v1

    const/4 v1, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 336
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    add-float v5, v3, v1

    add-float v6, v4, v2

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 338
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 339
    mul-float/2addr v1, v0

    add-float v5, v3, v1

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 340
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 1086
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1088
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1089
    const-string v1, "Open player"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1088
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1090
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1091
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1092
    const-string v1, "accessibility_dismiss_media"

    const-string v2, "Dismiss"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1091
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1094
    :cond_2b
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 928
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p1

    .line 929
    :catchall_6
    move-exception p1

    .line 930
    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    .line 1568
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_8

    .line 1569
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 1570
    return-void

    .line 1572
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

    .line 1573
    :goto_13
    sub-int/2addr p4, p2

    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result p3

    .line 1574
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getMeasuredHeight()I

    move-result v1

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1575
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->getMeasuredHeight()I

    move-result v3

    sub-int v3, v1, v3

    const/4 v4, 0x2

    div-int/2addr v3, v4

    add-int/2addr v3, p3

    invoke-static {v2, p2, v3, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->side(Landroid/view/View;IIIZ)V

    .line 1576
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

    .line 1577
    nop

    .line 1578
    move p2, v4

    :goto_59
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    const/16 v3, 0x8

    if-ge p2, v2, :cond_77

    .line 1579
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

    .line 1578
    :cond_74
    add-int/lit8 p2, p2, 0x1

    goto :goto_59

    .line 1581
    :cond_77
    sub-int p2, p4, p5

    div-int/2addr p2, v4

    .line 1582
    nop

    :goto_7b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result p5

    if-ge v4, p5, :cond_99

    .line 1583
    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 1584
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-ne v2, v3, :cond_8c

    goto :goto_96

    .line 1585
    :cond_8c
    add-int v2, p3, v1

    invoke-static {p5, p2, v2, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->side(Landroid/view/View;IIIZ)V

    .line 1586
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p2, p5

    .line 1582
    :goto_96
    add-int/lit8 v4, v4, 0x1

    goto :goto_7b

    .line 1588
    :cond_99
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    .line 1548
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-nez v0, :cond_8

    .line 1549
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 1550
    return-void

    .line 1552
    :cond_8
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    .line 1553
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v3

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->exact(I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->measure(II)V

    .line 1554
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

    .line 1555
    const/4 v0, 0x2

    :goto_39
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_65

    .line 1556
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1557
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

    .line 1555
    :cond_62
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 1559
    :cond_65
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setMeasuredDimension(II)V

    .line 1560
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 936
    nop

    .line 938
    const/4 v0, 0x0

    :try_start_2
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    .line 941
    goto :goto_10

    .line 939
    :catchall_7
    move-exception v1

    .line 940
    const-string v2, "ShoalQs"

    const-string v3, "media dock: swipe"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 942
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

    .line 286
    const/4 v0, 0x0

    if-eqz p1, :cond_36

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_36

    .line 288
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 289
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

    .line 290
    if-eq p1, v3, :cond_30

    if-eqz v1, :cond_2f

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    goto :goto_30

    .line 293
    :cond_2f
    goto :goto_14

    .line 291
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;
    :try_end_32
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    return-object p1

    .line 295
    :cond_33
    goto :goto_35

    .line 294
    :catchall_34
    move-exception p1

    .line 296
    :goto_35
    return-object v0

    .line 286
    :cond_36
    :goto_36
    return-object v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 1098
    const/high16 v0, 0x100000

    if-ne p1, v0, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1099
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1100
    const/4 p1, 0x1

    return p1

    .line 1102
    :cond_14
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method restyle()V
    .registers 5

    .line 303
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 304
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockSurface:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 305
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 306
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->invalidate()V

    .line 309
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 310
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 311
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 312
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 313
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 314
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

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 276
    :cond_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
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

    .line 278
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eq v2, v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    :cond_3a
    goto :goto_1b

    .line 280
    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_44

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 281
    :cond_44
    return-object v0
.end method

.method setForm(ZZ)V
    .registers 4

    .line 1538
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    if-ne v0, p1, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    if-ne v0, p2, :cond_9

    return-void

    .line 1539
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    .line 1540
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->inRow:Z

    .line 1541
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sizeLines()V

    .line 1542
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setFull(I)V

    .line 1543
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->requestLayout()V

    .line 1544
    return-void
.end method

.method setFull(I)V
    .registers 5

    .line 871
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    .line 872
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->beside:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_12

    .line 873
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->texts:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 874
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 875
    return-void

    .line 878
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

    .line 879
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 880
    return-void
.end method

.method setListening(Z)V
    .registers 10

    .line 358
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 359
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    .line 360
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_85

    .line 362
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 364
    :try_start_13
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-nez p1, :cond_33

    .line 365
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    const-string p1, "ichthys_qs_media_dock_reserve"

    const-string v0, "ichthys_qs_media_dock_custom_action"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->NONE:[Ljava/lang/String;

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    .line 370
    :cond_33
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_39

    .line 373
    goto :goto_40

    .line 371
    :catchall_39
    move-exception v0

    move-object p1, v0

    .line 372
    const-string v0, "media dock: settings observer"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 375
    :goto_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 377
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

    .line 378
    :cond_55
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_5f

    .line 379
    const-string p1, "media dock: no MediaSessionManager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    return-void

    .line 382
    :cond_5f
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 391
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_SWITCHED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 393
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;
    :try_end_75
    .catchall {:try_start_43 .. :try_end_75} :catchall_7a

    .line 398
    nop

    .line 399
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh()V

    goto :goto_af

    .line 394
    :catchall_7a
    move-exception v0

    move-object p1, v0

    .line 395
    const-string v0, "media dock: cannot monitor user"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 396
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 397
    return-void

    .line 402
    :cond_85
    :try_start_85
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_92

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_92
    .catchall {:try_start_85 .. :try_end_92} :catchall_93

    .line 405
    :cond_92
    goto :goto_9a

    .line 403
    :catchall_93
    move-exception v0

    move-object p1, v0

    .line 404
    const-string v0, "media dock: remove user receiver"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 406
    :goto_9a
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    .line 407
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 408
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 409
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz p1, :cond_ac

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 410
    :cond_ac
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 412
    :goto_af
    return-void
.end method

.method shownController()Landroid/media/session/MediaController;
    .registers 2

    .line 270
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

    .line 895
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

    .line 858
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

    .line 1049
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1050
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1051
    if-nez v0, :cond_c

    return-void

    .line 1052
    :cond_c
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 1053
    if-nez p1, :cond_16

    .line 1054
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_35

    .line 1055
    :cond_16
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1d

    .line 1056
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_35

    .line 1058
    :cond_1d
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    .line 1059
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_2c

    return-void

    .line 1060
    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_35

    .line 1061
    :cond_32
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 1063
    :goto_35
    return-void
.end method
