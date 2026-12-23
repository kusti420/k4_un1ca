.class public final Lorg/ichthys/abyss/ModuleInstallActivity;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleInstallActivity$Install;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AbyssModules"


# instance fields
.field private mCol:Landroid/widget/LinearLayout;

.field private mFileName:Ljava/lang/String;

.field private mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

.field private mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

.field private mOld:Lorg/ichthys/abyss/ModuleStore$Installed;

.field private mPerms:Landroid/widget/LinearLayout;

.field private mPkg:Lorg/ichthys/abyss/ModulePackage;

.field private mSpec:Lorg/ichthys/abyss/ModuleSpec;


# direct methods
.method public static synthetic $r8$lambda$G_u0imIZ70Jfvo9XsplkjTGpc0M(Lorg/ichthys/abyss/ModuleInstallActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->cancel()V

    return-void
.end method

.method public static synthetic $r8$lambda$KkD6qeXiP86-5GROpSGmvKrWDS4(Lorg/ichthys/abyss/ModuleInstallActivity;Landroid/net/Uri;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->lambda$onCreate$0(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N7sO5OlbGh0aZcCVM2_T3FZAEGE(Lorg/ichthys/abyss/ModuleInstallActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->lambda$load$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ajbLDtP30pf946D5kTmUbNHPz5E(Lorg/ichthys/abyss/ModuleInstallActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->install()V

    return-void
.end method

.method public static synthetic $r8$lambda$cnrb-EpN3Bw3d_nijtBHiIGYqwU(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleInstallActivity;->lambda$load$0(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    return-void
.end method

.method public static synthetic $r8$lambda$da9i35Z4vljDPqqOIfT2NBrAwU0(Lorg/ichthys/abyss/ModuleInstallActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->lambda$show$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mnJvnVOPtmqX84xR-hdlwaskdV0(Lorg/ichthys/abyss/ModuleInstallActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->showPermissions()V

    return-void
.end method

.method public static synthetic $r8$lambda$nbXeHIZtAEfIvOdiR7jwx6u1HyU(Lorg/ichthys/abyss/ModuleInstallActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->lambda$refuse$0(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomplete(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->complete(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private bind(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V
    .registers 4

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    iput-object p0, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->owner:Lorg/ichthys/abyss/ModuleInstallActivity;

    iget-boolean v0, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->done:Z

    if-eqz v0, :cond_c

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->complete(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V

    return-void

    :cond_c
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleSpec;->name:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    new-instance p1, Landroid/widget/ProgressBar;

    invoke-direct {p1, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const/16 v1, 0x18

    invoke-static {p0, v1}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private cancel()V
    .registers 2

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->finish()V

    :cond_13
    return-void
.end method

.method private static compareNumber(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    const-string v0, "^0+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_1b

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    const-string v0, "\\+"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    const-string v4, "-"

    invoke-virtual {v2, v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v1, v2, v3

    const-string v4, "\\."

    const/4 v5, -0x1

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    aget-object v6, v0, v3

    invoke-virtual {v6, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->numericCore([Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_98

    invoke-static {v6}, Lorg/ichthys/abyss/ModuleInstallActivity;->numericCore([Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_36

    goto :goto_98

    :cond_36
    move p0, v3

    :goto_37
    const/4 p1, 0x3

    if-ge p0, p1, :cond_48

    aget-object p1, v1, p0

    aget-object v7, v6, p0

    invoke-static {p1, v7}, Lorg/ichthys/abyss/ModuleInstallActivity;->compareNumber(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_45

    return p1

    :cond_45
    add-int/lit8 p0, p0, 0x1

    goto :goto_37

    :cond_48
    array-length p0, v2

    const/4 p1, 0x1

    if-eq p0, p1, :cond_95

    array-length p0, v0

    if-ne p0, p1, :cond_50

    goto :goto_95

    :cond_50
    aget-object p0, v2, p1

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    aget-object v0, v0, p1

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    :goto_5c
    array-length v1, p0

    array-length v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v3, v1, :cond_91

    aget-object v1, p0, v3

    const-string v2, "[0-9]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    aget-object v4, v0, v3

    invoke-virtual {v4, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eq v1, v2, :cond_78

    if-eqz v1, :cond_77

    return v5

    :cond_77
    return p1

    :cond_78
    if-eqz v1, :cond_83

    aget-object v1, p0, v3

    aget-object v2, v0, v3

    invoke-static {v1, v2}, Lorg/ichthys/abyss/ModuleInstallActivity;->compareNumber(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    goto :goto_8b

    :cond_83
    aget-object v1, p0, v3

    aget-object v2, v0, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    :goto_8b
    if-eqz v1, :cond_8e

    return v1

    :cond_8e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5c

    :cond_91
    array-length p0, p0

    array-length p1, v0

    :goto_93
    sub-int/2addr p0, p1

    return p0

    :cond_95
    :goto_95
    array-length p0, v0

    array-length p1, v2

    goto :goto_93

    :cond_98
    :goto_98
    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->legacyOrder(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private complete(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->owner:Lorg/ichthys/abyss/ModuleInstallActivity;

    iget-boolean v1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->success:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_35

    iget-object v0, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec;->name:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f04006e

    invoke-virtual {p0, v1, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    const-string v1, "org.ichthys.abyss.extra.MODULE_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->finish()V

    return-void

    :cond_35
    iget-object v1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->fileName:Ljava/lang/String;

    iput-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mFileName:Ljava/lang/String;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->pkg:Lorg/ichthys/abyss/ModulePackage;

    iget-object v3, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->old:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-direct {p0, v1, v3, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->show(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    const p1, 0x7f04006b

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private detach()V
    .registers 2

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->owner:Lorg/ichthys/abyss/ModuleInstallActivity;

    if-ne v0, p0, :cond_d

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->owner:Lorg/ichthys/abyss/ModuleInstallActivity;

    :cond_d
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    :try_start_0
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_3b

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    :try_start_e
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_12} :catch_39

    if-eqz p0, :cond_33

    :try_start_14
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_33

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_25

    if-eqz p0, :cond_24

    :try_start_21
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_24} :catch_39

    :cond_24
    return-object p1

    :catchall_25
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_32

    :try_start_29
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_32

    :catchall_2d
    move-exception v0

    move-object p0, v0

    :try_start_2f
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    throw p1

    :cond_33
    if-eqz p0, :cond_55

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_38} :catch_39

    goto :goto_55

    :catch_39
    move-exception v0

    goto :goto_3d

    :catch_3b
    move-exception v0

    move-object v1, p1

    :goto_3d
    move-object p0, v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "display name of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AbyssModules"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_55
    :goto_55
    const/4 p0, 0x0

    return-object p0
.end method

.method private install()V
    .registers 9

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    if-nez v0, :cond_3f

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3f

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->validate()Z

    move-result v0

    if-nez v0, :cond_19

    goto :goto_3f

    :cond_19
    new-instance v1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mPkg:Lorg/ichthys/abyss/ModulePackage;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object v4, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mOld:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v5, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mFileName:Ljava/lang/String;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v6

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->draft()Ljava/util/Map;

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lorg/ichthys/abyss/ModuleInstallActivity$Install;-><init>(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    invoke-direct {p0, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->bind(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V

    new-instance p0, Ljava/lang/Thread;

    const-string v0, "abyss-module-install"

    invoke-direct {p0, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    :cond_3f
    :goto_3f
    return-void
.end method

.method private synthetic lambda$load$0(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleInstallActivity;->show(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    return-void
.end method

.method private synthetic lambda$load$1(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->refuse(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/net/Uri;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->load(Landroid/net/Uri;)V

    return-void
.end method

.method private synthetic lambda$refuse$0(Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$show$0(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->cancel()V

    return-void
.end method

.method private static legacyOrder(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    const-string v0, "[-+]"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    const-string v4, "\\."

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_1a
    const/4 v1, 0x3

    if-ge v3, v1, :cond_3f

    array-length v1, v2

    const-wide/16 v4, 0x0

    if-ge v3, v1, :cond_29

    aget-object v1, v2, v3

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->parse(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_2a

    :cond_29
    move-wide v6, v4

    :goto_2a
    array-length v1, v0

    if-ge v3, v1, :cond_33

    aget-object v1, v0, v3

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->parse(Ljava/lang/String;)J

    move-result-wide v4

    :cond_33
    cmp-long v1, v6, v4

    if-eqz v1, :cond_3c

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    :cond_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_3f
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-ne v1, v0, :cond_50

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_50
    if-eqz v1, :cond_54

    const/4 p0, -0x1

    return p0

    :cond_54
    const/4 p0, 0x1

    return p0
.end method

.method private load(Landroid/net/Uri;)V
    .registers 8

    :try_start_0
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_8
    .catch Lorg/ichthys/abyss/ModulePackage$Refused; {:try_start_0 .. :try_end_8} :catch_7c
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_0 .. :try_end_8} :catch_6b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_4b

    if-eqz v0, :cond_38

    :try_start_a
    invoke-static {v0}, Lorg/ichthys/abyss/ModulePackage;->read(Ljava/io/InputStream;)Lorg/ichthys/abyss/ModulePackage;

    move-result-object v1

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->servedFeatures()Ljava/util/Set;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/ModuleSpec;->parse(Lorg/ichthys/abyss/ModulePackage;Ljava/util/Set;)Lorg/ichthys/abyss/ModuleSpec;

    move-result-object v2

    new-instance v3, Lorg/ichthys/abyss/ModuleStore;

    new-instance v4, Ljava/io/File;

    const-string v5, "/data/misc/abyss"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    iget-object v4, v2, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/ModuleStore;->get(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleStore$Installed;

    move-result-object v3

    new-instance v4, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v1, v2, v3}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/ModuleInstallActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_30
    .catchall {:try_start_a .. :try_end_30} :catchall_36

    if-eqz v0, :cond_35

    :try_start_32
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_35
    .catch Lorg/ichthys/abyss/ModulePackage$Refused; {:try_start_32 .. :try_end_35} :catch_7c
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_32 .. :try_end_35} :catch_6b
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_35} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_35} :catch_4b

    :cond_35
    return-void

    :catchall_36
    move-exception v1

    goto :goto_40

    :cond_38
    :try_start_38
    new-instance v1, Ljava/io/IOException;

    const-string v2, "no stream"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_36

    :goto_40
    if-eqz v0, :cond_4a

    :try_start_42
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_4a

    :catchall_46
    move-exception v0

    :try_start_47
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4a
    :goto_4a
    throw v1
    :try_end_4b
    .catch Lorg/ichthys/abyss/ModulePackage$Refused; {:try_start_47 .. :try_end_4b} :catch_7c
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_47 .. :try_end_4b} :catch_6b
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4b} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4b} :catch_4b

    :catch_4b
    move-exception v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "AbyssModules"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const p1, 0x7f040092

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_81

    :catch_6b
    move-exception p1

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleSpec$Invalid;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f040070

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_81

    :catch_7c
    move-exception p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->refusalMessage(Lorg/ichthys/abyss/ModulePackage$Refused;)Ljava/lang/String;

    move-result-object p1

    :goto_81
    new-instance v0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static numericCore([Ljava/lang/String;)Z
    .registers 5

    array-length v0, p0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_22

    aget-object v0, p0, v2

    const-string v1, "[0-9]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    aget-object v3, p0, v0

    invoke-virtual {v3, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_22

    const/4 v3, 0x2

    aget-object p0, p0, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_22

    return v0

    :cond_22
    return v2
.end method

.method private static parse(Ljava/lang/String;)J
    .registers 3

    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide v0

    :catch_5
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private refusalMessage(Lorg/ichthys/abyss/ModulePackage$Refused;)Ljava/lang/String;
    .registers 5

    iget-object v0, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->template:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_14e

    goto/16 :goto_ba

    :sswitch_f
    const-string v1, "The file has \"%1$s\" twice."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_ba

    :cond_19
    const/16 v2, 0xd

    goto/16 :goto_ba

    :sswitch_1d
    const-string v1, "\"%1$s\" is in the file but not signed."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    goto/16 :goto_ba

    :cond_27
    const/16 v2, 0xc

    goto/16 :goto_ba

    :sswitch_2b
    const-string v1, "SIGNATURE lists files out of order."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    goto/16 :goto_ba

    :cond_35
    const/16 v2, 0xb

    goto/16 :goto_ba

    :sswitch_39
    const-string v1, "SIGNATURE is not an Abyss app signature (#abyss-tree v1)."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    goto/16 :goto_ba

    :cond_43
    const/16 v2, 0xa

    goto/16 :goto_ba

    :sswitch_47
    const-string v1, "Not signed: the file has no SIGNATURE."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    goto/16 :goto_ba

    :cond_51
    const/16 v2, 0x9

    goto/16 :goto_ba

    :sswitch_55
    const-string v1, "\"%1$s\" is signed but missing from the file."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    goto/16 :goto_ba

    :cond_5f
    const/16 v2, 0x8

    goto/16 :goto_ba

    :sswitch_63
    const-string v1, "\"%1$s\" was changed after it was signed."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    goto :goto_ba

    :cond_6c
    const/4 v2, 0x7

    goto :goto_ba

    :sswitch_6e
    const-string v1, "Too big (at most 4 MiB)."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    goto :goto_ba

    :cond_77
    const/4 v2, 0x6

    goto :goto_ba

    :sswitch_79
    const-string v1, "\"%1$s\" is too big (at most 1 MiB)."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_82

    goto :goto_ba

    :cond_82
    const/4 v2, 0x5

    goto :goto_ba

    :sswitch_84
    const-string v1, "Too many files (at most %1$s)."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8d

    goto :goto_ba

    :cond_8d
    const/4 v2, 0x4

    goto :goto_ba

    :sswitch_8f
    const-string v1, "SIGNATURE line %1$s is malformed."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_98

    goto :goto_ba

    :cond_98
    const/4 v2, 0x3

    goto :goto_ba

    :sswitch_9a
    const-string v1, "Too big (at most %1$s files, 4 MiB)."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a3

    goto :goto_ba

    :cond_a3
    const/4 v2, 0x2

    goto :goto_ba

    :sswitch_a5
    const-string v1, "A file name in it is not allowed: \"%1$s\"."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ae

    goto :goto_ba

    :cond_ae
    const/4 v2, 0x1

    goto :goto_ba

    :sswitch_b0
    const-string v1, "Signature not valid: %1$s."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b9

    goto :goto_ba

    :cond_b9
    const/4 v2, 0x0

    :goto_ba
    packed-switch v2, :pswitch_data_188

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModulePackage$Refused;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_c2
    const v0, 0x7f040134

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_cc
    const v0, 0x7f04013e

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_d6
    const v0, 0x7f04013a

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_e0
    const v0, 0x7f040136

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_ea
    const v0, 0x7f04013f

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_f4
    const v0, 0x7f040139

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_fe
    const v0, 0x7f040132

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_108
    const v0, 0x7f04013d

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_112
    const v0, 0x7f040135

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_11c
    const v0, 0x7f040133

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_126
    const v0, 0x7f040138

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_130
    const v0, 0x7f040137

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_13a
    const v0, 0x7f04013b

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_144
    const v0, 0x7f04013c

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_14e
    .sparse-switch
        -0x7b0ca31a -> :sswitch_b0
        -0x660dd7ac -> :sswitch_a5
        -0x5e1566f3 -> :sswitch_9a
        -0x31847038 -> :sswitch_8f
        0xd9a519a -> :sswitch_84
        0x1486702b -> :sswitch_79
        0x21707753 -> :sswitch_6e
        0x21fe1408 -> :sswitch_63
        0x37c2866f -> :sswitch_55
        0x4175df89 -> :sswitch_47
        0x611ea96b -> :sswitch_39
        0x7208ba3b -> :sswitch_2b
        0x7ae0dcd1 -> :sswitch_1d
        0x7f5c0666 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_188
    .packed-switch 0x0
        :pswitch_144
        :pswitch_13a
        :pswitch_130
        :pswitch_126
        :pswitch_11c
        :pswitch_112
        :pswitch_108
        :pswitch_fe
        :pswitch_f4
        :pswitch_ea
        :pswitch_e0
        :pswitch_d6
        :pswitch_cc
        :pswitch_c2
    .end packed-switch
.end method

.method private refuse(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v1, 0x7f04005c

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mFileName:Ljava/lang/String;

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {v1, v0}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_1a
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v0, 0x7f04005e

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;)V

    const/16 p0, 0x1c

    invoke-static {p1, v0, v1, p0}, Lorg/ichthys/abyss/ModuleUi;->button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;

    return-void
.end method

.method private show(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 9

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mPkg:Lorg/ichthys/abyss/ModulePackage;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mOld:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    iget-object v1, p2, Lorg/ichthys/abyss/ModuleSpec;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    iget-object v1, p2, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    iget-object v2, p2, Lorg/ichthys/abyss/ModuleSpec;->category:Ljava/lang/String;

    iget-object v3, p2, Lorg/ichthys/abyss/ModuleSpec;->authors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_23

    const-string v3, "?"

    goto :goto_2b

    :cond_23
    const-string v3, ", "

    iget-object v4, p2, Lorg/ichthys/abyss/ModuleSpec;->authors:Ljava/util/List;

    invoke-static {v3, v4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    :goto_2b
    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f040090

    invoke-virtual {p0, v2, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    iget-object v1, p2, Lorg/ichthys/abyss/ModuleSpec;->about:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    if-eqz p3, :cond_88

    iget-object v0, p2, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    invoke-virtual {p3}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p3}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v1

    if-lez v0, :cond_60

    iget-object v2, p2, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f040093

    invoke-virtual {p0, v2, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    :cond_60
    if-nez v0, :cond_6e

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f04007d

    invoke-virtual {p0, v2, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    :cond_6e
    iget-object v2, p2, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f040060

    invoke-virtual {p0, v2, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_7b
    if-gez v0, :cond_83

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->warn(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    goto :goto_88

    :cond_83
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_88
    :goto_88
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v1, 0x7f04008b

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleUi;->card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p1, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object v1, v1, Lorg/ichthys/abyss/SshSig$Signer;->fingerprint:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    iget-object v1, p1, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object v1, v1, Lorg/ichthys/abyss/SshSig$Signer;->keyType:Ljava/lang/String;

    iget-object v3, p1, Lorg/ichthys/abyss/ModulePackage;->files:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x7f040061

    invoke-virtual {p0, v4, v3}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz p3, :cond_ee

    invoke-virtual {p3}, Lorg/ichthys/abyss/ModuleStore$Installed;->fingerprint()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_ee

    invoke-virtual {p3}, Lorg/ichthys/abyss/ModuleStore$Installed;->fingerprint()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p1, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object p1, p1, Lorg/ichthys/abyss/SshSig$Signer;->fingerprint:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ee

    goto :goto_ef

    :cond_ee
    move v2, v1

    :goto_ef
    if-eqz v2, :cond_104

    invoke-virtual {p3}, Lorg/ichthys/abyss/ModuleStore$Installed;->fingerprint()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v3, 0x7f040071

    invoke-virtual {p0, v3, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->warn(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    goto :goto_114

    :cond_104
    if-eqz p3, :cond_10a

    const p1, 0x7f040073

    goto :goto_10d

    :cond_10a
    const p1, 0x7f040072

    :goto_10d
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :goto_114
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v0, 0x7f040087

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/ichthys/abyss/ModuleUi;->section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleUi;->card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mPerms:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v0, 0x7f04008a

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/ichthys/abyss/ModuleUi;->section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleUi;->card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lorg/ichthys/abyss/ModuleStore;

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    if-eqz v3, :cond_14d

    iget-object v0, v3, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->draft:Ljava/util/Map;

    goto :goto_159

    :cond_14d
    if-eqz p3, :cond_154

    invoke-static {v0, p2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->readForForm(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object v0

    goto :goto_159

    :cond_154
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_159
    if-nez v0, :cond_166

    const p1, 0x7f040092

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->refuse(Ljava/lang/String;)V

    return-void

    :cond_166
    new-instance v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-direct {v3, p1, p2, v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;-><init>(Landroid/view/ViewGroup;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V

    iput-object v3, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    new-instance p2, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;)V

    invoke-virtual {v3, p2}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->setOnChange(Ljava/lang/Runnable;)V

    const p2, 0x7f04008f

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->showPermissions()V

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const p2, 0x7f04006a

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p0, p2}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    if-nez p3, :cond_1a0

    const p2, 0x7f040066

    goto :goto_1a3

    :cond_1a0
    const p2, 0x7f040069

    :goto_1a3
    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;)V

    invoke-static {p1, p2, p3}, Lorg/ichthys/abyss/ModuleUi;->hold(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;)Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    move-result-object p1

    if-eqz v2, :cond_1bb

    invoke-virtual {p1, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setEnabled(Z)V

    const p2, 0x3ecccccd    # 0.4f

    invoke-virtual {p1, p2}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setAlpha(F)V

    :cond_1bb
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const p2, 0x7f04002d

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;)V

    const/16 p0, 0xc

    invoke-static {p1, p2, p3, p0}, Lorg/ichthys/abyss/ModuleUi;->button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;

    return-void
.end method

.method private showPermissions()V
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mPerms:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    goto :goto_57

    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    if-nez v0, :cond_12

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v0

    :goto_16
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleUi;->words(Landroid/content/Context;)Lorg/ichthys/abyss/ModuleSpec$Words;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/ModuleSpec;->permissions(Ljava/util/Map;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/ModuleSpec$Permission;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mPerms:Landroid/widget/LinearLayout;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleSpec$Permission;->words:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lorg/ichthys/abyss/ModuleUi;->body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_4c

    move v1, v3

    goto :goto_52

    :cond_4c
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v1

    :goto_52
    invoke-virtual {v2, v3, v1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    move v1, v3

    goto :goto_25

    :cond_57
    :goto_57
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->cancel()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleUi;->page(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;)V

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    if-eqz v0, :cond_25

    check-cast p1, Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->bind(Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V

    return-void

    :cond_25
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mCol:Landroid/widget/LinearLayout;

    const v0, 0x7f04005d

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/ichthys/abyss/ModuleUi;->title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_3f

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->finish()V

    return-void

    :cond_3f
    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mFileName:Ljava/lang/String;

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity;Landroid/net/Uri;)V

    const-string p0, "abyss-module-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onDestroy()V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->detach()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->detach()V

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleInstallActivity;->mInstall:Lorg/ichthys/abyss/ModuleInstallActivity$Install;

    return-object p0
.end method
