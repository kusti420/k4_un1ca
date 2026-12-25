.class public final Lorg/ichthys/abyss/EnterCountdownActivity;
.super Landroid/app/Activity;


# static fields
.field private static final COUNTDOWN_MS:J = 0xbb8L

.field private static final IN_FLIGHT_POLL_MS:J = 0x1f4L

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# instance fields
.field private final mAwait:Ljava/lang/Runnable;

.field private mButton:Landroid/widget/Button;

.field private mCount:Landroid/widget/TextView;

.field private mDeadline:J

.field private mGoing:Z

.field private final mHandler:Landroid/os/Handler;

.field private mHint:Landroid/widget/TextView;

.field private mNote:Landroid/widget/TextView;

.field private mShown:I

.field private final mTick:Ljava/lang/Runnable;

.field private mTitle:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$16MVvPmGVWFE8YkjDke5y7BWymE(Lorg/ichthys/abyss/EnterCountdownActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->lambda$onCreate$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$31k6qItPM7uZkowV45c2jQEUIGk(Lorg/ichthys/abyss/EnterCountdownActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->await()V

    return-void
.end method

.method public static synthetic $r8$lambda$9esclxnLzuMtGosbicELHzLTwUg(Lorg/ichthys/abyss/EnterCountdownActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->lambda$go$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PJt2I3lEcIfEOeSIQVCXEit_OIU(Lorg/ichthys/abyss/EnterCountdownActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->lambda$buildUi$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_hwHAFh01L8GEvF5iNqWBMpRAMk(Lorg/ichthys/abyss/EnterCountdownActivity;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->lambda$go$0(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w1vPL71nX7YnfGZkPdoUu5SngTk(Lorg/ichthys/abyss/EnterCountdownActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->tick()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    const/4 v0, -0x1

    iput v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mShown:I

    new-instance v0, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTick:Ljava/lang/Runnable;

    new-instance v0, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mAwait:Ljava/lang/Runnable;

    return-void
.end method

.method private await()V
    .registers 4

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_27

    :cond_7
    invoke-static {}, Lorg/ichthys/abyss/Enter;->inFlight()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mAwait:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_17
    invoke-static {}, Lorg/ichthys/abyss/Enter;->ready()Z

    move-result v0

    if-eqz v0, :cond_27

    const v0, 0x7f040051

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    :cond_27
    :goto_27
    return-void
.end method

.method private buildUi()V
    .registers 12

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f010002

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v3, 0x7f040000

    const/16 v4, 0x258

    const-string v6, "ichthys_theme_font_display"

    invoke-static {p0, v6, v3, v4}, Lorg/ichthys/abyss/EnterCountdownActivity;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v3

    const/16 v4, 0x190

    const-string v6, "ichthys_theme_font_text"

    const v7, 0x7f040001

    invoke-static {p0, v6, v7, v4}, Lorg/ichthys/abyss/EnterCountdownActivity;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v4

    const/16 v8, 0x1f4

    invoke-static {p0, v6, v7, v8}, Lorg/ichthys/abyss/EnterCountdownActivity;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v6

    const v7, 0x7f040047

    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x42080000    # 34.0f

    const v9, 0x7f010008

    invoke-direct {p0, v7, v8, v9, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    iget-object v7, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTitle:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lorg/ichthys/abyss/EnterCountdownActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v7, 0x42800000    # 64.0f

    const/high16 v8, 0x7f010000

    const-string v10, ""

    invoke-direct {p0, v10, v7, v8, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f040043

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v1, v3, v9, v6}, Lorg/ichthys/abyss/EnterCountdownActivity;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHint:Landroid/widget/TextView;

    const/16 v7, 0x1c

    invoke-direct {p0, v7}, Lorg/ichthys/abyss/EnterCountdownActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f040046

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v7, 0x41700000    # 15.0f

    const v8, 0x7f010004

    invoke-direct {p0, v1, v7, v8, v4}, Lorg/ichthys/abyss/EnterCountdownActivity;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mNote:Landroid/widget/TextView;

    const/4 v4, 0x0

    const v7, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v4, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mNote:Landroid/widget/TextView;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lorg/ichthys/abyss/EnterCountdownActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/Button;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4, v5, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    const v4, 0x7f040042

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v3}, Landroid/widget/Button;->setTextSize(IF)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {v1, v6}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {p0, v9}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setGravity(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->outline()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    new-instance v3, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lorg/ichthys/abyss/EnterCountdownActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v3, -0x1

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget-object v4, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x10

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private cancel(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "power menu: Abyss countdown cancelled ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AbyssEntry"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    iget-object p1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->finish()V

    return-void
.end method

.method private counting()Z
    .registers 5

    iget-wide v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_e

    iget-boolean p0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private dp(F)I
    .registers 2

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    :try_start_e
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    const/4 p1, 0x0

    :cond_14
    :goto_14
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_1e

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_22

    :cond_1e
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_22
    invoke-static {p0, p3, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method private fail(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mAwait:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTitle:Landroid/widget/TextView;

    const v2, 0x7f040047

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHint:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mNote:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mNote:Landroid/widget/TextView;

    const v1, 0x7f01000a

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mNote:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    const v1, 0x7f040044

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    iget-object p0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private go()V
    .registers 4

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->showGoing()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;Landroid/content/Context;)V

    const-string p0, "AbyssEnter"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private synthetic lambda$buildUi$0(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result p1

    if-eqz p1, :cond_c

    const-string p1, "button"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    return-void

    :cond_c
    iget-boolean p1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    if-nez p1, :cond_13

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->finish()V

    :cond_13
    return-void
.end method

.method private synthetic lambda$go$0(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lorg/ichthys/abyss/Enter;->request(Landroid/content/Context;)I

    move-result p1

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$go$1(I)V
    .registers 3

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->result(I)V

    return-void
.end method

.method private synthetic lambda$onCreate$0()V
    .registers 2

    iget-boolean v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    if-nez v0, :cond_9

    const-string v0, "back"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private outline()Landroid/graphics/drawable/Drawable;
    .registers 5

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p0, v2}, Lorg/ichthys/abyss/EnterCountdownActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v3, 0x7f010006

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v0, -0x1

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v0, 0x7f010008

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x1f000000

    or-int/2addr p0, v0

    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-direct {v0, p0, v1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private result(I)V
    .registers 3

    if-eqz p1, :cond_21

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x4

    if-eq p1, v0, :cond_16

    const p1, 0x7f040051

    :goto_e
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    return-void

    :cond_16
    const p1, 0x7f040053

    goto :goto_e

    :cond_1a
    const p1, 0x7f0400b2

    goto :goto_e

    :cond_1e
    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->await()V

    :cond_21
    return-void
.end method

.method private showGoing()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTitle:Landroid/widget/TextView;

    const v1, 0x7f040052

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mButton:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .registers 6

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/EnterCountdownActivity;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private tick()V
    .registers 11

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-wide v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_18

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->go()V

    return-void

    :cond_18
    const-wide/16 v4, 0x3e7

    add-long/2addr v4, v0

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v4, v4

    iget v5, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mShown:I

    if-eq v4, v5, :cond_4d

    iput v4, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mShown:I

    iget-object v5, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const v9, 0x7f040045

    invoke-virtual {p0, v9, v8}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mCount:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const v8, 0x7f040041

    invoke-virtual {p0, v8, v4}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_4d
    rem-long/2addr v0, v6

    iget-object v4, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mTick:Ljava/lang/Runnable;

    cmp-long v2, v0, v2

    if-nez v2, :cond_57

    goto :goto_58

    :cond_57
    move-wide v6, v0

    :goto_58
    invoke-virtual {v4, p0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 5

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_27

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, Landroid/view/KeyEvent;->keyCodeToString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "key "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    :cond_26
    return v1

    :cond_27
    iget-boolean v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    if-eqz v0, :cond_2c

    return v1

    :cond_2c
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_12

    const-string p1, "tap"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    :cond_12
    return v1

    :cond_13
    iget-boolean v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mGoing:Z

    if-eqz v0, :cond_18

    return v1

    :cond_18
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->buildUi()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EnterCountdownActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/EnterCountdownActivity;)V

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lorg/ichthys/abyss/Enter;->inFlight()Z

    move-result v0

    const-string v1, "AbyssEntry"

    if-eqz v0, :cond_34

    const-string p1, "power menu: Abyss is already being entered"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->showGoing()V

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->await()V

    return-void

    :cond_34
    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_45

    const p1, 0x7f0400b2

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    return-void

    :cond_45
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_56

    const p1, 0x7f0400b1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    return-void

    :cond_56
    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6d

    const v0, 0x7f04002c

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    return-void

    :cond_6d
    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->inCall(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_83

    const-string p1, "power menu: not entering Abyss during a call"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f040053

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EnterCountdownActivity;->fail(Ljava/lang/String;)V

    return-void

    :cond_83
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mDeadline:J

    const-string p1, "power menu: entering Abyss in 3000 ms unless cancelled"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->tick()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/EnterCountdownActivity;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "paused"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    :cond_e
    return-void
.end method

.method protected onStop()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    invoke-direct {p0}, Lorg/ichthys/abyss/EnterCountdownActivity;->counting()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "stopped"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EnterCountdownActivity;->cancel(Ljava/lang/String;)V

    :cond_e
    return-void
.end method
