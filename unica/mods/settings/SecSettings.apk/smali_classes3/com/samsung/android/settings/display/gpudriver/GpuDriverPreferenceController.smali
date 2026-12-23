.class public Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "GpuDriverPreferenceController.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$SystemProps;
    }
.end annotation


# static fields
.field private static final KEY_ACTIVE:Ljava/lang/String; = "sec_ext_gpu_driver_active"

.field private static final KEY_ADD:Ljava/lang/String; = "sec_ext_gpu_driver_add"

.field private static final KEY_BANNER:Ljava/lang/String; = "sec_ext_gpu_driver_restart"

.field private static final KEY_REMOVE:Ljava/lang/String; = "sec_ext_gpu_driver_remove"


# instance fields
.field private mActive:Landroidx/preference/Preference;

.field private mAdd:Landroidx/preference/Preference;

.field private mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

.field private mBannerKind:I

.field private final mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

.field private mPref:Landroidx/preference/DropDownPreference;

.field private mRebootDialog:Landroidx/appcompat/app/AlertDialog;

.field private mRemove:Landroidx/preference/Preference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 57
    new-instance p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    new-instance p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$SystemProps;

    invoke-direct {p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$SystemProps;-><init>()V

    new-instance v0, Ljava/io/File;

    const-string v1, "/data/gpudrv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;Ljava/io/File;)V

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    return-void
.end method

.method static display(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 218
    invoke-static {p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->labelParts(ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-object p2

    :cond_7
    const/4 p2, 0x1

    if-ne p1, p2, :cond_d

    .line 220
    const-string p1, "sec_ext_gpu_driver_module_name"

    goto :goto_f

    .line 221
    :cond_d
    const-string p1, "sec_ext_gpu_driver_added_name"

    :goto_f
    const/4 v1, 0x0

    aget-object v1, v0, v1

    aget-object p2, v0, p2

    filled-new-array {v1, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 220
    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static label(Landroid/content/Context;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 229
    const-string v0, "array"

    invoke-virtual {p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->anyEntry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 230
    iget-object v2, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->label:Ljava/lang/String;

    if-eqz v2, :cond_15

    iget p1, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    iget-object p2, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->label:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->display(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 231
    :cond_15
    invoke-virtual {p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->vendorVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_38

    .line 232
    invoke-virtual {p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->vendorVersion()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_gpu_driver_label_vendor"

    invoke-static {p0, p2, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 234
    :cond_38
    const-string v1, "m_"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_gpu_driver_label_module"

    invoke-static {p0, p2, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 235
    :cond_4f
    const-string p1, "u_"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_61

    const-string p1, "sec_ext_gpu_driver_label_added"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 237
    :cond_61
    :try_start_61
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 238
    const-string p1, "sec_ext_gpu_driver_values"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 239
    const-string v2, "sec_ext_gpu_driver_entries"

    invoke-static {v0, v2}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 240
    :goto_79
    array-length v0, p1

    if-ge v1, v0, :cond_8d

    array-length v0, p0

    if-ge v1, v0, :cond_8d

    .line 241
    aget-object v0, p1, v1

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    aget-object p0, p0, v1
    :try_end_89
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_61 .. :try_end_89} :catch_8d

    return-object p0

    :cond_8a
    add-int/lit8 v1, v1, 0x1

    goto :goto_79

    :catch_8d
    :cond_8d
    const/16 p0, 0x5f

    const/16 p1, 0x2e

    .line 245
    invoke-virtual {p2, p0, p1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "V@0"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-static {v0, p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Landroid/content/Context;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private lockedMessage()Ljava/lang/String;
    .registers 5

    .line 253
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->external()Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->root()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v3, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "sec_ext_gpu_driver_locked"

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onBannerButton()V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 119
    :cond_9
    iget v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBannerKind:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_30

    const/4 v1, 0x3

    if-eq v0, v1, :cond_23

    .line 128
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/utils/Utils;->createRebootDialog(Landroid/content/Context;)Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    .line 129
    :cond_1d
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void

    .line 124
    :cond_23
    const-string v0, "sys.gpudrv.missing"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const-string v0, "sys.gpudrv.rejected"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_35

    .line 121
    :cond_30
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->acknowledgeFailed()V

    .line 132
    :goto_35
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->refresh()V

    return-void
.end method

.method private refresh()V
    .registers 10

    .line 136
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    if-eqz v0, :cond_253

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->getAvailabilityStatus()I

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_253

    .line 137
    :cond_c
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->rootFree()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4e

    .line 138
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/DropDownPreference;->setEnabled(Z)V

    .line 139
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    const-string v2, "sec_ext_gpu_driver_rootfree"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/DropDownPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 140
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mActive:Landroidx/preference/Preference;

    if-eqz v0, :cond_38

    iget-object v2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->active()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 141
    :cond_38
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mAdd:Landroidx/preference/Preference;

    if-eqz v0, :cond_3f

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    .line 142
    :cond_3f
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRemove:Landroidx/preference/Preference;

    if-eqz v0, :cond_46

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 143
    :cond_46
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    if-eqz p0, :cond_253

    invoke-virtual {p0, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    return-void

    .line 146
    :cond_4e
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->reload()V

    .line 147
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entries()Ljava/util/List;

    move-result-object v0

    .line 148
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [Ljava/lang/CharSequence;

    .line 149
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/CharSequence;

    move v5, v1

    :goto_66
    if-ge v5, v2, :cond_87

    .line 151
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget-object v6, v6, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    aput-object v6, v4, v5

    .line 152
    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget-object v8, v8, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Landroid/content/Context;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_66

    .line 154
    :cond_87
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    iput-object v4, v0, Landroidx/preference/DropDownPreference;->mEntryValues:[Ljava/lang/CharSequence;

    .line 155
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-virtual {v0, v3}, Landroidx/preference/DropDownPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 157
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->selected()Ljava/lang/String;

    move-result-object v0

    .line 158
    iget-object v2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->active()Ljava/lang/String;

    move-result-object v2

    .line 159
    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->failed()Ljava/lang/String;

    move-result-object v3

    .line 160
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->external()Ljava/lang/String;

    move-result-object v4

    .line 161
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 163
    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-virtual {v6, v0}, Landroidx/preference/DropDownPreference;->setValue(Ljava/lang/String;)V

    if-nez v5, :cond_d2

    .line 165
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "sec_ext_gpu_driver_selected_pending"

    invoke-direct {p0, v7, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/preference/DropDownPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->pending(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroidx/preference/DropDownPreference;->seslSetSummaryColor(I)V

    goto :goto_103

    .line 167
    :cond_d2
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f0

    .line 168
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->root()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "sec_ext_gpu_driver_external_summary"

    invoke-direct {p0, v7, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/preference/DropDownPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_103

    .line 170
    :cond_f0
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "sec_ext_gpu_driver_selected_active"

    invoke-direct {p0, v7, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/preference/DropDownPreference;->setSummary(Ljava/lang/CharSequence;)V

    :goto_103
    if-eqz v5, :cond_110

    .line 172
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->normal(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroidx/preference/DropDownPreference;->seslSetSummaryColor(I)V

    .line 173
    :cond_110
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mActive:Landroidx/preference/Preference;

    if-eqz v4, :cond_11b

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 174
    :cond_11b
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRemove:Landroidx/preference/Preference;

    if-eqz v4, :cond_128

    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->hasUserEntries()Z

    move-result v6

    invoke-virtual {v4, v6}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 176
    :cond_128
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    if-nez v4, :cond_12e

    goto/16 :goto_253

    .line 177
    :cond_12e
    iget-object v4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->missing()Ljava/lang/String;

    move-result-object v4

    .line 178
    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->rejected()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    if-nez v5, :cond_179

    .line 180
    iput v7, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBannerKind:I

    .line 181
    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v4, "sec_ext_gpu_driver_restart_title"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-direct {p0, v4, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "sec_ext_gpu_driver_restart_summary"

    invoke-direct {p0, v2, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v2, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->HIGH:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    .line 184
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v2, "sec_ext_gpu_driver_restart_button"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    goto/16 :goto_249

    .line 185
    :cond_179
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v5, "sec_ext_gpu_driver_failed_button"

    if-nez v0, :cond_1bc

    const/4 v0, 0x2

    .line 186
    iput v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBannerKind:I

    .line 187
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v4, "sec_ext_gpu_driver_failed_title"

    new-array v6, v1, [Ljava/lang/Object;

    invoke-direct {p0, v4, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 188
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "sec_ext_gpu_driver_failed_summary"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v2, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->MEDIUM:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    .line 190
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v5, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    goto/16 :goto_249

    .line 191
    :cond_1bc
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c9

    goto :goto_1d1

    .line 204
    :cond_1c9
    iput v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBannerKind:I

    .line 205
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {p0, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    return-void

    :cond_1d1
    :goto_1d1
    const/4 v0, 0x3

    .line 192
    iput v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBannerKind:I

    .line 193
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_225

    .line 194
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v3, "sec_ext_gpu_driver_missing_title"

    new-array v8, v1, [Ljava/lang/Object;

    invoke-direct {p0, v3, v8}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-direct {p0, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "sec_ext_gpu_driver_missing_summary"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 196
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_204

    const-string v3, ""

    goto :goto_212

    :cond_204
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_212
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_237

    .line 198
    :cond_225
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v2, "sec_ext_gpu_driver_rejected_title"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {v0, v6}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 201
    :goto_237
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v2, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->MEDIUM:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v0, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    .line 202
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v5, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    .line 208
    :goto_249
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {v0, v7}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonVisible(Z)V

    .line 209
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {p0, v7}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    :cond_253
    :goto_253
    return-void
.end method

.method private root()Ljava/lang/String;
    .registers 3

    .line 249
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "sec_ext_gpu_driver_root_unknown"

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 262
    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private varargs string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 258
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 4

    .line 78
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 79
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/DropDownPreference;

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    .line 80
    const-string v0, "sec_ext_gpu_driver_active"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mActive:Landroidx/preference/Preference;

    .line 81
    const-string v0, "sec_ext_gpu_driver_add"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mAdd:Landroidx/preference/Preference;

    .line 82
    const-string v0, "sec_ext_gpu_driver_remove"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRemove:Landroidx/preference/Preference;

    .line 83
    const-string v0, "sec_ext_gpu_driver_restart"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/android/settingslib/widget/BannerMessagePreference;

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    .line 84
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mPref:Landroidx/preference/DropDownPreference;

    if-eqz p1, :cond_38

    invoke-virtual {p1, p0}, Landroidx/preference/DropDownPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 85
    :cond_38
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const/4 v0, 0x0

    if-eqz p1, :cond_4a

    .line 86
    invoke-virtual {p1, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setNegativeButtonVisible(Z)V

    .line 87
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    new-instance v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;)V

    invoke-virtual {p1, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    :cond_4a
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->getAvailabilityStatus()I

    move-result p1

    if-nez p1, :cond_52

    const/4 p1, 0x1

    goto :goto_53

    :cond_52
    move p1, v0

    .line 90
    :goto_53
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mActive:Landroidx/preference/Preference;

    if-eqz v1, :cond_5a

    invoke-virtual {v1, p1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 91
    :cond_5a
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mAdd:Landroidx/preference/Preference;

    if-eqz v1, :cond_61

    invoke-virtual {v1, p1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 92
    :cond_61
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mRemove:Landroidx/preference/Preference;

    if-eqz p1, :cond_68

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 93
    :cond_68
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    if-eqz p1, :cond_6f

    invoke-virtual {p1, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    .line 94
    :cond_6f
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->refresh()V

    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x4

    return p0

    .line 73
    :cond_a
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->available()Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x0

    return p0

    :cond_14
    const/4 p0, 0x3

    return p0
.end method

.method public getBackgroundWorkerClass()Ljava/lang/Class;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getIntentFilter()Landroid/content/IntentFilter;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSliceHighlightMenuRes()I
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public hasAsyncUpdate()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public ignoreUserInteraction()V
    .registers 1

    return-void
.end method

.method public isControllable()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public isPublicSlice()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public isSliceable()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$displayPreference$0$com-samsung-android-settings-display-gpudriver-GpuDriverPreferenceController(Landroid/view/View;)V
    .registers 2

    .line 87
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->onBannerButton()V

    return-void
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 282
    sget-object p0, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p0
.end method

.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 105
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return v0

    .line 106
    :cond_a
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 107
    iget-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->reload()V

    .line 108
    iget-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p2, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->select(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_39

    .line 109
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->external()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_35

    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->lockedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 110
    :cond_35
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->refresh()V

    return v0

    .line 113
    :cond_39
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->refresh()V

    return p2
.end method

.method public runDefaultAction()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public updateState(Landroidx/preference/Preference;)V
    .registers 2

    .line 99
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    .line 100
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->refresh()V

    return-void
.end method

.method public useDynamicSliceSummary()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method
