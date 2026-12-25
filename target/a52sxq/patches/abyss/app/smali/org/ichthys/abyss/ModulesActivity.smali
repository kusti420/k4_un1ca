.class public final Lorg/ichthys/abyss/ModulesActivity;
.super Landroid/app/Activity;


# static fields
.field private static final REQ_INSTALL:I = 0x2

.field private static final REQ_PICK:I = 0x1

.field private static final TAG:Ljava/lang/String; = "AbyssModules"


# instance fields
.field private mList:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$4HIBntA4zE6WcfyBvNjBGbylk1E(Lorg/ichthys/abyss/ModulesActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6zQrhTsMRoIFWmqUHpa3EiSaw3s(Lorg/ichthys/abyss/ModulesActivity;Lorg/ichthys/abyss/ModuleStore$Installed;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModulesActivity;->lambda$refresh$0(Lorg/ichthys/abyss/ModuleStore$Installed;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NHgmohVo2FfOjLwEhj1SSql8dT8(Lorg/ichthys/abyss/ModulesActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addSource()V
    .registers 3

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f040058

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x7f040059

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/ModulesActivity;->pick()V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/ModulesActivity;->addSource()V

    return-void
.end method

.method private synthetic lambda$refresh$0(Lorg/ichthys/abyss/ModuleStore$Installed;Landroid/view/View;)V
    .registers 4

    new-instance p2, Landroid/content/Intent;

    const-class v0, Lorg/ichthys/abyss/ModuleSettingsActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "org.ichthys.abyss.extra.MODULE_ID"

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static needsSetup(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleStore$Installed;)Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->spec()Lorg/ichthys/abyss/ModuleSpec;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->readSettings(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object p0

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v1

    if-nez v1, :cond_e

    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_31

    :cond_2f
    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    :goto_31
    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Setting;->check(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    iget-object p0, v0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;
    :try_end_39
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_0 .. :try_end_39} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_39} :catch_3c

    return-object p0

    :cond_3a
    const/4 p0, 0x0

    return-object p0

    :catch_3c
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private pick()V
    .registers 5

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

    const/4 v1, 0x1

    :try_start_24
    invoke-virtual {p0, v0, v1}, Lorg/ichthys/abyss/ModulesActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catch Landroid/content/ActivityNotFoundException; {:try_start_24 .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception v0

    const-string v1, "AbyssModules"

    const-string v2, "no document picker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const v0, 0x7f040076

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private refresh()V
    .registers 10

    iget-object v0, p0, Lorg/ichthys/abyss/ModulesActivity;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v0, Lorg/ichthys/abyss/ModuleStore;

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/abyss"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleStore;->list()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2d

    iget-object v0, p0, Lorg/ichthys/abyss/ModulesActivity;->mList:Landroid/widget/LinearLayout;

    const v1, 0x7f040078

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void

    :cond_2d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_31
    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->fingerprint()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v2, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    const-string v7, "category"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-nez v4, :cond_56

    const-string v4, "?"

    goto :goto_75

    :cond_56
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xf

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u2026"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_75
    filled-new-array {v5, v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x7f040081

    invoke-virtual {p0, v5, v4}, Lorg/ichthys/abyss/ModulesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2}, Lorg/ichthys/abyss/ModulesActivity;->needsSetup(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleStore$Installed;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a1

    const v6, 0x7f040073

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_a1
    iget-object v6, p0, Lorg/ichthys/abyss/ModulesActivity;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;

    invoke-direct {v8, p0, v2}, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModulesActivity;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    invoke-static {v6, v7, v4, v8}, Lorg/ichthys/abyss/ModuleUi;->row(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v2

    if-eqz v5, :cond_31

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v4, 0x7f01000a

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/ModulesActivity;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_31

    :cond_c5
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_28

    const/4 p1, -0x1

    if-ne p2, p1, :cond_28

    if-eqz p3, :cond_28

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_28

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-class p3, Lorg/ichthys/abyss/ModuleInstallActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModulesActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_28
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleUi;->page(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, 0x7f040090

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const v1, 0x7f04006e

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const v1, 0x7f040088

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleUi;->card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/ichthys/abyss/ModulesActivity;->mList:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/ModulesActivity;->mList:Landroid/widget/LinearLayout;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f040085

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi;->section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleUi;->card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, 0x7f04006b

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/ModulesActivity;)V

    invoke-static {v0, v1, v2, p1}, Lorg/ichthys/abyss/ModuleUi;->button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;

    const p1, 0x7f04006c

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const p1, 0x7f040058

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/ModulesActivity;)V

    const/16 p0, 0x10

    invoke-static {v0, p1, v1, p0}, Lorg/ichthys/abyss/ModuleUi;->button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;

    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lorg/ichthys/abyss/ModulesActivity;->refresh()V

    return-void
.end method
