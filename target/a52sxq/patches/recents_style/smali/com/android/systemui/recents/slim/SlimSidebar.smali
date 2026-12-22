.class final Lcom/android/systemui/recents/slim/SlimSidebar;
.super Landroid/widget/FrameLayout;
.source "SlimSidebar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimSidebar$Host;,
        Lcom/android/systemui/recents/slim/SlimSidebar$Entry;,
        Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SlimRecents"


# instance fields
.field private final mBack:Landroid/window/OnBackInvokedCallback;

.field private mDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field private final mFling:Landroid/view/GestureDetector;

.field private final mHideLabels:Z

.field private final mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

.field private final mIconSize:I

.field private mItemHeight:I

.field private final mLabelColor:I

.field private final mOwner:I

.field private final mPadding:I

.field private mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

.field private final mScale:F

.field private mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

.field private final mTextSize:I

.field private mToast:Landroid/widget/Toast;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFling(Lcom/android/systemui/recents/slim/SlimSidebar;)Landroid/view/GestureDetector;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mFling:Landroid/view/GestureDetector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIconSize(Lcom/android/systemui/recents/slim/SlimSidebar;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmItemHeight(Lcom/android/systemui/recents/slim/SlimSidebar;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mItemHeight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mfling(Lcom/android/systemui/recents/slim/SlimSidebar;Landroid/view/View;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;Landroid/view/MotionEvent;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/recents/slim/SlimSidebar;->fling(Landroid/view/View;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlaunch(Lcom/android/systemui/recents/slim/SlimSidebar;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimSidebar;->launch(Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimSidebar$Host;IFZII)V
    .registers 9

    .line 67
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 232
    new-instance v0, Lcom/android/systemui/recents/slim/SlimSidebar$4;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimSidebar$4;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar;)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mBack:Landroid/window/OnBackInvokedCallback;

    .line 68
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    .line 69
    iput p3, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mOwner:I

    .line 70
    iput p4, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScale:F

    .line 71
    iput-boolean p5, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHideLabels:Z

    .line 72
    iput p6, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mLabelColor:I

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 75
    const/high16 p5, 0x41300000    # 11.0f

    mul-float/2addr p3, p5

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 76
    int-to-float p5, p3

    mul-float/2addr p5, p4

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    iput p5, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mTextSize:I

    .line 77
    const/high16 p5, 0x42700000    # 60.0f

    mul-float/2addr p5, p2

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    sub-int/2addr p5, p3

    int-to-float p3, p5

    mul-float/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    .line 78
    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mPadding:I

    .line 79
    invoke-virtual {p0, p7}, Lcom/android/systemui/recents/slim/SlimSidebar;->setBackgroundColor(I)V

    .line 80
    new-instance p2, Landroid/view/GestureDetector;

    new-instance p3, Lcom/android/systemui/recents/slim/SlimSidebar$1;

    invoke-direct {p3, p0}, Lcom/android/systemui/recents/slim/SlimSidebar$1;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar;)V

    invoke-direct {p2, p1, p3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mFling:Landroid/view/GestureDetector;

    .line 86
    return-void
.end method

.method private fling(Landroid/view/View;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;Landroid/view/MotionEvent;)V
    .registers 11

    .line 181
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    int-to-float v0, v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 182
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 183
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    cmpg-float p3, p3, v2

    if-gez p3, :cond_23

    neg-int p3, v0

    int-to-float p3, p3

    goto :goto_24

    :cond_23
    int-to-float p3, v0

    :goto_24
    const/4 v0, 0x3

    new-array v0, v0, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v0, v2

    const/4 v4, 0x1

    aput p3, v0, v4

    const/4 p3, 0x2

    aput v3, v0, p3

    const-string p3, "translationX"

    invoke-static {p1, p3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 184
    const-wide/16 v5, 0x12c

    invoke-virtual {v1, v5, v6}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 185
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    .line 186
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    if-ne p1, p2, :cond_47

    goto :goto_48

    :cond_47
    move v4, v2

    .line 187
    :goto_48
    if-eqz v4, :cond_4c

    const/4 p1, 0x0

    goto :goto_4d

    :cond_4c
    move-object p1, p2

    :goto_4d
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    .line 188
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    if-eqz p1, :cond_58

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    invoke-virtual {p1}, Landroid/widget/Toast;->cancel()V

    .line 189
    :cond_58
    if-eqz v4, :cond_65

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p3, "Cancelled app launch"

    invoke-static {p1, p3}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_7c

    .line 191
    :cond_65
    nop

    .line 190
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p3, "Launch %s after closing recents"

    invoke-static {p1, p3}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->label:Ljava/lang/CharSequence;

    .line 191
    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "%s"

    invoke-virtual {p1, v0, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 192
    :goto_7c
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    .line 193
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 194
    if-eqz v4, :cond_90

    const-string p1, "cancelled "

    goto :goto_92

    :cond_90
    const-string p1, "queued "

    :goto_92
    iget-object p2, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->component:Landroid/content/ComponentName;

    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "app sidebar: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SlimRecents"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    return-void
.end method

.method private launch(Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V
    .registers 7

    .line 218
    const-string v0, "SlimRecents"

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p1, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->component:Landroid/content/ComponentName;

    .line 219
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    .line 220
    const/high16 v2, 0x10200000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 222
    iget v2, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mOwner:I

    if-ltz v2, :cond_54

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mOwner:I

    if-eq v2, v3, :cond_28

    goto :goto_54

    .line 223
    :cond_28
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mOwner:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4}, Lcom/android/systemui/recents/slim/SlimTasks;->startForUser(Landroid/content/Context;ILandroid/content/Intent;Landroid/os/Bundle;)V

    .line 224
    iget-object v1, p1, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->component:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app sidebar: started "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    invoke-interface {v1}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->sidebarLaunched()V
    :try_end_53
    .catchall {:try_start_2 .. :try_end_53} :catchall_55

    .line 228
    goto :goto_72

    .line 222
    :cond_54
    :goto_54
    return-void

    .line 226
    :catchall_55
    move-exception v1

    .line 227
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->component:Landroid/content/ComponentName;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app sidebar: could not start "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    :goto_72
    return-void
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/recents/slim/SlimIcons;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/android/systemui/recents/slim/SlimIcons;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 97
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarContent(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 99
    const/16 v3, 0x2f

    :try_start_1f
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_2b

    invoke-static {v2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    goto :goto_2c

    :cond_2b
    move-object v3, v4

    .line 100
    :goto_2c
    if-nez v3, :cond_3a

    .line 101
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 102
    if-eqz v3, :cond_39

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    goto :goto_3a

    :cond_39
    move-object v3, v4

    .line 104
    :cond_3a
    :goto_3a
    if-nez v3, :cond_3d

    goto :goto_11

    .line 105
    :cond_3d
    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    .line 106
    new-instance v6, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    invoke-direct {v6, v4}, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar-IA;)V

    .line 107
    iput-object v3, v6, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->component:Landroid/content/ComponentName;

    .line 108
    invoke-virtual {v5, v1}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    iput-object v4, v6, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->label:Ljava/lang/CharSequence;

    .line 109
    invoke-virtual {v5, v1}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 110
    if-eqz p2, :cond_59

    invoke-virtual {p2, p0, v3, v4}, Lcom/android/systemui/recents/slim/SlimIcons;->icon(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    :cond_59
    iput-object v4, v6, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->icon:Landroid/graphics/drawable/Drawable;

    .line 111
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5e
    .catchall {:try_start_1f .. :try_end_5e} :catchall_5f

    .line 114
    goto :goto_7e

    .line 112
    :catchall_5f
    move-exception v3

    .line 113
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "app sidebar: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " is gone"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "SlimRecents"

    invoke-static {v4, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 115
    :goto_7e
    goto :goto_11

    .line 116
    :cond_7f
    return-object v0
.end method

.method static widthPx(FF)I
    .registers 2

    .line 90
    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarWidthPx(FF)I

    move-result p0

    return p0
.end method


# virtual methods
.method cancelQueued()V
    .registers 2

    .line 212
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    .line 213
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 214
    :cond_c
    return-void
.end method

.method public dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z
    .registers 4

    .line 271
    :try_start_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_12

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    invoke-interface {v0}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->exit()V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 274
    :cond_12
    goto :goto_19

    .line 272
    :catchall_13
    move-exception v0

    .line 273
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHost:Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    invoke-interface {v1, v0}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->fail(Ljava/lang/Throwable;)V

    .line 275
    :goto_19
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method hasQueued()Z
    .registers 2

    .line 199
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method launchQueued()V
    .registers 2

    .line 204
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    if-nez v0, :cond_5

    return-void

    .line 205
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mQueued:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    .line 206
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->cancelQueued()V

    .line 207
    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->launch(Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V

    .line 208
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 246
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 248
    :try_start_3
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 249
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_15

    .line 250
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mBack:Landroid/window/OnBackInvokedCallback;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_16

    .line 254
    :cond_15
    goto :goto_1e

    .line 252
    :catchall_16
    move-exception v0

    .line 253
    const-string v1, "SlimRecents"

    const-string v2, "sidebar back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    :goto_1e
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .line 260
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mBack:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 263
    :cond_b
    goto :goto_14

    .line 261
    :catchall_c
    move-exception v0

    .line 262
    const-string v1, "SlimRecents"

    const-string v2, "sidebar back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 264
    :goto_14
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 265
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 266
    return-void
.end method

.method setEntries(Ljava/util/List;I)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->removeAllViews()V

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mPadding:I

    const/4 v5, 0x2

    mul-int/2addr v4, v5

    add-int/2addr v3, v4

    iget-boolean v4, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHideLabels:Z

    const/4 v6, 0x0

    if-eqz v4, :cond_23

    move v4, v6

    goto :goto_26

    :cond_23
    iget v4, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mTextSize:I

    mul-int/2addr v4, v5

    :goto_26
    add-int/2addr v3, v4

    .line 125
    invoke-static {p2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarItemHeight(II)I

    move-result p2

    iput p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mItemHeight:I

    .line 126
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_bc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 127
    check-cast p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    .line 128
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v4, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 129
    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v7, :cond_73

    .line 130
    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    if-eqz v7, :cond_61

    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    goto :goto_63

    :cond_61
    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->icon:Landroid/graphics/drawable/Drawable;

    .line 131
    :goto_63
    new-instance v8, Landroid/graphics/Rect;

    iget v9, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    iget v10, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mIconSize:I

    invoke-direct {v8, v6, v6, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 132
    const/4 v8, 0x0

    invoke-virtual {v4, v8, v7, v8, v8}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 134
    :cond_73
    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->label:Ljava/lang/CharSequence;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 136
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 137
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    iget-boolean v7, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mHideLabels:Z

    if-eqz v7, :cond_89

    const/4 v7, 0x0

    goto :goto_8c

    :cond_89
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mTextSize:I

    int-to-float v7, v7

    :goto_8c
    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 139
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mLabelColor:I

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    iget v7, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mPadding:I

    iget v8, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mPadding:I

    invoke-virtual {v4, v6, v7, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    iget-object v7, p2, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;->label:Ljava/lang/CharSequence;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 142
    new-instance v7, Lcom/android/systemui/recents/slim/SlimSidebar$2;

    invoke-direct {v7, p0, p2}, Lcom/android/systemui/recents/slim/SlimSidebar$2;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    new-instance v7, Lcom/android/systemui/recents/slim/SlimSidebar$3;

    invoke-direct {v7, p0, p2}, Lcom/android/systemui/recents/slim/SlimSidebar$3;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 168
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget v7, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mItemHeight:I

    invoke-direct {p2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    goto/16 :goto_31

    .line 170
    :cond_bc
    new-instance p1, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimSidebar;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;-><init>(Lcom/android/systemui/recents/slim/SlimSidebar;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    .line 171
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-virtual {p1, v5}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->setOverScrollMode(I)V

    .line 172
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-virtual {p1, v6}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 173
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {p2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar;->mScroll:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimSidebar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    return-void
.end method
