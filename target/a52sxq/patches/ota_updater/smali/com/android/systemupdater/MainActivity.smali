.class public Lcom/android/systemupdater/MainActivity;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemupdater/MainActivity$Info;
    }
.end annotation


# instance fields
.field private bar:Landroid/widget/ProgressBar;

.field private blob:Landroid/widget/ImageView;

.field private body:Landroid/widget/TextView;

.field private bottom:Landroid/view/View;

.field private busy:Landroid/widget/ProgressBar;

.field private checkFailed:Lcom/android/systemupdater/Ota$Reason;

.field private checking:Z

.field private confirmed:Lcom/android/systemupdater/Ota$Meta;

.field private entryAnim:Landroid/animation/AnimatorSet;

.field private gradation:Landroid/view/View;

.field private hero:Landroid/widget/ImageView;

.field private high:Landroid/widget/Button;

.field private highFrame:Landroid/view/View;

.field private infoAnimated:Z

.field private infoBody:Landroid/widget/TextView;

.field private infoContainer:Landroid/view/View;

.field private infoDetail:Landroid/widget/TextView;

.field private infoOneUi:Landroid/widget/TextView;

.field private lastInfo:Lcom/android/systemupdater/MainActivity$Info;

.field private final main:Landroid/os/Handler;

.field private medium:Landroid/widget/Button;

.field private meta:Lcom/android/systemupdater/Ota$Meta;

.field private oneUi:Ljava/lang/String;

.field private percent:Landroid/widget/TextView;

.field private progressContainer:Landroid/view/View;

.field private progressMode:I

.field private remain:Landroid/widget/TextView;

.field private sampleAt:J

.field private sampleDone:J

.field private scroll:Landroid/widget/ScrollView;

.field private seenOffer:Lcom/android/systemupdater/Ota$Meta;

.field private speed:D

.field private subContainer:Landroid/widget/LinearLayout;

.field private subKey:Ljava/lang/String;

.field private title:Landroid/widget/TextView;

.field private toolbar:Landroid/widget/Toolbar;


