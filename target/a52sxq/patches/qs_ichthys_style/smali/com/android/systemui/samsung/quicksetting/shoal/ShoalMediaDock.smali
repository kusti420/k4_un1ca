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
.field private static final APPEAR_MS:J = 0x12cL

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

.field private final ground:Landroid/graphics/drawable/GradientDrawable;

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

.field private settingsObserver:Landroid/database/ContentObserver;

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

.method static bridge synthetic -$$Nest$fgetsettingsObserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/database/ContentObserver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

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

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 13

    .line 164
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

    .line 111
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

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
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    .line 131
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 142
    const/4 v4, -0x1

    iput v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 146
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    .line 165
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 166
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    iput v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    .line 167
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v5

    iput v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->touchSlop:I

    .line 168
    const/4 v6, 0x0

    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOrientation(I)V

    .line 169
    const/16 v5, 0x10

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setGravity(I)V

    .line 170
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v7

    .line 171
    invoke-virtual {p0, v7, v6, v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPadding(IIII)V

    .line 172
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 173
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 174
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 176
    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 177
    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 178
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    const v8, 0x24ffffff

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v4, v8, v9, v7}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setClipToOutline(Z)V

    .line 180
    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setWillNotDraw(Z)V

    .line 182
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    invoke-direct {v4, p1, p2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    .line 183
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 187
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    .line 189
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->text(Landroid/content/Context;FZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    .line 190
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v6, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 193
    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v0

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 194
    invoke-virtual {p0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 197
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 198
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 199
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    const/4 v4, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 200
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 202
    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 203
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 207
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 210
    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutDirection(I)V

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_prev"

    const-string v3, "Previous track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 218
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v2, "controls_media_button_next"

    const-string v3, "Next track"

    invoke-direct {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 220
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 221
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 222
    return-void
.end method

.method static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    .line 707
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 709
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 710
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 711
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    return-object p0

    .line 712
    :catchall_12
    move-exception p0

    .line 713
    return-object v0
.end method

.method private applyDockAlpha()V
    .registers 5

    .line 861
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->dragAlpha(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 862
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 863
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 864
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

    .line 862
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 866
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 867
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 868
    return-void
.end method

.method static artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;
    .registers 2

    .line 699
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 700
    :cond_4
    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 701
    if-nez v0, :cond_12

    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 702
    :cond_12
    if-nez v0, :cond_1a

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 703
    :cond_1a
    return-object v0
.end method

.method private bind(Landroid/media/session/MediaController;)V
    .registers 19

    .line 629
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v2, :cond_25

    .line 630
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 631
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 632
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_17

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 633
    :cond_17
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 634
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 635
    return-void

    .line 637
    :cond_25
    nop

    .line 639
    :try_start_26
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2b

    .line 641
    goto :goto_2d

    .line 640
    :catchall_2b
    move-exception v0

    move-object v0, v3

    .line 642
    :goto_2d
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 643
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 644
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 645
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v8

    .line 646
    nop

    .line 648
    :try_start_42
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_47

    .line 650
    goto :goto_49

    .line 649
    :catchall_47
    move-exception v0

    move-object v0, v3

    .line 651
    :goto_49
    const-wide/16 v9, 0x0

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v11

    goto :goto_53

    :cond_52
    move-wide v11, v9

    .line 652
    :goto_53
    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v13

    .line 653
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-boolean v15, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    invoke-static {v14, v2, v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    move-result-object v14

    .line 654
    invoke-static {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    .line 656
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v2

    if-nez v2, :cond_6f

    .line 657
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 658
    return-void

    .line 660
    :cond_6f
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 661
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    if-eqz v6, :cond_7a

    move-object v15, v6

    goto :goto_7c

    :cond_7a
    const-string v15, ""

    :goto_7c
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 662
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

    .line 663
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

    .line 665
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_a4

    const/4 v7, 0x3

    goto :goto_a5

    :cond_a4
    const/4 v7, 0x2

    :goto_a5
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 666
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isBuffering(I)Z

    move-result v7

    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBuffering(Z)V

    .line 667
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v13, :cond_be

    const-string v7, "controls_media_button_pause"

    const-string v8, "Pause"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_c6

    .line 668
    :cond_be
    const-string v7, "controls_media_button_play"

    const-string v8, "Play"

    invoke-direct {v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 667
    :goto_c6
    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 670
    cmp-long v2, v11, v9

    const/4 v7, 0x1

    if-eqz v2, :cond_d0

    move v2, v7

    goto :goto_d1

    :cond_d0
    move v2, v4

    .line 671
    :goto_d1
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v2, :cond_e4

    if-eqz v13, :cond_da

    const-wide/16 v15, 0x202

    goto :goto_dc

    .line 672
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

    .line 671
    :goto_e5
    invoke-virtual {v8, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 673
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_prev"

    const-string v9, "Previous track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v4, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 674
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v8, "controls_media_button_next"

    const-string v9, "Next track"

    invoke-direct {v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v2, v7, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 675
    iget-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z

    if-eqz v2, :cond_117

    iget-object v2, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    if-eqz v2, :cond_117

    .line 676
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v3, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {v14, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 677
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    goto :goto_11c

    .line 679
    :cond_117
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 681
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

    .line 683
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->updateProgress(F)V

    .line 684
    invoke-direct {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->show(Z)V

    .line 685
    return-void
.end method

.method private cancelRetry()V
    .registers 3

    .line 430
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 431
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 432
    return-void
.end method

.method private cancelSlide()V
    .registers 3

    .line 954
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 955
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    .line 956
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 957
    return-void
.end method

.method private clearMedia()V
    .registers 8

    .line 447
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 448
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 449
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 450
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 451
    :cond_14
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 452
    :cond_1d
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 453
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 454
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 455
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 456
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/16 v3, 0x8

    if-eqz v1, :cond_30

    const/4 v1, 0x4

    goto :goto_31

    :cond_30
    move v1, v3

    :goto_31
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 457
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 458
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 459
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 461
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

    :goto_57
    if-ge v2, v1, :cond_65

    aget-object v5, v4, v2

    .line 462
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 463
    iput-object v0, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 464
    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 461
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .line 468
    :cond_65
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setVisibility(I)V

    .line 469
    :cond_76
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 470
    return-void
.end method

.method private dismissable()Z
    .registers 2

    .line 873
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 874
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

    .line 1369
    const/high16 v0, 0x41c00000    # 24.0f

    div-float/2addr p2, v0

    .line 1370
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1371
    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1372
    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1373
    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    .line 1374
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

    .line 1425
    :pswitch_2d
    mul-float/2addr v6, p2

    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1426
    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1427
    mul-float/2addr v1, p2

    mul-float/2addr v0, p2

    invoke-virtual {p5, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1428
    const/high16 p1, 0x41800000    # 16.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1429
    mul-float/2addr p3, p2

    invoke-static {p0, p5, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1430
    const/high16 p3, 0x40e00000    # 7.0f

    mul-float/2addr p3, p2

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p3, v8, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1431
    const/high16 p3, 0x41880000    # 17.0f

    mul-float/2addr p2, p3

    invoke-virtual {p0, p2, p1, p5, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_fe

    .line 1411
    :pswitch_56
    mul-float/2addr v0, p2

    mul-float/2addr v6, p2

    invoke-virtual {p5, v0, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1412
    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1413
    mul-float/2addr v5, p2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, p2

    invoke-virtual {p5, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1414
    mul-float/2addr v1, p2

    invoke-virtual {p5, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1415
    mul-float/2addr v4, p2

    invoke-virtual {p5, p1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1416
    invoke-virtual {p5, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1417
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1418
    const/high16 p1, 0x41780000    # 15.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1419
    const/high16 v0, 0x418c0000    # 17.5f

    mul-float/2addr v0, p2

    invoke-virtual {p5, v0, v5, p1, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1420
    mul-float/2addr v8, p2

    const/high16 p1, 0x40d00000    # 6.5f

    mul-float/2addr p1, p2

    invoke-virtual {p5, v8, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1421
    const/high16 p1, 0x41b00000    # 22.0f

    mul-float/2addr p1, p2

    invoke-virtual {p5, p1, v5, v8, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1422
    mul-float/2addr p2, p3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1423
    goto :goto_fe

    .line 1403
    :pswitch_94
    mul-float/2addr v6, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1404
    mul-float/2addr v8, p2

    invoke-virtual {p5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1405
    mul-float/2addr v4, p2

    invoke-virtual {p5, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1406
    invoke-virtual {p5, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1407
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1408
    goto :goto_fe

    .line 1394
    :pswitch_a9
    const/high16 p1, 0x41080000    # 8.5f

    mul-float/2addr p1, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, p1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1395
    mul-float/2addr v8, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1396
    invoke-virtual {p5, p1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1397
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1398
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1399
    invoke-virtual {p0, p5, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1400
    mul-float/2addr p2, v2

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1401
    goto :goto_fe

    .line 1385
    :pswitch_c8
    mul-float/2addr v7, p2

    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1386
    mul-float/2addr v4, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1387
    mul-float/2addr v8, p2

    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1388
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1389
    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1390
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1391
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1392
    goto :goto_fe

    .line 1376
    :pswitch_e3
    mul-float/2addr v8, p2

    mul-float/2addr v7, p2

    invoke-virtual {p5, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1377
    mul-float/2addr v6, p2

    mul-float/2addr v5, p2

    invoke-virtual {p5, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1378
    invoke-virtual {p5, v8, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1379
    invoke-virtual {p5}, Landroid/graphics/Path;->close()V

    .line 1380
    invoke-virtual {p5, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1381
    invoke-virtual {p5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1382
    mul-float/2addr p2, v3

    invoke-static {p0, p5, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V

    .line 1383
    nop

    .line 1434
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

    .line 1058
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 1059
    const/4 v1, 0x0

    if-eqz p0, :cond_2c

    if-gez v0, :cond_a

    goto :goto_2c

    .line 1061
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

    .line 1062
    :catchall_2a
    move-exception p0

    .line 1063
    return v1

    .line 1059
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static foregroundUser()I
    .registers 4

    .line 418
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

    .line 419
    :catchall_19
    move-exception v0

    .line 420
    const-string v1, "ShoalQs"

    const-string v2, "media dock: unknown foreground user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 421
    const/4 v0, -0x1

    return v0
.end method

.method static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 253
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 256
    goto :goto_c

    .line 254
    :catchall_4
    move-exception p0

    .line 255
    const-string v0, "ShoalQs"

    const-string v1, "media dock callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 257
    :goto_c
    return-void
.end method

.method static isBuffering(I)Z
    .registers 2

    .line 574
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

    .line 591
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 592
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    return v0

    .line 593
    :cond_e
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 594
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_20

    .line 595
    return v0

    .line 597
    :cond_1e
    const/4 p1, 0x1

    return p1

    .line 598
    :catchall_20
    move-exception p1

    .line 599
    return v0
.end method

.method private isLaidOutOnce()Z
    .registers 2

    .line 851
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

    .line 567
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

    .line 1073
    const-string v1, "ShoalQs"

    if-eqz p1, :cond_bd

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_bd

    .line 1074
    :cond_c
    nop

    .line 1076
    const/4 v2, 0x0

    :try_start_e
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_14

    .line 1079
    move-object v4, v0

    goto :goto_1b

    .line 1077
    :catchall_14
    move-exception v0

    .line 1078
    const-string v3, "media dock: getSessionActivity"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v2

    .line 1080
    :goto_1b
    nop

    .line 1082
    :try_start_1c
    sget-object v0, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1083
    if-eqz v0, :cond_27

    const-class v3, Lcom/android/systemui/plugins/ActivityStarter;

    invoke-virtual {v0, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_28

    :cond_27
    move-object v0, v2

    .line 1084
    :goto_28
    instance-of v3, v0, Lcom/android/systemui/plugins/ActivityStarter;

    if-eqz v3, :cond_2f

    check-cast v0, Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_30

    move-object v2, v0

    .line 1087
    :cond_2f
    goto :goto_36

    .line 1085
    :catchall_30
    move-exception v0

    .line 1086
    const-string v3, "media dock: no ActivityStarter"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1088
    :goto_36
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_3d

    return-void

    .line 1089
    :cond_3d
    if-eqz v4, :cond_70

    .line 1090
    const/4 p1, 0x1

    if-eqz v2, :cond_4c

    .line 1092
    :try_start_42
    invoke-interface {v2, v4, p1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 1093
    return-void

    .line 1094
    :catchall_46
    move-exception v0

    .line 1095
    const-string v2, "media dock: ActivityStarter launch"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1099
    :cond_4c
    :try_start_4c
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1100
    invoke-virtual {v0, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 1101
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_5a

    return-void

    .line 1102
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

    .line 1105
    goto :goto_6f

    .line 1103
    :catchall_68
    move-exception v0

    move-object p0, v0

    .line 1104
    const-string p1, "media dock: session activity send"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1106
    :goto_6f
    return-void

    .line 1109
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

    .line 1110
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 1111
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1112
    if-eqz p1, :cond_b4

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foreground(Landroid/os/UserHandle;)Z

    move-result p2

    if-nez p2, :cond_a5

    goto :goto_b4

    .line 1113
    :cond_a5
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1114
    if-eqz v2, :cond_b0

    invoke-interface {v2, p1, v0}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    goto :goto_b3

    .line 1115
    :cond_b0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b3
    .catchall {:try_start_71 .. :try_end_b3} :catchall_b5

    .line 1118
    :goto_b3
    goto :goto_bc

    .line 1112
    :cond_b4
    :goto_b4
    return-void

    .line 1116
    :catchall_b5
    move-exception v0

    move-object p0, v0

    .line 1117
    const-string p1, "media dock: launcher intent"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1119
    :goto_bc
    return-void

    .line 1073
    :cond_bd
    :goto_bd
    return-void
.end method

.method private openPlayer()V
    .registers 4

    .line 1032
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v0, :cond_23

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_23

    .line 1033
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

    .line 1034
    :cond_22
    return-void

    .line 1032
    :cond_23
    :goto_23
    return-void
.end method

.method private ownsMedia()Z
    .registers 3

    .line 426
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

    .line 605
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 606
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_f

    .line 607
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 608
    return-void

    .line 610
    :cond_f
    nop

    .line 611
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_13
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    if-nez v1, :cond_3f

    .line 612
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 613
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

    .line 611
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 615
    :cond_3f
    nop

    :goto_40
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_69

    if-nez v1, :cond_69

    .line 616
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 617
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

    .line 615
    :cond_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    .line 619
    :cond_69
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_73

    .line 620
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 621
    return-void

    .line 623
    :cond_73
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 624
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->bind(Landroid/media/session/MediaController;)V

    .line 625
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->sessionsChanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 626
    return-void
.end method

.method static progressOf(Landroid/media/session/MediaController;)F
    .registers 2

    .line 720
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    .line 721
    :catchall_9
    move-exception p0

    .line 722
    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0
.end method

.method private static progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F
    .registers 18

    .line 728
    const/high16 v1, 0x7fc00000    # Float.NaN

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 729
    const-wide/16 v2, 0x0

    if-eqz v0, :cond_12

    const-string v4, "android.media.metadata.DURATION"

    invoke-virtual {v0, v4}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    move-wide v14, v4

    goto :goto_13

    :cond_12
    move-wide v14, v2

    .line 730
    :goto_13
    if-eqz p1, :cond_3e

    cmp-long v0, v14, v2

    if-gtz v0, :cond_1a

    goto :goto_3e

    .line 731
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v6

    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v8

    .line 732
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

    .line 731
    invoke-static/range {v6 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->position(JJFZJJ)J

    move-result-wide v2

    .line 733
    invoke-static {v2, v3, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->fraction(JJ)F

    move-result v0
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3f

    return v0

    .line 730
    :cond_3e
    :goto_3e
    return v1

    .line 734
    :catchall_3f
    move-exception v0

    .line 735
    return v1
.end method

.method private px(F)I
    .registers 3

    .line 238
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readSettings()V
    .registers 5

    .line 332
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "ichthys_qs_media_dock_reserve"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    .line 333
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "ichthys_qs_media_dock_custom_action"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_28

    move v2, v1

    :cond_28
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->customButton:Z
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    .line 336
    goto :goto_33

    .line 334
    :catchall_2b
    move-exception v0

    .line 335
    const-string v1, "ShoalQs"

    const-string v2, "media dock: settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 337
    :goto_33
    return-void
.end method

.method private refresh()V
    .registers 2

    .line 474
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh(Z)V

    .line 475
    return-void
.end method

.method private refresh(Z)V
    .registers 10

    .line 479
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 480
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_11

    goto/16 :goto_ba

    .line 481
    :cond_11
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->foregroundUser()I

    move-result v0

    .line 482
    if-ltz v0, :cond_1b

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    if-eq v0, v1, :cond_3d

    .line 483
    :cond_1b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 484
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 485
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissed:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 486
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaUser:I

    .line 487
    if-gez v0, :cond_3d

    .line 490
    if-eqz p1, :cond_3c

    .line 491
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    .line 496
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pendingRetry:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 498
    :cond_3c
    return-void

    .line 502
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

    .line 503
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 504
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    if-nez v0, :cond_8e

    .line 505
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 513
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

    .line 515
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;

    invoke-direct {v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;-><init>(Landroid/os/Handler;)V

    filled-new-array {v1, p1, v5, v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 518
    :cond_8e
    const-class v0, Landroid/media/session/MediaSessionManager;

    const-string v2, "getActiveSessionsForUser"

    const-class v3, Landroid/content/ComponentName;

    const-class v4, Landroid/os/UserHandle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    .line 519
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 520
    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 521
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watch(Ljava/util/List;)V
    :try_end_ad
    .catchall {:try_start_3d .. :try_end_ad} :catchall_ae

    .line 525
    goto :goto_b9

    .line 522
    :catchall_ae
    move-exception p1

    .line 523
    const-string v0, "ShoalQs"

    const-string v1, "media dock: user sessions"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 524
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 526
    :goto_b9
    return-void

    .line 480
    :cond_ba
    :goto_ba
    return-void
.end method

.method private setDockAlpha(F)V
    .registers 2

    .line 856
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    .line 857
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 858
    return-void
.end method

.method private settle(Z)V
    .registers 7

    .line 961
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 962
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 963
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 964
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

    .line 965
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

    .line 966
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2f

    const-wide/16 v2, 0xb4

    goto :goto_31

    :cond_2f
    const-wide/16 v2, 0x15e

    :goto_31
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 967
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

    .line 968
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 973
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$7;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;ZLandroid/media/session/MediaController;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 995
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 996
    return-void
.end method

.method private show(Z)V
    .registers 15

    .line 789
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    const/4 v1, 0x4

    const/16 v2, 0x8

    if-ne p1, v0, :cond_29

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-nez v0, :cond_29

    .line 791
    :cond_f
    if-eqz p1, :cond_15

    .line 792
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    goto :goto_28

    .line 793
    :cond_15
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_28

    .line 794
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz p1, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    .line 795
    :goto_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_28

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 797
    :cond_28
    :goto_28
    return-void

    .line 799
    :cond_29
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->present:Z

    .line 800
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 801
    :cond_34
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 802
    const/high16 v3, 0x42700000    # 60.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v3

    .line 803
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-nez v4, :cond_bc

    if-eqz v0, :cond_bc

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_bc

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isLaidOutOnce()Z

    move-result v4

    if-nez v4, :cond_56

    move-object v8, p0

    goto/16 :goto_bd

    .line 813
    :cond_56
    if-eqz p1, :cond_60

    .line 814
    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 815
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 818
    :cond_60
    const/4 v0, 0x0

    if-eqz p1, :cond_65

    move v9, v0

    goto :goto_70

    :cond_65
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    move v9, v1

    :goto_70
    if-eqz p1, :cond_75

    int-to-float v1, v3

    move v10, v1

    goto :goto_76

    :cond_75
    move v10, v0

    .line 819
    :goto_76
    if-eqz p1, :cond_7a

    move v11, v0

    goto :goto_7d

    :cond_7a
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->presenceAlpha:F

    move v11, v1

    :goto_7d
    if-eqz p1, :cond_81

    move v12, v6

    goto :goto_82

    :cond_81
    move v12, v0

    .line 820
    :goto_82
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_da

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    .line 821
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 822
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 823
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;FFFF)V

    invoke-virtual {p1, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 830
    iget-object p1, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;

    invoke-direct {v0, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 847
    iget-object p1, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appear:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 848
    return-void

    .line 803
    :cond_bc
    move-object v8, p0

    .line 805
    :goto_bd
    if-eqz v0, :cond_c8

    iget v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v3, :cond_c8

    .line 806
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 807
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    :cond_c8
    invoke-direct {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 810
    if-eqz p1, :cond_cf

    move v1, v5

    goto :goto_d5

    :cond_cf
    iget-boolean p1, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->reserve:Z

    if-eqz p1, :cond_d4

    goto :goto_d5

    :cond_d4
    move v1, v2

    :goto_d5
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setVisibility(I)V

    .line 811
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

    .line 1018
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1019
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1020
    if-nez v0, :cond_c

    return-void

    .line 1021
    :cond_c
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    if-eqz v1, :cond_1b

    .line 1022
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_2c

    .line 1023
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_24

    .line 1024
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    goto :goto_2c

    .line 1025
    :cond_24
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v0, :cond_2c

    .line 1026
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    .line 1028
    :cond_2c
    :goto_2c
    return-void
.end method

.method static stateOf(Landroid/media/session/MediaController;)I
    .registers 2

    .line 559
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 560
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    :cond_b
    return v0

    .line 561
    :catchall_c
    move-exception p0

    .line 562
    return v0
.end method

.method private stopSessions()V
    .registers 4

    .line 435
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;

    .line 436
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 437
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 439
    if-eqz v1, :cond_18

    :try_start_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    goto :goto_18

    .line 440
    :catchall_f
    move-exception v0

    .line 441
    const-string v1, "ShoalQs"

    const-string v2, "media dock: remove sessions listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19

    .line 442
    :cond_18
    :goto_18
    nop

    .line 443
    :goto_19
    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 243
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 244
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 245
    if-eqz p1, :cond_19

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p1

    .line 247
    :cond_19
    goto :goto_1b

    .line 246
    :catchall_1a
    move-exception p1

    .line 248
    :goto_1b
    return-object p2
.end method

.method private static stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;F)V
    .registers 5

    .line 1437
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1438
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1439
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1440
    return-void
.end method

.method static subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;
    .registers 5

    .line 688
    nop

    .line 689
    if-eqz p2, :cond_22

    .line 690
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 691
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 692
    :cond_15
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {p2, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_23

    .line 689
    :cond_22
    const/4 v0, 0x0

    .line 694
    :cond_23
    :goto_23
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 695
    :cond_31
    return-object v0
.end method

.method private swipe(Landroid/view/MotionEvent;Z)Z
    .registers 8

    .line 898
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p2, :pswitch_data_f0

    .line 949
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    return p1

    .line 915
    :pswitch_d
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 916
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    sub-float/2addr v0, v3

    .line 917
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

    .line 918
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 919
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 920
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 922
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setPressed(Z)V

    .line 923
    return v1

    .line 925
    :cond_56
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-eqz p2, :cond_74

    .line 926
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    sub-float/2addr p1, p2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->follow(FZ)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 927
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 928
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 929
    return v1

    .line 931
    :cond_74
    return v2

    .line 934
    :pswitch_75
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    if-nez p2, :cond_7a

    return v2

    .line 935
    :cond_7a
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 936
    nop

    .line 937
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_9b

    .line 938
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 939
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 940
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 941
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 942
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 944
    :cond_9b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_b8

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result p1

    if-eqz p1, :cond_b8

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 945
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

    .line 946
    :goto_b9
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    .line 947
    return v1

    .line 900
    :pswitch_bd
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downX:F

    .line 901
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->downY:F

    .line 902
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swiping:Z

    .line 903
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_d4

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 904
    :cond_d4
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    .line 905
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 906
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_ee

    .line 908
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelSlide()V

    .line 909
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 910
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 911
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 913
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

    .line 225
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 226
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 227
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 228
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 229
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 231
    if-eqz p3, :cond_1b

    const/16 p1, 0x258

    goto :goto_1d

    :cond_1b
    const/16 p1, 0x190

    :goto_1d
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 232
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 233
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 234
    return-object v0
.end method

.method private tick()V
    .registers 10

    .line 757
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 758
    if-eqz v0, :cond_83

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v1, :cond_a

    goto/16 :goto_83

    .line 759
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_14

    .line 760
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 761
    return-void

    .line 763
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 764
    nop

    .line 767
    const/4 v3, 0x0

    :try_start_1a
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v4
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2c

    .line 768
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

    .line 769
    :catchall_29
    move-exception v5

    goto :goto_2e

    .line 771
    :cond_2b
    :goto_2b
    goto :goto_2f

    .line 769
    :catchall_2c
    move-exception v4

    const/4 v4, 0x0

    .line 770
    :goto_2e
    nop

    .line 772
    :goto_2f
    if-eqz v3, :cond_36

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressOf(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)F

    move-result v0

    goto :goto_38

    :cond_36
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 773
    :goto_38
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v4

    if-nez v4, :cond_42

    .line 774
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 775
    return-void

    .line 777
    :cond_42
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 778
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    cmpl-float v0, v0, v4

    const-wide/16 v4, 0x1f4

    if-nez v0, :cond_6b

    .line 779
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v7, v1, v7

    invoke-static {v0, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->glide(FFJ)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 780
    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    sub-long v6, v1, v6

    cmp-long v0, v6, v4

    if-ltz v0, :cond_68

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 781
    :cond_68
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 783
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

    .line 784
    :cond_82
    return-void

    .line 758
    :cond_83
    :goto_83
    return-void
.end method

.method static titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;
    .registers 4

    .line 579
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p0

    .line 580
    if-nez p0, :cond_8

    return-object v0

    .line 581
    :cond_8
    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 582
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {p0, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 583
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

    .line 584
    :catchall_23
    move-exception p0

    .line 585
    return-object v0
.end method

.method private unwatchAll()V
    .registers 5

    .line 547
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 549
    :try_start_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    .line 552
    goto :goto_1f

    .line 550
    :catchall_17
    move-exception v1

    .line 551
    const-string v2, "ShoalQs"

    const-string v3, "media dock: unregisterCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 547
    :goto_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 554
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 555
    return-void
.end method

.method private updateProgress(F)V
    .registers 7

    .line 740
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 741
    cmpl-float v2, p1, p1

    if-eqz v2, :cond_f

    .line 742
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    goto :goto_31

    .line 743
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

    .line 747
    :cond_20
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    .line 748
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    .line 749
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    goto :goto_31

    .line 744
    :cond_29
    :goto_29
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressTo:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressFrom:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 745
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressAt:J

    .line 751
    :goto_31
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 752
    if-nez v2, :cond_43

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 753
    :cond_43
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 754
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

    .line 529
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-nez v0, :cond_5

    return-void

    .line 530
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->unwatchAll()V

    .line 531
    if-eqz p1, :cond_32

    .line 532
    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 533
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 534
    if-nez v1, :cond_1a

    goto :goto_2f

    .line 536
    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->controllerCallback:Landroid/media/session/MediaController$Callback;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 537
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->watched:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_27

    .line 540
    goto :goto_2f

    .line 538
    :catchall_27
    move-exception v1

    .line 539
    const-string v2, "ShoalQs"

    const-string v3, "media dock: registerCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 532
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 543
    :cond_32
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->pick()V

    .line 544
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 212
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 213
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 213
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->transport(I)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 214
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 214
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 215
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 215
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->slot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/view/View;)V
    .registers 2

    .line 216
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 412
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V

    return-void
.end method

.method synthetic lambda$performAccessibilityAction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock()V
    .registers 2

    .line 1051
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settle(Z)V

    return-void
.end method

.method synthetic lambda$settle$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 968
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$settle$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 969
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    .line 970
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->offset:F

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationX(F)V

    .line 971
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->applyDockAlpha()V

    .line 972
    return-void
.end method

.method synthetic lambda$show$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock(FFFFLandroid/animation/ValueAnimator;)V
    .registers 13

    .line 823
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
    .registers 7

    .line 824
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 825
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 826
    sub-float/2addr p3, p2

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 827
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    sub-float/2addr p5, p4

    mul-float/2addr p5, p1

    add-float/2addr p4, p5

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setDockAlpha(F)V

    .line 829
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 309
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 310
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 311
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 412
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 413
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 414
    return-void
.end method

.method public onDrawForeground(Landroid/graphics/Canvas;)V
    .registers 10

    .line 316
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDrawForeground(Landroid/graphics/Canvas;)V

    .line 317
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressShown:F

    .line 318
    cmpl-float v1, v0, v0

    if-eqz v1, :cond_a

    return-void

    .line 319
    :cond_a
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v1

    int-to-float v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    int-to-float v2, v2

    .line 320
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    sub-float/2addr v4, v2

    .line 321
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v3

    sub-float/2addr v5, v1

    const/4 v1, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 322
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 323
    add-float v5, v3, v1

    add-float v6, v4, v2

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 324
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 325
    mul-float/2addr v1, v0

    add-float v5, v3, v1

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->progressPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 326
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 1038
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1040
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1041
    const-string v1, "Open player"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1040
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1042
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1043
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 1044
    const-string v1, "accessibility_dismiss_media"

    const-string v2, "Dismiss"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 1043
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1046
    :cond_2b
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 880
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p1

    .line 881
    :catchall_6
    move-exception p1

    .line 882
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 888
    nop

    .line 890
    const/4 v0, 0x0

    :try_start_2
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->swipe(Landroid/view/MotionEvent;Z)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    .line 893
    goto :goto_10

    .line 891
    :catchall_7
    move-exception v1

    .line 892
    const-string v2, "ShoalQs"

    const-string v3, "media dock: swipe"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v1, v0

    .line 894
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

    .line 276
    const/4 v0, 0x0

    if-eqz p1, :cond_36

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_36

    .line 278
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    .line 279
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

    .line 280
    if-eq p1, v3, :cond_30

    if-eqz v1, :cond_2f

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    goto :goto_30

    .line 283
    :cond_2f
    goto :goto_14

    .line 281
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->mediaOwner:Landroid/os/UserHandle;
    :try_end_32
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    return-object p1

    .line 285
    :cond_33
    goto :goto_35

    .line 284
    :catchall_34
    move-exception p1

    .line 286
    :goto_35
    return-object v0

    .line 276
    :cond_36
    :goto_36
    return-object v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 1050
    const/high16 v0, 0x100000

    if-ne p1, v0, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->dismissable()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1051
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1052
    const/4 p1, 0x1

    return p1

    .line 1054
    :cond_14
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method restyle()V
    .registers 5

    .line 293
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 294
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockSurface:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 295
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ground:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 296
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->title:Landroid/widget/TextView;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 297
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artist:Landroid/widget/TextView;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 298
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->invalidate()V

    .line 299
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 300
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->playPause:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 301
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 302
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->extra:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 303
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->invalidate()V

    .line 304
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

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 266
    :cond_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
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

    .line 268
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    if-eq v2, v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_3a

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 269
    :cond_3a
    goto :goto_1b

    .line 270
    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v1

    if-nez v1, :cond_44

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 271
    :cond_44
    return-object v0
.end method

.method setListening(Z)V
    .registers 6

    .line 343
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 344
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->listening:Z

    .line 345
    const-string v0, "ShoalQs"

    if-eqz p1, :cond_92

    .line 347
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 349
    :try_start_13
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    if-nez p1, :cond_47

    .line 350
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->main:Landroid/os/Handler;

    invoke-direct {p1, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    .line 361
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "ichthys_qs_media_dock_reserve"

    .line 362
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    .line 361
    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 363
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "ichthys_qs_media_dock_custom_action"

    .line 364
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    .line 363
    invoke-virtual {p1, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_47
    .catchall {:try_start_13 .. :try_end_47} :catchall_48

    .line 368
    :cond_47
    goto :goto_4e

    .line 366
    :catchall_48
    move-exception p1

    .line 367
    const-string v1, "media dock: settings observer"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 370
    :goto_4e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->readSettings()V

    .line 372
    :try_start_51
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_63

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/session/MediaSessionManager;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    .line 373
    :cond_63
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->msm:Landroid/media/session/MediaSessionManager;

    if-nez p1, :cond_6d

    .line 374
    const-string p1, "media dock: no MediaSessionManager"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    return-void

    .line 377
    :cond_6d
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 383
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.USER_SWITCHED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 385
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;
    :try_end_83
    .catchall {:try_start_51 .. :try_end_83} :catchall_88

    .line 390
    nop

    .line 391
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->refresh()V

    goto :goto_c7

    .line 386
    :catchall_88
    move-exception p1

    .line 387
    const-string v1, "media dock: cannot monitor user"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 388
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 389
    return-void

    .line 394
    :cond_92
    :try_start_92
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_9f

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_9f
    .catchall {:try_start_92 .. :try_end_9f} :catchall_a0

    .line 397
    :cond_9f
    goto :goto_a6

    .line 395
    :catchall_a0
    move-exception p1

    .line 396
    const-string v1, "media dock: remove user receiver"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_a6
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->userSwitch:Landroid/content/BroadcastReceiver;

    .line 399
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->cancelRetry()V

    .line 400
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stopSessions()V

    .line 402
    :try_start_af
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_c0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_c0
    .catchall {:try_start_af .. :try_end_c0} :catchall_c1

    .line 404
    :cond_c0
    goto :goto_c2

    .line 403
    :catchall_c1
    move-exception v0

    .line 405
    :goto_c2
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->settingsObserver:Landroid/database/ContentObserver;

    .line 406
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->clearMedia()V

    .line 408
    :goto_c7
    return-void
.end method

.method shownController()Landroid/media/session/MediaController;
    .registers 2

    .line 260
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

.method transport(I)V
    .registers 5

    .line 1001
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1002
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->shown:Landroid/media/session/MediaController;

    .line 1003
    if-nez v0, :cond_c

    return-void

    .line 1004
    :cond_c
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 1005
    if-nez p1, :cond_16

    .line 1006
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_35

    .line 1007
    :cond_16
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1d

    .line 1008
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_35

    .line 1010
    :cond_1d
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result p1

    .line 1011
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownsMedia()Z

    move-result v0

    if-nez v0, :cond_2c

    return-void

    .line 1012
    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_35

    .line 1013
    :cond_32
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 1015
    :goto_35
    return-void
.end method
