.class public Lorg/ichthys/abyss/NetLogActivity;
.super Landroid/app/Activity;


# instance fields
.field private status:Landroid/widget/TextView;

.field private toggle:Landroid/widget/Switch;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$6-74gKp_tAiUTEJF-PLrTO3y_GA(Lorg/ichthys/abyss/NetLogActivity;Landroid/net/Uri;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/NetLogActivity;->lambda$share$1(Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A3gGv0nTDCFEGwube2tkbis-NxQ(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->lambda$share$3(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$B5H7vP-7Su-mwO3nD7cykP9fFrA(Lorg/ichthys/abyss/NetLogActivity;Lorg/ichthys/abyss/NetLog$Unmaskable;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->lambda$share$2(Lorg/ichthys/abyss/NetLog$Unmaskable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EfaySqRqjxpPFS6jaRAJRJe0hbE(Lorg/ichthys/abyss/NetLogActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->lambda$onCreate$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Sa878ZghOtnlu2Ml2rwFhcUGA48(Lorg/ichthys/abyss/NetLogActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$WyG8GkV6t_YRCWjn4q2dcl5Qhv4(Lorg/ichthys/abyss/NetLogActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/NetLogActivity;->lambda$onCreate$3(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Yg2GCM9rjocxli2fAAPwFzaSU4Y(Lorg/ichthys/abyss/NetLogActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->share()V

    return-void
.end method

.method public static synthetic $r8$lambda$btIfcFBcHhWPy42nEMzSzLmbKOc(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->lambda$share$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ocuNrQCTa9ZxfvpO5D2L3fiPcYE(Lorg/ichthys/abyss/NetLogActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->lambda$onCreate$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$pS9gRIioTIP7cOo0_uxHEHPnU5M(Lorg/ichthys/abyss/NetLogActivity;Landroid/widget/CompoundButton;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/NetLogActivity;->lambda$onCreate$0(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 4

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setAllCaps(Z)V

    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setGravity(I)V

    new-instance p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda2;

    invoke-direct {p0, p2}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/widget/CompoundButton;Z)V
    .registers 5

    invoke-static {p0, p2}, Lorg/ichthys/abyss/NetLog;->setOn(Landroid/content/Context;Z)V

    iget-object p1, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic lambda$onCreate$1()V
    .registers 5

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    const v0, 0x7f04010e

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-static {p0}, Lorg/ichthys/abyss/NetLogService;->requestMark(Landroid/content/Context;)V

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic lambda$onCreate$2()V
    .registers 3

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0400fd

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    const p0, 0x7f0400fe

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$onCreate$3(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_a

    invoke-static {p0, p2}, Lorg/ichthys/abyss/NetLog;->setOn(Landroid/content/Context;Z)V

    :cond_a
    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->clear(Landroid/content/Context;)V

    iget-object p1, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->refresh()V

    return-void
.end method

.method private synthetic lambda$share$0(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    invoke-static {p0, p1}, Lorg/ichthys/abyss/NetLog;->export(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/NetLogProvider;->uri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0, p1}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;-><init>(Lorg/ichthys/abyss/NetLogActivity;Landroid/net/Uri;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_16
    .catch Lorg/ichthys/abyss/NetLog$Unmaskable; {:try_start_0 .. :try_end_16} :catch_20
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;-><init>(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/Exception;)V

    goto :goto_28

    :catch_20
    move-exception p1

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;-><init>(Lorg/ichthys/abyss/NetLogActivity;Lorg/ichthys/abyss/NetLog$Unmaskable;)V

    :goto_28
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$share$1(Landroid/net/Uri;Ljava/io/File;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.SUBJECT"

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/ichthys/abyss/NetLog;->displaySize(J)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const v0, 0x7f0400fc

    invoke-virtual {p0, v0, p2}, Lorg/ichthys/abyss/NetLogActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$share$2(Lorg/ichthys/abyss/NetLog$Unmaskable;)V
    .registers 4

    invoke-virtual {p0}, Lorg/ichthys/abyss/NetLogActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lorg/ichthys/abyss/NetLogActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2f

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lorg/ichthys/abyss/NetLog$Unmaskable;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v1, 0x7f04014f

    invoke-virtual {p0, v1, p1}, Lorg/ichthys/abyss/NetLogActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x104000a

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2f
    return-void
.end method

.method private synthetic lambda$share$3(Ljava/lang/Exception;)V
    .registers 3

    const v0, 0x7f040101

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/NetLogActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private refresh()V
    .registers 8

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "stalls.log"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "marks"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/NetLogActivity;->status:Landroid/widget/TextView;

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_22

    const v4, 0x7f040108

    goto :goto_25

    :cond_22
    const v4, 0x7f040106

    :goto_25
    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lorg/ichthys/abyss/NetLog;->size(Ljava/io/File;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lorg/ichthys/abyss/NetLog;->displaySize(J)Ljava/lang/String;

    move-result-object v0

    const-string v5, "=== STALL"

    invoke-static {v1, v5}, Lorg/ichthys/abyss/NetLog;->lines(Ljava/io/File;Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "=== MARK"

    invoke-static {v1, v6}, Lorg/ichthys/abyss/NetLog;->lines(Ljava/io/File;Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-nez v2, :cond_49

    const/4 v2, 0x0

    goto :goto_4a

    :cond_49
    array-length v2, v2

    :goto_4a
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v4, v0, v5, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f04010a

    invoke-virtual {p0, v1, v0}, Lorg/ichthys/abyss/NetLogActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private share()V
    .registers 8

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/NetLog;->size(Ljava/io/File;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_19

    const v0, 0x7f040100

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_19
    const v0, 0x7f040107

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/NetLogActivity;->toast(Ljava/lang/String;)V

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "os.version"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "K4_UN1CA network debug log\nbuild: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nmodel: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nkernel: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nexported: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nrecording: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/String;)V

    const-string p0, "netlog-export"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f04010c

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->setTitle(I)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/NetLogActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, 0x7f040102

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x7f0400fa

    invoke-virtual {p0, v4, v3}, Lorg/ichthys/abyss/NetLogActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/Switch;

    invoke-direct {v2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    const v3, 0x7f04010d

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setText(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setTextSize(F)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    div-int/lit8 v3, p1, 0x2

    const/4 v4, 0x0

    invoke-virtual {v2, v4, p1, v4, v3}, Landroid/widget/Switch;->setPadding(IIII)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    new-instance v3, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->toggle:Landroid/widget/Switch;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v4, v4, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lorg/ichthys/abyss/NetLogActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const p1, 0x7f040103

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/NetLogActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const p1, 0x7f040109

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/NetLogActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const p1, 0x7f0400ff

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/NetLogActivity;)V

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/NetLogActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/NetLogActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogActivity;->refresh()V

    return-void
.end method