# direct methods
.method public static synthetic $r8$lambda$48RxjiD8mpA_aACKGRy_J1XzUrw(Lcom/android/systemupdater/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->check()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZfanFcm41IIwPiaegi6VHaL76M4(Lcom/android/systemupdater/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->confirmDownload()V

    return-void
.end method

.method public static synthetic $r8$lambda$x-RAhpmI2147qtOkjXSB12HAXyk(Lcom/android/systemupdater/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->confirmInstall()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lcom/android/systemupdater/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemupdater/MainActivity;->main:Landroid/os/Handler;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iget-object v0, v0, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    iput-object v0, p0, Lcom/android/systemupdater/MainActivity;->seenOffer:Lcom/android/systemupdater/Ota$Meta;

    return-void
.end method

.method private static anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_12

    invoke-static {p0, p1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {p0, p4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0

    nop

    :array_12
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buttons(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V
    .registers 11

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemupdater/MainActivity;->progressMode:I

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    const/16 v2, 0x8

    if-eqz p1, :cond_b

    move v3, v0

    goto :goto_c

    :cond_b
    move v3, v2

    :goto_c
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->highFrame:Landroid/view/View;

    if-eqz p3, :cond_15

    move v3, v0

    goto :goto_16

    :cond_15
    move v3, v2

    :goto_16
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_37

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    invoke-virtual {v3, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    new-instance v3, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p2}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setAlpha(F)V

    :cond_37
    if-eqz p3, :cond_6d

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    if-eqz p6, :cond_40

    const-string p2, ""

    goto :goto_41

    :cond_40
    move-object p2, p3

    :goto_41
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    new-instance p2, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {p2, p4}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    invoke-virtual {p1, p5}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    if-nez p6, :cond_5e

    if-nez p5, :cond_61

    :cond_5e
    const v1, 0x3ecccccd    # 0.4f

    :cond_61
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setAlpha(F)V

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->busy:Landroid/widget/ProgressBar;

    if-eqz p6, :cond_69

    goto :goto_6a

    :cond_69
    move v0, v2

    :goto_6a
    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_6d
    return-void
.end method

.method private check()V
    .registers 5

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iget-boolean v1, v0, Lcom/android/systemupdater/DownloadService$State;->running:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    iget-object v1, v0, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/systemupdater/MainActivity;->checking:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/systemupdater/MainActivity;->confirmed:Lcom/android/systemupdater/Ota$Meta;

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;)V

    const-string p0, "ota-check-ui"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private checkInstallPower()Z
    .registers 2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->showLowBattery()V

    const/4 p0, 0x0

    return p0
.end method

.method private confirmDownload()V
    .registers 7

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->recheckable(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_5e

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v1

    if-eqz v1, :cond_5e

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "ota_mobile_data_title"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-wide v4, v0, Lcom/android/systemupdater/Ota$Meta;->size:J

    invoke-static {p0, v4, v5}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "ota_mobile_data_body"

    invoke-direct {p0, v4, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "STR_BTN_DOWNLOAD"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, v0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "STR_BTN_CANCEL"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_5e
    invoke-direct {p0, v0, v3}, Lcom/android/systemupdater/MainActivity;->startDownload(Lcom/android/systemupdater/Ota$Meta;Z)V

    return-void
.end method

.method private confirmInstall()V
    .registers 6

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->checkInstallPower()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "ota_install_confirm_title"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "ota_install_confirm_body"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "STR_BTN_INSTALL"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "STR_BTN_CANCEL"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static formatDate(J)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private install(Lcom/android/systemupdater/Ota$Meta;)V
    .registers 5

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->checkInstallPower()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "layout"

    const-string v2, "nonab_please_wait_layout"

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->main:Landroid/os/Handler;

    new-instance v2, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Meta;Landroid/app/AlertDialog;)V

    const-wide/16 p0, 0x190

    invoke-virtual {v1, v2, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic lambda$buttons$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private offerBody(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 6

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "result"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_3a

    :cond_24
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "result_sha"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3b

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v1, v1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    :goto_3a
    return-object p1

    :cond_3b
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/systemupdater/DownloadService;->failureText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_46

    return-object p0

    :cond_46
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static oneUiVersion()Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "getprop"

    const-string v3, "ro.build.version.oneui"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    const/16 v2, 0x40

    new-array v2, v2, [B

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_2f

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v0, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    :cond_2f
    move v1, v0

    :goto_30
    const-string v2, "."

    if-lez v1, :cond_6a

    div-int/lit16 v0, v1, 0x2710

    rem-int/lit16 v3, v1, 0x2710

    div-int/lit8 v3, v3, 0x64

    rem-int/lit8 v1, v1, 0x64

    if-nez v1, :cond_51

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_69

    :cond_51
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_69
    return-object v0

    :cond_6a
    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\\."

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x1

    if-le v3, v4, :cond_8f

    aget-object v0, v1, v0

    aget-object v1, v1, v4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_91

    :cond_8f
    aget-object v0, v1, v0

    :goto_91
    return-object v0
.end method

.method private pickHero()V
    .registers 4

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->hero:Landroid/widget/ImageView;

    const-string v2, "drawable"

    if-eqz v0, :cond_19

    const-string v0, "software_update_image_wide_minor"

    goto :goto_1b

    :cond_19
    const-string v0, "software_update_image_square_minor"

    :goto_1b
    invoke-direct {p0, v2, v0}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private render()V
    .registers 4

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->seenOffer:Lcom/android/systemupdater/Ota$Meta;

    iget-object v2, v0, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    if-eq v1, v2, :cond_10

    iget-object v1, v0, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    iput-object v1, p0, Lcom/android/systemupdater/MainActivity;->seenOffer:Lcom/android/systemupdater/Ota$Meta;

    iput-object v1, p0, Lcom/android/systemupdater/MainActivity;->confirmed:Lcom/android/systemupdater/Ota$Meta;

    iput-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    :cond_10
    iget-boolean v1, v0, Lcom/android/systemupdater/DownloadService$State;->running:Z

    if-eqz v1, :cond_1b

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemupdater/MainActivity;->confirmed:Lcom/android/systemupdater/Ota$Meta;

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->renderProgress(Lcom/android/systemupdater/DownloadService$State;)V

    return-void

    :cond_1b
    iget-boolean v1, p0, Lcom/android/systemupdater/MainActivity;->checking:Z

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    if-nez v1, :cond_29

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->renderInfo(Lcom/android/systemupdater/MainActivity$Info;)V

    return-void

    :cond_29
    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    if-eqz v1, :cond_43

    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Meta;->offerable()Z

    move-result v1

    if-eqz v1, :cond_43

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-static {p0, v1}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->renderReady()V

    return-void

    :cond_3f
    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->renderAvailable(Lcom/android/systemupdater/DownloadService$State;)V

    return-void

    :cond_43
    iget-boolean v0, p0, Lcom/android/systemupdater/MainActivity;->checking:Z

    if-eqz v0, :cond_4a

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    goto :goto_57

    :cond_4a
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    if-eqz v0, :cond_55

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->confirmed:Lcom/android/systemupdater/Ota$Meta;

    if-ne v0, v1, :cond_55

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->LATEST:Lcom/android/systemupdater/MainActivity$Info;

    goto :goto_57

    :cond_55
    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->ERROR:Lcom/android/systemupdater/MainActivity$Info;

    :goto_57
    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->renderInfo(Lcom/android/systemupdater/MainActivity$Info;)V

    return-void
.end method

.method private renderAvailable(Lcom/android/systemupdater/DownloadService$State;)V
    .registers 16

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->showInfoMode(Z)V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->resetSpeed()V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-static {p0, v1}, Lcom/android/systemupdater/Ota;->reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-static {p0, v3}, Lcom/android/systemupdater/Ota;->recheckable(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v3

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    if-nez v3, :cond_26

    cmp-long v7, v1, v5

    if-lez v7, :cond_26

    iget-object v7, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-wide v7, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v7, v1, v7

    if-gez v7, :cond_26

    move v7, v4

    goto :goto_27

    :cond_26
    move v7, v0

    :goto_27
    iget-object p1, p1, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    if-eqz p1, :cond_30

    iget-boolean v8, p1, Lcom/android/systemupdater/Ota$Reason;->failed:Z

    if-eqz v8, :cond_30

    goto :goto_31

    :cond_30
    move v4, v0

    :goto_31
    iget-object v8, p0, Lcom/android/systemupdater/MainActivity;->title:Landroid/widget/TextView;

    if-eqz v4, :cond_38

    const-string v4, "STR_FOTA_DOWNLOAD_FAIL_TITLE"

    goto :goto_3f

    :cond_38
    if-eqz v7, :cond_3d

    const-string v4, "STR_DOWNLOAD_PAUSED"

    goto :goto_3f

    :cond_3d
    const-string v4, "STR_FOTA_DOWNLOAD_CONFIRM_TITLE_PHONE"

    :goto_3f
    new-array v9, v0, [Ljava/lang/Object;

    invoke-direct {p0, v4, v9}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_4f

    invoke-virtual {p1, p0}, Lcom/android/systemupdater/Ota$Reason;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_50

    :cond_4f
    const/4 p1, 0x0

    :goto_50
    if-eqz v3, :cond_80

    if-nez p1, :cond_57

    const-string p1, ""

    goto :goto_68

    :cond_57
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\n"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_68
    const-string v4, "ota_recheck_body"

    new-array v8, v0, [Ljava/lang/Object;

    invoke-direct {p0, v4, v8}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_98

    :cond_80
    if-nez p1, :cond_98

    const-class v4, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v4}, Lcom/android/systemupdater/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager;

    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v4

    if-eqz v4, :cond_98

    const-string p1, "STR_FOTA_DOWNLOAD_CONFIRM_MOBILE_WARNING_AND_WIFI_RECOMMENDATION"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_98
    :goto_98
    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->offerBody(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->setBody(Ljava/lang/CharSequence;)V

    const-string p1, "available"

    invoke-direct {p0, p1, v0}, Lcom/android/systemupdater/MainActivity;->subContent(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->progressContainer:Landroid/view/View;

    if-eqz v7, :cond_e8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    const-wide/16 v7, 0x3e8

    mul-long/2addr v7, v1

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-wide v9, v4, Lcom/android/systemupdater/Ota$Meta;->size:J

    div-long/2addr v7, v9

    long-to-int v4, v7

    invoke-virtual {p1, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->remain:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-wide v7, v4, Lcom/android/systemupdater/Ota$Meta;->size:J

    invoke-direct {p0, v1, v2, v7, v8}, Lcom/android/systemupdater/MainActivity;->sizes(JJ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->percent:Landroid/widget/TextView;

    const-wide/16 v7, 0x64

    mul-long/2addr v7, v1

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-wide v9, v4, Lcom/android/systemupdater/Ota$Meta;->size:J

    div-long/2addr v7, v9

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "STR_COMMON_PERCENT"

    invoke-direct {p0, v7, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_ed

    :cond_e8
    const/16 v4, 0x8

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_ed
    const-string p1, "STR_BTN_LATER"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemupdater/MainActivity;)V

    if-eqz v3, :cond_ff

    const-string p1, "ota_recheck_button"

    goto :goto_108

    :cond_ff
    cmp-long p1, v1, v5

    if-lez p1, :cond_106

    const-string p1, "STR_BTN_RESUME_DOWNLOAD"

    goto :goto_108

    :cond_106
    const-string p1, "STR_BTN_DOWNLOAD"

    :goto_108
    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v11, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemupdater/MainActivity;)V

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/android/systemupdater/MainActivity;->buttons(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    return-void
.end method

.method private renderInfo(Lcom/android/systemupdater/MainActivity$Info;)V
    .registers 13

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->showInfoMode(Z)V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->resetSpeed()V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->progressContainer:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->infoBody:Landroid/widget/TextView;

    sget-object v2, Lcom/android/systemupdater/MainActivity$Info;->ERROR:Lcom/android/systemupdater/MainActivity$Info;

    const/4 v3, 0x0

    if-ne p1, v2, :cond_1e

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->checkFailed:Lcom/android/systemupdater/Ota$Reason;

    if-eqz v2, :cond_1e

    invoke-virtual {v2, p0}, Lcom/android/systemupdater/Ota$Reason;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    goto :goto_34

    :cond_1e
    sget-object v2, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    if-ne p1, v2, :cond_25

    const-string v2, "ota_checking_title"

    goto :goto_2e

    :cond_25
    sget-object v2, Lcom/android/systemupdater/MainActivity$Info;->ERROR:Lcom/android/systemupdater/MainActivity$Info;

    if-ne p1, v2, :cond_2c

    const-string v2, "STR_DM_CONNECT_FAIL"

    goto :goto_2e

    :cond_2c
    const-string v2, "STR_FOTA_LATEST_VERSION"

    :goto_2e
    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_34
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "STR_CURRENT_VERSION"

    invoke-direct {p0, v4, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "checked"

    const-wide/16 v5, 0x0

    invoke-interface {v2, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-lez v2, :cond_70

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v7, v8}, Lcom/android/systemupdater/MainActivity;->formatDate(J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "ota_last_checked"

    invoke-direct {p0, v4, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_70
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "result"

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_96

    const-string v4, "fail:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_96

    const-string v4, "\n\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/android/systemupdater/DownloadService;->failureText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_96
    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->infoDetail:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "STR_BTN_CHECK_FOR_UPDATES"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemupdater/MainActivity;)V

    sget-object v1, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    if-eq p1, v1, :cond_ae

    move v9, v0

    goto :goto_af

    :cond_ae
    move v9, v3

    :goto_af
    sget-object v1, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    if-ne p1, v1, :cond_b5

    move v10, v0

    goto :goto_b6

    :cond_b5
    move v10, v3

    :goto_b6
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/android/systemupdater/MainActivity;->buttons(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    iget-boolean p0, v4, Lcom/android/systemupdater/MainActivity;->infoAnimated:Z

    if-nez p0, :cond_c6

    iput-boolean v0, v4, Lcom/android/systemupdater/MainActivity;->infoAnimated:Z

    invoke-direct {v4}, Lcom/android/systemupdater/MainActivity;->startAnimations()V

    goto :goto_d3

    :cond_c6
    iget-object p0, v4, Lcom/android/systemupdater/MainActivity;->lastInfo:Lcom/android/systemupdater/MainActivity$Info;

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    if-ne p0, v0, :cond_d3

    sget-object p0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    if-eq p1, p0, :cond_d3

    invoke-direct {v4}, Lcom/android/systemupdater/MainActivity;->startResultAnimation()V

    :cond_d3
    :goto_d3
    iput-object p1, v4, Lcom/android/systemupdater/MainActivity;->lastInfo:Lcom/android/systemupdater/MainActivity$Info;

    return-void
.end method

.method private renderProgress(Lcom/android/systemupdater/DownloadService$State;)V
    .registers 13

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->showInfoMode(Z)V

    const-string v1, "verify"

    iget-object v2, p1, Lcom/android/systemupdater/DownloadService$State;->phase:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_11

    const/4 v3, 0x2

    goto :goto_12

    :cond_11
    move v3, v2

    :goto_12
    iget v4, p0, Lcom/android/systemupdater/MainActivity;->progressMode:I

    if-eq v4, v3, :cond_28

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->title:Landroid/widget/TextView;

    if-eqz v1, :cond_1d

    const-string v5, "STR_VERIFYING_UPDATE_NOTI_AB"

    goto :goto_1f

    :cond_1d
    const-string v5, "STR_DOWNLOADING_UPDATE"

    :goto_1f
    new-array v6, v0, [Ljava/lang/Object;

    invoke-direct {p0, v5, v6}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_28
    iget-wide v4, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_3b

    if-nez v1, :cond_3b

    iget-wide v4, p1, Lcom/android/systemupdater/DownloadService$State;->done:J

    iget-wide v8, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    invoke-direct {p0, v4, v5, v8, v9}, Lcom/android/systemupdater/MainActivity;->sizes(JJ)Ljava/lang/String;

    move-result-object v4

    goto :goto_3c

    :cond_3b
    const/4 v4, 0x0

    :goto_3c
    invoke-direct {p0, v4}, Lcom/android/systemupdater/MainActivity;->setBody(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    if-eqz v4, :cond_48

    const-string v4, "progress"

    invoke-direct {p0, v4, v0}, Lcom/android/systemupdater/MainActivity;->subContent(Ljava/lang/String;Z)V

    :cond_48
    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->progressContainer:Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    iget-wide v8, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    cmp-long v5, v8, v6

    if-nez v5, :cond_56

    goto :goto_57

    :cond_56
    move v2, v0

    :goto_57
    invoke-virtual {v4, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-wide v4, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    cmp-long v2, v4, v6

    if-lez v2, :cond_6e

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    iget-wide v4, p1, Lcom/android/systemupdater/DownloadService$State;->done:J

    const-wide/16 v8, 0x3e8

    mul-long/2addr v4, v8

    iget-wide v8, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    div-long/2addr v4, v8

    long-to-int v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_6e
    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->percent:Landroid/widget/TextView;

    iget-wide v4, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    cmp-long v4, v4, v6

    const-string v5, ""

    if-lez v4, :cond_90

    iget-wide v6, p1, Lcom/android/systemupdater/DownloadService$State;->done:J

    const-wide/16 v8, 0x64

    mul-long/2addr v6, v8

    iget-wide v8, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    div-long/2addr v6, v8

    long-to-int v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "STR_COMMON_PERCENT"

    invoke-direct {p0, v6, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_91

    :cond_90
    move-object v4, v5

    :goto_91
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v1, :cond_a7

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->resetSpeed()V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->remain:Landroid/widget/TextView;

    const-string v2, "STR_VERIFICATION_PROGRESSBAR_AB"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-direct {p0, v2, v4}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c0

    :cond_a7
    iget-wide v6, p1, Lcom/android/systemupdater/DownloadService$State;->done:J

    iget-wide v8, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    invoke-direct {p0, v6, v7, v8, v9}, Lcom/android/systemupdater/MainActivity;->timeLeft(JJ)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->remain:Landroid/widget/TextView;

    if-eqz p1, :cond_bd

    const-string v4, "STR_DOWNLOAD_TIME_LEFT"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v4, p1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :cond_bd
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_c0
    iget p1, p0, Lcom/android/systemupdater/MainActivity;->progressMode:I

    if-eq p1, v3, :cond_f0

    const-string p1, "STR_BTN_PAUSE"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemupdater/MainActivity;)V

    xor-int/lit8 v9, v1, 0x1

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/android/systemupdater/MainActivity;->buttons(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    iget-object p0, v4, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    xor-int/lit8 p1, v1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p0, v4, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    if-eqz v1, :cond_e9

    const p1, 0x3ecccccd    # 0.4f

    goto :goto_eb

    :cond_e9
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_eb
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setAlpha(F)V

    iput v3, v4, Lcom/android/systemupdater/MainActivity;->progressMode:I

    :cond_f0
    return-void
.end method

.method private renderReady()V
    .registers 11

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemupdater/MainActivity;->showInfoMode(Z)V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->resetSpeed()V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->title:Landroid/widget/TextView;

    const-string v2, "STR_FOTA_INSTALL_CONFIRM_TITLE"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-direct {p0, v2, v3}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "STR_FOTA_INSTALL_RESTART_PHONE"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/systemupdater/MainActivity;->offerBody(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/systemupdater/MainActivity;->setBody(Ljava/lang/CharSequence;)V

    const-string v1, "ready"

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->subContent(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->progressContainer:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const-string v1, "STR_BTN_LATER"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemupdater/MainActivity;)V

    const-string v1, "STR_BTN_INSTALL"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v7, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemupdater/MainActivity;)V

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/android/systemupdater/MainActivity;->buttons(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    return-void
.end method

.method private res(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_f

    return p0

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "missing resource "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private resetSpeed()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemupdater/MainActivity;->sampleAt:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemupdater/MainActivity;->speed:D

    return-void
.end method

.method private section(Landroid/view/LayoutInflater;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .registers 7

    const-string v0, "layout"

    const-string v1, "sub_title_and_body_content"

    invoke-direct {p0, v0, v1}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "tv_content_title"

    const-string v1, "id"

    invoke-direct {p0, v1, v0}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "tv_content_body"

    invoke-direct {p0, v1, p2}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private setBody(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->body:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->body:Landroid/widget/TextView;

    if-eqz p1, :cond_12

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_10

    goto :goto_12

    :cond_10
    const/4 p1, 0x0

    goto :goto_14

    :cond_12
    :goto_12
    const/16 p1, 0x8

    :goto_14
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private showInfoMode(Z)V
    .registers 6

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    move v0, v1

    :goto_c
    if-ne p1, v0, :cond_19

    if-nez p1, :cond_18

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_19

    :cond_18
    return-void

    :cond_19
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoContainer:Landroid/view/View;

    const/16 v2, 0x8

    if-eqz p1, :cond_21

    move v3, v1

    goto :goto_22

    :cond_21
    move v3, v2

    :goto_22
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_2a

    move v1, v2

    :cond_2a
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    if-nez p1, :cond_52

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->subKey:Ljava/lang/String;

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->highFrame:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_52
    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->updateToolbar()V

    return-void
.end method

.method private showLowBattery()V
    .registers 5

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "STR_COMMON_LOW_BATTERY"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "STR_FOTA_CHARGE_YOUR_BATTERY"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "STR_BTN_OK"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showSoftwareInformation()V
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "STR_UPDATE_VERSION"

    invoke-direct {p0, v2, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->oneUi:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "STR_SWUPDATE_TITLE_ONEUI"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "checked"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v4, v2, v4

    if-lez v4, :cond_4b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lcom/android/systemupdater/MainActivity;->formatDate(J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "ota_last_checked"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4b
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "result"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "STR_FOTA_LAST_UPDATE_MENU"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-nez v2, :cond_78

    const-string v1, "STR_FOTA_LAST_UPDATE_DESCRIPTION_NODATA"

    new-array v2, v5, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a7

    :cond_78
    const-string v1, "ok:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_90

    const/4 v1, 0x3

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "ota_last_update_ok"

    invoke-direct {p0, v2, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_74

    :cond_90
    const/16 v1, 0x3a

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "ota_last_update_failed"

    invoke-direct {p0, v2, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_74

    :goto_a7
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "STR_SOFTWARE_INFO"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-direct {p0, v2, v3}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "STR_BTN_OK"

    new-array v2, v5, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private sizes(JJ)Ljava/lang/String;
    .registers 5

    invoke-static {p0, p1, p2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p3, p4}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private startAnimations()V
    .registers 14

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-direct {v0, v3, v1, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/android/systemupdater/MainActivity;->entryAnim:Landroid/animation/AnimatorSet;

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->infoOneUi:Landroid/widget/TextView;

    const-string v3, "alpha"

    const-wide/16 v4, 0x3e8

    invoke-static {v2, v3, v4, v5, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v6

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->blob:Landroid/widget/ImageView;

    invoke-static {v2, v3, v4, v5, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v7

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->blob:Landroid/widget/ImageView;

    const-string v8, "scaleX"

    const-wide/16 v9, 0x5dc

    invoke-static {v2, v8, v9, v10, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v8

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->blob:Landroid/widget/ImageView;

    const-string v11, "scaleY"

    invoke-static {v2, v11, v9, v10, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v9

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->infoBody:Landroid/widget/TextView;

    invoke-static {v2, v3, v4, v5, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v10

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->infoDetail:Landroid/widget/TextView;

    invoke-static {v2, v3, v4, v5, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v11

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->highFrame:Landroid/view/View;

    invoke-static {p0, v3, v4, v5, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v12

    filled-new-array/range {v6 .. v12}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method private startDownload(Lcom/android/systemupdater/Ota$Meta;Z)V
    .registers 5

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/systemupdater/DownloadService$State;->running:Z

    invoke-static {p0, p1, p2}, Lcom/android/systemupdater/DownloadService;->start(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;Z)V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    return-void
.end method

.method private startResultAnimation()V
    .registers 6

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->entryAnim:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    :cond_7
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoBody:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoDetail:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v2, 0x3f333333    # 0.7f

    const v3, 0x3f547ae1    # 0.83f

    invoke-direct {v0, v2, v1, v3, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->infoBody:Landroid/widget/TextView;

    const-string v2, "alpha"

    const-wide/16 v3, 0x29b

    invoke-static {v1, v2, v3, v4, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object v1

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->infoDetail:Landroid/widget/TextView;

    invoke-static {p0, v2, v3, v4, v0}, Lcom/android/systemupdater/MainActivity;->anim(Landroid/view/View;Ljava/lang/String;JLandroid/view/animation/PathInterpolator;)Landroid/animation/Animator;

    move-result-object p0

    const-wide/16 v2, 0x85

    invoke-virtual {v1, v2, v3}, Landroid/animation/Animator;->setStartDelay(J)V

    invoke-virtual {p0, v2, v3}, Landroid/animation/Animator;->setStartDelay(J)V

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    filled-new-array {v1, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method private varargs str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const-string v0, "string"

    invoke-direct {p0, v0, p1}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/android/systemupdater/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private subContent(Ljava/lang/String;Z)V
    .registers 11

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->identity()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "|"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->subKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    return-void

    :cond_23
    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->subKey:Ljava/lang/String;

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->changelog:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_61

    const-string v0, "layout"

    const-string v2, "whats_new_content"

    invoke-direct {p0, v0, v2}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const-string v2, "id"

    const-string v3, "tv_whats_new_body"

    invoke-direct {p0, v2, v3}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v3, v3, Lcom/android/systemupdater/Ota$Meta;->changelog:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v2, v2, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "STR_UPDATE_VERSION"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-wide v4, v4, Lcom/android/systemupdater/Ota$Meta;->size:J

    long-to-double v4, v4

    const-wide/high16 v6, 0x4130000000000000L    # 1048576.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%.2f"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "STR_UPDATE_SIZE_MB"

    invoke-direct {p0, v4, v3}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v3, v3, Lcom/android/systemupdater/Ota$Meta;->uploaded:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    iget-object v3, v3, Lcom/android/systemupdater/Ota$Meta;->uploaded:Ljava/lang/String;

    const/16 v4, 0x54

    const/16 v5, 0x20

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Z"

    const-string v5, " UTC"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "ota_released"

    invoke-direct {p0, v4, v3}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "STR_CURRENT_VERSION"

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "STR_UPDATE_INFO"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v3}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2, v0}, Lcom/android/systemupdater/MainActivity;->section(Landroid/view/LayoutInflater;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_117

    const-string p2, "STR_FOTA_INSTALL_CAUTION_NOT_USE_PHONE_DURING_UPDATE_EMERGENCY_CALL"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ota_install_twrp"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\n"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_11f

    :cond_117
    const-string p2, "STR_FOTA_INSTALL_CAUTION_BACK_UP_DATA"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :goto_11f
    const-string v0, "STR_CAUTION"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/android/systemupdater/MainActivity;->section(Landroid/view/LayoutInflater;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private timeLeft(JJ)Ljava/lang/String;
    .registers 23

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/android/systemupdater/MainActivity;->sampleAt:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    const-wide/16 v10, 0x0

    if-lez v9, :cond_41

    iget-wide v12, v0, Lcom/android/systemupdater/MainActivity;->sampleDone:J

    cmp-long v9, v1, v12

    if-lez v9, :cond_41

    cmp-long v9, v3, v5

    if-lez v9, :cond_41

    sub-long v12, v1, v12

    long-to-double v12, v12

    const-wide v14, 0x408f400000000000L    # 1000.0

    mul-double/2addr v12, v14

    sub-long v14, v3, v5

    long-to-double v14, v14

    div-double/2addr v12, v14

    iget-wide v14, v0, Lcom/android/systemupdater/MainActivity;->speed:D

    cmpl-double v9, v14, v10

    if-nez v9, :cond_30

    goto :goto_3f

    :cond_30
    const-wide v16, 0x3fe6666666666666L    # 0.7

    mul-double v14, v14, v16

    const-wide v16, 0x3fd3333333333333L    # 0.3

    mul-double v12, v12, v16

    add-double/2addr v12, v14

    :goto_3f
    iput-wide v12, v0, Lcom/android/systemupdater/MainActivity;->speed:D

    :cond_41
    cmp-long v5, v5, v7

    if-eqz v5, :cond_4b

    iget-wide v5, v0, Lcom/android/systemupdater/MainActivity;->sampleDone:J

    cmp-long v5, v1, v5

    if-eqz v5, :cond_4f

    :cond_4b
    iput-wide v3, v0, Lcom/android/systemupdater/MainActivity;->sampleAt:J

    iput-wide v1, v0, Lcom/android/systemupdater/MainActivity;->sampleDone:J

    :cond_4f
    iget-wide v3, v0, Lcom/android/systemupdater/MainActivity;->speed:D

    cmpg-double v0, v3, v10

    if-lez v0, :cond_b2

    cmp-long v0, p3, v1

    if-gtz v0, :cond_5a

    goto :goto_b2

    :cond_5a
    sub-long v0, p3, v1

    long-to-double v0, v0

    div-double/2addr v0, v3

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-long v0, v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    sget-object v3, Landroid/icu/text/MeasureFormat$FormatWidth;->SHORT:Landroid/icu/text/MeasureFormat$FormatWidth;

    invoke-static {v2, v3}, Landroid/icu/text/MeasureFormat;->getInstance(Ljava/util/Locale;Landroid/icu/text/MeasureFormat$FormatWidth;)Landroid/icu/text/MeasureFormat;

    move-result-object v2

    const-wide/16 v3, 0x3c

    cmp-long v5, v0, v3

    if-ltz v5, :cond_9e

    new-instance v5, Landroid/icu/util/Measure;

    div-long v6, v0, v3

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    sget-object v7, Landroid/icu/util/MeasureUnit;->HOUR:Landroid/icu/util/TimeUnit;

    invoke-direct {v5, v6, v7}, Landroid/icu/util/Measure;-><init>(Ljava/lang/Number;Landroid/icu/util/MeasureUnit;)V

    new-instance v6, Landroid/icu/util/Measure;

    rem-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sget-object v1, Landroid/icu/util/MeasureUnit;->MINUTE:Landroid/icu/util/TimeUnit;

    invoke-direct {v6, v0, v1}, Landroid/icu/util/Measure;-><init>(Ljava/lang/Number;Landroid/icu/util/MeasureUnit;)V

    filled-new-array {v5, v6}, [Landroid/icu/util/Measure;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/icu/text/MeasureFormat;->formatMeasures([Landroid/icu/util/Measure;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9e
    new-instance v3, Landroid/icu/util/Measure;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sget-object v1, Landroid/icu/util/MeasureUnit;->MINUTE:Landroid/icu/util/TimeUnit;

    invoke-direct {v3, v0, v1}, Landroid/icu/util/Measure;-><init>(Ljava/lang/Number;Landroid/icu/util/MeasureUnit;)V

    filled-new-array {v3}, [Landroid/icu/util/Measure;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/icu/text/MeasureFormat;->formatMeasures([Landroid/icu/util/Measure;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b2
    :goto_b2
    const/4 v0, 0x0

    return-object v0
.end method

.method private updateToolbar()V
    .registers 7

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    move v0, v2

    :goto_d
    if-nez v0, :cond_2d

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->hero:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getHeight()I

    move-result v3

    if-lez v3, :cond_2d

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    iget-object v4, p0, Lcom/android/systemupdater/MainActivity;->hero:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    invoke-virtual {v5}, Landroid/widget/Toolbar;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    if-le v3, v4, :cond_2d

    goto :goto_2e

    :cond_2d
    move v1, v2

    :goto_2e
    iget-object v3, p0, Lcom/android/systemupdater/MainActivity;->gradation:Landroid/view/View;

    if-nez v0, :cond_37

    if-eqz v1, :cond_35

    goto :goto_37

    :cond_35
    move v0, v2

    goto :goto_39

    :cond_37
    :goto_37
    const/16 v0, 0x8

    :goto_39
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    if-eqz v1, :cond_4d

    const-string v3, "color"

    const-string v4, "content_background_color"

    invoke-direct {p0, v3, v4}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/systemupdater/MainActivity;->getColor(I)I

    move-result v3

    goto :goto_4e

    :cond_4d
    move v3, v2

    :goto_4e
    invoke-virtual {v0, v3}, Landroid/widget/Toolbar;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    if-eqz v1, :cond_5e

    const-string v1, "STR_SWUPDATE_TITLE"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_5f

    :cond_5e
    const/4 p0, 0x0

    :goto_5f
    invoke-virtual {v0, p0}, Landroid/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private v(Ljava/lang/String;)Landroid/view/View;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const-string v0, "id"

    invoke-direct {p0, v0, p1}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$check$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 11

    .line 0
    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->catchUp(Landroid/content/Context;)V

    const/4 v1, 0x0

    :try_start_4
    new-instance v0, Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {v0}, Lcom/android/systemupdater/Ota$Transfer;-><init>()V

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->query(Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_d} :catch_10

    move-object v7, v0

    move-object v4, v1

    goto :goto_17

    :catch_10
    move-exception v0

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->checkFailure(Ljava/lang/Exception;)Lcom/android/systemupdater/Ota$Reason;

    move-result-object v0

    move-object v4, v0

    move-object v7, v1

    :goto_17
    new-instance v2, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Reason;Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v3, v2}, Lcom/android/systemupdater/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$check$1$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Reason;Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 6

    .line 0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemupdater/MainActivity;->checking:Z

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->checkFailed:Lcom/android/systemupdater/Ota$Reason;

    iget-boolean p1, p2, Lcom/android/systemupdater/DownloadService$State;->running:Z

    if-nez p1, :cond_19

    iget-object p1, p2, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    if-ne p3, p1, :cond_19

    if-eqz p4, :cond_19

    invoke-virtual {p4, p0}, Lcom/android/systemupdater/Ota$Meta;->publish(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->dropOutdatedPart(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemupdater/MainActivity;->confirmed:Lcom/android/systemupdater/Ota$Meta;

    iput-object p4, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    :cond_19
    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    return-void
.end method

.method synthetic lambda$confirmDownload$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Meta;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/android/systemupdater/MainActivity;->startDownload(Lcom/android/systemupdater/Ota$Meta;Z)V

    return-void
.end method

.method synthetic lambda$confirmInstall$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Meta;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->install(Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method

.method synthetic lambda$install$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Meta;Landroid/app/AlertDialog;)V
    .registers 6

    .line 0
    :try_start_0
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0, p1}, Lcom/android/systemupdater/Ota;->installAndReboot(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)V

    return-void

    :cond_a
    new-instance p1, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p1}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p1
    :try_end_10
    .catch Lcom/android/systemupdater/Ota$LowBatteryException; {:try_start_0 .. :try_end_10} :catch_43
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_10

    :catch_10
    move-exception p1

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "ota_install_start_fail"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-static {p1}, Lcom/android/systemupdater/Ota;->installFailure(Ljava/lang/Exception;)Lcom/android/systemupdater/Ota$Reason;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/systemupdater/Ota$Reason;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "STR_BTN_OK"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_49

    :catch_43
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->showLowBattery()V

    :goto_49
    return-void
.end method

.method synthetic lambda$onCreate$0$com-android-systemupdater-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-android-systemupdater-MainActivity(Landroid/view/MenuItem;)Z
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->showSoftwareInformation()V

    const/4 p0, 0x1

    return p0
.end method

.method synthetic lambda$onCreate$2$com-android-systemupdater-MainActivity(ILandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 0
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p2

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p2, v0

    invoke-virtual {p3, p2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    iget-object p3, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    iget v0, p2, Landroid/graphics/Insets;->left:I

    iget v1, p2, Landroid/graphics/Insets;->top:I

    iget v2, p2, Landroid/graphics/Insets;->right:I

    const/4 v3, 0x0

    invoke-virtual {p3, v0, v1, v2, v3}, Landroid/widget/Toolbar;->setPadding(IIII)V

    iget-object p3, p0, Lcom/android/systemupdater/MainActivity;->gradation:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    iget v0, p2, Landroid/graphics/Insets;->top:I

    add-int/2addr p1, v0

    iput p1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->gradation:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->infoContainer:Landroid/view/View;

    iget p3, p2, Landroid/graphics/Insets;->left:I

    iget v0, p2, Landroid/graphics/Insets;->top:I

    iget v1, p2, Landroid/graphics/Insets;->right:I

    invoke-virtual {p1, p3, v0, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    iget p3, p2, Landroid/graphics/Insets;->left:I

    iget v0, p2, Landroid/graphics/Insets;->right:I

    invoke-virtual {p1, p3, v3, v0, v3}, Landroid/widget/ScrollView;->setPadding(IIII)V

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity;->bottom:Landroid/view/View;

    iget p1, p2, Landroid/graphics/Insets;->left:I

    iget p3, p2, Landroid/graphics/Insets;->right:I

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, p1, v3, p3, p2}, Landroid/view/View;->setPadding(IIII)V

    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method

.method synthetic lambda$onCreate$3$com-android-systemupdater-MainActivity(Landroid/view/View;IIII)V
    .registers 6

    .line 0
    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->updateToolbar()V

    return-void
.end method

.method synthetic lambda$renderProgress$0$com-android-systemupdater-MainActivity()V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->stop(Landroid/content/Context;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/android/systemupdater/MainActivity;->progressMode:I

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->pickHero()V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result p1

    if-nez p1, :cond_d

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->finish()V

    return-void

    :cond_d
    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    const-string p1, "layout"

    const-string v1, "base_activity_template"

    invoke-direct {p0, p1, v1}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->setContentView(I)V

    const-string p1, "tool_bar"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Toolbar;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    const-string p1, "scroll_view"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    const-string p1, "toolbar_image_view"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->hero:Landroid/widget/ImageView;

    const-string p1, "imageview_oneui"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->blob:Landroid/widget/ImageView;

    const-string p1, "information_container"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->infoContainer:Landroid/view/View;

    const-string p1, "gradation_view"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->gradation:Landroid/view/View;

    const-string p1, "progress_container"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->progressContainer:Landroid/view/View;

    const-string p1, "bt_highEmphasis_frame"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->highFrame:Landroid/view/View;

    const-string p1, "progress_button_layout"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->bottom:Landroid/view/View;

    const-string p1, "tv_main_title"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->title:Landroid/widget/TextView;

    const-string p1, "tv_main_body"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->body:Landroid/widget/TextView;

    const-string p1, "tv_information_oneui"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->infoOneUi:Landroid/widget/TextView;

    const-string p1, "tv_information_body"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->infoBody:Landroid/widget/TextView;

    const-string p1, "tv_information_detail"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->infoDetail:Landroid/widget/TextView;

    const-string p1, "tv_remain_time"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->remain:Landroid/widget/TextView;

    const-string p1, "tv_percent"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->percent:Landroid/widget/TextView;

    const-string p1, "sub_container"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->subContainer:Landroid/widget/LinearLayout;

    const-string p1, "progress_bar"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    const-string p1, "progress_circle"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->busy:Landroid/widget/ProgressBar;

    const-string p1, "bt_mediumEmphasis"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->medium:Landroid/widget/Button;

    const-string p1, "bt_highEmphasis"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->high:Landroid/widget/Button;

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x3e8

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    const-string p1, "STR_SWUPDATE_TITLE"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, v1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->setTitle(Ljava/lang/CharSequence;)V

    const p1, 0x101030b

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    new-instance v1, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemupdater/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    invoke-virtual {p1}, Landroid/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "STR_SOFTWARE_INFO"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2, v0, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->toolbar:Landroid/widget/Toolbar;

    new-instance v0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemupdater/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Toolbar;->setOnMenuItemClickListener(Landroid/widget/Toolbar$OnMenuItemClickListener;)V

    const-string p1, "included_window_inset"

    invoke-direct {p0, p1}, Lcom/android/systemupdater/MainActivity;->v(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/systemupdater/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v3, "gradation_height"

    invoke-direct {p0, v1, v3}, Lcom/android/systemupdater/MainActivity;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    new-instance v1, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, v0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemupdater/MainActivity;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    iget-object p1, p0, Lcom/android/systemupdater/MainActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemupdater/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->pickHero()V

    invoke-static {}, Lcom/android/systemupdater/MainActivity;->oneUiVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->oneUi:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/systemupdater/MainActivity;->infoOneUi:Landroid/widget/TextView;

    const-string v1, "STR_SWUPDATE_TITLE_ONEUI"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/android/systemupdater/MainActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_186

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lcom/android/systemupdater/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_186
    invoke-static {p0}, Lcom/android/systemupdater/CheckJobService;->schedule(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->cached(Landroid/content/Context;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity;->meta:Lcom/android/systemupdater/Ota$Meta;

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->check()V

    return-void
.end method

.method protected onPause()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->detachUi()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->refreshChannel(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemupdater/MainActivity;->progressMode:I

    new-instance v0, Lcom/android/systemupdater/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/android/systemupdater/MainActivity$1;-><init>(Lcom/android/systemupdater/MainActivity;)V

    sput-object v0, Lcom/android/systemupdater/DownloadService;->listener:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/android/systemupdater/MainActivity;->render()V

    return-void
.end method
