.class final Lcom/android/systemui/recents/slim/SlimLogic;
.super Ljava/lang/Object;
.source "SlimLogic.java"


# static fields
.field static final ACTIVITY_TYPE_HOME:I = 0x2

.field static final ACTIVITY_TYPE_RECENTS:I = 0x3

.field static final ACTIVITY_TYPE_STANDARD:I = 0x1

.field static final ACTIVITY_TYPE_UNDEFINED:I = 0x0

.field static final ANIM_SCALE:I = 0x1

.field static final ANIM_SLIDE:I = 0x0

.field static final BUTTON_EXPAND:I = 0x1

.field static final BUTTON_NONE:I = 0x0

.field static final BUTTON_OPTIONS:I = 0x3

.field static final BUTTON_PIN:I = 0x2

.field static final CARDS_PER_FRAME:I = 0x2

.field static final CARD_ELEVATION_DP:I = 0x2

.field static final CARD_HEIGHT_DP:I = 0x30

.field static final CLOSE_DIALOGS_ON_OPEN:Z = true

.field static final CONTENT_ELEVATION_PX:I = 0x32

.field static final DEFAULT_MAX_APPS:I = 0xf

.field static final DEFAULT_MEM_CLEAR:I = 0x1

.field static final DEFAULT_MEM_DISPLAY:I = 0x1

.field static final DEFAULT_RADIUS_DP:I = 0x5

.field static final DEFAULT_SCALE:I = 0x73

.field static final DEFAULT_SIDEBAR_SCALE:I = 0x64

.field static final EDGE_DP:I = 0x14

.field static final FIRST_EXPANDED_ITEMS:I = 0x2

.field static final GRAVITY_END:I = 0x800005

.field static final GRAVITY_LEFT:I = 0x3

.field static final GRAVITY_RIGHT:I = 0x5

.field static final GRAVITY_START:I = 0x800003

.field static final ICON_VISIBLE_DP:I = 0x22

.field static final KEY_ANIMATION:Ljava/lang/String; = "slim_recent_enter_exit_animation"

.field static final KEY_BLACKLIST:Ljava/lang/String; = "slim_recents_blacklist_values"

.field static final KEY_CORNER_RADIUS:Ljava/lang/String; = "slim_recents_corner_radius"

.field static final KEY_EXPANDED_MODE:Ljava/lang/String; = "recent_panel_expanded_mode"

.field static final KEY_FAVORITES:Ljava/lang/String; = "recent_panel_favorites"

.field static final KEY_GRAVITY:Ljava/lang/String; = "recent_panel_gravity"

.field static final KEY_ICON_PACK:Ljava/lang/String; = "slim_recents_icon_pack"

.field static final KEY_LOCK_TO_APP:Ljava/lang/String; = "lock_to_app_enabled"

.field static final KEY_MAX_APPS:Ljava/lang/String; = "recents_max_apps"

.field static final KEY_MEM_BAR_COLOR:Ljava/lang/String; = "slim_mem_bar_color"

.field static final KEY_MEM_CLEAR:Ljava/lang/String; = "slim_recents_mem_display_long_click_clear"

.field static final KEY_MEM_DISPLAY:Ljava/lang/String; = "slim_recents_mem_display"

.field static final KEY_MEM_TEXT_COLOR:Ljava/lang/String; = "slim_mem_text_color"

.field static final KEY_SCALE:Ljava/lang/String; = "recent_panel_scale_factor"

.field static final KEY_SIDEBAR:Ljava/lang/String; = "use_recent_app_sidebar"

.field static final KEY_SIDEBAR_BG_COLOR:Ljava/lang/String; = "recent_app_sidebar_bg_color"

.field static final KEY_SIDEBAR_CONTENT:Ljava/lang/String; = "recent_app_sidebar_content"

.field static final KEY_SIDEBAR_NO_LABELS:Ljava/lang/String; = "recent_app_sidebar_disable_labels"

.field static final KEY_SIDEBAR_SCALE:Ljava/lang/String; = "recent_app_sidebar_scale_factor"

.field static final KEY_SIDEBAR_SIMULTANEOUS:Ljava/lang/String; = "recent_app_sidebar_open_simultaneously"

.field static final KEY_SIDEBAR_TEXT_COLOR:Ljava/lang/String; = "recent_app_sidebar_text_color"

.field static final LIST_WAIT_MS:I = 0x78

.field static final MAX_MAX_APPS:I = 0xf

.field static final MAX_RADIUS_DP:I = 0xf

.field static final MAX_SCALE:I = 0x96

.field static final MEMBAR_ELEVATION_DP:I = 0x6

.field static final MIN_MAX_APPS:I = 0x3

.field static final MIN_SCALE:I = 0x3c

.field static final MODE_ALWAYS:I = 0x1

.field static final MODE_AUTO:I = 0x0

.field static final MODE_DISABLED:I = 0x3

.field static final MODE_NEVER:I = 0x2

.field static final NEAR_ACCENT:I = 0x28

