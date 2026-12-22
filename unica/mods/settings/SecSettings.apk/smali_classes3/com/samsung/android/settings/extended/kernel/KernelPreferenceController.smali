.class public Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "KernelPreferenceController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;
    }
.end annotation


# static fields
.field private static final KEY_ACTIVE:Ljava/lang/String; = "sec_ext_kernel_active"

.field private static final KEY_BANNER:Ljava/lang/String; = "sec_ext_kernel_banner"

.field private static final TAG:Ljava/lang/String; = "KernelSelector"

.field private static final sHousekeeping:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private mActive:Landroidx/preference/Preference;

.field private mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

.field private mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

.field private mPref:Landroidx/preference/Preference;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->sHousekeeping:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 196
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 197
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    return-object p0

    :cond_9
    return-object p1
.end method

.method static synthetic lambda$refresh$0(Lcom/samsung/android/settings/extended/kernel/KernelModel;)V
    .registers 8

    .line 181
    const-string v0, "KernelSelector"

    .line 0
    const-string v1, "running "

    const/4 v2, 0x0

    .line 181
    :try_start_5
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->release()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringStatus()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "); "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->keepStatus()Ljava/lang/String;

    move-result-object v1

    .line 183
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3d

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_3d
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->housekeeping()Ljava/util/List;

    move-result-object p0

    .line 185
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_45
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_54} :catch_5d
    .catchall {:try_start_5 .. :try_end_54} :catchall_5b

    goto :goto_45

    .line 189
    :cond_55
    :goto_55
    sget-object p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->sHousekeeping:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_5b
    move-exception p0

    goto :goto_64

    :catch_5d
    move-exception p0

    .line 187
    :try_start_5e
    const-string v1, "housekeeping"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_63
    .catchall {:try_start_5e .. :try_end_63} :catchall_5b

    goto :goto_55

    .line 189
    :goto_64
    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->sHousekeeping:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 190
    throw p0
.end method

