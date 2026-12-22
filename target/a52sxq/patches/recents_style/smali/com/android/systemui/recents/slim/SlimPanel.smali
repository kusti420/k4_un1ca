.class final Lcom/android/systemui/recents/slim/SlimPanel;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Lcom/android/systemui/recents/slim/SlimCardView$Host;
.implements Lcom/android/systemui/recents/slim/SlimSidebar$Host;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;,
        Lcom/android/systemui/recents/slim/SlimPanel$Root;,
        Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;,
        Lcom/android/systemui/recents/slim/SlimPanel$Swipes;,
        Lcom/android/systemui/recents/slim/SlimPanel$Pending;,
        Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;
    }
.end annotation


# static fields
.field private static final EMPTY_COLOR:I = -0x4c4c4d

.field private static final FOREGROUND:I = -0x111112

.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field private static final USER_SWITCHED:Ljava/lang/String; = "android.intent.action.USER_SWITCHED"


# instance fields
.field private final mActions:Ljava/util/concurrent/ExecutorService;

.field private mAdded:Z

.field private mAnimation:I

.field private final mApp:Landroid/content/Context;

.field private final mBatch:Ljava/lang/Runnable;

.field private mBlacklist:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mBuilt:I

.field private mContent:Landroid/widget/LinearLayout;

.field private mCtx:Landroid/content/Context;

.field private mDensityDpi:I

.field private mDeviceLocked:Ljava/lang/reflect/Method;

.field private mEdge:I

.field private mEmpty:Landroid/widget/ImageView;

.field private mFavoritesValue:Ljava/lang/String;

.field private volatile mGeneration:I

.field private mIconPack:Ljava/lang/String;

.field private mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

.field private mInHide:Z

.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;"
        }
    .end annotation
.end field

.field private mLast:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;"
        }
    .end annotation
.end field

.field private mLastLabelVersion:J

.field private final mLate:Ljava/lang/Runnable;

.field private mLeft:Z

.field private mList:Landroid/widget/LinearLayout;

.field private mListSettingsVersion:J

.field private final mLoader:Ljava/util/concurrent/ExecutorService;

.field private final mMain:Landroid/os/Handler;

.field private mMaxApps:I

.field private mMemBar:Landroid/widget/ProgressBar;

.field private mMemBarColor:I

.field private mMemClear:Z

.field private mMemFree:I

.field private mMemShown:Z

.field private mMemText:Landroid/widget/TextView;

.field private mMemTextColor:I

.field private mMemTotal:I

.field private mMode:I

.field private mObserved:Z

