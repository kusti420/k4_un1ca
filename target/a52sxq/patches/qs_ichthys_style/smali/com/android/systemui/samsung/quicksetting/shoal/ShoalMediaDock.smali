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

.field static final SETTING_CUSTOM:Ljava/lang/String; = "ichthys_qs_media_dock_custom_action"

.field static final SETTING_RESERVE:Ljava/lang/String; = "ichthys_qs_media_dock_reserve"

.field private static final SIDE_BUTTON:F = 36.0f

.field private static final SUBTITLE_SP:F = 12.0f

.field private static final TITLE_SP:F = 14.0f


# instance fields
.field private appear:Landroid/animation/ValueAnimator;

.field private final art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

.field private final artist:Landroid/widget/TextView;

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

.field private final ground:Landroid/graphics/drawable/GradientDrawable;

.field private grown:F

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

    .line 163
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

    .line 110
    new-instance v0, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    .line 118
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    .line 123
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 125
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    .line 130
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 141
    const/4 v7, -0x1

    iput v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 145
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    .line 833
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 164
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 165
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    .line 166
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->touchSlop:I

    .line 167
    const/4 v8, 0x0

    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOrientation(I)V

    .line 168
    const/16 v3, 0x10

    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGravity(I)V

    .line 169
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    .line 170
    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int v5, v4, v5

    invoke-virtual {p0, v4, v8, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPadding(IIII)V

    .line 171
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 172
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 173
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 174
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 175
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 176
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 177
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    const v10, 0x24ffffff

    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct {v5, v10, v11, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 178
    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setClipToOutline(Z)V

    .line 179
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setWillNotDraw(Z)V

    .line 181
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    invoke-direct {v4, p1, p2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    .line 182
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v11

    invoke-direct {p0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    invoke-direct {v5, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 187
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    .line 188
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    .line 189
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v8, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 192
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 193
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int/2addr v0, v5

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 194
    invoke-virtual {p0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 198
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 199
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 200
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 201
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

    :goto_157
    if-ge v2, v0, :cond_180

    aget-object v4, v1, v2

    .line 202
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne v4, v5, :cond_162

    const/high16 v5, 0x42200000    # 40.0f

    goto :goto_164

    :cond_162
    const/high16 v5, 0x42100000    # 36.0f

    :goto_164
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setCircle(I)V

    .line 203
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->-$$Nest$fgetcircle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v10

    mul-int/2addr v10, v3

    add-int/2addr v6, v10

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    add-int/lit8 v2, v2, 0x1

    goto :goto_157

    .line 205
    :cond_180
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 207
    invoke-virtual {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutDirection(I)V

    .line 209
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_prev"

    const-string v3, "Previous track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 215
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_next"

    const-string v3, "Next track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 217
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 218
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 219
    return-void
.end method

.method static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    .line 696
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 698
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 699
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 700
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    return-object p0

    .line 701
    :catchall_12
    move-exception p0

    .line 702
    return-object v0
.end method

.method private applyDockAlpha()V
    .registers 5

    .line 866
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->dragAlpha(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 867
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 868
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 869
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

    .line 867
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 871
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 872
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 873
    return-void
.end method

.method static artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;
    .registers 2

    .line 688
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 689
    :cond_4
    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 690
    if-nez v0, :cond_12

    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 691
    :cond_12
    if-nez v0, :cond_1a

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 692
    :cond_1a
    return-object v0
.end method

.method private bind(Landroid/media/session/MediaController;)V
    .registers 19

    .line 618
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v2, :cond_25

    .line 619
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 620
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 621
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_17

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 622
    :cond_17
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 623
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 624
    return-void

    .line 626
    :cond_25
    nop

    .line 628
    :try_start_26
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2b

    .line 630
    goto :goto_2d

    .line 629
    :catchall_2b
    move-exception v0

    move-object v0, v3

    .line 631
    :goto_2d
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 632
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 633
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 634
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v8

    .line 635
    nop

    .line 637
    :try_start_42
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_47

    .line 639
    goto :goto_49

    .line 638
    :catchall_47
    move-exception v0

    move-object v0, v3

    .line 640
    :goto_49
    const-wide/16 v9, 0x0

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v11

    goto :goto_53

    :cond_52
    move-wide v11, v9

    .line 641
    :goto_53
    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v13

    .line 642
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-boolean v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    invoke-static {v14, v2, v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    move-result-object v14

    .line 643
    invoke-static {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    .line 645
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v2

    if-nez v2, :cond_6f

    .line 646
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 647
    return-void

    .line 649
    :cond_6f
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 650
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    if-eqz v6, :cond_7a

    move-object v15, v6

    goto :goto_7c

    :cond_7a
    const-string v15, ""

    :goto_7c
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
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

    .line 652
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

    .line 654
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_a4

    const/4 v7, 0x3

    goto :goto_a5

    :cond_a4
    const/4 v7, 0x2

    :goto_a5
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 655
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isBuffering(I)Z

    move-result v7

    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBuffering(Z)V

    .line 656
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_be

    const-string v7, "controls_media_button_pause"

    const-string v8, "Pause"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_c6

    .line 657
    :cond_be
    const-string v7, "controls_media_button_play"

    const-string v8, "Play"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 656
    :goto_c6
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 659
    cmp-long v2, v11, v9

    const/4 v7, 0x1

    if-eqz v2, :cond_d0

    move v2, v7

    goto :goto_d1

    :cond_d0
    move v2, v4

    .line 660
    :goto_d1
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v2, :cond_e4

    if-eqz v13, :cond_da

    const-wide/16 v15, 0x202

    goto :goto_dc

    .line 661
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

    .line 660
    :goto_e5
    invoke-virtual {v8, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 662
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_prev"

    const-string v9, "Previous track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v4, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 663
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_next"

    const-string v9, "Next track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v7, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 664
    iget-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    if-eqz v2, :cond_117

    iget-object v2, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    if-eqz v2, :cond_117

    .line 665
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v3, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {v14, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 666
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    goto :goto_11c

    .line 668
    :cond_117
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 670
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

    .line 672
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->updateProgress(F)V

    .line 673
    invoke-direct {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 674
    return-void
.end method

.method private cancelRetry()V
    .registers 3

    .line 417
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 418
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 419
    return-void
.end method

.method private cancelSlide()V
    .registers 3

    .line 959
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 960
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 961
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 962
    return-void
.end method

.method private clearMedia()V
    .registers 8

    .line 434
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 435
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 436
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 437
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 438
    :cond_14
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 439
    :cond_1d
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 440
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 441
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 442
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 443
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 444
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 445
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/16 v3, 0x8

    if-eqz v1, :cond_44

    const/4 v1, 0x4

    goto :goto_45

    :cond_44
    move v1, v3

    :goto_45
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 446
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 447
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 450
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

    .line 451
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 452
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 453
    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 450
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    .line 457
    :cond_79
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setVisibility(I)V

    .line 458
    :cond_8a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 459
    return-void
.end method

.method private dismissable()Z
    .registers 2

    .line 878
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 879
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

    .line 1390
    const/high16 v0, 0x41c00000    # 24.0f

    div-float/2addr p2, v0

    .line 1391
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1392
    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1393
    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1394
    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    .line 1395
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

    .line 1446
    :pswitch_2d
    mul-float/2addr v6, p2

    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1447
    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1448
    mul-float/2addr v1, p2

    mul-float/2addr v0, p2

    invoke-virtual {p5, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1449
    const/high16 p1, 0x41800000    # 16.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1450
    mul-float/2addr p3, p2

    invoke-static {p0, p5, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1451
    const/high16 p3, 0x40e00000    # 7.0f

    mul-float/2addr p3, p2

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p3, v8, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1452
    const/high16 p3, 0x41880000    # 17.0f

    mul-float/2addr p2, p3

    invoke-virtual {p0, p2, p1, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_fe

    .line 1432
    :pswitch_56
    mul-float/2addr v0, p2

    mul-float/2addr v6, p2

    invoke-virtual {p5, v0, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1433
    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1434
    mul-float/2addr v5, p2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, p2

    invoke-virtual {p5, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1435
    mul-float/2addr v1, p2

    invoke-virtual {p5, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1436
    mul-float/2addr v4, p2

    invoke-virtual {p5, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1437
    invoke-virtual {p5, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1438
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1439
    const/high16 p1, 0x41780000    # 15.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1440
    const/high16 v0, 0x418c0000    # 17.5f

    mul-float/2addr v0, p2

    invoke-virtual {p5, v0, v5, p1, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1441
    mul-float/2addr v8, p2

    const/high16 p1, 0x40d00000    # 6.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v8, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1442
    const/high16 p1, 0x41b00000    # 22.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v5, v8, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1443
    mul-float/2addr p2, p3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1444
    goto :goto_fe

    .line 1424
    :pswitch_94
    mul-float/2addr v6, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1425
    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1426
    mul-float/2addr v4, p2

    invoke-virtual {p5, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1427
    invoke-virtual {p5, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1428
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1429
    goto :goto_fe

    .line 1415
    :pswitch_a9
    const/high16 p1, 0x41080000    # 8.5f

    mul-float/2addr p1, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, p1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1416
    mul-float/2addr v8, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1417
    invoke-virtual {p5, p1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1418
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1419
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1420
    invoke-virtual {p0, p5, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1421
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1422
    goto :goto_fe

    .line 1406
    :pswitch_c8
    mul-float/2addr v7, p2

    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1407
    mul-float/2addr v4, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1408
    mul-float/2addr v8, p2

    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1409
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1410
    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1411
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1412
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1413
    goto :goto_fe

    .line 1397
    :pswitch_e3
    mul-float/2addr v8, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1398
    mul-float/2addr v6, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1399
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1400
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1401
    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1402
    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1403
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1404
    nop

    .line 1455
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

.method private static foreground(Landroid/os/UserHandle;)Z
    .registers 6

    .line 1063
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 1064
    const/4 v1, 0x0

    if-eqz p0, :cond_2c

    if-gez v0, :cond_a

    goto :goto_2c

    .line 1066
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

    .line 1067
    :catchall_2a
    move-exception p0

    .line 1068
    return v1

    .line 1064
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static foregroundUser()I
    .registers 4

    .line 405
    :try_start_0
    const-class v0, Landroid/app/ActivityManager;

    const-string v1, "getCurrentUser"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return v0

    .line 406
    :catchall_19
    move-exception v0

    .line 407
    const-string v1, "ShoalQs"

    const-string v2, "media dock: unknown foreground user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 408
    const/4 v0, -0x1

    return v0
.end method

.method static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 250
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 253
    goto :goto_c

    .line 251
    :catchall_4
    move-exception p0

    .line 252
    const-string v0, "ShoalQs"

    const-string v1, "media dock callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 254
    :goto_c
    return-void
.end method

.method static isBuffering(I)Z
    .registers 2

    .line 563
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

    .line 580
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 581
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    return v0

    .line 582
    :cond_e
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 583
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_20

    .line 584
    return v0

    .line 586
    :cond_1e
    const/4 p1, 0x1

    return p1

    .line 587
    :catchall_20
    move-exception p1

    .line 588
    return v0
.end method

.method private isLaidOutOnce()Z
    .registers 2

    .line 856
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

    .line 556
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

    .line 1078
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_bd

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_bd

    .line 1079
    :cond_c
    nop

    .line 1081
    const/4 v2, 0x0

    :try_start_e
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_14

    .line 1084
    move-object v4, v0

    goto :goto_1b

    .line 1082
    :catchall_14
    move-exception v0

    .line 1083
    const-string v3, "media dock: getSessionActivity"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v2

    .line 1085
    :goto_1b
    nop

    .line 1087
    :try_start_1c
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1088
    if-eqz v0, :cond_27

    const-class v3, Lcom/android/systemui/plugins/ActivityStarter;

    invoke-virtual {v0, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_28

    :cond_27
    move-object v0, v2

    .line 1089
    :goto_28
    instance-of v3, v0, Lcom/android/systemui/plugins/ActivityStarter;

    if-eqz v3, :cond_2f

    check-cast v0, Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_30

    move-object v2, v0

    .line 1092
    :cond_2f
    goto :goto_36

    .line 1090
    :catchall_30
    move-exception v0

    .line 1091
    const-string v3, "media dock: no ActivityStarter"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1093
    :goto_36
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_3d

    return-void

    .line 1094
    :cond_3d
    if-eqz v4, :cond_70

    .line 1095
    const/4 p1, 0x1

    if-eqz v2, :cond_4c

    .line 1097
    :try_start_42
    invoke-interface {v2, v4, p1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 1098
    return-void

    .line 1099
    :catchall_46
    move-exception v0

    .line 1100
    const-string v2, "media dock: ActivityStarter launch"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1104
    :cond_4c
    :try_start_4c
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1105
    invoke-virtual {v0, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 1106
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_5a

    return-void

    .line 1107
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

    .line 1110
    goto :goto_6f

    .line 1108
    :catchall_68
    move-exception v0

    move-object p0, v0

    .line 1109
    const-string p1, "media dock: session activity send"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1111
    :goto_6f
    return-void

    .line 1114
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

    .line 1115
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 1116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1117
    if-eqz p1, :cond_b4

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p2

    if-nez p2, :cond_a5

    goto :goto_b4

    .line 1118
    :cond_a5
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1119
    if-eqz v2, :cond_b0

    invoke-interface {v2, p1, v0}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    goto :goto_b3

    .line 1120
    :cond_b0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b3
    .catchall {:try_start_71 .. :try_end_b3} :catchall_b5

    .line 1123
    :goto_b3
    goto :goto_bc

    .line 1117
    :cond_b4
    :goto_b4
    return-void

    .line 1121
    :catchall_b5
    move-exception v0

    move-object p0, v0

    .line 1122
    const-string p1, "media dock: launcher intent"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1124
    :goto_bc
    return-void

    .line 1078
    :cond_bd
    :goto_bd
    return-void
.end method

.method private openPlayer()V
    .registers 4

    .line 1037
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v0, :cond_23

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_23

    .line 1038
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

    .line 1039
    :cond_22
    return-void

    .line 1037
    :cond_23
    :goto_23
    return-void
.end method

.method private ownsMedia()Z
    .registers 3

    .line 413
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

    .line 594
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 595
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_f

    .line 596
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 597
    return-void

    .line 599
    :cond_f
    nop

    .line 600
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_13
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    if-nez v1, :cond_3f

    .line 601
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 602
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

    .line 600
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 604
    :cond_3f
    nop

    :goto_40
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_69

    if-nez v1, :cond_69

    .line 605
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 606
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

    .line 604
    :cond_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    .line 608
    :cond_69
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_73

    .line 609
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 610
    return-void

    .line 612
    :cond_73
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 613
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->bind(Landroid/media/session/MediaController;)V

    .line 614
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->sessionsChanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 615
    return-void
.end method

.method static progressOf(Landroid/media/session/MediaController;)F
    .registers 2

    .line 709
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    .line 710
    :catchall_9
    move-exception p0

    .line 711
    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0
.end method

.method private static progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F
    .registers 18

    .line 717
    const/high16 v1, 0x7fc00000    # Float.NaN

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 718
    const-wide/16 v2, 0x0

    if-eqz v0, :cond_12

    const-string v4, "android.media.metadata.DURATION"

    invoke-virtual {v0, v4}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    move-wide v14, v4

    goto :goto_13

    :cond_12
    move-wide v14, v2

    .line 719
    :goto_13
    if-eqz p1, :cond_3e

    cmp-long v0, v14, v2

    if-gtz v0, :cond_1a

    goto :goto_3e

    .line 720
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v6

    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v8

    .line 721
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

    .line 720
    invoke-static/range {v6 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->position(JJFZJJ)J

    move-result-wide v2

    .line 722
    invoke-static {v2, v3, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->fraction(JJ)F

    move-result v0
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3f

    return v0

    .line 719
    :cond_3e
    :goto_3e
    return v1

    .line 723
    :catchall_3f
    move-exception v0

    .line 724
    return v1
.end method

.method private px(F)I
    .registers 3

    .line 235
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readSettings()V
    .registers 5

    .line 329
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

    .line 330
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

    .line 333
    goto :goto_2b

    .line 331
    :catchall_23
    move-exception v0

    .line 332
    const-string v1, "ShoalQs"

    const-string v2, "media dock: settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    :goto_2b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 335
    return-void
.end method

.method private refresh()V
    .registers 2

    .line 463
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V

    .line 464
    return-void
.end method

.method private refresh(Z)V
    .registers 10

    .line 468
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 469
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_11

    goto/16 :goto_ba

    .line 470
    :cond_11
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 471
    if-ltz v0, :cond_1b

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    if-eq v0, v1, :cond_3d

    .line 472
    :cond_1b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 473
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 474
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 475
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 476
    if-gez v0, :cond_3d

    .line 479
    if-eqz p1, :cond_3c

    .line 480
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 485
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 487
    :cond_3c
    return-void

    .line 491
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

    .line 492
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 493
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    if-nez v0, :cond_8e

    .line 494
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 502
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

    .line 504
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;

    invoke-direct {v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;-><init>(Landroid/os/Handler;)V

    filled-new-array {v1, p1, v5, v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 507
    :cond_8e
    const-class v0, Landroid/media/session/MediaSessionManager;

    const-string v2, "getActiveSessionsForUser"

    const-class v3, Landroid/content/ComponentName;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 508
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 509
    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 510
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watch(Ljava/util/List;)V
    :try_end_ad
    .catchall {:try_start_3d .. :try_end_ad} :catchall_ae

    .line 514
    goto :goto_b9

    .line 511
    :catchall_ae
    move-exception p1

    .line 512
    const-string v0, "ShoalQs"

    const-string v1, "media dock: user sessions"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 513
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 515
    :goto_b9
    return-void

    .line 469
    :cond_ba
    :goto_ba
    return-void
.end method

.method private setDockAlpha(F)V
    .registers 2

    .line 861
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 862
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 863
    return-void
.end method

.method private setGrown(F)V
    .registers 4

    .line 842
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    .line 843
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 844
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    if-lez v1, :cond_d

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    goto :goto_13

    :cond_d
    const/high16 v1, 0x42700000    # 60.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    :goto_13
    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 845
    if-eqz v0, :cond_26

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, p1, :cond_20

    goto :goto_26

    .line 846
    :cond_20
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 847
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 848
    return-void

    .line 845
    :cond_26
    :goto_26
    return-void
.end method

.method private settle(Z)V
    .registers 7

    .line 966
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 967
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 968
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 969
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

    .line 970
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

    .line 971
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2f

    const-wide/16 v2, 0xb4

    goto :goto_31

    :cond_2f
    const-wide/16 v2, 0x15e

    :goto_31
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 972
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

    .line 973
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 978
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;ZLandroid/media/session/MediaController;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1000
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1001
    return-void
.end method

.method private show(Z)V
    .registers 13

    .line 778
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    const/4 v1, 0x4

    const/16 v2, 0x8

    if-ne p1, v0, :cond_29

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-nez v0, :cond_29

    .line 780
    :cond_f
    if-eqz p1, :cond_15

    .line 781
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    goto :goto_28

    .line 782
    :cond_15
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_28

    .line 783
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz p1, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    .line 784
    :goto_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_28

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 786
    :cond_28
    :goto_28
    return-void

    .line 788
    :cond_29
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 789
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 790
    :cond_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 791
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

    .line 799
    :cond_61
    const/4 v0, 0x0

    if-eqz p1, :cond_6a

    .line 800
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 801
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 803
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

    .line 804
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

    .line 805
    :goto_82
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_da

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    .line 806
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 807
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 808
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;FFFF)V

    invoke-virtual {p1, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 813
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 828
    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 829
    return-void

    .line 791
    :cond_bc
    move-object v6, p0

    .line 793
    :goto_bd
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 794
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 795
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

    .line 796
    if-nez p1, :cond_d8

    iget-object p1, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 797
    :cond_d8
    return-void

    nop

    :array_da
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V
    .registers 4

    .line 1023
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1024
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1025
    if-nez v0, :cond_c

    return-void

    .line 1026
    :cond_c
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    if-eqz v1, :cond_1b

    .line 1027
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_2c

    .line 1028
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_24

    .line 1029
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    goto :goto_2c

    .line 1030
    :cond_24
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_2c

    .line 1031
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    .line 1033
    :cond_2c
    :goto_2c
    return-void
.end method

.method static stateOf(Landroid/media/session/MediaController;)I
    .registers 2

    .line 548
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 549
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    :cond_b
    return v0

    .line 550
    :catchall_c
    move-exception p0

    .line 551
    return v0
.end method

.method private stopSessions()V
    .registers 4

    .line 422
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 423
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 424
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 426
    if-eqz v1, :cond_18

    :try_start_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    goto :goto_18

    .line 427
    :catchall_f
    move-exception v0

    .line 428
    const-string v1, "ShoalQs"

    const-string v2, "media dock: remove sessions listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19

    .line 429
    :cond_18
    :goto_18
    nop

    .line 430
    :goto_19
    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 240
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 242
    if-eqz p1, :cond_19

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p1

    .line 244
    :cond_19
    goto :goto_1b

    .line 243
    :catchall_1a
    move-exception p1

    .line 245
    :goto_1b
    return-object p2
.end method

.method private static stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V
    .registers 5

    .line 1458
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1459
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1460
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1461
    return-void
.end method

.method static subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;
    .registers 5

    .line 677
    nop

    .line 678
    if-eqz p2, :cond_22

    .line 679
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 680
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 681
    :cond_15
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_23

    .line 678
    :cond_22
    const/4 v0, 0x0

    .line 683
    :cond_23
    :goto_23
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 684
    :cond_31
    return-object v0
.end method

.method private swipe(Landroid/view/MotionEvent;Z)Z
    .registers 8

    .line 903
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p2, :pswitch_data_f0

    .line 954
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    return p1

    .line 920
    :pswitch_d
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 921
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    sub-float/2addr v0, v3

    .line 922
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

    .line 923
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 924
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 925
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 927
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPressed(Z)V

    .line 928
    return v1

    .line 930
    :cond_56
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-eqz p2, :cond_74

    .line 931
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p1, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->follow(FZ)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 932
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 933
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 934
    return v1

    .line 936
    :cond_74
    return v2

    .line 939
    :pswitch_75
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-nez p2, :cond_7a

    return v2

    .line 940
    :cond_7a
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 941
    nop

    .line 942
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_9b

    .line 943
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 944
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 945
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 946
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 947
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 949
    :cond_9b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_b8

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p1

    if-eqz p1, :cond_b8

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 950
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

    .line 951
    :goto_b9
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    .line 952
    return v1

    .line 905
    :pswitch_bd
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 906
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    .line 907
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 908
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_d4

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 909
    :cond_d4
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 910
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 911
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_ee

    .line 913
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 914
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 915
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 916
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 918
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

    .line 222
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 223
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 224
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 225
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 226
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 228
    if-eqz p3, :cond_1b

    const/16 p1, 0x258

    goto :goto_1d

    :cond_1b
    const/16 p1, 0x190

    :goto_1d
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 229
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 230
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 231
    return-object v0
.end method

.method private tick()V
    .registers 10

    .line 746
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 747
    if-eqz v0, :cond_83

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v1, :cond_a

    goto/16 :goto_83

    .line 748
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_14

    .line 749
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 750
    return-void

    .line 752
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 753
    nop

    .line 756
    const/4 v3, 0x0

    :try_start_1a
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v4
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2c

    .line 757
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

    .line 758
    :catchall_29
    move-exception v5

    goto :goto_2e

    .line 760
    :cond_2b
    :goto_2b
    goto :goto_2f

    .line 758
    :catchall_2c
    move-exception v4

    const/4 v4, 0x0

    .line 759
    :goto_2e
    nop

    .line 761
    :goto_2f
    if-eqz v3, :cond_36

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    goto :goto_38

    :cond_36
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 762
    :goto_38
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v4

    if-nez v4, :cond_42

    .line 763
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 764
    return-void

    .line 766
    :cond_42
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 767
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    cmpl-float v0, v0, v4

    const-wide/16 v4, 0x1f4

    if-nez v0, :cond_6b

    .line 768
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v7, v1, v7

    invoke-static {v0, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->glide(FFJ)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 769
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v6, v1, v6

    cmp-long v0, v6, v4

    if-ltz v0, :cond_68

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 770
    :cond_68
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 772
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

    .line 773
    :cond_82
    return-void

    .line 747
    :cond_83
    :goto_83
    return-void
.end method

.method static titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;
    .registers 4

    .line 568
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p0

    .line 569
    if-nez p0, :cond_8

    return-object v0

    .line 570
    :cond_8
    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 571
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 572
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

    .line 573
    :catchall_23
    move-exception p0

    .line 574
    return-object v0
.end method

.method private unwatchAll()V
    .registers 5

    .line 536
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 538
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    .line 541
    goto :goto_1f

    .line 539
    :catchall_17
    move-exception v1

    .line 540
    const-string v2, "ShoalQs"

    const-string v3, "media dock: unregisterCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 536
    :goto_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 543
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 544
    return-void
.end method

.method private updateProgress(F)V
    .registers 7

    .line 729
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 730
    cmpl-float v2, p1, p1

    if-eqz v2, :cond_f

    .line 731
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    goto :goto_31

    .line 732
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

    .line 736
    :cond_20
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 737
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 738
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    goto :goto_31

    .line 733
    :cond_29
    :goto_29
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 734
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    .line 740
    :goto_31
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 741
    if-nez v2, :cond_43

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 742
    :cond_43
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 743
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

    .line 518
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 519
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 520
    if-eqz p1, :cond_32

    .line 521
    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 522
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 523
    if-nez v1, :cond_1a

    goto :goto_2f

    .line 525
    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 526
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_27

    .line 529
    goto :goto_2f

    .line 527
    :catchall_27
    move-exception v1

    .line 528
    const-string v2, "ShoalQs"

    const-string v3, "media dock: registerCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 521
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 532
    :cond_32
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 533
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 209
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 210
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 210
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 211
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 212
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 213
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 399
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V

    return-void
.end method

.method synthetic lambda$performAccessibilityAction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 1056
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    return-void
.end method

.method synthetic lambda$setListening$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 348
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setListening$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 1

    .line 349
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 350
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 351
    return-void
.end method

.method synthetic lambda$settle$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 973
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$settle$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 974
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 975
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 976
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 977
    return-void
.end method

.method synthetic lambda$show$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(FFFFLandroid/animation/ValueAnimator;)V
    .registers 13

    .line 808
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

    .line 809
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 810
    sub-float/2addr p3, p2

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 811
    sub-float/2addr p5, p4

    mul-float/2addr p5, p1

    add-float/2addr p4, p5

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 812
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 306
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 307
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 308
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 399
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 400
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 401
    return-void
.end method

.method public onDrawForeground(Landroid/graphics/Canvas;)V
    .registers 10

    .line 313
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDrawForeground(Landroid/graphics/Canvas;)V

    .line 314
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 315
    cmpl-float v1, v0, v0

    if-eqz v1, :cond_a

    return-void

    .line 316
    :cond_a
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    int-to-float v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    int-to-float v2, v2

    .line 317
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    sub-float/2addr v4, v2

    .line 318
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v3

    sub-float/2addr v5, v1

    const/4 v1, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 319
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    add-float v5, v3, v1

    add-float v6, v4, v2

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 321
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    mul-float/2addr v1, v0

    add-float v5, v3, v1

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 323
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 1043
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1045
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1046
    const-string v1, "Open player"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1045
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1047
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1048
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1049
    const-string v1, "accessibility_dismiss_media"

    const-string v2, "Dismiss"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1048
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1051
    :cond_2b
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 885
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p1

    .line 886
    :catchall_6
    move-exception p1

    .line 887
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 893
    nop

    .line 895
    const/4 v0, 0x0

    :try_start_2
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    .line 898
    goto :goto_10

    .line 896
    :catchall_7
    move-exception v1

    .line 897
    const-string v2, "ShoalQs"

    const-string v3, "media dock: swipe"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 899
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

    .line 273
    const/4 v0, 0x0

    if-eqz p1, :cond_36

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_36

    .line 275
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 276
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

    .line 277
    if-eq p1, v3, :cond_30

    if-eqz v1, :cond_2f

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    goto :goto_30

    .line 280
    :cond_2f
    goto :goto_14

    .line 278
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;
    :try_end_32
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    return-object p1

    .line 282
    :cond_33
    goto :goto_35

    .line 281
    :catchall_34
    move-exception p1

    .line 283
    :goto_35
    return-object v0

    .line 273
    :cond_36
    :goto_36
    return-object v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 1055
    const/high16 v0, 0x100000

    if-ne p1, v0, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1056
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1057
    const/4 p1, 0x1

    return p1

    .line 1059
    :cond_14
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method restyle()V
    .registers 5

    .line 290
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 291
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockSurface:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 292
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 293
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->invalidate()V

    .line 296
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 297
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 298
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 299
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 300
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 301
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

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 263
    :cond_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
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

    .line 265
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eq v2, v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 266
    :cond_3a
    goto :goto_1b

    .line 267
    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_44

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 268
    :cond_44
    return-object v0
.end method

.method setFull(I)V
    .registers 2

    .line 836
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->full:I

    .line 837
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->grown:F

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGrown(F)V

    .line 838
    return-void
.end method

.method setListening(Z)V
    .registers 10

    .line 341
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 342
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    .line 343
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_85

    .line 345
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 347
    :try_start_13
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-nez p1, :cond_33

    .line 348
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

    .line 353
    :cond_33
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_39

    .line 356
    goto :goto_40

    .line 354
    :catchall_39
    move-exception v0

    move-object p1, v0

    .line 355
    const-string v0, "media dock: settings observer"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 358
    :goto_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 360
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

    .line 361
    :cond_55
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_5f

    .line 362
    const-string p1, "media dock: no MediaSessionManager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    return-void

    .line 365
    :cond_5f
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 374
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_SWITCHED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 376
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;
    :try_end_75
    .catchall {:try_start_43 .. :try_end_75} :catchall_7a

    .line 381
    nop

    .line 382
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh()V

    goto :goto_af

    .line 377
    :catchall_7a
    move-exception v0

    move-object p1, v0

    .line 378
    const-string v0, "media dock: cannot monitor user"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 379
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 380
    return-void

    .line 385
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

    .line 388
    :cond_92
    goto :goto_9a

    .line 386
    :catchall_93
    move-exception v0

    move-object p1, v0

    .line 387
    const-string v0, "media dock: remove user receiver"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    :goto_9a
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    .line 390
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 391
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 392
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz p1, :cond_ac

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 393
    :cond_ac
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 395
    :goto_af
    return-void
.end method

.method shownController()Landroid/media/session/MediaController;
    .registers 2

    .line 257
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

    .line 852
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

.method transport(I)V
    .registers 5

    .line 1006
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1007
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1008
    if-nez v0, :cond_c

    return-void

    .line 1009
    :cond_c
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 1010
    if-nez p1, :cond_16

    .line 1011
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_35

    .line 1012
    :cond_16
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1d

    .line 1013
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_35

    .line 1015
    :cond_1d
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    .line 1016
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_2c

    return-void

    .line 1017
    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_35

    .line 1018
    :cond_32
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 1020
    :goto_35
    return-void
.end method