.method static load(Landroid/content/Context;)Lcom/samsung/android/settings/extended/kernel/KernelModel;
    .registers 10

    .line 74
    :try_start_0
    invoke-static {}, Landroid/system/Os;->uname()Landroid/system/StructUtsname;

    move-result-object v0

    iget-object v0, v0, Landroid/system/StructUtsname;->release:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_f

    .line 76
    :catch_7
    const-string v0, "os.version"

    const-string v1, ""

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_f
    move-object v4, v0

    .line 78
    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->bootId()Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    div-long/2addr v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "t"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_35
    move-object v5, v0

    .line 81
    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelModel;

    new-instance v2, Ljava/io/File;

    const-string v0, "/system/etc/kernels/kernels.conf"

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v0, "/data/ota_package"

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;

    invoke-direct {v6, p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/io/File;

    const-string p0, "/system/etc/bpf/a52_netd.known"

    invoke-direct {v7, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v8, Ljava/io/File;

    const-string p0, "/cache/recovery"

    invoke-direct {v8, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct/range {v1 .. v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;Ljava/io/File;Ljava/io/File;)V

    return-object v1
.end method

.method private model()Lcom/samsung/android/settings/extended/kernel/KernelModel;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->load(Landroid/content/Context;)Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    .line 96
    :cond_c
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    return-object p0
.end method

.method private refresh()V
    .registers 10

    .line 131
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_1a7

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->getAvailabilityStatus()I

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_1a7

    .line 132
    :cond_c
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->model()Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v1

    .line 134
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mActive:Landroidx/preference/Preference;

    if-eqz v2, :cond_3c

    if-eqz v1, :cond_2b

    .line 135
    iget-object v3, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->release()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "sec_ext_kernel_running"

    invoke-direct {p0, v4, v3}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_39

    .line 136
    :cond_2b
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->release()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "sec_ext_kernel_running_unknown"

    invoke-direct {p0, v4, v3}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 135
    :goto_39
    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 138
    :cond_3c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 139
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choices()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_49
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_5e

    const-string v5, ""

    goto :goto_60

    :cond_5e
    const-string v5, ", "

    :goto_60
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v4, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_49

    .line 140
    :cond_69
    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mPref:Landroidx/preference/Preference;

    const-string v4, "sec_ext_kernel_summary"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v4, v2}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_190

    .line 143
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->status()Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    move-result-object v2

    if-eqz v1, :cond_87

    .line 144
    iget-object v1, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    goto :goto_8f

    :cond_87
    const-string v1, "sec_ext_kernel_not_built_in"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-direct {p0, v1, v5}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 145
    :goto_8f
    iget v5, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->kind:I

    if-eq v5, v3, :cond_14a

    const/4 v6, 0x2

    if-eq v5, v6, :cond_11c

    const/4 v6, 0x3

    const-string v7, "sec_ext_kernel_reverted_title"

    if-eq v5, v6, :cond_f2

    const/4 v6, 0x4

    if-eq v5, v6, :cond_a6

    .line 169
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {v1, v4}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    const/4 v2, 0x0

    goto/16 :goto_177

    .line 162
    :cond_a6
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-direct {p0, v7, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v6, "unavailable"

    iget-object v7, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->why:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d2

    .line 164
    iget-object v6, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->rom:Ljava/lang/String;

    filled-new-array {v1, v6, v7}, [Ljava/lang/Object;

    move-result-object v1

    const-string v6, "sec_ext_kernel_not_kept_unavailable"

    invoke-direct {p0, v6, v1}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_e6

    .line 165
    :cond_d2
    iget-object v6, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->rom:Ljava/lang/String;

    iget-object v8, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->why:Ljava/lang/String;

    filled-new-array {v1, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v6, "sec_ext_kernel_not_kept_summary"

    invoke-direct {p0, v6, v1}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 163
    :goto_e6
    invoke-virtual {v5, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v5, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->MEDIUM:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    goto/16 :goto_177

    .line 157
    :cond_f2
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-direct {p0, v7, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    iget-object v6, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    const-string v6, "sec_ext_kernel_reverted_summary"

    invoke-direct {p0, v6, v1}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v5, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->MEDIUM:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    goto :goto_177

    .line 152
    :cond_11c
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v6, "sec_ext_kernel_failed_title"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-direct {p0, v6, v7}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    iget-object v6, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->release()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v1, v7}, [Ljava/lang/Object;

    move-result-object v1

    const-string v6, "sec_ext_kernel_failed_summary"

    invoke-direct {p0, v6, v1}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 154
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v5, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->MEDIUM:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    goto :goto_177

    .line 147
    :cond_14a
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v5, "sec_ext_kernel_done_title"

    new-array v6, v4, [Ljava/lang/Object;

    invoke-direct {p0, v5, v6}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 148
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    iget-object v5, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    invoke-static {v0, v5}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->label(Lcom/samsung/android/settings/extended/kernel/KernelModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->release()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "sec_ext_kernel_done_summary"

    invoke-direct {p0, v6, v5}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 149
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    sget-object v5, Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;->LOW:Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;

    invoke-virtual {v1, v5}, Lcom/android/settingslib/widget/BannerMessagePreference;->setAttentionLevel(Lcom/android/settingslib/widget/BannerMessagePreference$AttentionLevel;)V

    :goto_177
    if-eqz v2, :cond_190

    .line 173
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    const-string v2, "sec_ext_kernel_ok"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-direct {p0, v2, v5}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonText(Ljava/lang/CharSequence;)V

    .line 174
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {v1, v3}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonVisible(Z)V

    .line 175
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {p0, v3}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    .line 178
    :cond_190
    sget-object p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->sHousekeeping:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_1a7

    .line 179
    new-instance p0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelModel;)V

    const-string v0, "kernel-housekeeping"

    invoke-direct {p0, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 191
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    :cond_1a7
    :goto_1a7
    return-void
.end method

.method private varargs string(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 201
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mContext:Landroid/content/Context;

    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 4

    .line 106
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 107
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mPref:Landroidx/preference/Preference;

    .line 108
    const-string v0, "sec_ext_kernel_active"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mActive:Landroidx/preference/Preference;

    .line 109
    const-string v0, "sec_ext_kernel_banner"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/android/settingslib/widget/BannerMessagePreference;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    .line 110
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->getAvailabilityStatus()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_28

    const/4 p1, 0x1

    goto :goto_29

    :cond_28
    move p1, v0

    .line 111
    :goto_29
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mActive:Landroidx/preference/Preference;

    if-eqz v1, :cond_30

    invoke-virtual {v1, p1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 112
    :cond_30
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    if-eqz p1, :cond_46

    .line 113
    invoke-virtual {p1, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setVisible(Z)V

    .line 114
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    invoke-virtual {p1, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setNegativeButtonVisible(Z)V

    .line 115
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mBanner:Lcom/android/settingslib/widget/BannerMessagePreference;

    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;)V

    invoke-virtual {p1, v0}, Lcom/android/settingslib/widget/BannerMessagePreference;->setPositiveButtonOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    :cond_46
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->refresh()V

    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 1

    .line 101
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->model()Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->available()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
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

.method synthetic lambda$displayPreference$0$com-samsung-android-settings-extended-kernel-KernelPreferenceController(Landroid/view/View;)V
    .registers 2

    .line 116
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->model()Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->acknowledge()V

    .line 117
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->refresh()V

    return-void
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 221
    sget-object p0, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p0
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

    .line 125
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    const/4 p1, 0x0

    .line 126
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    .line 127
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->refresh()V

    return-void
.end method

.method public useDynamicSliceSummary()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method