.field static final PANEL_KEYS:[Ljava/lang/String;

.field static final PANEL_WIDTH_DP:I = 0xe6

.field static final PINCH_ALPHA_MIN:F = 0.55f

.field static final PINCH_MAX:F = 1.0f

.field static final PINCH_MIN:F = 0.5f

.field static final PRELOAD_FRESH_MS:I = 0x5dc

.field static final PRESS_OPEN:I = 0x1

.field static final PRESS_PREVIOUS:I = 0x2

.field static final PROP:Ljava/lang/String; = "persist.sys.recents_style"

.field static final READ_KEYS:[Ljava/lang/String;

.field static final REMOVE_MS:I = 0x78

.field static final SAME_COLOR:I = 0x10

.field static final SCALE_MS:I = 0x96

.field static final SCRIM:I = -0x80000000

.field static final SIDEBAR_ITEM_DP:I = 0x3c

.field static final SIDEBAR_PADDING_DP:I = 0x2

.field static final SIDEBAR_TEXT_SP:I = 0xb

.field static final SLIDE_IN_MS:I = 0x96

.field static final SLIDE_OUT_MS:I = 0x1c2

.field static final SPLIT_CLOSE:I = 0x0

.field static final SPLIT_GO:I = 0x1

.field static final SPLIT_NO_PARTNER:I = 0x2

.field static final SPLIT_UNSUPPORTED:I = 0x3

.field static final STATE_BY_SYSTEM:I = 0x4

.field static final STATE_COLLAPSED:I = 0x2

.field static final STATE_EXPANDED:I = 0x1

.field static final STATE_TOPTASK:I = 0x8

.field static final STATE_UNKNOWN:I = 0x0

.field static final STYLE_SLIM:Ljava/lang/String; = "slim"

.field static final THUMB_RATIO_PERCENT:I = 0x4b

.field static final UNKNOWN:I = -0x80000000

.field static final WARM_UP_DELAY_MS:I = 0x4e20

.field static final WINDOWING_MODE_PINNED:I = 0x2

.field static final WINDOW_LEFT:Ljava/lang/String; = "slim_recents_window_left"

.field static final WINDOW_RIGHT:Ljava/lang/String; = "slim_recents_window_right"

.field static final WINDOW_SCALE:Ljava/lang/String; = "slim_recents_window_scale"


# direct methods
.method static constructor <clinit>()V
    .registers 22

    .line 43
    const-string v16, "recent_app_sidebar_open_simultaneously"

    const-string v17, "lock_to_app_enabled"

    const-string v1, "recent_panel_gravity"

    const-string v2, "recent_panel_scale_factor"

    const-string v3, "recent_panel_expanded_mode"

    const-string v4, "recents_max_apps"

    const-string v5, "slim_recents_corner_radius"

    const-string v6, "slim_recents_mem_display"

    const-string v7, "slim_recents_mem_display_long_click_clear"

    const-string v8, "slim_recents_blacklist_values"

    const-string v9, "slim_mem_bar_color"

    const-string v10, "slim_mem_text_color"

    const-string v11, "slim_recents_icon_pack"

    const-string v12, "slim_recent_enter_exit_animation"

    const-string v13, "use_recent_app_sidebar"

    const-string v14, "recent_app_sidebar_content"

    const-string v15, "recent_app_sidebar_scale_factor"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/recents/slim/SlimLogic;->PANEL_KEYS:[Ljava/lang/String;

    .line 48
    const-string v20, "recent_app_sidebar_bg_color"

    const-string v21, "recent_app_sidebar_text_color"

    const-string v1, "recent_panel_gravity"

    const-string v2, "recent_panel_scale_factor"

    const-string v3, "recent_panel_expanded_mode"

    const-string v4, "recents_max_apps"

    const-string v5, "slim_recents_corner_radius"

    const-string v6, "slim_recents_mem_display"

    const-string v7, "slim_recents_mem_display_long_click_clear"

    const-string v8, "slim_recents_blacklist_values"

    const-string v9, "slim_mem_bar_color"

    const-string v10, "slim_mem_text_color"

    const-string v11, "slim_recents_icon_pack"

    const-string v12, "slim_recent_enter_exit_animation"

    const-string v13, "use_recent_app_sidebar"

    const-string v14, "recent_app_sidebar_content"

    const-string v15, "recent_app_sidebar_scale_factor"

    const-string v16, "recent_app_sidebar_open_simultaneously"

    const-string v17, "lock_to_app_enabled"

    const-string v18, "recent_panel_favorites"

    const-string v19, "recent_app_sidebar_disable_labels"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/recents/slim/SlimLogic;->READ_KEYS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static anchoredScroll(ZIII)I
    .registers 4

    .line 630
    sub-int/2addr p1, p2

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 631
    if-nez p0, :cond_9

    return p1

    .line 632
    :cond_9
    sub-int p0, p1, p3

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static appfilterKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ComponentInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static autoColor(I)Z
    .registers 1

    .line 467
    ushr-int/lit8 p0, p0, 0x18

    if-nez p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method static blacklist(Ljava/lang/String;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 637
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 638
    if-nez p0, :cond_8

    return-object v0

    .line 639
    :cond_8
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_24

    aget-object v3, p0, v2

    .line 640
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 641
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_21

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 639
    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 643
    :cond_24
    return-object v0
.end method

.method static button(ZZIZ)I
    .registers 8

    .line 383
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p2, v2, :cond_7

    move p2, v0

    goto :goto_8

    :cond_7
    move p2, v1

    .line 384
    :goto_8
    if-eqz p0, :cond_e

    if-eqz p1, :cond_e

    move v3, v0

    goto :goto_f

    :cond_e
    move v3, v1

    .line 385
    :goto_f
    if-eqz p0, :cond_16

    if-nez p1, :cond_16

    if-nez p2, :cond_16

    goto :goto_17

    :cond_16
    move v0, v1

    .line 386
    :goto_17
    if-eqz v0, :cond_1a

    return v1

    .line 387
    :cond_1a
    if-eqz v3, :cond_1e

    const/4 p0, 0x2

    return p0

    .line 388
    :cond_1e
    if-eqz p2, :cond_21

    return v2

    .line 389
    :cond_21
    return p3
.end method

.method static cardColor(IIZ)I
    .registers 3

    .line 727
    if-eqz p2, :cond_5

    if-eqz p1, :cond_5

    move p0, p1

    :cond_5
    const/high16 p1, -0x1000000

    or-int/2addr p0, p1

    return p0
.end method

.method static cardHeightPx(FZI)I
    .registers 4

    .line 558
    const/high16 v0, 0x42680000    # 58.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 559
    if-eqz p1, :cond_16

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimLogic;->thumbHeight(I)I

    move-result p1

    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p1, p0

    add-int/2addr v0, p1

    .line 560
    :cond_16
    return v0
.end method

.method static clamp(III)I
    .registers 3

    .line 106
    if-ge p0, p1, :cond_3

    goto :goto_7

    :cond_3
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_7
    return p1
.end method

.method static closesPanel(Ljava/lang/String;)Z
    .registers 7

    .line 55
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 56
    :cond_4
    sget-object v1, Lcom/android/systemui/recents/slim/SlimLogic;->PANEL_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v2, :cond_17

    aget-object v5, v1, v4

    .line 57
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    return v0

    .line 56
    :cond_14
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 59
    :cond_17
    return v3
.end method

.method static contentColor(II)I
    .registers 3

    .line 735
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimLogic;->isDark(I)Z

    move-result p0

    .line 736
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->isDark(I)Z

    move-result v0

    if-eq v0, p0, :cond_e

    const/high16 p0, -0x1000000

    or-int/2addr p0, p1

    return p0

    .line 737
    :cond_e
    if-eqz p0, :cond_14

    const p0, -0x111112

    goto :goto_17

    :cond_14
    const p0, -0xdadadb

    :goto_17
    return p0
.end method

.method static contentWidthPx(II)I
    .registers 3

    .line 83
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p0, p1

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static cornerRadiusDp(I)I
    .registers 3

    .line 118
    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-static {p0, v0, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->clamp(III)I

    move-result p0

    return p0
.end method

.method static dismiss(FFFF)Z
    .registers 9

    .line 666
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/4 v2, 0x0

    if-gtz v1, :cond_7

    return v2

    .line 667
    :cond_7
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 668
    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, p1

    cmpl-float v3, v1, v3

    const/4 v4, 0x1

    if-lez v3, :cond_15

    return v4

    .line 669
    :cond_15
    cmpl-float v3, p2, v0

    if-lez v3, :cond_1b

    move v3, v4

    goto :goto_1c

    :cond_1b
    move v3, v2

    :goto_1c
    cmpl-float p0, p0, v0

    if-lez p0, :cond_22

    move p0, v4

    goto :goto_23

    :cond_22
    move p0, v2

    :goto_23
    if-ne v3, p0, :cond_27

    move p0, v4

    goto :goto_28

    :cond_27
    move p0, v2

    .line 670
    :goto_28
    if-eqz p0, :cond_3e

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p3, p2

    cmpl-float p0, p0, p3

    if-lez p0, :cond_3e

    const p0, 0x3dcccccd    # 0.1f

    mul-float/2addr p1, p0

    cmpl-float p0, v1, p1

    if-lez p0, :cond_3e

    move v2, v4

    :cond_3e
    return v2
.end method

.method static dockable(ZIII)Z
    .registers 4

    .line 400
    if-eqz p0, :cond_10

    const/4 p0, 0x2

    if-eq p1, p0, :cond_10

    const/4 p0, 0x1

    if-eq p2, p0, :cond_a

    if-nez p2, :cond_10

    :cond_a
    if-eqz p3, :cond_f

    const/4 p1, -0x1

    if-ne p3, p1, :cond_10

    :cond_f
    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static enabled(Ljava/lang/String;)Z
    .registers 2

    .line 102
    if-eqz p0, :cond_10

    const-string v0, "slim"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static expandReason(III)Ljava/lang/String;
    .registers 6

    .line 204
    and-int/lit8 v0, p0, 0x8

    if-eqz v0, :cond_7

    const-string p0, "top task: never a preview"

    return-object p0

    .line 205
    :cond_7
    const/4 v0, 0x3

    if-ne p1, v0, :cond_d

    const-string p0, "previews disabled"

    return-object p0

    .line 206
    :cond_d
    and-int/lit8 v0, p0, 0x4

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 207
    :goto_15
    and-int/lit8 v2, p0, 0x1

    if-eqz v2, :cond_1c

    const-string p0, "expanded by the user"

    return-object p0

    .line 208
    :cond_1c
    const/4 v2, 0x2

    and-int/2addr p0, v2

    if-eqz p0, :cond_23

    const-string p0, "collapsed by the user"

    return-object p0

    .line 209
    :cond_23
    if-eqz v0, :cond_3e

    if-ne p1, v1, :cond_2a

    const-string p0, "expanded: mode always"

    goto :goto_3d

    :cond_2a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "expanded: one of the newest "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_3d
    return-object p0

    .line 210
    :cond_3e
    if-ne p1, v2, :cond_43

    const-string p0, "collapsed: mode never"

    goto :goto_56

    :cond_43
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "collapsed: older than the newest "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_56
    return-object p0
.end method

.method static expandVisible(II)Z
    .registers 3

    .line 239
    const/4 v0, 0x3

    if-eq p1, v0, :cond_9

    and-int/lit8 p0, p0, 0x8

    if-nez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method static expandedMode(I)I
    .registers 2

    .line 122
    if-ltz p0, :cond_6

    const/4 v0, 0x3

    if-gt p0, v0, :cond_6

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method static favorites(Ljava/lang/String;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 353
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 354
    if-nez p0, :cond_8

    return-object v0

    .line 355
    :cond_8
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_20

    aget-object v3, p0, v2

    .line 356
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1d

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 355
    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 358
    :cond_20
    return-object v0
.end method

.method static firstBatch(I[I)I
    .registers 7

    .line 543
    array-length v0, p1

    .line 544
    if-gtz p0, :cond_4

    return v0

    .line 545
    :cond_4
    nop

    .line 546
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v1, v0, :cond_1d

    .line 547
    aget v3, p1, v1

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 548
    if-lt v2, p0, :cond_1a

    add-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 546
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 550
    :cond_1d
    return v0
.end method

.method static firstExpandedItems(ZI)I
    .registers 4

    .line 74
    const/16 v0, 0x258

    const/4 v1, 0x2

    if-lt p1, v0, :cond_a

    if-eqz p0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x3

    :goto_9
    return v1

    .line 75
    :cond_a
    if-eqz p0, :cond_d

    const/4 v1, 0x1

    :cond_d
    return v1
.end method

.method static firstOccurrences([I)[Z
    .registers 5

    .line 653
    array-length v0, p0

    new-array v0, v0, [Z

    .line 654
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 655
    const/4 v2, 0x0

    :goto_9
    array-length v3, p0

    if-ge v2, v3, :cond_1b

    aget v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    aput-boolean v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 656
    :cond_1b
    return-object v0
.end method

.method static gravityLeft(I)Z
    .registers 2

    .line 131
    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const v0, 0x800003

    if-ne p0, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method

.method static iconPackFactor(FZ)F
    .registers 2

    .line 477
    if-eqz p1, :cond_5

    const p0, 0x3f333333    # 0.7f

    :cond_5
    return p0
.end method

.method static identifier(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 661
    if-eqz p0, :cond_3

    goto :goto_4

    :cond_3
    move-object p0, p1

    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "#ident:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isDark(I)Z
    .registers 7

    .line 681
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 682
    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    int-to-double v4, v0

    mul-double/2addr v4, v2

    const-wide v2, 0x3fe2c8b439581062L    # 0.587

    int-to-double v0, v1

    mul-double/2addr v0, v2

    add-double/2addr v4, v0

    const-wide v0, 0x3fbd2f1a9fbe76c9L    # 0.114

    int-to-double v2, p0

    mul-double/2addr v2, v0

    add-double/2addr v4, v2

    const-wide v0, 0x406fe00000000000L    # 255.0

    div-double/2addr v4, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v4

    .line 683
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double p0, v0, v2

    if-lez p0, :cond_32

    const/4 p0, 0x1

    goto :goto_33

    :cond_32
    const/4 p0, 0x0

    :goto_33
    return p0
.end method

.method static isExpanded(II)Z
    .registers 8

    .line 230
    and-int/lit8 v0, p0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    .line 231
    :goto_9
    and-int/lit8 v3, p0, 0x4

    if-eqz v3, :cond_f

    move v3, v2

    goto :goto_10

    :cond_f
    move v3, v1

    .line 232
    :goto_10
    and-int/lit8 v4, p0, 0x1

    if-eqz v4, :cond_16

    move v4, v2

    goto :goto_17

    :cond_16
    move v4, v1

    .line 233
    :goto_17
    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_1d

    move p0, v2

    goto :goto_1e

    :cond_1d
    move p0, v1

    .line 234
    :goto_1e
    const/4 v5, 0x3

    if-eq p1, v5, :cond_2a

    if-nez v0, :cond_2a

    if-eqz v3, :cond_27

    if-eqz p0, :cond_29

    :cond_27
    if-eqz v4, :cond_2a

    :cond_29
    move v1, v2

    :cond_2a
    return v1
.end method

.method static isScreenTask(III)Z
    .registers 4

    .line 178
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_9

    if-eqz p0, :cond_9

    const/4 v0, -0x1

    if-ne p0, v0, :cond_10

    :cond_9
    const/4 p0, 0x2

    if-eq p1, p0, :cond_10

    if-eqz p2, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static isTopTask(IZLjava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 160
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    return v0

    .line 161
    :cond_4
    const/4 p0, 0x1

    if-nez p1, :cond_8

    return p0

    .line 162
    :cond_8
    if-eqz p2, :cond_13

    if-eqz p3, :cond_13

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    move v0, p0

    :cond_13
    return v0
.end method

.method static isTopTask(ZILjava/lang/String;IILjava/lang/String;)Z
    .registers 8

    .line 196
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 197
    :cond_4
    const/4 p0, 0x2

    const/4 v1, 0x0

    if-eq p3, p0, :cond_20

    const/4 p0, 0x3

    if-ne p3, p0, :cond_c

    goto :goto_20

    .line 198
    :cond_c
    const/high16 p0, -0x80000000

    if-eq p1, p0, :cond_13

    if-ne p1, p4, :cond_13

    return v0

    .line 199
    :cond_13
    if-eqz p2, :cond_1e

    if-eqz p5, :cond_1e

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    goto :goto_1f

    :cond_1e
    move v0, v1

    :goto_1f
    return v0

    .line 197
    :cond_20
    :goto_20
    return v1
.end method

.method static joinTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 462
    if-eqz p0, :cond_1c

    if-eqz p1, :cond_1c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    return-object p0
.end method

.method static keptByClearAll(ZILjava/util/List;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    .line 293
    if-nez p0, :cond_11

    if-eqz p2, :cond_11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method static labelKey(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 607
    const-string v0, ""

    if-eqz p2, :cond_5

    goto :goto_6

    :cond_5
    move-object p2, v0

    :goto_6
    if-eqz p1, :cond_9

    goto :goto_a

    :cond_9
    move-object p1, v0

    .line 608
    :goto_a
    if-eqz p3, :cond_d

    goto :goto_e

    :cond_d
    move-object p3, v0

    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 607
    return-object p0
.end method

.method static labelKeyIsPackage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 613
    const/4 v0, 0x0

    if-eqz p0, :cond_23

    if-nez p1, :cond_6

    goto :goto_23

    .line 614
    :cond_6
    const/16 v1, 0x7c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 615
    if-gez v2, :cond_f

    return v0

    .line 616
    :cond_f
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 617
    if-le v1, v2, :cond_22

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 v0, 0x1

    :cond_22
    return v0

    .line 613
    :cond_23
    :goto_23
    return v0
.end method

.method static maxApps(I)I
    .registers 3

    .line 114
    const/4 v0, 0x3

    const/16 v1, 0xf

    invoke-static {p0, v0, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->clamp(III)I

    move-result p0

    return p0
.end method

.method static megabytes(J)I
    .registers 4

    .line 746
    const-wide/32 v0, 0x100000

    div-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method static near(III)Z
    .registers 5

    .line 701
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, p2, :cond_2b

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    .line 702
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, p2, :cond_2b

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p0, p1

    .line 703
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, p2, :cond_2b

    const/4 p0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p0, 0x0

    .line 701
    :goto_2c
    return p0
.end method

.method static order([Ljava/lang/String;ZLjava/util/Set;[Z[ZII)[I
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[Z[ZII)[I"
        }
    .end annotation

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 306
    nop

    .line 307
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_13
    array-length v6, p0

    if-ge v4, v6, :cond_67

    .line 308
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lt v6, p6, :cond_1d

    goto :goto_67

    .line 309
    :cond_1d
    aget-object v6, p0, v4

    if-nez v6, :cond_22

    goto :goto_64

    .line 310
    :cond_22
    if-nez v4, :cond_28

    if-eqz p1, :cond_28

    const/4 v6, 0x1

    goto :goto_29

    :cond_28
    move v6, v3

    .line 311
    :goto_29
    if-nez v6, :cond_36

    if-eqz p2, :cond_36

    aget-object v7, p0, v4

    invoke-interface {p2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    goto :goto_64

    .line 312
    :cond_36
    if-eqz v6, :cond_40

    .line 313
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    goto :goto_64

    .line 316
    :cond_40
    if-lt v5, p5, :cond_5b

    aget-boolean v6, p3, v4

    if-eqz v6, :cond_47

    goto :goto_5b

    .line 317
    :cond_47
    aget-boolean v6, p4, v4

    if-eqz v6, :cond_53

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 318
    :cond_53
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 316
    :cond_5b
    :goto_5b
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    :goto_62
    add-int/lit8 v5, v5, 0x1

    .line 307
    :goto_64
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 321
    :cond_67
    :goto_67
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 322
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    if-lt p2, p6, :cond_82

    goto :goto_8a

    .line 323
    :cond_82
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 324
    goto :goto_6b

    .line 325
    :cond_8a
    :goto_8a
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_ad

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 326
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    if-lt p2, p6, :cond_a5

    goto :goto_ad

    .line 327
    :cond_a5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    goto :goto_8e

    .line 329
    :cond_ad
    :goto_ad
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p1, p0, [I

    .line 330
    nop

    :goto_b4
    if-ge v3, p0, :cond_c5

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aput p2, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_b4

    .line 331
    :cond_c5
    return-object p1
.end method

.method static ownColors([II)[Z
    .registers 9

    .line 713
    array-length v0, p0

    new-array v0, v0, [Z

    .line 714
    const/4 v1, 0x0

    move v2, v1

    :goto_5
    array-length v3, p0

    if-ge v2, v3, :cond_3e

    .line 715
    aget v3, p0, v2

    if-eqz v3, :cond_3b

    aget v3, p0, v2

    const/16 v4, 0x28

    invoke-static {v3, p1, v4}, Lcom/android/systemui/recents/slim/SlimLogic;->near(III)Z

    move-result v3

    if-eqz v3, :cond_17

    goto :goto_3b

    .line 716
    :cond_17
    nop

    .line 717
    move v3, v1

    move v4, v3

    :goto_1a
    array-length v5, p0

    if-ge v3, v5, :cond_37

    if-nez v4, :cond_37

    .line 718
    if-eq v3, v2, :cond_33

    aget v4, p0, v3

    if-eqz v4, :cond_33

    aget v4, p0, v2

    aget v5, p0, v3

    const/16 v6, 0x10

    invoke-static {v4, v5, v6}, Lcom/android/systemui/recents/slim/SlimLogic;->near(III)Z

    move-result v4

    if-eqz v4, :cond_33

    const/4 v4, 0x1

    goto :goto_34

    :cond_33
    move v4, v1

    .line 717
    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 720
    :cond_37
    xor-int/lit8 v3, v4, 0x1

    aput-boolean v3, v0, v2

    .line 714
    :cond_3b
    :goto_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 722
    :cond_3e
    return-object v0
.end method

.method static panelWidthPx(FII)I
    .registers 4

    .line 136
    const/high16 v0, 0x43660000    # 230.0f

    mul-float/2addr p0, v0

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->scalePercent(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 137
    if-lez p2, :cond_15

    if-le p0, p2, :cond_15

    goto :goto_16

    .line 138
    :cond_15
    move p2, p0

    :goto_16
    const/4 p0, 0x1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static pinchAlpha(F)F
    .registers 2

    .line 437
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x3f0ccccd    # 0.55f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static pinchArmed(F)Z
    .registers 2

    .line 442
    const v0, 0x3f0ccccd    # 0.55f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method static pinchScale(FF)F
    .registers 2

    .line 432
    mul-float/2addr p0, p1

    .line 433
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static preloadFresh(JJ)Z
    .registers 6

    .line 572
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_13

    cmp-long v0, p2, p0

    if-ltz v0, :cond_13

    sub-long/2addr p2, p0

    const-wide/16 p0, 0x5dc

    cmp-long p0, p2, p0

    if-gtz p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method static press(Z)I
    .registers 1

    .line 272
    if-eqz p0, :cond_4

    const/4 p0, 0x2

    goto :goto_5

    :cond_4
    const/4 p0, 0x1

    :goto_5
    return p0
.end method

.method static previousIndex([Ljava/lang/String;ZLjava/util/Set;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 282
    const/4 v0, 0x2

    invoke-static {p0, p1, p2, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->select([Ljava/lang/String;ZLjava/util/Set;I)[I

    move-result-object p0

    .line 283
    array-length p2, p0

    const/4 v0, -0x1

    if-nez p2, :cond_a

    return v0

    .line 284
    :cond_a
    if-nez p1, :cond_10

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0

    .line 285
    :cond_10
    array-length p1, p0

    const/4 p2, 0x1

    if-le p1, p2, :cond_16

    aget v0, p0, p2

    :cond_16
    return v0
.end method

.method static recencyRanks([Ljava/lang/String;ZLjava/util/Set;)[I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)[I"
        }
    .end annotation

    .line 340
    array-length v0, p0

    new-array v0, v0, [I

    .line 341
    nop

    .line 342
    const/4 v1, 0x0

    move v2, v1

    :goto_6
    array-length v3, p0

    if-ge v1, v3, :cond_28

    .line 343
    const/4 v3, -0x1

    aput v3, v0, v1

    .line 344
    aget-object v3, p0, v1

    if-eqz v3, :cond_25

    if-nez v1, :cond_15

    if-eqz p1, :cond_15

    goto :goto_25

    .line 345
    :cond_15
    if-eqz p2, :cond_20

    aget-object v3, p0, v1

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_25

    .line 346
    :cond_20
    add-int/lit8 v3, v2, 0x1

    aput v2, v0, v1

    move v2, v3

    .line 342
    :cond_25
    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 348
    :cond_28
    return-object v0
.end method

.method static requestCount(I)I
    .registers 2

    .line 585
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimLogic;->maxApps(I)I

    move-result p0

    .line 586
    add-int/lit8 v0, p0, 0x1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static scalePercent(I)I
    .registers 3

    .line 110
    const/16 v0, 0x3c

    const/16 v1, 0x96

    invoke-static {p0, v0, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->clamp(III)I

    move-result p0

    return p0
.end method

.method static screenTask([I[I[I)I
    .registers 7

    .line 183
    const/4 v0, 0x0

    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_14

    .line 184
    aget v1, p0, v0

    aget v2, p1, v0

    aget v3, p2, v0

    invoke-static {v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->isScreenTask(III)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    .line 183
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 186
    :cond_14
    const/4 p0, -0x1

    return p0
.end method

.method static select([Ljava/lang/String;ZLjava/util/Set;I)[I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)[I"
        }
    .end annotation

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 255
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    array-length v3, p0

    if-ge v2, v3, :cond_33

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v3, p3, :cond_33

    .line 256
    if-nez v2, :cond_16

    if-eqz p1, :cond_16

    const/4 v3, 0x1

    goto :goto_17

    :cond_16
    move v3, v1

    .line 257
    :goto_17
    aget-object v4, p0, v2

    if-nez v4, :cond_1c

    goto :goto_30

    .line 258
    :cond_1c
    if-nez v3, :cond_29

    if-eqz p2, :cond_29

    aget-object v3, p0, v2

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    goto :goto_30

    .line 259
    :cond_29
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    :goto_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 261
    :cond_33
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p1, p0, [I

    .line 262
    nop

    :goto_3a
    if-ge v1, p0, :cond_4b

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aput p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    .line 263
    :cond_4b
    return-object p1
.end method

.method static sidebarContent(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 489
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 490
    if-nez p0, :cond_8

    return-object v0

    .line 491
    :cond_8
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_2a

    aget-object v3, p0, v2

    .line 492
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 493
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_27

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_27

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 491
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 495
    :cond_2a
    return-object v0
.end method

.method static sidebarEnabled(ILjava/lang/String;)Z
    .registers 3

    .line 485
    const/4 v0, 0x1

    if-ne p0, v0, :cond_e

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarContent(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static sidebarFling(FFI)Z
    .registers 4

    .line 512
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1a

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    int-to-float p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method static sidebarItemHeight(II)I
    .registers 3

    .line 505
    const/4 v0, 0x1

    if-lez p1, :cond_e

    if-gtz p0, :cond_6

    goto :goto_e

    .line 506
    :cond_6
    div-int p1, p0, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 507
    div-int/2addr p0, p1

    return p0

    .line 505
    :cond_e
    :goto_e
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static sidebarWidthPx(FF)I
    .registers 3

    .line 500
    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p1

    add-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method static snap(II)I
    .registers 3

    .line 516
    if-gtz p1, :cond_3

    return p0

    .line 517
    :cond_3
    div-int/lit8 v0, p1, 0x2

    add-int/2addr p0, v0

    div-int/2addr p0, p1

    mul-int/2addr p0, p1

    return p0
.end method

.method static snapshotKey(JJ)J
    .registers 6

    .line 622
    const-wide/16 v0, 0x1f

    mul-long/2addr p0, v0

    add-long/2addr p0, p2

    return-wide p0
.end method

.method static splitDecision(IIZZ)I
    .registers 4

    .line 417
    if-ltz p0, :cond_12

    if-ne p0, p1, :cond_5

    goto :goto_12

    .line 418
    :cond_5
    if-gez p1, :cond_9

    const/4 p0, 0x2

    return p0

    .line 419
    :cond_9
    if-eqz p2, :cond_10

    if-nez p3, :cond_e

    goto :goto_10

    .line 420
    :cond_e
    const/4 p0, 0x1

    return p0

    .line 419
    :cond_10
    :goto_10
    const/4 p0, 0x3

    return p0

    .line 417
    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method static splitDragIsTap(FF)Z
    .registers 3

    .line 425
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_14

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_12

    goto :goto_14

    :cond_12
    const/4 p0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 p0, 0x1

    :goto_15
    return p0
.end method

.method static splitPartner([I[ZI)I
    .registers 5

    .line 407
    const/4 v0, 0x0

    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_12

    .line 408
    aget v1, p0, v0

    if-eq v1, p2, :cond_f

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_f

    aget p0, p0, v0

    return p0

    .line 407
    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 410
    :cond_12
    const/4 p0, -0x1

    return p0
.end method

.method static startSucceeded(I)Z
    .registers 2

    .line 742
    if-ltz p0, :cond_8

    const/16 v0, 0x63

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static swipeAlpha(FF)F
    .registers 5

    .line 674
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v1, :cond_8

    return v2

    .line 675
    :cond_8
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, p1

    sub-float p0, v2, p0

    .line 676
    cmpg-float p1, p0, v0

    if-gez p1, :cond_14

    goto :goto_18

    :cond_14
    invoke-static {p0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_18
    return v0
.end method

.method static systemState(IZIII)I
    .registers 5

    .line 218
    if-eqz p1, :cond_5

    or-int/lit8 p0, p0, 0x8

    return p0

    .line 219
    :cond_5
    and-int/lit8 p0, p0, -0x5

    and-int/lit8 p0, p0, -0x9

    .line 220
    if-ge p2, p4, :cond_14

    .line 221
    const/4 p1, 0x2

    if-eq p3, p1, :cond_19

    const/4 p1, 0x3

    if-eq p3, p1, :cond_19

    or-int/lit8 p0, p0, 0x4

    goto :goto_19

    .line 222
    :cond_14
    const/4 p1, 0x1

    if-ne p3, p1, :cond_19

    .line 223
    or-int/lit8 p0, p0, 0x4

    .line 225
    :cond_19
    :goto_19
    return p0
.end method

.method static thumbHeight(I)I
    .registers 2

    .line 152
    mul-int/lit8 p0, p0, 0x4b

    div-int/lit8 p0, p0, 0x64

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static thumbScaledHeight(III)I
    .registers 4

    .line 601
    const/4 v0, 0x1

    if-gtz p0, :cond_8

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 602
    :cond_8
    int-to-float p1, p1

    int-to-float p2, p2

    mul-float/2addr p1, p2

    int-to-float p0, p0

    div-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static thumbScaledWidth(II)I
    .registers 4

    .line 594
    const/4 v0, 0x0

    if-lez p0, :cond_e

    if-gtz p1, :cond_6

    goto :goto_e

    .line 595
    :cond_6
    mul-int/lit8 p0, p0, 0x4

    mul-int/lit8 v1, p1, 0x5

    if-gt p0, v1, :cond_d

    return v0

    .line 596
    :cond_d
    return p1

    .line 594
    :cond_e
    :goto_e
    return v0
.end method

.method static thumbSource(IIII)[I
    .registers 7

    .line 146
    if-lez p2, :cond_26

    if-gtz p3, :cond_5

    goto :goto_26

    .line 147
    :cond_5
    int-to-float v0, p1

    int-to-float v1, p3

    div-float/2addr v0, v1

    int-to-float v1, p0

    int-to-float v2, p2

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    const/4 v1, 0x1

    if-lez v0, :cond_1b

    mul-int/2addr p3, p0

    div-int/2addr p3, p2

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 148
    :cond_1b
    mul-int/2addr p2, p1

    div-int/2addr p2, p3

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 146
    :cond_26
    :goto_26
    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method static toggleFavorite(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 9

    .line 363
    const-string v0, "|"

    const-string v1, ""

    if-nez p2, :cond_31

    .line 364
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1f

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 366
    :cond_31
    if-nez p0, :cond_35

    const/4 p0, 0x0

    return-object p0

    .line 367
    :cond_35
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 368
    const-string v2, "\\|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_42
    if-ge v3, v2, :cond_66

    aget-object v4, p0, v3

    .line 369
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_63

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_53

    goto :goto_63

    .line 370
    :cond_53
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_5b

    move-object v5, v0

    goto :goto_5c

    :cond_5b
    move-object v5, v1

    :goto_5c
    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    :cond_63
    :goto_63
    add-int/lit8 v3, v3, 0x1

    goto :goto_42

    .line 372
    :cond_66
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static trackInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 450
    if-eqz p0, :cond_5b

    if-eqz p1, :cond_5b

    if-eqz p2, :cond_5b

    .line 451
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " - "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 452
    const-wide/16 p1, 0x0

    cmp-long p1, p3, p1

    if-eqz p1, :cond_5a

    .line 453
    const-wide/32 p1, 0xea60

    div-long p1, p3, p1

    const-wide/16 v0, 0x3e8

    div-long/2addr p3, v0

    const-wide/16 v0, 0x3c

    rem-long/2addr p3, v0

    .line 454
    sget-object p5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d"

    invoke-static {p5, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " | "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 456
    :cond_5a
    return-object p0

    .line 458
    :cond_5b
    return-object p5
.end method

.method static userToggle(IZ)I
    .registers 2

    .line 244
    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x2

    .line 245
    :goto_5
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_b

    or-int/lit8 p1, p1, 0x4

    .line 246
    :cond_b
    return p1
.end method

.method static windowStyle(IZ)Ljava/lang/String;
    .registers 3

    .line 533
    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    const-string p0, "slim_recents_window_scale"

    return-object p0

    .line 534
    :cond_6
    if-eqz p1, :cond_b

    const-string p0, "slim_recents_window_left"

    goto :goto_d

    :cond_b
    const-string p0, "slim_recents_window_right"

    :goto_d
    return-object p0
.end method
