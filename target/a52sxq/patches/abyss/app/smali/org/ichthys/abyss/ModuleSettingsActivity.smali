.class public final Lorg/ichthys/abyss/ModuleSettingsActivity;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;
    }
.end annotation


# static fields
.field static final EXTRA_ID:Ljava/lang/String; = "org.ichthys.abyss.extra.MODULE_ID"

.field private static final TAG:Ljava/lang/String; = "AbyssModules"


# instance fields
.field private mApprove:Landroid/widget/LinearLayout;

.field private mBaseline:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mBusy:Z

.field private mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

.field private mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

.field private mPage:Lorg/ichthys/abyss/Page;

.field private mPerms:Landroid/widget/LinearLayout;

.field private mSave:Landroid/view/View;

.field private mSpec:Lorg/ichthys/abyss/ModuleSpec;

.field private mStore:Lorg/ichthys/abyss/ModuleStore;


# direct methods
.method public static synthetic $r8$lambda$7X2HlhmALmQzmvyHo_0dTKOiktQ(Lorg/ichthys/abyss/ModuleSettingsActivity;ILandroid/content/Intent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->updatePicked(ILandroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8YM2MfvsHfjT8-9-X0rZbKTk4UM(Lorg/ichthys/abyss/ModuleSettingsActivity;ZLjava/util/Map;Z)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$commit$0(ZLjava/util/Map;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$BaV7gO3QKGEs2QFkCmdSdaGbvo4(Lorg/ichthys/abyss/ModuleSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$refreshPermissions$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$FprcePcgaCehyw1LzTdZAzUoT3c(Lorg/ichthys/abyss/ModuleSettingsActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MuaOfdgP-WvbLERyxnMob1qXMe4(Lorg/ichthys/abyss/ModuleSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->pickUpdate()V

    return-void
.end method

.method public static synthetic $r8$lambda$OAzmOOqwXT_08_RFAOY0NmI5KP8(Lorg/ichthys/abyss/ModuleSettingsActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$commit$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$R9eCgk0_Rwe28OZLcIsplMImlo4(Lorg/ichthys/abyss/ModuleSettingsActivity;ILandroid/content/Intent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$actions$0(ILandroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TFZbpdqNUBhwywVGRknYTGciIsk(Lorg/ichthys/abyss/ModuleSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$actions$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$XU1rjNBiUh616STqJMEBwv_T1-w(Lorg/ichthys/abyss/ModuleSettingsActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$actions$2(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hs-ROsJcPNwVAyN0M7S51D9HyeY(Lorg/ichthys/abyss/ModuleSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->lambda$commit$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$tH9yc8OCV07SqtMabQSmydidbrA(Lorg/ichthys/abyss/ModuleSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->refreshPermissions()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private actions()V
    .registers 6

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v1, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/Page;->registerResult(ILorg/ichthys/abyss/Page$Result;)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v1, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/Page;->registerResult(ILorg/ichthys/abyss/Page$Result;)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    const v2, 0x7f04000b

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f04000c

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    invoke-virtual {v0, v2, v3, v4}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    const v2, 0x7f04007d

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f01000a

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 2

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private commit(ZLjava/util/Map;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    iget-boolean v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda10;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;ZLjava/util/Map;Z)V

    const-string p0, "abyss-module-settings"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private synthetic lambda$actions$0(ILandroid/content/Intent;)V
    .registers 4

    const/4 v0, -0x1

    if-ne p1, v0, :cond_20

    if-nez p2, :cond_7

    const/4 p1, 0x0

    goto :goto_d

    :cond_7
    const-string p1, "org.ichthys.abyss.extra.MODULE_ID"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_d
    if-eqz p1, :cond_1a

    iget-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object p2, p2, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    goto :goto_20

    :cond_1a
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->recreate()V

    :cond_20
    :goto_20
    return-void
.end method

.method private synthetic lambda$actions$1()V
    .registers 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v1}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f04007f

    invoke-virtual {p0, v2, v1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f04007e

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    const p0, 0x7f04007d

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x7f04002d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$actions$2(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->remove()V

    return-void
.end method

.method private synthetic lambda$commit$0(ZLjava/util/Map;Z)V
    .registers 12

    if-eqz p1, :cond_a

    :try_start_2
    iget-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mStore:Lorg/ichthys/abyss/ModuleStore;

    iget-object p3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {p2, p3}, Lorg/ichthys/abyss/ModuleStore;->uninstall(Lorg/ichthys/abyss/ModuleStore$Installed;)V

    goto :goto_1b

    :cond_a
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mStore:Lorg/ichthys/abyss/ModuleStore;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBaseline:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v7}, Lorg/ichthys/abyss/ModuleStore;->save(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/util/Map;ZJ)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_1b} :catch_24
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1b} :catch_24

    :goto_1b
    new-instance p2, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;Z)V

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_24
    move-exception v0

    move-object p1, v0

    iget-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object p2, p2, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "module change failed: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "AbyssModules"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance p1, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$commit$1()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_14

    const v0, 0x7f040083

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_14
    return-void
.end method

.method private synthetic lambda$commit$2(Z)V
    .registers 3

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    if-eqz p1, :cond_20

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f040080

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    goto :goto_28

    :cond_20
    const p1, 0x7f040084

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    :goto_28
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .registers 2

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->save(Z)V

    return-void
.end method

.method private synthetic lambda$refreshPermissions$0()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->save(Z)V

    return-void
.end method

.method private newOrigins(Ljava/util/Map;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    invoke-virtual {v0, p1}, Lorg/ichthys/abyss/ModuleSpec;->netOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore$Installed;->approvedNet()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method private pickUpdate()V
    .registers 5

    iget-boolean v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    if-eqz v0, :cond_5

    goto :goto_4a

    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "application/octet-stream"

    const-string v2, "application/x-abyss-app"

    const-string v3, "application/zip"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :try_start_28
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/Page;->startForResult(Landroid/content/Intent;I)V
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception v0

    const-string v1, "AbyssModules"

    const-string v2, "could not open document picker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    instance-of v0, v0, Landroid/content/ActivityNotFoundException;

    if-eqz v0, :cond_3f

    const v0, 0x7f040076

    goto :goto_42

    :cond_3f
    const v0, 0x7f04005b

    :goto_42
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_4a
    return-void
.end method

.method static readForForm(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleStore;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1b

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    :cond_1b
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->readSettings(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_1f} :catch_20
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_1f} :catch_20

    return-object p0

    :catch_20
    move-exception p0

    const-string p1, "AbyssModules"

    const-string v0, "Reading module settings"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private refreshPermissions()V
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPerms:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleUi;->words(Landroid/content/Context;)Lorg/ichthys/abyss/ModuleSpec$Words;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/ModuleSpec;->permissions(Ljava/util/Map;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/ModuleSpec$Permission;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPerms:Landroid/widget/LinearLayout;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleSpec$Permission;->words:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lorg/ichthys/abyss/ModuleUi;->body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    goto :goto_19

    :cond_3b
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mApprove:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->newOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSave:Landroid/view/View;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4f

    move v2, v3

    goto :goto_51

    :cond_4f
    const/16 v2, 0x8

    :goto_51
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_96

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v0, ", "

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mApprove:Landroid/widget/LinearLayout;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleSpec;->isLan(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_77

    const v1, 0x7f040074

    goto :goto_7a

    :cond_77
    const v1, 0x7f040075

    :goto_7a
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/ichthys/abyss/ModuleUi;->warn(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mApprove:Landroid/widget/LinearLayout;

    const v1, 0x7f040062

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda9;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/ModuleUi;->hold(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;)Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    :cond_96
    return-void
.end method

.method private remove()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->commit(ZLjava/util/Map;Z)V

    return-void
.end method

.method private save(Z)V
    .registers 5

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->validate()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->newOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    if-nez v1, :cond_21

    if-nez p1, :cond_21

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->refreshPermissions()V

    return-void

    :cond_21
    const/4 p1, 0x0

    invoke-direct {p0, p1, v0, v2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->commit(ZLjava/util/Map;Z)V

    return-void
.end method

.method private static treePreview(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_16

    check-cast p0, Ljava/lang/String;

    const-string v0, "[0-9a-fA-F]{64}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const-string p0, "?"

    return-object p0
.end method

.method private updatePicked(ILandroid/content/Intent;)V
    .registers 5

    const/4 v0, -0x1

    if-ne p1, v0, :cond_3a

    if-eqz p2, :cond_3a

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_c

    goto :goto_3a

    :cond_c
    :try_start_c
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/ModuleInstallActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p1, p2, v0}, Lorg/ichthys/abyss/Page;->startForResult(Landroid/content/Intent;I)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception p1

    const-string p2, "AbyssModules"

    const-string v0, "could not open module installer"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const p1, 0x7f04005b

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3a
    :goto_3a
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz p0, :cond_a

    invoke-virtual {p0, p1, p2, p3}, Lorg/ichthys/abyss/Page;->onActivityResult(IILandroid/content/Intent;)V

    :cond_a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    new-instance v0, Lorg/ichthys/abyss/ModuleStore;

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/abyss"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mStore:Lorg/ichthys/abyss/ModuleStore;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "org.ichthys.abyss.extra.MODULE_ID"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_28

    const/4 v0, 0x0

    goto :goto_2e

    :cond_28
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mStore:Lorg/ichthys/abyss/ModuleStore;

    invoke-virtual {v1, v0}, Lorg/ichthys/abyss/ModuleStore;->get(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleStore$Installed;

    move-result-object v0

    :goto_2e
    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    const/4 v1, 0x1

    if-nez v0, :cond_42

    new-instance p1, Lorg/ichthys/abyss/Page;

    const v0, 0x7f040061

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0, v1}, Lorg/ichthys/abyss/Page;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;Z)V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    return-void

    :cond_42
    new-instance v0, Lorg/ichthys/abyss/Page;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v2, v1}, Lorg/ichthys/abyss/Page;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;Z)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "module:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lorg/ichthys/abyss/Page;->restoreResults(Landroid/os/Bundle;Ljava/lang/String;)V

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->fingerprint()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v3, v3, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    const-string v4, "category"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "?"

    const/4 v5, 0x0

    if-nez p1, :cond_87

    move-object v6, v4

    goto :goto_a6

    :cond_87
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xf

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u2026"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_a6
    filled-new-array {v2, v3, v6}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f040081

    invoke-virtual {p0, v3, v2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const v0, 0x7f01000a

    :try_start_b7
    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->spec()Lorg/ichthys/abyss/ModuleSpec;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;
    :try_end_bf
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_b7 .. :try_end_bf} :catch_202
    .catch Ljava/lang/RuntimeException; {:try_start_b7 .. :try_end_bf} :catch_202

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    const-string v3, "about"

    invoke-static {v2, v3}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d0

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v2}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_d0
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mStore:Lorg/ichthys/abyss/ModuleStore;

    iget-object v6, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    invoke-static {v3, v6}, Lorg/ichthys/abyss/ModuleSettingsActivity;->readForForm(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object v3

    if-nez v3, :cond_fa

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p1, v5}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p1

    const v1, 0x7f040091

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v5, v1}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->actions()V

    return-void

    :cond_fa
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object v0

    iput-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBaseline:Ljava/util/Map;

    instance-of v6, v0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;

    if-eqz v6, :cond_118

    check-cast v0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;

    iget-object v6, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v0, v6}, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->matches(Lorg/ichthys/abyss/ModuleStore$Installed;)Z

    move-result v6

    if-eqz v6, :cond_118

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->baseline:Ljava/util/Map;

    invoke-interface {v6, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_118

    iget-object v3, v0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->values:Ljava/util/Map;

    :cond_118
    new-instance v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    iget-object v6, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSpec:Lorg/ichthys/abyss/ModuleSpec;

    invoke-direct {v0, v2, v6, v3}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;-><init>(Landroid/view/ViewGroup;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    new-instance v3, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    invoke-virtual {v0, v3}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->setOnChange(Ljava/lang/Runnable;)V

    const v0, 0x7f04008e

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mApprove:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mApprove:Landroid/widget/LinearLayout;

    invoke-static {p0, v5}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f040082

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$$ExternalSyntheticLambda8;-><init>(Lorg/ichthys/abyss/ModuleSettingsActivity;)V

    const/16 v6, 0x10

    invoke-static {v2, v0, v3, v6}, Lorg/ichthys/abyss/ModuleUi;->button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mSave:Landroid/view/View;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v3, 0x7f040089

    invoke-virtual {v0, v3}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    new-instance v0, Lorg/ichthys/abyss/CapturesRows;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v3, v3, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-static {v3}, Lorg/ichthys/abyss/CapturesRows;->of(Ljava/lang/String;)Ljava/util/function/Predicate;

    move-result-object v3

    invoke-direct {v0, v2, v3, v5}, Lorg/ichthys/abyss/CapturesRows;-><init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Predicate;Z)V

    const v2, 0x7f040008

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/CapturesRows;->build(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPerms:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v2, 0x7f040086

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPerms:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->refreshPermissions()V

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v3, "source"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v3, v3, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    iget-object v5, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v5, v5, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v6, "installed_at"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    if-eqz v2, :cond_1cd

    const-string v6, "name"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1cd

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1cf

    :cond_1cd
    const-string v2, "file"

    :goto_1cf
    iget-object v6, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v6, v6, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v7, "tree_sha256"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lorg/ichthys/abyss/ModuleSettingsActivity;->treePreview(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-nez p1, :cond_1e0

    move-object p1, v4

    :cond_1e0
    filled-new-array {v3, v5, v2, v6, p1}, [Ljava/lang/Object;

    move-result-object p1

    const v2, 0x7f04005e

    invoke-virtual {p0, v2, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    const v1, 0x7f040087

    invoke-virtual {p1, v1}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->actions()V

    return-void

    :catch_202
    move-exception p1

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v1, v5}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v2, 0x7f04005a

    invoke-virtual {p0, v2, p1}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v5, p1}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleSettingsActivity;->actions()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page;->refresh()V

    :cond_a
    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBusy:Z

    if-eqz v0, :cond_9

    goto :goto_19

    :cond_9
    new-instance v0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mMod:Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mBaseline:Ljava/util/Map;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mForm:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->draft()Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;-><init>(Lorg/ichthys/abyss/ModuleStore$Installed;Ljava/util/Map;Ljava/util/Map;)V

    return-object v0

    :cond_19
    :goto_19
    const/4 p0, 0x0

    return-object p0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lorg/ichthys/abyss/Page;->saveResults(Landroid/os/Bundle;)V

    :cond_7
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
