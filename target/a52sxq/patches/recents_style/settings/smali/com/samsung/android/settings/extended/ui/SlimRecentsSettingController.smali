.class public Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SlimRecentsSettings"


# instance fields
.field private mPreference:Landroidx/preference/Preference;


# direct methods
.method static bridge synthetic -$$Nest$mcolorPicker(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->colorPicker(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfailed(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)Z
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->failed()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mid(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->id(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$midsOf(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/util/List;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->idsOf(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mput(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->put(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mputString(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->putString(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadApps(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->readApps()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->refresh()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private appsDialog(Landroid/content/Context;)V
    .locals 8

    :try_start_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->readApps()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->launchableApps()Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Z

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v0, :cond_0

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    iget-object v7, v7, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->label:Ljava/lang/CharSequence;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v1, v6

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    invoke-direct {p0, v7}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->id(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    aput-boolean v7, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    const/4 v6, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v6

    :goto_1
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;

    invoke-direct {v0, p0, v2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[Z)V

    invoke-virtual {p1, v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[ZLjava/util/List;Ljava/lang/String;Ljava/util/List;)V

    const p0, 0x104000a

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    invoke-virtual {p0, p1, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :catch_0
    move-object v1, p0

    invoke-direct {v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->failed()Z

    return-void
.end method

.method private appsSummary()Ljava/lang/CharSequence;
    .locals 6

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->readApps()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v4, 0x2f

    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_0

    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-virtual {v1, v4, v5}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    goto :goto_2

    :cond_1
    invoke-virtual {v1, v3, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    :goto_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->listSummary(Ljava/util/Locale;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private choiceDialog(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->choiceValues(Ljava/lang/String;)[I

    move-result-object v1

    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    array-length v5, v1

    if-ge v4, v5, :cond_0

    aget v5, v1, v4

    invoke-static {v3, v0, v5}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->choiceLabel(Ljava/util/Locale;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->defaultValue(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->get(I)I

    move-result v0

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->indexOf([II)I

    move-result v0

    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v4

    :goto_1
    invoke-virtual {v3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v3, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;

    invoke-direct {v3, p0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[I)V

    invoke-virtual {p1, v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    invoke-virtual {p0, p1, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private colorDialog(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v0

    const v1, 0xffffff

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->colorLabel(Ljava/util/Locale;I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->chooseColor(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;

    invoke-direct {v2, p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private colorPicker(Landroid/content/Context;)V
    .locals 7

    const v0, 0xffffff

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->get(I)I

    move-result v0

    :try_start_0
    new-instance v1, Landroidx/picker3/app/SeslColorPickerDialog;

    new-instance v3, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;

    invoke-direct {v3, p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->isAuto(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, -0x1

    :cond_0
    move v4, v0

    const/4 p0, 0x0

    new-array v5, p0, [I

    const/4 v6, 0x0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Landroidx/picker3/app/SeslColorPickerDialog;-><init>(Landroid/content/Context;Landroidx/picker3/app/SeslColorPickerDialog$OnColorSetListener;I[IZ)V

    invoke-virtual {v1}, Landroidx/picker3/app/SeslColorPickerDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    const-string p1, "SlimRecentsSettings"

    const-string v0, "colour picker"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private failed()Z
    .locals 3

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot confirm setting "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlimRecentsSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->tryAgain(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v1
.end method

.method private get(I)I
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private getString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private iconPackDialog(Landroid/content/Context;)V
    .locals 9

    :try_start_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->iconPacks()Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/String;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->defaultIcons(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v2, v5

    move v4, v5

    move v6, v4

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_1

    add-int/lit8 v7, v4, 0x1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    aget-object v8, v8, v3

    aput-object v8, v2, v7

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    aget-object v4, v4, v5

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v6, v7

    :cond_0
    move v4, v7

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v3

    :goto_1
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;

    invoke-direct {v0, p0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/util/List;)V

    invoke-virtual {p1, v2, v6, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    invoke-virtual {p0, p1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :catch_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->failed()Z

    return-void
.end method

.method private iconPackSummary()Ljava/lang/CharSequence;
    .locals 2

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->defaultIcons(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private iconPacks()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sget-object v2, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->ICON_PACK_ACTIONS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x80

    invoke-virtual {p0, v6, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    iget-object v7, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v6, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private id(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->sidebar(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, p1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->component:Ljava/lang/String;

    return-object p0

    :cond_0
    iget-object p0, p1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method private idsOf(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->id(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private key()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getPreferenceKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$iconPacks$0([Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x1

    aget-object p0, p0, v0

    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$launchableApps$0(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->label:Ljava/lang/CharSequence;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->label:Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private launchableApps()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    new-instance v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;-><init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController-IA;)V

    iget-object v6, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iput-object v6, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->pkg:Ljava/lang/String;

    new-instance v6, Landroid/content/ComponentName;

    iget-object v7, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->pkg:Ljava/lang/String;

    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->component:Ljava/lang/String;

    invoke-virtual {v4, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    iput-object v4, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->label:Ljava/lang/CharSequence;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->sidebar(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->component:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v4, v5, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;->pkg:Ljava/lang/String;

    :goto_1
    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v2, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v2
.end method

.method private locale()Ljava/util/Locale;
    .locals 1

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    return-object p0
.end method

.method private put(I)Z
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->putString(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private putString(Ljava/lang/String;)Z
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->kind(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->readApps()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p1

    const-string v0, "SlimRecentsSettings"

    const-string v1, "Settings write or readback failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->failed()Z

    move-result p0

    return p0
.end method

.method private readApps()Ljava/lang/String;
    .locals 7

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string p0, "value"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_3

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_1

    :cond_3
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Settings provider unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz p0, :cond_4

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v1
.end method

.method private refresh()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->updateState(Landroidx/preference/Preference;)V

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->getSummary()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->mPreference:Landroidx/preference/Preference;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    :cond_0
    return-void
.end method

.method public getAvailabilityStatus()I
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->kind(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSliceHighlightMenuRes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getStatusText()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .locals 3

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->kind(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    const/4 v0, 0x3

    if-eq v1, v0, :cond_2

    const/4 v0, 0x4

    if-eq v1, v0, :cond_0

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-ne v1, v0, :cond_1

    :try_start_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->appsSummary()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->iconPackSummary()Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->tryAgain(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v0

    const v1, 0xffffff

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->get(I)I

    move-result p0

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->colorLabel(Ljava/util/Locale;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->locale()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->defaultValue(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->get(I)I

    move-result p0

    invoke-static {v1, v0, p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->choiceLabel(Ljava/util/Locale;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroidx/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->kind(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    return v0

    :cond_1
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->iconPackDialog(Landroid/content/Context;)V

    return v3

    :cond_2
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->appsDialog(Landroid/content/Context;)V

    return v3

    :cond_3
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->colorDialog(Landroid/content/Context;)V

    return v3

    :cond_4
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->choiceDialog(Landroid/content/Context;)V

    return v3

    :cond_5
    :goto_0
    return v0
.end method

.method public isControllable()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .locals 0

    sget-object p0, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p0
.end method

.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->put(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public runDefaultAction()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public updateState(Landroidx/preference/Preference;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    instance-of v0, p1, Landroidx/preference/TwoStatePreference;

    if-eqz v0, :cond_1

    check-cast p1, Landroidx/preference/TwoStatePreference;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->defaultValue(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->get(I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    :cond_1
    return-void
.end method
