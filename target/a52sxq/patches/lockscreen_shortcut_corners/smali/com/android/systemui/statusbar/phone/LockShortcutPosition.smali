.class public final Lcom/android/systemui/statusbar/phone/LockShortcutPosition;
.super Landroid/database/ContentObserver;
.source "LockShortcutPosition.java"


# static fields
.field private static final BOTTOM_DP:F = 16.0f

.field private static final CORNERS:I = 0x1

.field private static final SAMSUNG:I = 0x0

.field private static final SIDE_DP:F = 10.0f

.field private static final SIDE_MARGIN:I = 0x7e07058f

.field private static final TAG:Ljava/lang/String; = "LockShortcutPosition"

.field private static final UNKNOWN:I = -0x1

.field private static final USER_ALL:I = -0x1

.field private static final USER_CURRENT:I = -0x2

.field private static volatile sState:I = -0x1

.field private static sWatching:I


# instance fields
.field private mLaid:I

.field private mRegistered:Z

.field private final mView:Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    iput-object p1, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mView:Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;

    return-void
.end method

.method public static attach(Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;)V
    .locals 5

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->shortcutPosition:Lcom/android/systemui/statusbar/phone/LockShortcutPosition;

    if-nez v0, :cond_0

    new-instance v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;-><init>(Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->shortcutPosition:Lcom/android/systemui/statusbar/phone/LockShortcutPosition;

    :cond_0
    iget-boolean v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "sec_ext_lock_shortcut_corners"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    sget v2, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sWatching:I

    add-int/2addr v2, v1

    sput v2, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sWatching:I

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->read(Landroid/content/Context;)I

    move-result v1

    sput v1, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    iget v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    if-ne v1, v4, :cond_2

    sget p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    iput p0, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    return-void

    :cond_2
    sget v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    if-eq v1, v0, :cond_3

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->updateLayout()V

    :cond_3
    :goto_0
    return-void

    :catch_0
    move-exception p0

    const-string v0, "LockShortcutPosition"

    const-string v1, "no observer"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static corners()Z
    .locals 2

    sget v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->read(Landroid/content/Context;)I

    move-result v0

    :cond_0
    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static detach(Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;)V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->shortcutPosition:Lcom/android/systemui/statusbar/phone/LockShortcutPosition;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    sget v1, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sWatching:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sWatching:I

    if-nez v1, :cond_1

    const/4 v1, -0x1

    sput v1, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "LockShortcutPosition"

    const-string v1, "observer not removed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static plugin(Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager;)Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;
    .locals 1

    invoke-static {}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->corners()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager;->mFaceWidgetPlugin:Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;

    return-object p0
.end method

.method public static px(Landroid/content/res/Resources;I)I
    .locals 1

    invoke-static {}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->corners()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_0
    const v0, 0x7e07058f

    if-ne p1, v0, :cond_1

    const/high16 p1, 0x41200000    # 10.0f

    goto :goto_0

    :cond_1
    const/high16 p1, 0x41800000    # 16.0f

    :goto_0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static read(Landroid/content/Context;)I
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sec_ext_lock_shortcut_corners"

    const/4 v2, -0x2

    invoke-static {p0, v1, v0, v2}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0

    :catch_0
    move-exception p0

    const-string v1, "LockShortcutPosition"

    const-string v2, "setting not readable, keeping the corners"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static refresh(Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView$ConfigurationBasedDimensions;)V
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->shortcutPosition:Lcom/android/systemui/statusbar/phone/LockShortcutPosition;

    if-eqz v0, :cond_5

    iget-boolean v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->read(Landroid/content/Context;)I

    move-result v1

    sput v1, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    iget v2, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    if-ne v2, v1, :cond_1

    goto :goto_1

    :cond_1
    iput v1, v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->isKeyguardVisible:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->shortcutManager$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/statusbar/KeyguardShortcutManager;

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/KeyguardShortcutManager;->isNowBarVisible:Z

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/KeyguardShortcutManager;->getFaceWidgetManager()Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->plugin(Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager;)Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/KeyguardShortcutManager;->getShortcutBottomMargin(Z)I

    move-result p0

    iput p0, p1, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView$ConfigurationBasedDimensions;->shortcutBottomMargin:I

    if-eqz v2, :cond_4

    invoke-interface {v2, v0}, Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;->getKeyguardShortcutSideMargin(Z)F

    move-result p0

    float-to-int p0, p0

    goto :goto_0

    :cond_4
    iget-object p0, v1, Lcom/android/systemui/facewidget/plugin/PluginFaceWidgetManager;->mSysuiContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7e07058f

    invoke-static {p0, v0}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->px(Landroid/content/res/Resources;I)I

    move-result p0

    :goto_0
    iput p0, p1, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView$ConfigurationBasedDimensions;->shortcutSideMargin:I

    :cond_5
    :goto_1
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    iget-boolean p1, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mRegistered:Z

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mView:Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;

    invoke-virtual {p1}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->read(Landroid/content/Context;)I

    move-result p1

    sget v0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->sState:I

    if-ne p1, v0, :cond_2

    iget v0, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mLaid:I

    if-eq p1, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/android/systemui/statusbar/phone/LockShortcutPosition;->mView:Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/KeyguardSecBottomAreaView;->updateLayout()V

    return-void
.end method
