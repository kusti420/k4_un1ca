.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;
.super Landroid/widget/FrameLayout;
.source "ShoalMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;
    }
.end annotation


# static fields
.field private static final ANIM_MS:J = 0xfaL

.field private static final ART:F = 64.0f

.field private static final ART_RADIUS:F = 16.0f

.field private static final BUTTON:F = 44.0f

.field private static final CARD_PAD:F = 16.0f

.field private static final CARD_RADIUS:F = 28.0f

.field private static final PLAY:F = 52.0f

.field private static final SCRIM_ALPHA:F = 0.6f


# instance fields
.field private final back:Landroid/window/OnBackInvokedCallback;

.field private backDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field private final card:Landroid/widget/LinearLayout;

.field private closing:Z

.field private final density:F

.field private final dock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

.field private final dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

.field private final main:Landroid/os/Handler;

.field private final pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

.field private final pages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;",
            ">;"
        }
    .end annotation
.end field

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final scrim:Landroid/view/View;

.field private final ticker:Ljava/lang/Runnable;

.field private ticking:Z


# direct methods
.method public static synthetic $r8$lambda$dApf4ZTDXsSFTk5KLKwv1cwR1fU(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->tick()V

    return-void
.end method

.method public static synthetic $r8$lambda$z5DFF5mA1B6Mx6b0euorhoochKw(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closeCurrent()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetclosing(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closeCurrent()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mwake(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->wake()V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 157
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->main:Landroid/os/Handler;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->back:Landroid/window/OnBackInvokedCallback;

    .line 66
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticker:Ljava/lang/Runnable;

    .line 158
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 159
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    .line 160
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->density:F

    .line 161
    iget-object p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 162
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setClickable(Z)V

    .line 163
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    .line 164
    iget-boolean v1, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->night:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_48

    const/high16 v1, -0x1000000

    goto :goto_49

    :cond_48
    move v1, v2

    .line 165
    :goto_49
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    const v4, 0x3f19999a    # 0.6f

    invoke-static {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 166
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    const-string v3, "Close player"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    .line 171
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 173
    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 174
    iget v3, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockSurface:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 175
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 176
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 177
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 178
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 179
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result v3

    .line 180
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 181
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-direct {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    .line 182
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-direct {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    .line 185
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result v1

    invoke-direct {v3, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 186
    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 187
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->px(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 188
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_f7
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_118

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 190
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-direct {v3, p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Landroid/content/Context;Landroid/media/session/MediaController;)V

    .line 191
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    goto :goto_f7

    .line 195
    :cond_118
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p4

    if-le p4, v0, :cond_123

    goto :goto_125

    :cond_123
    const/16 v5, 0x8

    :goto_125
    invoke-virtual {p1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setVisibility(I)V

    .line 196
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget p4, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotActive:I

    iget p3, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    invoke-virtual {p1, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setColors(II)V

    .line 197
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setCount(I)V

    .line 198
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-virtual {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;)V

    .line 199
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x51

    invoke-direct {p1, v2, v7, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 201
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dockSidePx()I

    move-result p3

    .line 202
    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 203
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->playerBottomPx()I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 204
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    return-void
.end method

.method static close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 4

    .line 93
    if-eqz p0, :cond_7

    :try_start_2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    goto :goto_8

    .line 95
    :catchall_5
    move-exception v0

    goto :goto_e

    .line 93
    :cond_7
    const/4 v0, 0x0

    .line 94
    :goto_8
    if-eqz v0, :cond_1b

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->exit()V
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_5

    goto :goto_1b

    .line 96
    :goto_e
    const-string v1, "ShoalQs"

    const-string v2, "media player close"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :try_start_15
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hidePlayer()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    .line 100
    goto :goto_1c

    .line 99
    :catchall_19
    move-exception p0

    goto :goto_1c

    .line 101
    :cond_1b
    :goto_1b
    nop

    .line 102
    :goto_1c
    return-void
.end method

.method private closeCurrent()V
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-ne v0, p0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 72
    :cond_b
    return-void
.end method

.method private enter()V
    .registers 3

    .line 223
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 224
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 225
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 226
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 233
    return-void
.end method

.method private exit()V
    .registers 6

    .line 236
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    if-eqz v0, :cond_5

    return-void

    .line 237
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    .line 238
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 239
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 240
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    .line 241
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 244
    return-void
.end method

.method static synthetic lambda$sessionsChanged$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 12

    .line 109
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessions()Ljava/util/List;

    move-result-object v0

    .line 110
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 111
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 112
    return-void

    .line 116
    :cond_10
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 117
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v0

    .line 118
    nop

    .line 119
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_26
    const/4 v5, -0x1

    if-ltz v1, :cond_75

    .line 120
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    .line 121
    nop

    .line 122
    move v7, v3

    :goto_33
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_57

    .line 123
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$fgetcontroller(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/media/session/MediaController;

    move-result-object v8

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/media/session/MediaController;

    invoke-virtual {v9}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    .line 124
    nop

    .line 125
    move v5, v7

    goto :goto_57

    .line 122
    :cond_54
    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    .line 128
    :cond_57
    :goto_57
    if-ltz v5, :cond_60

    .line 129
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 130
    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->bind()V

    goto :goto_72

    .line 132
    :cond_60
    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->release()V

    .line 133
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->removeView(Landroid/view/View;)V

    .line 134
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 135
    if-ge v1, v0, :cond_71

    add-int/lit8 v0, v0, -0x1

    .line 136
    :cond_71
    move v4, v2

    .line 119
    :goto_72
    add-int/lit8 v1, v1, -0x1

    goto :goto_26

    .line 139
    :cond_75
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_79
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 140
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v4, p0, v6, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Landroid/content/Context;Landroid/media/session/MediaController;)V

    .line 141
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->bind()V

    .line 143
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v5, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    nop

    .line 146
    move v4, v2

    goto :goto_79

    .line 147
    :cond_a7
    if-eqz v4, :cond_c9

    .line 148
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    .line 149
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-le p1, v2, :cond_b5

    move v4, v3

    goto :goto_b7

    :cond_b5
    const/16 v4, 0x8

    :goto_b7
    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setVisibility(I)V

    .line 150
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setCount(I)V

    .line 151
    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    sub-int/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 153
    :cond_c9
    return-void
.end method

.method static open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z
    .registers 8

    .line 76
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    const/4 v3, 0x1

    if-eqz v2, :cond_9

    return v3

    .line 77
    :cond_9
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->sessions()Ljava/util/List;

    move-result-object v2

    .line 78
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_14

    return v1

    .line 79
    :cond_14
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5, p0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Ljava/util/List;)V

    .line 80
    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->showPlayer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    .line 81
    iget-object p0, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->bind()V

    goto :goto_26

    .line 82
    :cond_36
    invoke-direct {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->enter()V

    .line 83
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "media player opened, "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " session(s)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_5a

    .line 84
    return v3

    .line 85
    :catchall_5a
    move-exception p0

    .line 86
    const-string p1, "media player"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    return v1
.end method

.method private px(F)I
    .registers 3

    .line 208
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method static sessionsChanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 3

    .line 106
    if-eqz p0, :cond_5

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    .line 107
    :goto_6
    if-eqz v0, :cond_16

    iget-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    if-eqz v1, :cond_d

    goto :goto_16

    .line 108
    :cond_d
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 154
    return-void

    .line 107
    :cond_16
    :goto_16
    return-void
.end method

.method private tick()V
    .registers 5

    .line 260
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticking:Z

    .line 261
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    if-nez v1, :cond_37

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eq v1, p0, :cond_e

    goto :goto_37

    .line 262
    :cond_e
    nop

    .line 263
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    .line 264
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->moving()Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_15

    .line 265
    :cond_28
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->tickProgress()V

    .line 266
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->moving()Z

    move-result v2

    or-int/2addr v0, v2

    .line 267
    goto :goto_15

    .line 268
    :cond_31
    if-eqz v0, :cond_36

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->wake()V

    .line 269
    :cond_36
    return-void

    .line 261
    :cond_37
    :goto_37
    return-void
.end method

.method private wake()V
    .registers 5

    .line 254
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticking:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    if-eqz v0, :cond_9

    goto :goto_16

    .line 255
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticking:Z

    .line 256
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 257
    return-void

    .line 254
    :cond_16
    :goto_16
    return-void
.end method


# virtual methods
.method synthetic lambda$enter$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer()V
    .registers 2

    .line 226
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$enter$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer()V
    .registers 5

    .line 227
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eq v0, p0, :cond_b

    goto :goto_51

    .line 228
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 229
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 230
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 231
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 232
    return-void

    .line 227
    :cond_51
    :goto_51
    return-void
.end method

.method synthetic lambda$exit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer()V
    .registers 2

    .line 241
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$exit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer()V
    .registers 2

    .line 242
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-ne v0, p0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hidePlayer()V

    .line 243
    :cond_b
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer(Landroid/view/View;)V
    .registers 2

    .line 167
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closeCurrent()V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer(FI)V
    .registers 3

    .line 198
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setPosition(F)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 273
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 275
    :try_start_3
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    .line 276
    if-eqz v0, :cond_13

    .line 277
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->back:Landroid/window/OnBackInvokedCallback;

    const v2, 0xf4240

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 278
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_14

    .line 282
    :cond_13
    goto :goto_1c

    .line 280
    :catchall_14
    move-exception v0

    .line 281
    const-string v1, "ShoalQs"

    const-string v2, "media player: back"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    :goto_1c
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 288
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->back:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 290
    :cond_b
    goto :goto_d

    .line 289
    :catchall_c
    move-exception v0

    .line 291
    :goto_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 292
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->release()V

    .line 293
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 294
    return-void
.end method

.method release()V
    .registers 3

    .line 247
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->closing:Z

    .line 248
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 249
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->pages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->release()V

    goto :goto_10

    .line 250
    :cond_20
    return-void
.end method

.method standOnDock()V
    .registers 4

    .line 213
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 214
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->playerBottomPx()I

    move-result v1

    .line 215
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-ne v2, v1, :cond_13

    return-void

    .line 216
    :cond_13
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 217
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    return-void
.end method
