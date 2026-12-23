.class public final Lorg/ichthys/abyss/EntryActivity;
.super Landroid/app/Activity;


# static fields
.field private static final IN_FLIGHT_POLL_MS:J = 0x1f4L

.field static final PROP_REQUEST:Ljava/lang/String; = "sys.abyss.request"

.field static final PROP_STATE:Ljava/lang/String; = "sys.abyss.state"

.field private static final STATE_OFF:Ljava/lang/String; = "off"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mBattery:Landroid/widget/TextView;

.field private final mDeviceCallback:Landroid/media/AudioDeviceCallback;

.field private mEnter:Landroid/widget/Button;

.field private mEntering:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mInFlightPoll:Ljava/lang/Runnable;

.field private mMusicOnly:Landroid/widget/TextView;

.field private mOff:Z

.field private mOtherUser:Z

.field private mOutput:Landroid/widget/TextView;

.field private mPage:Lorg/ichthys/abyss/Page;

.field private mPlays:Landroid/widget/TextView;

.field private mStatus:Landroid/widget/TextView;

.field private mWelcomeCard:Landroid/view/View;

.field private mWelcomeCol:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$117GVGXYmlydk62GvjrSnt2XQZg(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshEnter()V

    return-void
.end method

.method public static synthetic $r8$lambda$GJKpEj23M_ietuBkYype1vCX7wQ(Lorg/ichthys/abyss/EntryActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->lambda$buildEnter$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LxGouZD2ZCREqeAIxxry9ZTu0TI(Lorg/ichthys/abyss/EntryActivity;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->lambda$enter$0(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TdjilCi1m7-AzVyI_hkRPM_qoTc(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshState()V

    return-void
.end method

.method public static synthetic $r8$lambda$VHe5Cj3U22QCeNmsXGFckDlm-GY(Lorg/ichthys/abyss/EntryActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->lambda$buildEnter$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WXLoK6riTpCd7fwg7HirMKIFKEg(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->lambda$onCreate$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$Zijw7WpuKlDraBVYsnMB0zKLugQ(Lorg/ichthys/abyss/EntryActivity;JLandroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/EntryActivity;->lambda$refreshWelcome$0(JLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vxEWe5tHhc-qMab5N72bbpu6SzU(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshWelcome()V

    return-void
.end method

.method public static synthetic $r8$lambda$zVoY2uqhxOfjuBZqRBrIanXwGaQ(Lorg/ichthys/abyss/EntryActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->lambda$enter$1(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshState(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshState()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lorg/ichthys/abyss/EntryActivity$1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EntryActivity$1;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mDeviceCallback:Landroid/media/AudioDeviceCallback;

    new-instance v0, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    iput-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mInFlightPoll:Ljava/lang/Runnable;

    return-void
.end method

.method private buildEnter(Lorg/ichthys/abyss/Page$Group;)V
    .registers 12

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x7f0400da

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lorg/ichthys/abyss/EntryActivity;->stateLine(Landroid/widget/LinearLayout;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPlays:Landroid/widget/TextView;

    const v2, 0x7f0400d7

    const/16 v4, 0x8

    invoke-direct {p0, v0, v2, v4}, Lorg/ichthys/abyss/EntryActivity;->stateLine(Landroid/widget/LinearLayout;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mOutput:Landroid/widget/TextView;

    const v2, 0x7f0400d4

    invoke-direct {p0, v0, v2, v4}, Lorg/ichthys/abyss/EntryActivity;->stateLine(Landroid/widget/LinearLayout;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mBattery:Landroid/widget/TextView;

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v5

    const-string v6, ""

    const/high16 v7, 0x41700000    # 15.0f

    const v8, 0x7f01000a

    invoke-virtual {v2, v6, v7, v8, v5}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    iget-object v5, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v6, 0xc

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/Button;

    const/4 v5, 0x0

    invoke-direct {v2, p0, v5, v3, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    const v5, 0x7f04004e

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v5}, Landroid/widget/Button;->setTextSize(IF)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    iget-object v5, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v5, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setGravity(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    iget-object v7, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v9, 0x42600000    # 56.0f

    invoke-virtual {v7, v9}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    iget-object v7, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v7}, Lorg/ichthys/abyss/Page;->primaryDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    new-instance v7, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    iget-object v7, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v7, 0x7f040050

    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v9, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v9, v3}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v2, v7, v9, v8, v3}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mMusicOnly:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mMusicOnly:Landroid/widget/TextView;

    iget-object v3, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v3, 0x7f040051

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v3, 0x7f04004f

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v4, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v4

    const/high16 v7, 0x7f010000

    invoke-virtual {v2, v3, v9, v7, v4}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EntryActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x101030e

    invoke-virtual {v4, v5, v3, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v1, v3, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    new-instance v1, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v1, v6}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v0, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buildWelcome()V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/Page;->group(Ljava/lang/CharSequence;)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    iget-object v1, v0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCard:Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v1, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    return-void
.end method

.method private enter()V
    .registers 4

    iget-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEntering:Z

    if-nez v0, :cond_46

    invoke-static {}, Lorg/ichthys/abyss/Enter;->inFlight()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_46

    const-string v0, "sys.abyss.state"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_46

    :cond_21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEntering:Z

    const/4 v0, 0x0

    const v1, 0x7f040053

    invoke-direct {p0, v0, v1}, Lorg/ichthys/abyss/EntryActivity;->setButton(ZI)V

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/EntryActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda8;-><init>(Lorg/ichthys/abyss/EntryActivity;Landroid/content/Context;)V

    const-string p0, "AbyssEnter"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_46
    :goto_46
    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshEnter()V

    return-void
.end method

.method private synthetic lambda$buildEnter$0(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->enter()V

    return-void
.end method

.method private synthetic lambda$buildEnter$1(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const-string v0, "before"

    invoke-static {p0, v0}, Lorg/ichthys/abyss/SectionActivity;->intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$enter$0(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lorg/ichthys/abyss/Enter;->request(Landroid/content/Context;)I

    move-result p1

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/EntryActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$enter$1(I)V
    .registers 3

    invoke-virtual {p0}, Lorg/ichthys/abyss/EntryActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_22

    :cond_7
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEntering:Z

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshEnter()V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1b

    const p1, 0x7f040052

    :goto_13
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->showStatus(Ljava/lang/String;)V

    return-void

    :cond_1b
    const/4 v0, 0x4

    if-ne p1, v0, :cond_22

    const p1, 0x7f040054

    goto :goto_13

    :cond_22
    :goto_22
    return-void
.end method

.method private synthetic lambda$onCreate$0()V
    .registers 4

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.Settings$ExtendedSettingsActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$refreshWelcome$0(JLandroid/view/View;)V
    .registers 5

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->welcomePrefs()Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "seen_start_ms"

    invoke-interface {p3, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshWelcome()V

    return-void
.end method

.method private static readCard(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ichthys/abyss/WelcomeBack$Card;
    .registers 4

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    return-object v0

    :cond_4
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_9
    invoke-static {p2}, Lorg/ichthys/abyss/BatterySession;->hasLedger(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2a

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    invoke-static {p2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    move-object p0, v0

    :goto_2b
    invoke-static {p1}, Lorg/ichthys/abyss/EntryActivity;->readSmall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lorg/ichthys/abyss/WelcomeBack;->newest(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ichthys/abyss/WelcomeBack$Card;

    move-result-object p0
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_34} :catch_35
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_34} :catch_35

    return-object p0

    :catch_35
    return-object v0
.end method

.method private static readSmall(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_28

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x200000

    cmp-long p0, v2, v4

    if-lez p0, :cond_18

    goto :goto_28

    :cond_18
    :try_start_18
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_27} :catch_28
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    :cond_28
    :goto_28
    return-object v1
.end method

.method private refreshEnter()V
    .registers 6

    iget-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEntering:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mInFlightPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string v0, "sys.abyss.state"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v1

    const v2, 0x7f04004e

    const/4 v3, 0x0

    if-nez v1, :cond_2c

    const v0, 0x7f0400b3

    :goto_21
    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_25
    invoke-direct {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->showStatus(Ljava/lang/String;)V

    invoke-direct {p0, v3, v2}, Lorg/ichthys/abyss/EntryActivity;->setButton(ZI)V

    goto :goto_70

    :cond_2c
    invoke-static {}, Lorg/ichthys/abyss/Enter;->inFlight()Z

    move-result v1

    const/16 v4, 0x8

    if-eqz v1, :cond_49

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x7f040053

    invoke-direct {p0, v3, v0}, Lorg/ichthys/abyss/EntryActivity;->setButton(ZI)V

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mInFlightPoll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_70

    :cond_49
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_53

    const v0, 0x7f0400b2

    goto :goto_21

    :cond_53
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    const v1, 0x7f04002c

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    :cond_67
    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v0, 0x1

    invoke-direct {p0, v0, v2}, Lorg/ichthys/abyss/EntryActivity;->setButton(ZI)V

    :goto_70
    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshState()V

    return-void
.end method

.method private refreshState()V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mPlays:Landroid/widget/TextView;

    invoke-static {p0}, Lorg/ichthys/abyss/Status;->plays(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {p0, v0}, Lorg/ichthys/abyss/Status;->output(Landroid/content/Context;Landroid/media/AudioManager;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mOutput:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    move-object v2, v0

    goto :goto_1c

    :cond_15
    const v2, 0x7f0400d8

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1c
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mOutput:Landroid/widget/TextView;

    if-eqz v0, :cond_27

    const v0, 0x7f010008

    goto :goto_2a

    :cond_27
    const v0, 0x7f01000a

    :goto_2a
    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mBattery:Landroid/widget/TextView;

    invoke-static {p0}, Lorg/ichthys/abyss/Status;->battery(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private refreshWelcome()V
    .registers 19

    move-object/from16 v0, p0

    const-string v1, "sys.abyss.state"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_1c

    const-string v3, "off"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    move v1, v4

    goto :goto_1d

    :cond_1c
    move v1, v5

    :goto_1d
    const-string v3, "/data/misc/abyss/out/energy.jsonl"

    const-string v6, "/data/misc/abyss/out/energy_live.json"

    invoke-static {v3, v6, v1}, Lorg/ichthys/abyss/EntryActivity;->readCard(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ichthys/abyss/WelcomeBack$Card;

    move-result-object v3

    const-string v6, "/data/misc/abyss/out/safe.json"

    invoke-static {v6}, Lorg/ichthys/abyss/EntryActivity;->readSmall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v1}, Lorg/ichthys/abyss/WelcomeBack;->musicOnlyNext(Ljava/lang/String;Z)Z

    move-result v6

    iget-object v7, v0, Lorg/ichthys/abyss/EntryActivity;->mMusicOnly:Landroid/widget/TextView;

    const/16 v8, 0x8

    if-eqz v7, :cond_3d

    if-eqz v6, :cond_39

    move v9, v5

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3d
    invoke-direct {v0}, Lorg/ichthys/abyss/EntryActivity;->welcomePrefs()Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v9, "seen_start_ms"

    const-wide/16 v10, 0x0

    invoke-interface {v7, v9, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    iget-object v7, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz v3, :cond_338

    if-nez v1, :cond_338

    iget-wide v14, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    cmp-long v1, v14, v10

    if-lez v1, :cond_338

    iget-wide v14, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    cmp-long v1, v14, v12

    if-nez v1, :cond_60

    goto/16 :goto_338

    :cond_60
    iget-object v1, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCard:Landroid/view/View;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v7

    iget-object v9, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v9, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v9

    iget-object v13, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v13, v8}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v8

    iget-object v13, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v13, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v12

    invoke-virtual {v1, v7, v9, v8, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, 0x7f0400fd

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v7, 0x7f010008

    invoke-direct {v0, v1, v7, v4, v5}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    iget-wide v8, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    cmp-long v1, v8, v10

    const/4 v8, 0x4

    const v9, 0x7f010004

    if-lez v1, :cond_c3

    iget-wide v12, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->endMs:J

    cmp-long v1, v12, v10

    if-lez v1, :cond_c3

    iget-wide v10, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    invoke-direct {v0, v10, v11}, Lorg/ichthys/abyss/EntryActivity;->time(J)Ljava/lang/String;

    move-result-object v1

    iget-wide v10, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->endMs:J

    invoke-direct {v0, v10, v11}, Lorg/ichthys/abyss/EntryActivity;->time(J)Ljava/lang/String;

    move-result-object v10

    iget-wide v11, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->durationMs:J

    invoke-static {v0, v11, v12}, Lorg/ichthys/abyss/WelcomeBack;->duration(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v1, v10, v11}, [Ljava/lang/Object;

    move-result-object v1

    const v10, 0x7f0400fe

    invoke-virtual {v0, v10, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v9, v5, v8}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    :cond_c3
    iget-boolean v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->crashed:Z

    const v10, 0x7f01000a

    const/16 v11, 0xa

    if-eqz v1, :cond_d6

    const v1, 0x7f0400eb

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v10, v5, v11}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    :cond_d6
    new-instance v1, Ljava/io/File;

    const-string v12, "/data/misc/abyss/last_leave"

    invoke-direct {v1, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v12}, Lorg/ichthys/abyss/EntryActivity;->readSmall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lorg/ichthys/abyss/WelcomeBack;->leaveWhy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    const/4 v15, 0x6

    if-nez v13, :cond_1c6

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v16

    iget-wide v7, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    cmp-long v7, v16, v7

    if-ltz v7, :cond_1c6

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v8, -0x1

    sparse-switch v7, :sswitch_data_33e

    goto :goto_14e

    :sswitch_102
    const-string v7, "guard-hangup"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10b

    goto :goto_14e

    :cond_10b
    move v8, v15

    goto :goto_14e

    :sswitch_10d
    const-string v7, "audio-hal"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_116

    goto :goto_14e

    :cond_116
    const/4 v8, 0x5

    goto :goto_14e

    :sswitch_118
    const-string v7, "panic"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_121

    goto :goto_14e

    :cond_121
    const/4 v8, 0x4

    goto :goto_14e

    :sswitch_123
    const-string v7, "error"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_12c

    goto :goto_14e

    :cond_12c
    const/4 v8, 0x3

    goto :goto_14e

    :sswitch_12e
    const-string v7, "user"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_137

    goto :goto_14e

    :cond_137
    const/4 v8, 0x2

    goto :goto_14e

    :sswitch_139
    const-string v7, "abyssd-stopped"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_142

    goto :goto_14e

    :cond_142
    move v8, v4

    goto :goto_14e

    :sswitch_144
    const-string v7, "guard-hold"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14d

    goto :goto_14e

    :cond_14d
    move v8, v5

    :goto_14e
    packed-switch v8, :pswitch_data_35c

    const v7, 0x7f0400f2

    goto :goto_16c

    :pswitch_155
    const v7, 0x7f0400f0

    goto :goto_16c

    :pswitch_159
    const v7, 0x7f0400ed

    goto :goto_16c

    :pswitch_15d
    const v7, 0x7f0400ef

    goto :goto_16c

    :pswitch_161
    const v7, 0x7f0400f3

    goto :goto_16c

    :pswitch_165
    const v7, 0x7f0400ee

    goto :goto_16c

    :pswitch_169
    const v7, 0x7f0400f1

    :goto_16c
    invoke-static {v12}, Lorg/ichthys/abyss/WelcomeBack;->unexpected(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-direct {v0, v13, v14}, Lorg/ichthys/abyss/EntryActivity;->time(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v7}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v1, v7}, [Ljava/lang/Object;

    move-result-object v1

    const v7, 0x7f0400ec

    invoke-virtual {v0, v7, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v8, :cond_18b

    move v13, v10

    goto :goto_18e

    :cond_18b
    const v13, 0x7f010008

    :goto_18e
    invoke-direct {v0, v1, v13, v5, v11}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    if-eqz v8, :cond_19d

    const-string v1, "/data/misc/abyss/out/session.log"

    invoke-static {v1}, Lorg/ichthys/abyss/EntryActivity;->readSmall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v15}, Lorg/ichthys/abyss/WelcomeBack;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_19d
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c6

    const v1, 0x7f0400f6

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v9, v5, v15}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    iget-object v1, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v7, 0x41300000    # 11.0f

    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2, v7, v9, v8}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    iget-object v2, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v12, 0x2

    invoke-virtual {v7, v12}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1c6
    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelStart:Ljava/lang/Integer;

    if-eqz v1, :cond_233

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelEnd:Ljava/lang/Integer;

    if-eqz v1, :cond_233

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    if-eqz v1, :cond_1f0

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelStart:Ljava/lang/Integer;

    iget-object v2, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelEnd:Ljava/lang/Integer;

    iget-object v7, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v1, v2, v7}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f0400e7

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1ff

    :cond_1f0
    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelStart:Ljava/lang/Integer;

    iget-object v2, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->levelEnd:Ljava/lang/Integer;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f0400e8

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_1ff
    iget-wide v7, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->chargingMs:J

    const-wide/32 v13, 0xea60

    cmp-long v2, v7, v13

    if-ltz v2, :cond_22d

    iget-wide v7, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->chargingMs:J

    invoke-static {v0, v7, v8}, Lorg/ichthys/abyss/WelcomeBack;->duration(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v7, 0x7f0400ea

    invoke-virtual {v0, v7, v2}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_22d
    const v13, 0x7f010008

    invoke-direct {v0, v1, v13, v5, v11}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    :cond_233
    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estHours:Ljava/lang/Double;

    const/high16 v2, 0x7f010000

    if-eqz v1, :cond_2cc

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estLo:Ljava/lang/Double;

    if-eqz v1, :cond_2cc

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estHi:Ljava/lang/Double;

    if-eqz v1, :cond_2cc

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/WelcomeBack;->modeLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v7, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estHours:Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    invoke-static {v0, v7, v8}, Lorg/ichthys/abyss/WelcomeBack;->hours(Landroid/content/Context;D)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estLo:Ljava/lang/Double;

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    invoke-static {v0, v12, v13}, Lorg/ichthys/abyss/WelcomeBack;->hours(Landroid/content/Context;D)Ljava/lang/String;

    move-result-object v8

    iget-object v12, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->estHi:Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    invoke-static {v0, v12, v13}, Lorg/ichthys/abyss/WelcomeBack;->hours(Landroid/content/Context;D)Ljava/lang/String;

    move-result-object v12

    if-eqz v1, :cond_273

    const v13, 0x7f0400f5

    filled-new-array {v7, v8, v12, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v13, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_27e

    :cond_273
    const v1, 0x7f0400f4

    filled-new-array {v7, v8, v12}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v1, v7}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_27e
    const v13, 0x7f010008

    invoke-direct {v0, v1, v13, v5, v15}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    invoke-static {v3}, Lorg/ichthys/abyss/WelcomeBack;->inside(Lorg/ichthys/abyss/WelcomeBack$Card;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_2a0

    iget-object v1, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->noPace:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    sget-object v7, Lorg/ichthys/abyss/WelcomeBack$NoPace;->MIXED:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    if-ne v1, v7, :cond_294

    const v1, 0x7f0400fa

    goto :goto_297

    :cond_294
    const v1, 0x7f0400fb

    :goto_297
    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x2

    invoke-direct {v0, v1, v9, v5, v12}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    goto :goto_2cc

    :cond_2a0
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_2aa

    const v7, 0x7f0400f9

    goto :goto_2ad

    :cond_2aa
    const v7, 0x7f0400fc

    :goto_2ad
    iget-object v8, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->paceHours:Ljava/lang/Double;

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    invoke-static {v0, v13, v14}, Lorg/ichthys/abyss/WelcomeBack;->hours(Landroid/content/Context;D)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lorg/ichthys/abyss/EntryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2c7

    move v1, v2

    goto :goto_2c8

    :cond_2c7
    move v1, v10

    :goto_2c8
    const/4 v12, 0x2

    invoke-direct {v0, v7, v1, v5, v12}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    :cond_2cc
    :goto_2cc
    const v1, 0x7f0400e9

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v9, v5, v11}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    if-eqz v6, :cond_2e2

    const v1, 0x7f0400f7

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v10, v5, v11}, Lorg/ichthys/abyss/EntryActivity;->welcomeLine(Ljava/lang/CharSequence;IZI)V

    :cond_2e2
    iget-object v1, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v5, 0x7f0400f8

    invoke-virtual {v0, v5}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v6, v4}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v6

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v1, v5, v7, v2, v6}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x800015

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-virtual {v2, v5}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setFocusable(Z)V

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v0}, Lorg/ichthys/abyss/EntryActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    const v6, 0x101030e

    invoke-virtual {v5, v6, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-wide v2, v3, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    new-instance v4, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, v0, v2, v3}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/EntryActivity;J)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    iget-object v0, v0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v0, v15}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_338
    :goto_338
    iget-object v0, v0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCard:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    return-void

    :sswitch_data_33e
    .sparse-switch
        -0x5b04a919 -> :sswitch_144
        -0x1d1d0474 -> :sswitch_139
        0x36ebcb -> :sswitch_12e
        0x5c4d208 -> :sswitch_123
        0x6580a77 -> :sswitch_118
        0xb25c81c -> :sswitch_10d
        0x52bcf2b5 -> :sswitch_102
    .end sparse-switch

    :pswitch_data_35c
    .packed-switch 0x0
        :pswitch_169
        :pswitch_165
        :pswitch_161
        :pswitch_15d
        :pswitch_15d
        :pswitch_159
        :pswitch_155
    .end packed-switch
.end method

.method private setButton(ZI)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(I)V

    iget-object p2, p0, Lorg/ichthys/abyss/EntryActivity;->mEnter:Landroid/widget/Button;

    if-eqz p1, :cond_12

    const p1, 0x7f010005

    goto :goto_15

    :cond_12
    const p1, 0x7f010004

    :goto_15
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->getColor(I)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mStatus:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private stateLine(Landroid/widget/LinearLayout;II)Landroid/widget/TextView;
    .registers 11

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v3, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v4, 0x41600000    # 14.0f

    const v5, 0x7f010004

    invoke-virtual {v2, p2, v4, v5, v3}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p2

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x42980000    # 76.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v4, ""

    const/high16 v5, 0x41700000    # 15.0f

    const v6, 0x7f010008

    invoke-virtual {p2, v4, v5, v6, v2}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method

.method private time(J)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p0

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private welcomeLine(Ljava/lang/CharSequence;IZI)V
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz p3, :cond_7

    const/high16 v1, 0x41880000    # 17.0f

    goto :goto_9

    :cond_7
    const/high16 v1, 0x41600000    # 14.0f

    :goto_9
    invoke-virtual {v0, p3}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {v0, p1, v1, p2, p3}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lorg/ichthys/abyss/EntryActivity;->mWelcomeCol:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, p4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p2, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private welcomePrefs()Landroid/content/SharedPreferences;
    .registers 3

    invoke-virtual {p0}, Lorg/ichthys/abyss/EntryActivity;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "welcome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, p1, p2, p3}, Lorg/ichthys/abyss/Page;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-class p1, Landroid/media/AudioManager;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mAudioManager:Landroid/media/AudioManager;

    new-instance p1, Lorg/ichthys/abyss/Page;

    const v0, 0x7f0400e4

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lorg/ichthys/abyss/Page;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;Z)V

    iput-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->systemUser(Landroid/content/Context;)Z

    move-result p1

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mOtherUser:Z

    const v0, 0x7f0400b3

    if-nez p1, :cond_33

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    return-void

    :cond_33
    invoke-static {}, Lorg/ichthys/abyss/Enter;->enabled()Z

    move-result p1

    xor-int/lit8 v2, p1, 0x1

    iput-boolean v2, p0, Lorg/ichthys/abyss/EntryActivity;->mOff:Z

    if-nez p1, :cond_70

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4d

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    return-void

    :cond_4d
    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v0, 0x7f0400b2

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p1, v1}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p1

    const v0, 0x7f0400b4

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/EntryActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/EntryActivity;)V

    const/4 p0, 0x0

    invoke-virtual {p1, v0, p0, v1}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    return-void

    :cond_70
    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v0, 0x7f040055

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/EntryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->buildWelcome()V

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p1, v1}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/EntryActivity;->buildEnter(Lorg/ichthys/abyss/Page$Group;)V

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-static {p1}, Lorg/ichthys/abyss/Sections;->quick(Lorg/ichthys/abyss/Page;)V

    iget-object p1, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-static {p1}, Lorg/ichthys/abyss/Sections;->apps(Lorg/ichthys/abyss/Page;)V

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->system(Lorg/ichthys/abyss/Page;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mInFlightPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mDeviceCallback:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 4

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mOtherUser:Z

    if-eqz v0, :cond_8

    goto :goto_1a

    :cond_8
    iget-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mOff:Z

    invoke-static {}, Lorg/ichthys/abyss/Enter;->enabled()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eq v0, v1, :cond_16

    invoke-virtual {p0}, Lorg/ichthys/abyss/EntryActivity;->recreate()V

    return-void

    :cond_16
    iget-boolean v0, p0, Lorg/ichthys/abyss/EntryActivity;->mOff:Z

    if-eqz v0, :cond_1b

    :goto_1a
    return-void

    :cond_1b
    iget-object v0, p0, Lorg/ichthys/abyss/EntryActivity;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/ichthys/abyss/EntryActivity;->mDeviceCallback:Landroid/media/AudioDeviceCallback;

    iget-object v2, p0, Lorg/ichthys/abyss/EntryActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    invoke-direct {p0}, Lorg/ichthys/abyss/EntryActivity;->refreshEnter()V

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page;->refresh()V

    return-void
.end method