.field private mOwnColors:[Z

.field private final mPackages:Landroid/content/BroadcastReceiver;

.field private final mPending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/systemui/recents/slim/SlimCardView;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mPinning:Z

.field private mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

.field private mRadiusDp:I

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private mReceiving:Z

.field private final mRecents:Ljava/lang/Object;

.field private volatile mRemovalVersion:J

.field private final mRemoving:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mResolver:Landroid/content/ContentResolver;

.field private mRestricted:Z

.field private mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

.field private mScale:I

.field private mScreenWidth:I

.field private mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

.field private final mSettings:Landroid/database/ContentObserver;

.field private mSettingsContext:Landroid/content/Context;

.field private mSettingsStale:Z

.field private mSettingsUser:I

.field private mShowing:Z

.field private mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

.field private mSidebarAttached:Z

.field private mSidebarBg:I

.field private mSidebarContent:Ljava/lang/String;

.field private mSidebarNoLabels:I

.field private mSidebarScale:I

.field private mSidebarSimultaneous:I

.field private mSidebarText:I

.field private mSidebarUse:I

.field private mSlide:Landroid/widget/FrameLayout;

.field private final mStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

.field private final mSystem:Ljava/util/concurrent/ExecutorService;

.field private final mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

.field private final mThumbs:Ljava/util/concurrent/ExecutorService;

.field private mUserScrolled:Z

.field private mWarmAfterUnlock:Z

.field private mWarning:Landroid/view/View;

.field private mWidth:I

.field private mWm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAdded(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatch(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBatch:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBlacklist(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCtx(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDensityDpi(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mDensityDpi:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIconPack(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconPack:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmItems(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLastLabelVersion:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmLate(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLate:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLeft(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListSettingsVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmLoader(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/concurrent/ExecutorService;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLoader:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMemClear(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemClear:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPending(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRemovalVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmRestricted(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRoot(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$Root;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScroll(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingsUser(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSidebar(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimSidebar;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSidebarBg(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarBg:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSidebarNoLabels(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarNoLabels:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSidebarText(Lcom/android/systemui/recents/slim/SlimPanel;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarText:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStates(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimTheme;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserScrolled(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mUserScrolled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWarmAfterUnlock(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarmAfterUnlock:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWarning(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarning:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWm(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/WindowManager;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;I)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLast(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastLabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;J)V
    .registers 3

    iput-wide p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLastLabelVersion:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMemFree(Lcom/android/systemui/recents/slim/SlimPanel;I)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMemTotal(Lcom/android/systemui/recents/slim/SlimPanel;I)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemTotal:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSettingsStale(Lcom/android/systemui/recents/slim/SlimPanel;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSidebar(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimSidebar;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSidebarAttached(Lcom/android/systemui/recents/slim/SlimPanel;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarAttached:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserScrolled(Lcom/android/systemui/recents/slim/SlimPanel;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mUserScrolled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWarmAfterUnlock(Lcom/android/systemui/recents/slim/SlimPanel;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarmAfterUnlock:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$maddCard(Lcom/android/systemui/recents/slim/SlimPanel;I)Lcom/android/systemui/recents/slim/SlimCardView;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->addCard(I)Lcom/android/systemui/recents/slim/SlimCardView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$maddWindow(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->addWindow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mannounceClosed(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->announceClosed(Lcom/android/systemui/recents/slim/SlimCardView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyPending(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->applyPending()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbindSettings(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->bindSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcanReconcile(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/recents/slim/SlimPanel;->canReconcile(IILjava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearAll(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->clearAll(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcloseSystemDialogs(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->closeSystemDialogs(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishRemoval(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->finishRemoval(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetLabels(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforgetTasks(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetTasks(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhasClearable(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->hasClearable()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhiddenApps(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Set;
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->hiddenApps()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minvalidateTaskSettings(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlabelVersion(Lcom/android/systemui/recents/slim/SlimPanel;)J
    .registers 3

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->labelVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mload(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->load()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmatchesList(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/recents/slim/SlimPanel;->matchesList(Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mparams(Lcom/android/systemui/recents/slim/SlimPanel;IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/recents/slim/SlimPanel;->params(IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpinchEnded(Lcom/android/systemui/recents/slim/SlimPanel;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->pinchEnded(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopulate(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->populate(Ljava/util/List;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopulate(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;IZ)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/recents/slim/SlimPanel;->populate(Ljava/util/List;IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprofileChanged(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->profileChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprofileLocked(Lcom/android/systemui/recents/slim/SlimPanel;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->profileLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprofileUnlocked(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->profileUnlocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreconcileRemovals(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/util/Set;J)Ljava/lang/Runnable;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/recents/slim/SlimPanel;->reconcileRemovals(ILjava/util/Set;J)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrefreshFavorites(Lcom/android/systemui/recents/slim/SlimPanel;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveCard(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->removeCard(Lcom/android/systemui/recents/slim/SlimCardView;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestThumbnails(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->requestThumbnails(Ljava/util/List;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMemory(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->showMemory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartLoad(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$Pending;
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateEmpty(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateEmpty()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateMemory(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateMemory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwatchIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->watchIconTheme()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhiddenApps(Landroid/content/ContentResolver;I)Ljava/util/Set;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->hiddenApps(Landroid/content/ContentResolver;I)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smkeepOpenTasks()Ljava/util/List;
    .registers 1

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimPanel;->keepOpenTasks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smreadFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->readFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smremoveIds(Ljava/util/List;Ljava/util/Set;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeIds(Ljava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 6

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    .line 69
    new-instance v0, Lcom/android/systemui/recents/slim/SlimTheme;

    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimTheme;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    .line 80
    const-string v0, "SlimRecents-load"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->executor(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLoader:Ljava/util/concurrent/ExecutorService;

    .line 81
    const-string v0, "SlimRecents-thumb"

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->executor(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mThumbs:Ljava/util/concurrent/ExecutorService;

    .line 82
    const-string v0, "SlimRecents-act"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->executor(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    .line 83
    const-string v0, "SlimRecents-sys"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->executor(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSystem:Ljava/util/concurrent/ExecutorService;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    .line 86
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBatch:Ljava/lang/Runnable;

    .line 219
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$3;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$3;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 313
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$4;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel$4;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettings:Landroid/database/ContentObserver;

    .line 338
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$5;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPackages:Landroid/content/BroadcastReceiver;

    .line 455
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 514
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 1041
    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemTotal:I

    .line 1119
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    .line 1124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    .line 1306
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$17;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$17;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLate:Ljava/lang/Runnable;

    .line 362
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    .line 363
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRecents:Ljava/lang/Object;

    .line 364
    return-void
.end method

.method private addCard(I)Lcom/android/systemui/recents/slim/SlimCardView;
    .registers 13

    .line 1396
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1398
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    .line 1399
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    iget-object v1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1400
    if-eqz v0, :cond_28

    .line 1401
    iget v1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    and-int/lit8 v1, v1, -0x4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    or-int/2addr v0, v1

    iput v0, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    .line 1405
    :cond_28
    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->previewAllowed(Lcom/android/systemui/recents/slim/SlimTasks$Item;)Z

    move-result v0

    .line 1406
    if-nez v0, :cond_31

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->redact(Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 1408
    :cond_31
    const/4 v10, 0x0

    if-eqz v0, :cond_4e

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    if-eqz v1, :cond_43

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    array-length v1, v1

    if-ge p1, v1, :cond_43

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    aget-boolean p1, v1, p1

    if-nez p1, :cond_4b

    :cond_43
    iget-boolean p1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->media:Z

    if-eqz p1, :cond_4e

    iget p1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    if-eqz p1, :cond_4e

    :cond_4b
    const/4 p1, 0x1

    move v5, p1

    goto :goto_4f

    :cond_4e
    move v5, v10

    .line 1410
    :goto_4f
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRadiusDp:I

    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    iget-boolean v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPinning:Z

    move-object v9, p0

    invoke-direct/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimCardView;-><init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTheme;ZIIZLcom/android/systemui/recents/slim/SlimCardView$Host;)V

    .line 1411
    iget-boolean p1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    if-nez p1, :cond_77

    iget p1, v9, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    const/4 v2, 0x3

    if-eq p1, v2, :cond_77

    .line 1412
    if-eqz v0, :cond_71

    iget p1, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimThumbs;->cached(I)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_72

    :cond_71
    const/4 p1, 0x0

    .line 1413
    :goto_72
    if-eqz p1, :cond_77

    invoke-virtual {v1, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setThumbnail(Landroid/graphics/Bitmap;)V

    .line 1415
    :cond_77
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1417
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v0

    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1418
    iget-object v0, v9, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v10, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1419
    return-object v1
.end method

.method private addSidebar()V
    .registers 8

    .line 792
    iget-object v6, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarContent:Ljava/lang/String;

    .line 793
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarUse:I

    invoke-static {v0, v6}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarEnabled(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 795
    :cond_b
    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 796
    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsContext:Landroid/content/Context;

    .line 797
    if-nez v5, :cond_12

    return-void

    .line 798
    :cond_12
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarScale:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v4, v0, v1

    .line 799
    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 800
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$10;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/recents/slim/SlimPanel$10;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;IIFLandroid/content/Context;Ljava/lang/String;)V

    .line 852
    iget v2, v1, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarSimultaneous:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2c

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_33

    .line 853
    :cond_2c
    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 854
    :goto_33
    return-void
.end method

.method private addWindow()V
    .registers 7

    .line 1326
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    if-nez v0, :cond_9

    goto :goto_22

    .line 1327
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    .line 1328
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWidth:I

    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    const-string v4, "RecentControlPanel"

    const/4 v5, 0x0

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/android/systemui/recents/slim/SlimPanel;->params(IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1329
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->afterAdd()V

    .line 1330
    return-void

    .line 1326
    :cond_22
    :goto_22
    return-void
.end method

.method private afterAdd()V
    .registers 3

    .line 651
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSystem:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$8;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$8;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 658
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateMemory()V

    .line 659
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    if-nez v0, :cond_14

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->addSidebar()V

    .line 660
    :cond_14
    return-void
.end method

.method private announceClosed(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 5

    .line 1763
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    .line 1764
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v2, "%s closed"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "%s"

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 1765
    return-void
.end method

.method private applyFavorites(Ljava/lang/String;)V
    .registers 5

    .line 1920
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1921
    :cond_9
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    .line 1922
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->favorites(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 1924
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    if-eqz v0, :cond_2e

    .line 1925
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    goto :goto_19

    .line 1927
    :cond_2e
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    goto :goto_34

    .line 1928
    :cond_49
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimCardView;->setFavorite(Z)V

    goto :goto_51

    .line 1929
    :cond_69
    return-void
.end method

.method private applyPending()V
    .registers 6

    .line 1471
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1472
    :cond_9
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1473
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1474
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1d
    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1475
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1476
    invoke-virtual {v2}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_1d

    invoke-direct {p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v3

    if-nez v3, :cond_3c

    goto :goto_1d

    .line 1477
    :cond_3c
    iget-object v3, v2, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimThumbs;->cached(I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-ne v3, v4, :cond_53

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v2, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setThumbnail(Landroid/graphics/Bitmap;)V

    .line 1478
    :cond_53
    goto :goto_1d

    .line 1479
    :cond_54
    return-void
.end method

.method private bindSettings()V
    .registers 10

    .line 461
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    .line 462
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    if-eqz v1, :cond_11

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    if-ne v0, v1, :cond_11

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mObserved:Z

    if-eqz v1, :cond_11

    return-void

    .line 463
    :cond_11
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    const-string v2, "SlimRecents"

    const/4 v3, 0x0

    if-eqz v1, :cond_36

    .line 465
    :try_start_18
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettings:Landroid/database/ContentObserver;

    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1f} :catch_20

    .line 468
    goto :goto_26

    .line 466
    :catch_20
    move-exception v1

    .line 467
    const-string v4, "Cannot unbind settings"

    invoke-static {v2, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 469
    :goto_26
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    .line 470
    iput-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mObserved:Z

    .line 471
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    if-eq v0, v1, :cond_33

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->profileChanged()V

    goto :goto_36

    .line 472
    :cond_33
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 474
    :cond_36
    :goto_36
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 475
    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 476
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    invoke-static {v4, v0}, Lcom/android/systemui/recents/slim/SlimTasks;->forUser(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object v0

    .line 477
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsContext:Landroid/content/Context;

    .line 478
    if-nez v0, :cond_46

    return-void

    .line 479
    :cond_46
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    .line 481
    :try_start_4c
    sget-object v0, Lcom/android/systemui/recents/slim/SlimLogic;->READ_KEYS:[Ljava/lang/String;

    array-length v4, v0

    move v5, v3

    :goto_50
    if-ge v5, v4, :cond_62

    aget-object v6, v0, v5

    .line 482
    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v6}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettings:Landroid/database/ContentObserver;

    invoke-virtual {v7, v6, v3, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 481
    add-int/lit8 v5, v5, 0x1

    goto :goto_50

    .line 484
    :cond_62
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mObserved:Z
    :try_end_64
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_64} :catch_65

    .line 492
    goto :goto_74

    .line 485
    :catch_65
    move-exception v0

    .line 486
    const-string v1, "Cannot observe settings"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 488
    :try_start_6b
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettings:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_72
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_72} :catch_73

    .line 491
    goto :goto_74

    .line 489
    :catch_73
    move-exception v0

    .line 493
    :goto_74
    return-void
.end method

.method private boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z
    .registers 4

    .line 1680
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-ne v0, v1, :cond_20

    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    if-ltz v0, :cond_20

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    if-ne p1, v0, :cond_20

    const/4 p1, 0x1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    return p1
.end method

.method private build(ZLjava/lang/String;)V
    .registers 14

    .line 884
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$Root;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    .line 885
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    .line 886
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 887
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    iget v2, v2, Lcom/android/systemui/recents/slim/SlimTheme;->scrim:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 892
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    .line 893
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 894
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 895
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Lcom/android/systemui/recents/slim/SlimPanel$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    if-nez p2, :cond_60

    .line 898
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    if-eqz v3, :cond_4c

    move v3, v2

    goto :goto_4e

    :cond_4c
    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEdge:I

    :goto_4e
    iget-boolean v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    if-eqz v4, :cond_55

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEdge:I

    goto :goto_56

    :cond_55
    move v4, v2

    :goto_56
    invoke-virtual {v0, v3, v2, v4, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 899
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    const/high16 v3, 0x42480000    # 50.0f

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 901
    :cond_60
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 903
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 904
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    new-instance v4, Lcom/android/systemui/recents/slim/SlimPanel$11;

    invoke-direct {v4, p0}, Lcom/android/systemui/recents/slim/SlimPanel$11;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    invoke-virtual {v3, v4}, Lcom/android/systemui/recents/slim/SlimPanel$Root;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 917
    const/16 v3, 0x11

    const v4, -0x4c4c4d

    const/4 v6, -0x2

    if-eqz p2, :cond_d2

    .line 919
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 920
    new-instance p1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 921
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v2, "slim_recents_keyguard"

    invoke-static {v0, v2, v4}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 922
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42900000    # 72.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v3

    invoke-direct {v2, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 923
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 924
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 925
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 926
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 927
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 929
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 930
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 931
    return-void

    .line 934
    :cond_d2
    const/4 p2, 0x0

    if-eqz p1, :cond_19a

    .line 936
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 937
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 938
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    .line 939
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemTextColor:I

    .line 940
    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v9

    if-eqz v9, :cond_f3

    move v7, v5

    :cond_f3
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 941
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 943
    const/high16 v8, 0x41c80000    # 25.0f

    invoke-direct {p0, v8}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-direct {p0, v9}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 944
    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    invoke-virtual {p1, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 945
    new-instance v7, Landroid/widget/ProgressBar;

    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const v10, 0x1010078

    invoke-direct {v7, v9, p2, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    .line 946
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBarColor:I

    .line 947
    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v9

    if-eqz v9, :cond_131

    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    iget v7, v7, Lcom/android/systemui/recents/slim/SlimTheme;->accent:I

    goto :goto_134

    :cond_131
    const/high16 v9, -0x1000000

    or-int/2addr v7, v9

    .line 948
    :goto_134
    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 949
    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    const v10, 0xffffff

    and-int/2addr v7, v10

    const/high16 v10, 0x4d000000    # 1.3421773E8f

    or-int/2addr v7, v10

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 950
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 952
    invoke-direct {p0, v8}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v9

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {p0, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v8

    invoke-virtual {v7, v9, v10, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 953
    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 955
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 958
    iget-boolean v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemClear:Z

    if-eqz v7, :cond_189

    .line 959
    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v8, "Memory. Touch and hold to close all apps"

    invoke-static {v7, v8}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 960
    new-instance v7, Lcom/android/systemui/recents/slim/SlimPanel$12;

    invoke-direct {v7, p0}, Lcom/android/systemui/recents/slim/SlimPanel$12;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 974
    :cond_189
    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, p1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    iget p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    if-ltz p1, :cond_19a

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->showMemory()V

    .line 980
    :cond_19a
    new-instance p1, Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    .line 981
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v8, "slim_recents_empty"

    invoke-static {v7, v8, v4}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 982
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 983
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    iget-boolean v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    const/4 v7, 0x0

    if-eqz v4, :cond_1c1

    const/high16 v4, 0x43340000    # 180.0f

    goto :goto_1c2

    :cond_1c1
    move v4, v7

    :goto_1c2
    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setRotation(F)V

    .line 984
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->emptyText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 985
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 986
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {p1, v5, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 987
    iput v3, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 988
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    invoke-virtual {v3, v9, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 990
    new-instance p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    .line 991
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-virtual {p1, v1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->setFillViewport(Z)V

    .line 992
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-virtual {p1, v2}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->setVerticalScrollBarEnabled(Z)V

    .line 993
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->setOverScrollMode(I)V

    .line 995
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    .line 996
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 997
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    const/16 v9, 0x50

    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1000
    new-instance p1, Landroid/animation/LayoutTransition;

    invoke-direct {p1}, Landroid/animation/LayoutTransition;-><init>()V

    .line 1001
    invoke-virtual {p1, v3}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 1002
    invoke-virtual {p1, v2}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 1003
    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 1004
    const-wide/16 v9, 0x78

    invoke-virtual {p1, v9, v10}, Landroid/animation/LayoutTransition;->setDuration(J)V

    .line 1007
    move-object v3, p2

    check-cast v3, Landroid/view/View;

    sget-object v3, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v9, v1, [F

    aput v7, v9, v2

    .line 1008
    invoke-static {p2, v3, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    .line 1007
    const/4 v3, 0x3

    invoke-virtual {p1, v3, p2}, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V

    .line 1009
    const-wide/16 v9, 0x0

    invoke-virtual {p1, v1, v9, v10}, Landroid/animation/LayoutTransition;->setStartDelay(IJ)V

    .line 1010
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 1011
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v3}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1017
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1018
    const/16 p2, 0x31

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1019
    const/high16 p2, -0x10000

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1020
    new-instance p2, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1021
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v2, "slim_recents_delete"

    invoke-static {v1, v2, v5}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1022
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42000000    # 32.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1023
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1024
    invoke-virtual {p1, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1026
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarning:Landroid/view/View;

    .line 1027
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p2, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1028
    return-void
.end method

.method private canReconcile(IILjava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;)Z"
        }
    .end annotation

    .line 1591
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    if-ne v0, p3, :cond_24

    iget p3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    if-ne p3, p2, :cond_24

    iget p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    if-ne p2, p1, :cond_24

    .line 1592
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result p2

    if-ne p1, p2, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    .line 1591
    :goto_25
    return p1
.end method

.method private cards()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimCardView;",
            ">;"
        }
    .end annotation

    .line 1106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1107
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_a

    return-object v0

    .line 1108
    :cond_a
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_12
    if-ltz v1, :cond_26

    .line 1109
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1110
    instance-of v3, v2, Lcom/android/systemui/recents/slim/SlimCardView;

    if-eqz v3, :cond_23

    check-cast v2, Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1108
    :cond_23
    add-int/lit8 v1, v1, -0x1

    goto :goto_12

    .line 1112
    :cond_26
    return-object v0
.end method

.method private clearAll(Ljava/lang/String;)Z
    .registers 14

    .line 1520
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1521
    :cond_6
    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1522
    if-ltz v5, :cond_e1

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    if-eq v5, v0, :cond_12

    goto/16 :goto_e1

    .line 1523
    :cond_12
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimPanel;->keepOpenTasks()Ljava/util/List;

    move-result-object v0

    .line 1524
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z

    move-result v2

    if-nez v2, :cond_1d

    return v1

    .line 1525
    :cond_1d
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    .line 1526
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 1527
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1528
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1529
    iget-boolean v8, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    iget v9, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v8, v9, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->keptByClearAll(ZILjava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_46

    goto :goto_2f

    .line 1530
    :cond_46
    iget v8, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1531
    iget v8, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v6, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1532
    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    iget-object v9, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1533
    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimThumbs;->remove(I)V

    .line 1534
    goto :goto_2f

    .line 1535
    :cond_69
    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_70

    return v1

    .line 1536
    :cond_70
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v10

    .line 1537
    invoke-direct {p0, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetTasks(Ljava/util/Set;)V

    .line 1538
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8, v10}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1539
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-direct {p0, v5, v8, v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->reconcileRemovals(ILjava/util/Set;J)Ljava/lang/Runnable;

    move-result-object v11

    .line 1540
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$19;

    move-object v3, p0

    move-object v9, p1

    invoke-direct/range {v2 .. v11}, Lcom/android/systemui/recents/slim/SlimPanel$19;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/ContentResolver;ILjava/util/Map;Ljava/util/Map;Ljava/util/Set;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Runnable;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1571
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_99
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1572
    iget-object v1, v0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b4

    goto :goto_99

    .line 1573
    :cond_b4
    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v4, 0x96

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$20;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel$20;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1583
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1584
    goto :goto_99

    .line 1585
    :cond_d0
    iget-object p1, v3, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_dd

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    goto :goto_e0

    .line 1586
    :cond_dd
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateMemoryLater()V

    .line 1587
    :goto_e0
    return v0

    .line 1522
    :cond_e1
    :goto_e1
    return v1
.end method

.method private closeSystemDialogs(Ljava/lang/String;)V
    .registers 3

    .line 785
    const-string v0, "recentapps"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 786
    :cond_9
    const-string v0, "homekey"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 787
    return-void
.end method

.method private detach()V
    .registers 4

    .line 765
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    .line 766
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    .line 767
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSlide:Landroid/widget/FrameLayout;

    .line 768
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    .line 769
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    .line 770
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    .line 771
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarning:Landroid/view/View;

    .line 772
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    .line 773
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    .line 774
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    .line 775
    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimRecents;->showing(Z)V

    .line 776
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    .line 777
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLate:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 778
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 779
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    .line 780
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    .line 781
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 562
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private emptyText()Ljava/lang/CharSequence;
    .registers 5

    .line 1032
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "recents_empty_message"

    const-string v2, "string"

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1033
    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    return-object v0

    .line 1036
    :cond_1d
    goto :goto_1f

    .line 1034
    :catchall_1e
    move-exception v0

    .line 1037
    :goto_1f
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v1, "No recent items"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private ensureContext()V
    .registers 3

    .line 612
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    if-nez v0, :cond_16

    .line 613
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->windowContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    .line 614
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    .line 616
    :cond_16
    return-void
.end method

.method private static executor(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;
    .registers 3

    .line 351
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$6;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$6;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    return-object p0
.end method

.method private static fade(Landroid/view/View;FFI)Landroid/animation/Animator;
    .registers 6

    .line 2153
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 2154
    int-to-long p2, p3

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2155
    new-instance p2, Lcom/android/systemui/recents/slim/SlimPanel$25;

    invoke-direct {p2, p0}, Lcom/android/systemui/recents/slim/SlimPanel$25;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2161
    return-object p1
.end method

.method private find(I)Lcom/android/systemui/recents/slim/SlimTasks$Item;
    .registers 5

    .line 1868
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1869
    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    if-ne v2, p1, :cond_1d

    iget-object p1, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    return-object p1

    .line 1870
    :cond_1d
    goto :goto_8

    .line 1871
    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method private finishRemoval(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1669
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    monitor-enter v0

    .line 1670
    :try_start_3
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 1671
    iget-wide v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    .line 1672
    monitor-exit v0

    .line 1673
    return-void

    .line 1672
    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p1
.end method

.method private forgetLabels(Ljava/lang/String;)V
    .registers 3

    .line 1127
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimLabelCache;->forget(Ljava/lang/String;)V

    .line 1128
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    .line 1129
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1130
    return-void
.end method

.method private forgetTasks(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1646
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    monitor-enter v0

    .line 1647
    :try_start_3
    iget-wide v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    .line 1648
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1649
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_61

    .line 1650
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeIds(Ljava/util/List;Ljava/util/Set;)V

    .line 1651
    :cond_19
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_21
    if-ltz v0, :cond_60

    .line 1652
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    goto :goto_5d

    .line 1653
    :cond_38
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    if-eqz v1, :cond_4e

    .line 1654
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v0

    add-int/lit8 v4, v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1656
    :cond_4e
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1657
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    if-ge v0, v1, :cond_5d

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    .line 1651
    :cond_5d
    :goto_5d
    add-int/lit8 v0, v0, -0x1

    goto :goto_21

    .line 1659
    :cond_60
    return-void

    .line 1649
    :catchall_61
    move-exception p1

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw p1
.end method

.method private guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z
    .registers 3

    .line 186
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->previewAllowed(Lcom/android/systemui/recents/slim/SlimTasks$Item;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x1

    return p1

    .line 187
    :cond_a
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->redacted:Z

    if-nez v0, :cond_1a

    .line 188
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->redact(Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 189
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->redact(Lcom/android/systemui/recents/slim/SlimTheme;)V

    .line 191
    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method private hasClearable()Z
    .registers 6

    .line 1497
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1498
    :cond_8
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimPanel;->keepOpenTasks()Ljava/util/List;

    move-result-object v0

    .line 1499
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1500
    iget-boolean v4, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v4, v3, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->keptByClearAll(ZILjava/util/List;)Z

    move-result v3

    if-nez v3, :cond_2a

    const/4 v0, 0x1

    return v0

    .line 1501
    :cond_2a
    goto :goto_12

    .line 1502
    :cond_2b
    return v1
.end method

.method private hasProtectedTask()Z
    .registers 6

    .line 1506
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 1507
    :cond_8
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimPanel;->keepOpenTasks()Ljava/util/List;

    move-result-object v0

    .line 1508
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1509
    iget-boolean v4, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v4, v3, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->keptByClearAll(ZILjava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_29

    return v1

    .line 1510
    :cond_29
    goto :goto_12

    .line 1511
    :cond_2a
    const/4 v0, 0x0

    return v0
.end method

.method private hiddenApps()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 420
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hiddenApps(Landroid/content/ContentResolver;I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private static hiddenApps(Landroid/content/ContentResolver;I)Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 426
    const-string v0, "value"

    const/4 v1, 0x0

    if-eqz p0, :cond_45

    if-ltz p1, :cond_45

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-eq p1, v2, :cond_e

    goto :goto_45

    .line 428
    :cond_e
    :try_start_e
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 429
    const-string v3, "_user"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 430
    sget-object v3, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const-string v4, "GET_system"

    const-string v5, "slim_recents_blacklist_values"

    invoke-virtual {p0, v3, v4, v5, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 432
    if-eqz p0, :cond_3b

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-ne p1, v2, :cond_3b

    .line 433
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimLogic;->blacklist(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0
    :try_end_3a
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_3a} :catch_3c

    return-object p0

    .line 437
    :cond_3b
    goto :goto_44

    .line 435
    :catch_3c
    move-exception p0

    .line 436
    const-string p1, "SlimRecents"

    const-string v0, "Cannot read hidden apps"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 438
    :goto_44
    return-object v1

    .line 426
    :cond_45
    :goto_45
    return-object v1
.end method

.method private invalidateTaskSettings()V
    .registers 5

    .line 1136
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    .line 1137
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    .line 1138
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1139
    return-void
.end method

.method private static keepOpenTasks()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 1485
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/app/ActivityManager;

    const-string v2, "getService"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1486
    const-string v2, "android.app.IActivityManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLongLiveTaskIdsForUser"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    .line 1487
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1488
    if-eqz v1, :cond_36

    goto :goto_3a

    :cond_36
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3b

    :goto_3a
    return-object v1

    .line 1489
    :catchall_3b
    move-exception v1

    .line 1490
    const-string v2, "SlimRecents"

    const-string v3, "Cannot check Keep open tasks"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1491
    return-object v0
.end method

.method private labelVersion()J
    .registers 6

    .line 1143
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 1144
    sget-object v1, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconPack:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Landroid/content/res/Configuration;->densityDpi:I

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/android/systemui/recents/slim/SlimLabelCache;->configure(Ljava/lang/String;Ljava/lang/String;II)J

    move-result-wide v0

    return-wide v0
.end method

.method private load()V
    .registers 11

    .line 1159
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 1160
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1161
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1162
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1163
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->labelVersion()J

    move-result-wide v6

    .line 1164
    iget-wide v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLastLabelVersion:J

    cmp-long v8, v8, v6

    if-eqz v8, :cond_1b

    iput-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLast:Ljava/util/List;

    .line 1165
    :cond_1b
    if-eqz v4, :cond_2c

    invoke-direct {p0, v4, v6, v7}, Lcom/android/systemui/recents/slim/SlimPanel;->matchesList(Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z

    move-result v5

    if-eqz v5, :cond_2c

    iget-wide v5, v4, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->started:J

    invoke-static {v5, v6, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->preloadFresh(JJ)Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 1166
    :goto_2d
    if-nez v1, :cond_33

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    move-result-object v4

    .line 1167
    :cond_33
    nop

    .line 1168
    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$15;

    invoke-direct {v2, p0, v0, v4, v1}, Lcom/android/systemui/recents/slim/SlimPanel$15;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;ILcom/android/systemui/recents/slim/SlimPanel$Pending;Z)V

    .line 1194
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLate:Ljava/lang/Runnable;

    const-wide/16 v5, 0x78

    invoke-virtual {v0, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1195
    iget-boolean v0, v4, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->done:Z

    if-eqz v0, :cond_4a

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    goto :goto_4c

    .line 1196
    :cond_4a
    iput-object v2, v4, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->consumer:Ljava/lang/Runnable;

    .line 1197
    :goto_4c
    return-void
.end method

.method private loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V
    .registers 11

    .line 1441
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    if-nez v0, :cond_2b

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2b

    .line 1442
    :cond_d
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v4, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    .line 1443
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v5, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 1444
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->thumbWidth()I

    move-result v0

    invoke-static {v4, v0}, Lcom/android/systemui/recents/slim/SlimThumbs;->request(II)Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    move-result-object v6

    .line 1445
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mThumbs:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$18;

    move-object v2, p0

    move-object v7, p1

    move v3, p2

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/recents/slim/SlimPanel$18;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1468
    return-void

    .line 1441
    :cond_2b
    :goto_2b
    return-void
.end method

.method private matchesList(Lcom/android/systemui/recents/slim/SlimPanel$Pending;J)Z
    .registers 6

    .line 1213
    iget-wide v0, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->labelVersion:J

    cmp-long p2, v0, p2

    if-nez p2, :cond_22

    iget-wide p2, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->removalVersion:J

    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    cmp-long p2, p2, v0

    if-nez p2, :cond_22

    iget-wide p2, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->settingsVersion:J

    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    cmp-long p2, p2, v0

    if-nez p2, :cond_22

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->favoritesValue:Ljava/lang/String;

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    .line 1214
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    .line 1213
    :goto_23
    return p1
.end method

.method private params(IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;
    .registers 11

    .line 576
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const v4, 0x1870120

    const/4 v5, -0x3

    const/4 v2, -0x1

    const/16 v3, 0x7d8

    move v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 584
    if-eqz p2, :cond_11

    const/4 p1, 0x3

    goto :goto_12

    :cond_11
    const/4 p1, 0x5

    :goto_12
    or-int/lit8 p1, p1, 0x10

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 585
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 586
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    iget p4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAnimation:I

    invoke-static {p4, p2}, Lcom/android/systemui/recents/slim/SlimLogic;->windowStyle(IZ)Ljava/lang/String;

    move-result-object p2

    const-string p4, "style"

    invoke-static {p1, p2, p4}, Lcom/android/systemui/recents/slim/SlimRes;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 587
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    if-nez p1, :cond_4c

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "window animation styles missing: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " opens and closes at once"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SlimRecents"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    :cond_4c
    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->unblurred(Landroid/view/WindowManager$LayoutParams;)V

    .line 589
    invoke-virtual {v0, p3}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 590
    return-object v0
.end method

.method private pinchEnded(Z)V
    .registers 12

    .line 2109
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mContent:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarning:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    .line 2110
    if-nez v0, :cond_9

    return-void

    .line 2111
    :cond_9
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v3

    .line 2112
    const/high16 v4, 0x3f800000    # 1.0f

    if-nez p1, :cond_2e

    .line 2113
    if-eqz v1, :cond_18

    const/16 p1, 0x8

    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2114
    :cond_18
    cmpg-float p1, v3, v4

    if-gez p1, :cond_2d

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2115
    :cond_2d
    return-void

    .line 2117
    :cond_2e
    const-string p1, "SlimRecents"

    const-string v5, "pinch: close all"

    invoke-static {p1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2118
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->hasProtectedTask()Z

    move-result p1

    .line 2119
    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2120
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2121
    const/4 v7, 0x0

    const/16 v8, 0x12c

    invoke-static {v1, v4, v7, v8}, Lcom/android/systemui/recents/slim/SlimPanel;->fade(Landroid/view/View;FFI)Landroid/animation/Animator;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2122
    const/16 v9, 0x190

    invoke-static {v0, v3, v4, v9}, Lcom/android/systemui/recents/slim/SlimPanel;->fade(Landroid/view/View;FFI)Landroid/animation/Animator;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2123
    if-nez p1, :cond_79

    if-eqz v2, :cond_79

    .line 2124
    invoke-static {v2, v4, v7, v8}, Lcom/android/systemui/recents/slim/SlimPanel;->fade(Landroid/view/View;FFI)Landroid/animation/Animator;

    move-result-object p1

    invoke-interface {v6, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2125
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    if-eqz p1, :cond_79

    .line 2126
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    invoke-virtual {p1, v7}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 2127
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2128
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    invoke-static {p1, v7, v4, v9}, Lcom/android/systemui/recents/slim/SlimPanel;->fade(Landroid/view/View;FFI)Landroid/animation/Animator;

    move-result-object p1

    invoke-interface {v6, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2131
    :cond_79
    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 2132
    new-instance p1, Lcom/android/systemui/recents/slim/SlimPanel$24;

    invoke-direct {p1, p0, v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel$24;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v5, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2149
    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->start()V

    .line 2150
    return-void
.end method

.method private populate(Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;I)V"
        }
    .end annotation

    .line 1337
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->populate(Ljava/util/List;IZ)V

    .line 1338
    return-void
.end method

.method private populate(Ljava/util/List;IZ)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;IZ)V"
        }
    .end annotation

    .line 1341
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 1342
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    .line 1343
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 1344
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1345
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 1346
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    .line 1347
    iput-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    .line 1348
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 1349
    const/4 v2, 0x0

    move v3, v2

    :goto_2c
    if-ge v3, v0, :cond_3b

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v4, v4, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    .line 1350
    :cond_3b
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTheme;->accent:I

    invoke-static {v1, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->ownColors([II)[Z

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mOwnColors:[Z

    .line 1351
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 1352
    move v3, v2

    :goto_4c
    if-ge v3, v0, :cond_5b

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v4, v4, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4c

    .line 1353
    :cond_5b
    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimThumbs;->retain([I)V

    .line 1355
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1356
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    if-eqz v3, :cond_7f

    const/high16 v3, 0x42dc0000    # 110.0f

    goto :goto_81

    :cond_7f
    const/high16 v3, 0x42900000    # 72.0f

    :goto_81
    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    .line 1357
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    new-array v4, v3, [I

    .line 1358
    move v5, v2

    :goto_8d
    const/4 v6, 0x1

    if-ge v5, v3, :cond_bb

    .line 1359
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1360
    iget-boolean v8, v7, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    if-nez v8, :cond_ad

    iget v8, v7, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    iget v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    invoke-static {v8, v9}, Lcom/android/systemui/recents/slim/SlimLogic;->isExpanded(II)Z

    move-result v8

    if-eqz v8, :cond_ad

    iget v7, v7, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimThumbs;->cached(I)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eqz v7, :cond_ad

    goto :goto_ae

    :cond_ad
    move v6, v2

    .line 1361
    :goto_ae
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->thumbWidth()I

    move-result v7

    invoke-static {v0, v6, v7}, Lcom/android/systemui/recents/slim/SlimLogic;->cardHeightPx(FZI)I

    move-result v6

    aput v6, v4, v5

    .line 1358
    add-int/lit8 v5, v5, 0x1

    goto :goto_8d

    .line 1363
    :cond_bb
    invoke-static {v1, v4}, Lcom/android/systemui/recents/slim/SlimLogic;->firstBatch(I[I)I

    move-result p1

    .line 1364
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1365
    iput v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    :goto_c6
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    if-ge v1, p1, :cond_d9

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->addCard(I)Lcom/android/systemui/recents/slim/SlimCardView;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    add-int/2addr v1, v6

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    goto :goto_c6

    .line 1366
    :cond_d9
    invoke-direct {p0, v0, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->requestThumbnails(Ljava/util/List;I)V

    .line 1367
    iget p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBuilt:I

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_f2

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-direct {p2, p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1368
    :cond_f2
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateEmpty()V

    .line 1369
    if-eqz p3, :cond_100

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    if-eqz p1, :cond_100

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->resetAnchor()V

    .line 1370
    :cond_100
    return-void
.end method

.method private previewAllowed(Lcom/android/systemui/recents/slim/SlimTasks$Item;)Z
    .registers 6

    .line 196
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 197
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 198
    iget-boolean v2, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->redacted:Z

    if-nez v2, :cond_4f

    iget v2, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    if-ltz v2, :cond_4f

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mDeviceLocked:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_4f

    if-eqz v1, :cond_4f

    iget v2, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    .line 200
    const v3, 0x186a0

    invoke-static {v2, v3}, Ljava/lang/Math;->multiplyExact(II)I

    move-result v2

    .line 199
    invoke-static {v2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_4f

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mDeviceLocked:Ljava/lang/reflect/Method;

    iget v3, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    .line 201
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4b
    .catchall {:try_start_0 .. :try_end_4b} :catchall_50

    if-eqz v0, :cond_4f

    const/4 p1, 0x1

    return p1

    .line 204
    :cond_4f
    goto :goto_58

    .line 202
    :catchall_50
    move-exception v0

    .line 203
    const-string v1, "SlimRecents"

    const-string v2, "Cannot check profile lock"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 205
    :goto_58
    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimThumbs;->remove(I)V

    .line 206
    const/4 p1, 0x0

    return p1
.end method

.method private profileChanged()V
    .registers 3

    .line 210
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 211
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 212
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 213
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    .line 214
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 215
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetLabels(Ljava/lang/String;)V

    .line 216
    new-array v0, v0, [I

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimThumbs;->retain([I)V

    .line 217
    return-void
.end method

.method private profileLocked(I)V
    .registers 6

    .line 153
    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimThumbs;->retain([I)V

    .line 154
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 155
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 156
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetLabels(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 159
    iget v2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    if-ne v2, p1, :cond_2b

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->redact(Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 160
    :cond_2b
    goto :goto_18

    .line 161
    :cond_2c
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 162
    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    if-ne v2, p1, :cond_51

    .line 163
    iget-object v2, v1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->redact(Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 164
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimCardView;->redact(Lcom/android/systemui/recents/slim/SlimTheme;)V

    goto :goto_67

    .line 165
    :cond_51
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v2

    if-eqz v2, :cond_67

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_67

    invoke-virtual {v1}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v2

    if-nez v2, :cond_67

    .line 166
    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V

    .line 168
    :cond_67
    :goto_67
    goto :goto_34

    .line 169
    :cond_68
    return-void
.end method

.method private profileUnlocked()V
    .registers 2

    .line 172
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 173
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetLabels(Ljava/lang/String;)V

    .line 174
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    if-nez v0, :cond_12

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->load()V

    .line 175
    :cond_12
    return-void
.end method

.method private static readFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;
    .registers 5

    .line 1934
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1935
    const-string v1, "_user"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1936
    sget-object p1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const-string v1, "GET_system"

    const-string v2, "recent_panel_favorites"

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 1938
    if-eqz p0, :cond_25

    const-string p1, "value"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1941
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 1939
    :cond_25
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing favorites reply"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readSettings()V
    .registers 6

    .line 521
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->bindSettings()V

    .line 522
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->watchIconTheme()V

    .line 523
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    if-nez v0, :cond_b

    return-void

    .line 524
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 525
    const-string v1, "recent_panel_expanded_mode"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimLogic;->expandedMode(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    .line 526
    const-string v1, "recents_max_apps"

    const/16 v2, 0xf

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimLogic;->maxApps(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMaxApps:I

    .line 527
    const-string v1, "slim_recents_corner_radius"

    const/4 v2, 0x5

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimLogic;->cornerRadiusDp(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRadiusDp:I

    .line 528
    const-string v1, "slim_recent_enter_exit_animation"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAnimation:I

    .line 529
    const-string v1, "lock_to_app_enabled"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_48

    move v1, v2

    goto :goto_49

    :cond_48
    move v1, v0

    :goto_49
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPinning:Z

    .line 530
    const-string v1, "slim_recents_mem_display"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_55

    move v1, v2

    goto :goto_56

    :cond_55
    move v1, v0

    :goto_56
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemShown:Z

    .line 531
    const-string v1, "slim_recents_mem_display_long_click_clear"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_62

    move v1, v2

    goto :goto_63

    :cond_62
    move v1, v0

    :goto_63
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemClear:Z

    .line 532
    const-string v1, "slim_mem_text_color"

    const v3, 0xffffff

    invoke-direct {p0, v1, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemTextColor:I

    .line 533
    const-string v1, "slim_mem_bar_color"

    invoke-direct {p0, v1, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBarColor:I

    .line 534
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->hiddenApps()Ljava/util/Set;

    move-result-object v1

    .line 535
    if-eqz v1, :cond_86

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_89

    :cond_86
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 536
    :cond_89
    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    .line 537
    if-nez v1, :cond_8f

    iput-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 538
    :cond_8f
    const-string v1, "recent_panel_gravity"

    const v4, 0x800005

    invoke-direct {p0, v1, v4}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimLogic;->gravityLeft(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    .line 539
    const-string v1, "recent_panel_scale_factor"

    const/16 v4, 0x73

    invoke-direct {p0, v1, v4}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScale:I

    .line 540
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z

    .line 541
    const-string v1, "slim_recents_icon_pack"

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconPack:Ljava/lang/String;

    .line 542
    const-string v1, "recent_app_sidebar_content"

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarContent:Ljava/lang/String;

    .line 543
    const-string v1, "use_recent_app_sidebar"

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarUse:I

    .line 544
    const-string v1, "recent_app_sidebar_scale_factor"

    const/16 v4, 0x64

    invoke-direct {p0, v1, v4}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarScale:I

    .line 545
    const-string v1, "recent_app_sidebar_bg_color"

    invoke-direct {p0, v1, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarBg:I

    .line 546
    const-string v1, "recent_app_sidebar_text_color"

    invoke-direct {p0, v1, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarText:I

    .line 547
    const-string v1, "recent_app_sidebar_disable_labels"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarNoLabels:I

    .line 548
    const-string v0, "recent_app_sidebar_open_simultaneously"

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->setting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarSimultaneous:I

    .line 549
    return-void
.end method

.method private reconcileRemovals(ILjava/util/Set;J)Ljava/lang/Runnable;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;J)",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    .line 1600
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    .line 1601
    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 1602
    iget-wide v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    .line 1641
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;

    move-object v1, p0

    move v2, p1

    move-object v9, p2

    move-wide v5, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/util/List;JJLjava/util/Set;)V

    return-object v0
.end method

.method private redact(Lcom/android/systemui/recents/slim/SlimTasks$Item;)V
    .registers 4

    .line 178
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->redacted:Z

    .line 179
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v1, "Content hidden"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    .line 180
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->icon:Landroid/graphics/drawable/Drawable;

    .line 181
    const/4 v0, 0x0

    iput v0, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    .line 182
    iput-boolean v0, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->media:Z

    .line 183
    return-void
.end method

.method private refreshFavorites()Z
    .registers 6

    .line 1945
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1946
    const/4 v1, 0x0

    if-ltz v0, :cond_2e

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-eq v0, v2, :cond_10

    goto :goto_2e

    .line 1949
    :cond_10
    const/4 v2, 0x1

    :try_start_11
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v3, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->readFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;

    move-result-object v3
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_23

    .line 1955
    nop

    .line 1956
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v4

    if-eq v0, v4, :cond_1f

    return v1

    .line 1957
    :cond_1f
    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->applyFavorites(Ljava/lang/String;)V

    .line 1958
    return v2

    .line 1950
    :catchall_23
    move-exception v0

    .line 1952
    iput-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 1953
    const-string v2, "SlimRecents"

    const-string v3, "Cannot read favorites"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1954
    return v1

    .line 1946
    :cond_2e
    :goto_2e
    return v1
.end method

.method private registerOnce()V
    .registers 10

    .line 667
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mReceiving:Z

    if-eqz v0, :cond_5

    return-void

    .line 668
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mReceiving:Z

    .line 669
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->watchProfileLocks()V

    .line 670
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 671
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 672
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 673
    const-string v1, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 674
    const-string v1, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 675
    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 676
    const-string v1, "android.intent.action.PROFILE_AVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 677
    const-string v1, "android.intent.action.PROFILE_UNAVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 678
    const-string v1, "android.intent.action.PROFILE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 679
    const-string v1, "android.intent.action.PROFILE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 680
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 681
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 682
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 683
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 684
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 685
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 689
    :try_start_62
    const-class v1, Landroid/content/Context;

    const-string v2, "registerReceiverForAllUsers"

    const-class v4, Landroid/content/BroadcastReceiver;

    const-class v5, Landroid/content/IntentFilter;

    const-class v6, Ljava/lang/String;

    const-class v7, Landroid/os/Handler;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPackages:Landroid/content/BroadcastReceiver;

    .line 691
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    filled-new-array {v4, v0, v6, v6, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_88
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_62 .. :try_end_88} :catch_89
    .catch Ljava/lang/RuntimeException; {:try_start_62 .. :try_end_88} :catch_89

    .line 695
    goto :goto_98

    .line 692
    :catch_89
    move-exception v1

    .line 693
    const-string v2, "SlimRecents"

    const-string v4, "All-user package updates unavailable"

    invoke-static {v2, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 694
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPackages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 696
    :goto_98
    return-void
.end method

.method private removeCard(Lcom/android/systemui/recents/slim/SlimCardView;Z)V
    .registers 4

    .line 1768
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 1769
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1770
    if-eqz p2, :cond_f

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->announceClosed(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 1771
    :cond_f
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 1772
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1773
    return-void

    .line 1775
    :cond_1c
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateEmpty()V

    .line 1776
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->updateMemoryLater()V

    .line 1777
    return-void
.end method

.method private static removeIds(Ljava/util/List;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1662
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_20

    .line 1663
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1662
    :cond_1d
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 1665
    :cond_20
    return-void
.end method

.method private removeSidebar(ZZ)V
    .registers 5

    .line 857
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    .line 858
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarAttached:Z

    if-eqz v1, :cond_29

    if-nez v0, :cond_9

    goto :goto_29

    .line 859
    :cond_9
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarAttached:Z

    .line 860
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    .line 861
    if-eqz p2, :cond_14

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->launchQueued()V

    .line 862
    :cond_14
    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    instance-of p2, p2, Landroid/view/WindowManager$LayoutParams;

    if-eqz p2, :cond_24

    .line 863
    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    goto :goto_25

    :cond_24
    nop

    .line 864
    :goto_25
    invoke-direct {p0, v0, v1, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    .line 865
    return-void

    .line 858
    :cond_29
    :goto_29
    return-void
.end method

.method private removeWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V
    .registers 8

    .line 729
    if-nez p3, :cond_35

    if-eqz p2, :cond_35

    :try_start_4
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    if-nez v0, :cond_9

    goto :goto_35

    .line 737
    :cond_9
    instance-of p3, p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p3, :cond_23

    .line 739
    move-object p3, p1

    check-cast p3, Landroid/view/ViewGroup;

    .line 740
    move v1, v0

    :goto_12
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_23

    invoke-virtual {p3, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 742
    :cond_23
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 743
    iget-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {p3, p1, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    new-instance p3, Lcom/android/systemui/recents/slim/SlimPanel$9;

    invoke-direct {p3, p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel$9;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 761
    goto :goto_52

    .line 730
    :cond_35
    :goto_35
    if-eqz p3, :cond_3d

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {p2, p1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    goto :goto_42

    .line 731
    :cond_3d
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {p2, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_42
    .catchall {:try_start_4 .. :try_end_42} :catchall_43

    .line 732
    :goto_42
    return-void

    .line 754
    :catchall_43
    move-exception p2

    .line 755
    const-string p3, "SlimRecents"

    const-string v0, "removeView"

    invoke-static {p3, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 757
    :try_start_4b
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {p2, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_50
    .catchall {:try_start_4b .. :try_end_50} :catchall_51

    .line 760
    goto :goto_52

    .line 758
    :catchall_51
    move-exception p1

    .line 762
    :goto_52
    return-void
.end method

.method private requestThumbnails(Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimCardView;",
            ">;I)V"
        }
    .end annotation

    .line 1424
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    return-void

    .line 1425
    :cond_6
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1426
    invoke-virtual {v1}, Lcom/android/systemui/recents/slim/SlimCardView;->isExpanded()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-direct {p0, v1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V

    .line 1427
    :cond_1f
    goto :goto_a

    .line 1428
    :cond_20
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1429
    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->isExpanded()Z

    move-result v1

    if-nez v1, :cond_39

    invoke-direct {p0, v0, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V

    .line 1430
    :cond_39
    goto :goto_24

    .line 1431
    :cond_3a
    return-void
.end method

.method private setting(Ljava/lang/String;I)I
    .registers 4

    .line 496
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    if-nez v0, :cond_5

    return p2

    .line 498
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    return p1

    .line 499
    :catchall_c
    move-exception p1

    .line 500
    return p2
.end method

.method private show(Ljava/lang/String;)V
    .registers 11

    .line 619
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->ensureContext()V

    .line 620
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->registerOnce()V

    .line 621
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->readSettings()V

    .line 622
    if-nez p1, :cond_11

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    if-nez v0, :cond_11

    .line 623
    const-string p1, "Recents settings unavailable. Try again."

    .line 625
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mTheme:Lcom/android/systemui/recents/slim/SlimTheme;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimTheme;->load(Landroid/content/Context;)V

    .line 626
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemShown:Z

    .line 627
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScreenWidth:I

    .line 628
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScale:I

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScreenWidth:I

    invoke-static {v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->panelWidthPx(FII)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWidth:I

    .line 629
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->densityDpi:I

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mDensityDpi:I

    .line 631
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEdge:I

    .line 632
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    .line 633
    const/4 v2, 0x1

    if-eqz p1, :cond_5e

    move v3, v2

    goto :goto_5f

    :cond_5e
    move v3, v1

    :goto_5f
    iput-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    .line 634
    if-eqz v0, :cond_66

    if-nez p1, :cond_66

    move v1, v2

    :cond_66
    invoke-direct {p0, v1, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->build(ZLjava/lang/String;)V

    .line 635
    iput-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    .line 636
    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimRecents;->showing(Z)V

    .line 637
    if-nez p1, :cond_74

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->load()V

    goto :goto_77

    .line 638
    :cond_74
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->addWindow()V

    .line 639
    :goto_77
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLeft:Z

    if-eqz v1, :cond_7e

    const-string v1, "left"

    goto :goto_80

    :cond_7e
    const-string v1, "right"

    :goto_80
    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWidth:I

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMaxApps:I

    iget-boolean v5, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemClear:Z

    iget-boolean v6, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPinning:Z

    .line 641
    if-eqz p1, :cond_a0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ", message: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_a2

    :cond_a0
    const-string p1, ""

    :goto_a2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "panel open: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, ", "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " px, mode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", max "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", RAM bar "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (long press "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), pinning "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 639
    const-string v0, "SlimRecents"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    return-void
.end method

.method private showMemory()V
    .registers 5

    .line 1078
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    if-nez v0, :cond_9

    goto :goto_36

    .line 1079
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    const-string v2, "RAM: %s MB free"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "%s"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1080
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemTotal:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1081
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1082
    return-void

    .line 1078
    :cond_36
    :goto_36
    return-void
.end method

.method private startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;
    .registers 6

    .line 1221
    new-instance v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;

    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimTasks$Request;-><init>()V

    .line 1222
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_19

    :cond_12
    new-instance v1, Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    :goto_19
    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->states:Ljava/util/Map;

    .line 1223
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->blacklist:Ljava/util/Set;

    .line 1224
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimLogic;->favorites(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->favorites:Ljava/util/Set;

    .line 1225
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMaxApps:I

    iput v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->max:I

    .line 1226
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMode:I

    iput v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->mode:I

    .line 1227
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconPack:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->iconPack:Ljava/lang/String;

    .line 1228
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    iput v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->owner:I

    .line 1229
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsContext:Landroid/content/Context;

    iput-object v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->settingsContext:Landroid/content/Context;

    .line 1230
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    .line 1231
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4c

    const/4 v1, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v1, 0x0

    :goto_4d
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mCtx:Landroid/content/Context;

    .line 1232
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 1230
    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimLogic;->firstExpandedItems(ZI)I

    move-result v1

    iput v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    .line 1233
    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel$Pending;-><init>(Lcom/android/systemui/recents/slim/SlimPanel-IA;)V

    .line 1234
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->labelVersion()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/systemui/recents/slim/SlimTasks$Request;->labelVersion:J

    iput-wide v2, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->labelVersion:J

    .line 1235
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->started:J

    .line 1236
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mFavoritesValue:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->favoritesValue:Ljava/lang/String;

    .line 1237
    iget-wide v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    iput-wide v2, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->settingsVersion:J

    .line 1238
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    monitor-enter v2

    .line 1239
    :try_start_7e
    iget-wide v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemovalVersion:J

    iput-wide v3, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->removalVersion:J

    .line 1240
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_93

    new-instance v3, Ljava/util/HashSet;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRemoving:Ljava/util/Set;

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v3, v1, Lcom/android/systemui/recents/slim/SlimPanel$Pending;->removing:Ljava/util/Set;

    .line 1241
    :cond_93
    monitor-exit v2
    :try_end_94
    .catchall {:try_start_7e .. :try_end_94} :catchall_9f

    .line 1242
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLoader:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$16;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$16;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimTasks$Request;Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1272
    return-object v1

    .line 1241
    :catchall_9f
    move-exception v0

    :try_start_a0
    monitor-exit v2
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    throw v0
.end method

.method private startSplit(Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTasks$Item;)V
    .registers 9

    .line 1876
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1877
    const/4 v1, 0x0

    if-ltz v0, :cond_49

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-eq v0, v2, :cond_c

    goto :goto_49

    .line 1881
    :cond_c
    if-eqz p2, :cond_11

    iget v2, p2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    goto :goto_12

    :cond_11
    const/4 v2, -0x1

    .line 1882
    :goto_12
    iget v3, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    iget-boolean v4, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    const/4 v5, 0x1

    if-eqz p2, :cond_1f

    iget-boolean p2, p2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    if-eqz p2, :cond_1f

    move p2, v5

    goto :goto_20

    :cond_1f
    move p2, v1

    :goto_20
    invoke-static {v3, v2, v4, p2}, Lcom/android/systemui/recents/slim/SlimLogic;->splitDecision(IIZZ)I

    move-result p2

    packed-switch p2, :pswitch_data_4e

    .line 1895
    :pswitch_27
    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1896
    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {p1, v2, v0}, Lcom/android/systemui/recents/slim/SlimSystem;->split(III)Z

    move-result p1

    if-nez p1, :cond_48

    const-string p1, "Split screen is not available"

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->toast(Ljava/lang/String;)V

    goto :goto_48

    .line 1887
    :pswitch_38
    const-string p1, "App does not support split screen"

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->toast(Ljava/lang/String;)V

    .line 1888
    return-void

    .line 1884
    :pswitch_3e
    const-string p1, "Open another app to split the screen with"

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->toast(Ljava/lang/String;)V

    .line 1885
    return-void

    .line 1890
    :pswitch_44
    invoke-virtual {p0, v5}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1891
    return-void

    .line 1897
    :cond_48
    :goto_48
    return-void

    .line 1878
    :cond_49
    :goto_49
    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1879
    return-void

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_44
        :pswitch_27
        :pswitch_3e
        :pswitch_38
    .end packed-switch
.end method

.method private string(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 507
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v0, p1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object p1

    .line 508
    :catchall_d
    move-exception p1

    .line 509
    return-object v1
.end method

.method private thumbWidth()I
    .registers 3

    .line 1150
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWidth:I

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEdge:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->contentWidthPx(II)I

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->dp(F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private toast(Ljava/lang/String;)V
    .registers 4

    .line 1900
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1901
    return-void
.end method

.method private static unblurred(Landroid/view/WindowManager$LayoutParams;)V
    .registers 4

    .line 595
    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v0, v0, -0x7

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 596
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 598
    const/4 v0, 0x0

    :try_start_a
    invoke-virtual {p0, v0}, Landroid/view/WindowManager$LayoutParams;->setBlurBehindRadius(I)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    .line 601
    goto :goto_16

    .line 599
    :catchall_e
    move-exception v0

    .line 600
    const-string v1, "SlimRecents"

    const-string v2, "setBlurBehindRadius"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 602
    :goto_16
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimSystem;->noSamsungBlur(Landroid/view/WindowManager$LayoutParams;)V

    .line 603
    return-void
.end method

.method private updateEmpty()V
    .registers 6

    .line 1098
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    if-nez v0, :cond_d

    goto :goto_2e

    .line 1099
    :cond_d
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    move v0, v1

    .line 1100
    :goto_19
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mEmpty:Landroid/widget/ImageView;

    const/16 v3, 0x8

    if-eqz v0, :cond_21

    move v4, v1

    goto :goto_22

    :cond_21
    move v4, v3

    :goto_22
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1101
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mScroll:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    if-eqz v0, :cond_2a

    move v1, v3

    :cond_2a
    invoke-virtual {v2, v1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->setVisibility(I)V

    .line 1102
    return-void

    .line 1098
    :cond_2e
    :goto_2e
    return-void
.end method

.method private updateMemory()V
    .registers 4

    .line 1048
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemText:Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemBar:Landroid/widget/ProgressBar;

    if-nez v0, :cond_9

    goto :goto_1d

    .line 1049
    :cond_9
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMemFree:I

    if-ltz v0, :cond_10

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->showMemory()V

    .line 1050
    :cond_10
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 1051
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSystem:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$13;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel$13;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1075
    return-void

    .line 1048
    :cond_1d
    :goto_1d
    return-void
.end method

.method private updateMemoryLater()V
    .registers 5

    .line 1085
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mMain:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$14;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$14;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1095
    return-void
.end method

.method private watchIconTheme()V
    .registers 4

    .line 267
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    .line 268
    if-eqz v0, :cond_b

    iget-object v1, v0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->resolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    if-ne v1, v2, :cond_b

    return-void

    .line 269
    :cond_b
    if-eqz v0, :cond_1a

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLoader:Ljava/util/concurrent/ExecutorService;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/systemui/recents/slim/SlimPanel$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 270
    :cond_1a
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x0

    if-nez v0, :cond_21

    move-object v0, v1

    goto :goto_28

    :cond_21
    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    invoke-direct {v0, p0, v2}, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/ContentResolver;)V

    :goto_28
    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    .line 271
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    if-eqz v0, :cond_40

    .line 273
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetLabels(Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mLoader:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mIconTheme:Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/android/systemui/recents/slim/SlimPanel$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 276
    :cond_40
    return-void
.end method

.method private watchProfileLocks()V
    .registers 7

    .line 136
    :try_start_0
    const-string v0, "android.app.ActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 137
    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$2;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 143
    const-string v2, "registerTaskStackListener"

    const-class v3, Landroid/app/TaskStackListener;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    .line 144
    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    const-class v0, Landroid/app/KeyguardManager;

    const-string v1, "isDeviceLocked"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mDeviceLocked:Ljava/lang/reflect/Method;
    :try_end_3e
    .catchall {:try_start_0 .. :try_end_3e} :catchall_3f

    .line 148
    goto :goto_47

    .line 146
    :catchall_3f
    move-exception v0

    .line 147
    const-string v1, "SlimRecents"

    const-string v2, "Cannot monitor profile locks"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 149
    :goto_47
    return-void
.end method

.method private windowContext()Landroid/content/Context;
    .registers 4

    .line 553
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 554
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x7d8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    return-object v0

    .line 555
    :catchall_1d
    move-exception v0

    .line 556
    const-string v1, "SlimRecents"

    const-string v2, "no window context, using SystemUI\'s"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 557
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public dismissed(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 15

    .line 1715
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v5, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    .line 1716
    if-ltz v5, :cond_5f

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    if-eq v5, v0, :cond_b

    goto :goto_5f

    .line 1717
    :cond_b
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    if-eq v5, v0, :cond_15

    .line 1718
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->profileChanged()V

    .line 1719
    return-void

    .line 1721
    :cond_15
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1722
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v3, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    .line 1723
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v4, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 1724
    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimThumbs;->remove(I)V

    .line 1725
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v6

    .line 1726
    invoke-direct {p0, v6}, Lcom/android/systemui/recents/slim/SlimPanel;->forgetTasks(Ljava/util/Set;)V

    .line 1727
    iget v8, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 1728
    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mItems:Ljava/util/List;

    .line 1729
    iget-wide v10, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mListSettingsVersion:J

    .line 1730
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    if-nez v0, :cond_46

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;-><init>(Lcom/android/systemui/recents/slim/SlimPanel-IA;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    .line 1731
    :cond_46
    iget-object v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSwipes:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    .line 1732
    iget v0, v7, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->pending:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v7, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->pending:I

    .line 1733
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$22;

    move-object v2, p0

    move-object v12, p1

    invoke-direct/range {v1 .. v12}, Lcom/android/systemui/recents/slim/SlimPanel$22;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/lang/String;ILjava/util/Set;Lcom/android/systemui/recents/slim/SlimPanel$Swipes;ILjava/util/List;JLcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1759
    const/4 p1, 0x0

    invoke-direct {p0, v12, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeCard(Lcom/android/systemui/recents/slim/SlimCardView;Z)V

    .line 1760
    return-void

    .line 1716
    :cond_5f
    :goto_5f
    return-void
.end method

.method public exit()V
    .registers 2

    .line 878
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 879
    return-void
.end method

.method public expandChanged(Lcom/android/systemui/recents/slim/SlimCardView;Z)V
    .registers 5

    .line 1980
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1981
    :cond_7
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    invoke-static {v1, p2}, Lcom/android/systemui/recents/slim/SlimLogic;->userToggle(IZ)I

    move-result v1

    iput v1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    .line 1983
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mStates:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    if-eqz p2, :cond_1d

    const/4 p2, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p2, 0x2

    :goto_1e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1984
    return-void
.end method

.method public fail(Ljava/lang/Throwable;)V
    .registers 2

    .line 443
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 445
    const/4 p1, 0x0

    :try_start_4
    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 448
    goto :goto_9

    .line 446
    :catchall_8
    move-exception p1

    .line 449
    :goto_9
    return-void
.end method

.method public favorite(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 5

    .line 1964
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    if-eqz v0, :cond_4f

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_4f

    .line 1966
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->readFavorites(Landroid/content/ContentResolver;I)Ljava/lang/String;

    move-result-object v0

    .line 1967
    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    .line 1968
    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->favorites(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimLogic;->toggleFavorite(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 1969
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq p1, v1, :cond_38

    return-void

    .line 1970
    :cond_38
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "recent_panel_favorites"

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_45

    .line 1971
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->refreshFavorites()Z
    :try_end_45
    .catchall {:try_start_13 .. :try_end_45} :catchall_46

    .line 1975
    :cond_45
    goto :goto_4e

    .line 1973
    :catchall_46
    move-exception p1

    .line 1974
    const-string v0, "SlimRecents"

    const-string v1, "writing recent_panel_favorites"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1976
    :goto_4e
    return-void

    .line 1964
    :cond_4f
    :goto_4f
    return-void
.end method

.method hide(Z)V
    .registers 5

    .line 704
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-nez v0, :cond_5

    return-void

    .line 705
    :cond_5
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 706
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimRecents;->showing(Z)V

    .line 709
    if-eqz p1, :cond_23

    iget-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebarAttached:Z

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-virtual {v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->hasQueued()Z

    move-result v2

    if-eqz v2, :cond_23

    move v2, v1

    goto :goto_24

    :cond_23
    move v2, v0

    .line 710
    :goto_24
    if-eqz v2, :cond_27

    move p1, v0

    .line 711
    :cond_27
    iput-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mInHide:Z

    .line 713
    if-nez p1, :cond_2f

    if-eqz v2, :cond_2e

    goto :goto_2f

    :cond_2e
    move v1, v0

    :cond_2f
    :goto_2f
    :try_start_2f
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeSidebar(ZZ)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_58

    .line 715
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mInHide:Z

    .line 716
    nop

    .line 717
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRoot:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    .line 718
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mAdded:Z

    .line 719
    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimPanel$Root;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_4a

    .line 720
    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimPanel$Root;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    goto :goto_4b

    :cond_4a
    const/4 v2, 0x0

    .line 721
    :goto_4b
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->detach()V

    .line 722
    if-eqz v0, :cond_57

    if-nez v1, :cond_53

    goto :goto_57

    .line 723
    :cond_53
    invoke-direct {p0, v0, v2, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->removeWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    .line 724
    return-void

    .line 722
    :cond_57
    :goto_57
    return-void

    .line 715
    :catchall_58
    move-exception p1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mInHide:Z

    .line 716
    throw p1
.end method

.method public info(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 7

    .line 1782
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-eqz v0, :cond_59

    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_11

    goto :goto_59

    .line 1783
    :cond_11
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 1784
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1785
    if-nez v0, :cond_1c

    return-void

    .line 1787
    :cond_1c
    :try_start_1c
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v3, "package"

    const/4 v4, 0x0

    invoke-static {v3, v0, v4}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1788
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1789
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimTasks;->launchOptions(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v2, p1, v1, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->startForUser(Landroid/content/Context;ILandroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_3e
    .catchall {:try_start_1c .. :try_end_3e} :catchall_3f

    .line 1792
    goto :goto_58

    .line 1790
    :catchall_3f
    move-exception p1

    .line 1791
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "app info "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlimRecents"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1793
    :goto_58
    return-void

    .line 1782
    :cond_59
    :goto_59
    return-void
.end method

.method public kill(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 10

    .line 1798
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1800
    :cond_7
    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1801
    if-ltz v3, :cond_29

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    if-eq v3, v0, :cond_12

    goto :goto_29

    .line 1802
    :cond_12
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v4, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 1803
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v5, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    .line 1804
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    .line 1805
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$23;

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/systemui/recents/slim/SlimPanel$23;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/lang/String;ILcom/android/systemui/recents/slim/SlimCardView;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1834
    return-void

    .line 1801
    :cond_29
    :goto_29
    return-void
.end method

.method public open(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 5

    .line 1687
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1688
    :cond_7
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1689
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 1690
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-virtual {v1}, Lcom/android/systemui/recents/slim/SlimSidebar;->cancelQueued()V

    .line 1693
    :cond_14
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1694
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$21;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel$21;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimTasks$Item;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1700
    return-void
.end method

.method open(Ljava/lang/String;)V
    .registers 3

    .line 371
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_9

    .line 372
    const/4 p1, 0x1

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimRecents;->showing(Z)V

    .line 373
    return-void

    .line 375
    :cond_9
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->show(Ljava/lang/String;)V

    .line 376
    return-void
.end method

.method public optionsShown(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 5

    .line 1989
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1990
    if-eq v1, p1, :cond_1a

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 1991
    :cond_1a
    goto :goto_8

    .line 1992
    :cond_1b
    return-void
.end method

.method public pin(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 4

    .line 1906
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1907
    :cond_7
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 1908
    if-ltz v0, :cond_38

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_12

    goto :goto_38

    .line 1912
    :cond_12
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->guardCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    .line 1914
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->cancelQueued()V

    .line 1915
    :cond_1e
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1916
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRecents:Ljava/lang/Object;

    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-static {v0, v1, p1}, Lcom/android/systemui/recents/slim/SlimSystem;->pin(Ljava/lang/Object;ILjava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_37

    const-string p1, "Screen pinning is not available"

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->toast(Ljava/lang/String;)V

    .line 1917
    :cond_37
    return-void

    .line 1909
    :cond_38
    :goto_38
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 1910
    return-void
.end method

.method preload()V
    .registers 2

    .line 1277
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_5

    return-void

    .line 1278
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->ensureContext()V

    .line 1279
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->registerOnce()V

    .line 1280
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->readSettings()V

    .line 1281
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mPreload:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1282
    return-void
.end method

.method previous()V
    .registers 6

    .line 384
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mRestricted:Z

    if-eqz v0, :cond_d

    .line 385
    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 386
    return-void

    .line 388
    :cond_d
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsUser:I

    .line 389
    if-ltz v0, :cond_48

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-eq v0, v2, :cond_18

    goto :goto_48

    .line 393
    :cond_18
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    if-eqz v2, :cond_21

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSidebar:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-virtual {v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->cancelQueued()V

    .line 394
    :cond_21
    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 395
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->hiddenApps()Ljava/util/Set;

    move-result-object v1

    .line 396
    if-eqz v1, :cond_32

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mBlacklist:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 397
    :cond_32
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mSettingsStale:Z

    .line 398
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->invalidateTaskSettings()V

    .line 400
    :cond_38
    if-nez v1, :cond_3b

    return-void

    .line 401
    :cond_3b
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mResolver:Landroid/content/ContentResolver;

    .line 402
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mActions:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/android/systemui/recents/slim/SlimPanel$7;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel$7;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/util/Set;Landroid/content/ContentResolver;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 417
    return-void

    .line 390
    :cond_48
    :goto_48
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->profileChanged()V

    .line 391
    return-void
.end method

.method public sidebarLaunched()V
    .registers 2

    .line 871
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mInHide:Z

    if-nez v0, :cond_c

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 872
    :cond_c
    return-void
.end method

.method public split(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 8

    .line 1839
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1840
    :cond_7
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v0

    .line 1841
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 1842
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Z

    .line 1843
    const/4 v4, 0x0

    :goto_18
    if-ge v4, v1, :cond_35

    .line 1844
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v5, v5, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v5, v5, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    aput v5, v2, v4

    .line 1845
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v5, v5, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v5, v5, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    aput-boolean v5, v3, v4

    .line 1843
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 1847
    :cond_35
    iget-object v0, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v2, v3, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->splitPartner([I[ZI)I

    move-result v0

    .line 1848
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    if-gez v0, :cond_43

    const/4 v0, 0x0

    goto :goto_47

    :cond_43
    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->find(I)Lcom/android/systemui/recents/slim/SlimTasks$Item;

    move-result-object v0

    :goto_47
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->startSplit(Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 1849
    return-void
.end method

.method public splitDrop(Lcom/android/systemui/recents/slim/SlimCardView;F)V
    .registers 8

    .line 1854
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1855
    :cond_7
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1856
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->cards()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/recents/slim/SlimCardView;

    .line 1857
    if-ne v2, p1, :cond_21

    goto :goto_12

    .line 1858
    :cond_21
    invoke-virtual {v2, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->getLocationOnScreen([I)V

    .line 1859
    const/4 v3, 0x1

    aget v4, v0, v3

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_40

    aget v3, v0, v3

    invoke-virtual {v2}, Lcom/android/systemui/recents/slim/SlimCardView;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gez v3, :cond_40

    .line 1860
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object p2, v2, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->startSplit(Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTasks$Item;)V

    .line 1861
    return-void

    .line 1863
    :cond_40
    goto :goto_12

    .line 1864
    :cond_41
    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->split(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 1865
    return-void
.end method

.method public wantsThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 3

    .line 1436
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->boundCard(Lcom/android/systemui/recents/slim/SlimCardView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1437
    :cond_7
    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v0

    if-nez v0, :cond_12

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mGeneration:I

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V

    .line 1438
    :cond_12
    return-void
.end method

.method warmUp()V
    .registers 6

    .line 1286
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mShowing:Z

    if-eqz v0, :cond_5

    return-void

    .line 1287
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1288
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->ensureContext()V

    .line 1289
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->registerOnce()V

    .line 1290
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->readSettings()V

    .line 1293
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    const v4, 0x186a0

    div-int/2addr v3, v4

    if-ne v2, v3, :cond_36

    .line 1294
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mApp:Landroid/content/Context;

    const-class v3, Landroid/os/UserManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserManager;

    .line 1295
    if-eqz v2, :cond_36

    invoke-virtual {v2}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v2

    if-nez v2, :cond_36

    .line 1296
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimPanel;->mWarmAfterUnlock:Z

    .line 1297
    return-void

    .line 1300
    :cond_36
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel;->startLoad()Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    .line 1301
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "warm-up: window context, settings and observers in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, task list loading"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlimRecents"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    return-void
.end method
