# Generated from AdaptiveDelayPreferenceController.java next to this file (d8 + baksmali, see its header).
# Do not edit by hand; customize.sh installs it into SecSettings and substitutes the property name.
.class public Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "AdaptiveDelayPreferenceController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field private static final PROP:Ljava/lang/String; = "persist.sys.adaptive_idle_ms"

.field private static final TAG:Ljava/lang/String; = "AdaptiveDelay"


# instance fields
.field private mDialog:Landroidx/appcompat/app/AlertDialog;

.field private mPreference:Landroidx/preference/Preference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private currentIndex([I)I
    .locals 2

    const-string v0, "persist.sys.adaptive_idle_ms"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_1

    const-string v0, "integer"

    const-string v1, "sec_ext_adaptive_delay_default"

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    aget p0, p1, p0

    :goto_0
    move v0, p0

    :cond_1
    invoke-static {p1, v0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->nearest([II)I

    move-result p0

    return p0
.end method

.method private isAdaptive()Z
    .locals 2

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getIntRefreshRate(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    return v1

    :cond_0
    return v0
.end method

.method private label([II)Ljava/lang/String;
    .locals 2

    const-string v0, "array"

    const-string v1, "sec_ext_adaptive_delay_entries"

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    array-length v0, p0

    if-ge p2, v0, :cond_1

    aget-object p0, p0, p2

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    aget p1, p1, p2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static nearest([II)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    sub-int/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    aget v3, p0, v0

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v2, v3, :cond_0

    move v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private res(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private string(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "string"

    invoke-direct {p0, v0, p1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private values()[I
    .locals 2

    const-string v0, "array"

    const-string v1, "sec_ext_adaptive_delay_values"

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    return-object p0

    :cond_1
    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mPreference:Landroidx/preference/Preference;

    return-void
.end method

.method public getAvailabilityStatus()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x4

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

    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->isAdaptive()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "sec_ext_adaptive_delay_summary_off"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->values()[I

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_1

    const-string p0, ""

    return-object p0

    :cond_1
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->currentIndex([I)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->label([II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "string"

    const-string v2, "sec_ext_adaptive_delay_summary"

    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    iget-object p1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->values()[I

    move-result-object p1

    array-length v2, p1

    if-eqz v2, :cond_5

    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->isAdaptive()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    array-length v2, p1

    new-array v2, v2, [Ljava/lang/CharSequence;

    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_3

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->label([II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "string"

    const-string v4, "sec_ext_adaptive_delay_title"

    invoke-direct {p0, v3, v4}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->res(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)V

    :cond_4
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->currentIndex([I)I

    move-result p1

    invoke-virtual {v0, v2, p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)V

    const/high16 p1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    :cond_5
    :goto_1
    return v1

    :cond_6
    :goto_2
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

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->values()[I

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-ltz p2, :cond_0

    array-length v1, v0

    if-ge p2, v1, :cond_0

    :try_start_0
    const-string v1, "persist.sys.adaptive_idle_ms"

    aget p2, v0, p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const-string v0, "AdaptiveDelay"

    const-string v1, "Failed to set persist.sys.adaptive_idle_ms"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mDialog:Landroidx/appcompat/app/AlertDialog;

    iget-object p1, p0, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->mPreference:Landroidx/preference/Preference;

    if-eqz p1, :cond_2

    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->updateState(Landroidx/preference/Preference;)V

    :cond_2
    return-void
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
    .locals 0

    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;->isAdaptive()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroidx/preference/Preference;->setEnabled(Z)V

    :cond_0
    return-void
.end method
