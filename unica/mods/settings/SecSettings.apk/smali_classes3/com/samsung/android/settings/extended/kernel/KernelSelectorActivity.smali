.class public Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;
.super Landroid/app/Activity;
.source "KernelSelectorActivity.java"


# static fields
.field private static final SPINNER_DELAY_MS:J = 0x12cL

.field private static final TAG:Ljava/lang/String; = "KernelSelector"


# instance fields
.field private mBusy:Z

.field private mDialog:Landroid/app/AlertDialog;

.field private mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private builder()Landroid/app/AlertDialog$Builder;
    .registers 3

    .line 283
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 285
    :goto_13
    new-instance v1, Landroid/app/AlertDialog$Builder;

    if-eqz v0, :cond_1b

    const v0, 0x10302d1

    goto :goto_1e

    :cond_1b
    const v0, 0x10302d2

    .line 286
    :goto_1e
    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v1
.end method

.method private clearRecoveryArguments()V
    .registers 5

    .line 273
    const-string v0, "clearBcb"

    :try_start_2
    const-string v1, "recovery"

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 274
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    .line 275
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 276
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_18
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_18} :catch_19
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 278
    const-string v1, "KernelSelector"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 9

    .line 90
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringMatters(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 91
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void

    .line 95
    :cond_c
    new-instance v6, Landroid/app/ProgressDialog;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 96
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "sec_ext_kernel_preparing"

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 97
    invoke-virtual {v6, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 98
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {v6, v0}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 99
    iput-object v6, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 100
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 101
    new-instance v5, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Landroid/app/ProgressDialog;)V

    const-wide/16 v0, 0x12c

    .line 104
    invoke-virtual {v4, v5, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 105
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V

    const-string p0, "kernel-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private confirmChecked(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p2, :cond_2e

    .line 116
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->moduleFails()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 118
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v1

    .line 119
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    if-eqz v1, :cond_18

    .line 120
    iget-object v0, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    goto :goto_20

    :cond_18
    const-string v1, "sec_ext_kernel_not_built_in"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    filled-new-array {p1, p2, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 119
    const-string p2, "sec_ext_kernel_err_tethering_fails"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->error(Ljava/lang/String;)V

    return-void

    :cond_2e
    if-eqz p2, :cond_86

    .line 125
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 126
    const-string v3, "sec_ext_kernel_switch_title"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2, p2}, [Ljava/lang/Object;

    move-result-object v2

    .line 127
    const-string v3, "sec_ext_kernel_warn_tethering"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "sec_ext_kernel_switch_anyway"

    new-array v3, v0, [Ljava/lang/Object;

    .line 128
    invoke-direct {p0, v2, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "sec_ext_kernel_cancel"

    new-array v0, v0, [Ljava/lang/Object;

    .line 133
    invoke-direct {p0, p2, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 134
    new-instance p2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 135
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 138
    :cond_86
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method private confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 9

    .line 142
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v0

    .line 143
    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    iget-boolean v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->experimental:Z

    const-string v4, "\n\n"

    const/4 v5, 0x0

    if-eqz v3, :cond_2c

    const-string v3, "sec_ext_kernel_msg_experimental"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    :cond_2c
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->notes(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_3c
    const-string v3, "sec_ext_kernel_msg_how"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->deviceSecure()Z

    move-result v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lockNotice(Z)Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "sec_ext_kernel_msg_lock"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    :cond_5f
    iget-boolean v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v3, :cond_72

    .line 151
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "sec_ext_kernel_msg_default"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a0

    .line 153
    :cond_72
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreZip()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v6, "sec_ext_kernel_msg_rollback"

    invoke-direct {p0, v6, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "sec_ext_kernel_msg_ota"

    invoke-direct {p0, v3, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :goto_a0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz v1, :cond_a9

    .line 157
    const-string v1, "sec_ext_kernel_reinstall_title"

    goto :goto_ab

    :cond_a9
    const-string v1, "sec_ext_kernel_switch_title"

    :goto_ab
    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v1, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_install"

    new-array v2, v5, [Ljava/lang/Object;

    .line 159
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda11;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_cancel"

    new-array v1, v5, [Ljava/lang/Object;

    .line 163
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 164
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda12;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 165
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private deviceSecure()Z
    .registers 4

    const/4 v0, 0x1

    .line 239
    :try_start_1
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-eqz p0, :cond_12

    .line 240
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_f} :catch_14

    if-eqz p0, :cond_12

    return v0

    :cond_12
    const/4 p0, 0x0

    return p0

    :catch_14
    move-exception p0

    .line 242
    const-string v1, "KernelSelector"

    const-string v2, "isDeviceSecure"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private error(Ljava/lang/String;)V
    .registers 6

    .line 230
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "sec_ext_kernel_err_title"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_ok"

    new-array v1, v1, [Ljava/lang/Object;

    .line 231
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 232
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 233
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 203
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 204
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_10b

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_10b

    .line 206
    :cond_18
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_10c

    goto :goto_65

    :sswitch_24
    const-string v1, "damaged"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2d

    goto :goto_65

    :cond_2d
    const/4 v2, 0x5

    goto :goto_65

    :sswitch_2f
    const-string v1, "space"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_38

    goto :goto_65

    :cond_38
    const/4 v2, 0x4

    goto :goto_65

    :sswitch_3a
    const-string v1, "battery"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_65

    :cond_43
    const/4 v2, 0x3

    goto :goto_65

    :sswitch_45
    const-string v1, "tethering"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4e

    goto :goto_65

    :cond_4e
    const/4 v2, 0x2

    goto :goto_65

    :sswitch_50
    const-string v1, "reboot"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_59

    goto :goto_65

    :cond_59
    const/4 v2, 0x1

    goto :goto_65

    :sswitch_5b
    const-string v1, "queued"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_64

    goto :goto_65

    :cond_64
    move v2, v0

    :goto_65
    packed-switch v2, :pswitch_data_126

    .line 224
    const-string p1, "sec_ext_kernel_err_io"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_108

    .line 210
    :pswitch_72
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_kernel_err_damaged"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_108

    .line 212
    :pswitch_80
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p1

    if-nez p1, :cond_92

    .line 213
    const-string p1, "sec_ext_kernel_err_space"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_108

    .line 214
    :cond_92
    iget-object p2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->where:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->freeMb()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->needMb()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_kernel_err_space_at"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_108

    .line 208
    :pswitch_af
    const-string p1, "string"

    const-string p2, "sec_ext_kernel_err_battery"

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/16 p2, 0x1e

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_108

    .line 217
    :pswitch_c6
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p2

    .line 218
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->moduleFails()Z

    move-result v1

    if-eqz v1, :cond_d7

    const-string v1, "sec_ext_kernel_err_tethering_fails"

    goto :goto_d9

    :cond_d7
    const-string v1, "sec_ext_kernel_err_tethering"

    :goto_d9
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    .line 219
    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastBlockedVersion()Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_e6

    .line 220
    iget-object p2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    goto :goto_ee

    :cond_e6
    const-string p2, "sec_ext_kernel_not_built_in"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :goto_ee
    filled-new-array {p1, v2, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 218
    invoke-direct {p0, v1, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_108

    .line 223
    :pswitch_f7
    const-string p1, "sec_ext_kernel_err_reboot"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_108

    .line 222
    :pswitch_100
    const-string p1, "sec_ext_kernel_err_queued"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 226
    :goto_108
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->error(Ljava/lang/String;)V

    :cond_10b
    :goto_10b
    return-void

    :sswitch_data_10c
    .sparse-switch
        -0x388bf68d -> :sswitch_5b
        -0x37ba085b -> :sswitch_50
        -0x25977570 -> :sswitch_45
        -0x13be51f3 -> :sswitch_3a
        0x688f106 -> :sswitch_2f
        0x55a2e2d5 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_100
        :pswitch_f7
        :pswitch_c6
        :pswitch_af
        :pswitch_80
        :pswitch_72
    .end packed-switch
.end method

.method private notes(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;
    .registers 6

    .line 291
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->notesString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    const-string v3, "com.android.settings"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_19

    .line 292
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    iget-object p0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    return-object p0
.end method

.method private rebootWithArguments(Ljava/io/File;Z)V
    .registers 8

    .line 255
    const-string v0, "KernelSelector"

    .line 0
    const-string v1, "restarting with recovery arguments "

    .line 255
    :try_start_4
    const-string v2, "recovery"

    invoke-virtual {p0, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 256
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "rebootRecoveryWithCommand"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    .line 257
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 258
    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->recoveryArguments(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object p1

    .line 259
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const/16 v3, 0xa

    const/16 v4, 0x20

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 p0, 0x1388

    .line 261
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    .line 262
    const-string p0, "the recovery arguments were not accepted (no restart)"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_4e} :catch_57
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4e} :catch_57
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4e} :catch_4f

    return-void

    .line 266
    :catch_4f
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_5d

    :catch_57
    move-exception p0

    .line 264
    const-string p1, "recovery arguments not available"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5d
    return-void
.end method

.method private run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 6

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 170
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 171
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "sec_ext_kernel_preparing"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 172
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 173
    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 174
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 175
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->deviceSecure()Z

    move-result v0

    .line 176
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V

    const-string p0, "kernel-switch"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showList()V
    .registers 11

    .line 68
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choices()Ljava/util/List;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [Ljava/lang/CharSequence;

    const/4 v4, -0x1

    const/4 v5, 0x0

    move v6, v5

    :goto_15
    if-ge v6, v2, :cond_39

    .line 73
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    .line 74
    iget-object v8, v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 75
    iget-object v7, v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    if-eqz v8, :cond_31

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v9, "sec_ext_kernel_list_running"

    invoke-direct {p0, v9, v7}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    :cond_31
    aput-object v7, v3, v6

    if-eqz v8, :cond_36

    move v4, v6

    :cond_36
    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    .line 78
    :cond_39
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "sec_ext_kernel_list_title"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v2, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/util/List;)V

    .line 79
    invoke-virtual {v1, v3, v4, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_cancel"

    new-array v2, v5, [Ljava/lang/Object;

    .line 84
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 85
    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda10;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 86
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private varargs str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 296
    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$confirm$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 98
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$confirm$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/app/ProgressDialog;)V
    .registers 3

    .line 102
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_f

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    :cond_f
    return-void
.end method

.method synthetic lambda$confirm$2$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V
    .registers 13

    .line 106
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringBlock(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object v7

    .line 107
    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;

    move-object v2, p0

    move-object v6, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$confirm$3$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 6

    .line 108
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 109
    invoke-virtual {p3}, Landroid/app/ProgressDialog;->dismiss()V

    .line 110
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_15

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_15

    invoke-direct {p0, p4, p5}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmChecked(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method synthetic lambda$confirmChecked$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 129
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 130
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p3, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->acceptTethering(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmChecked$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 134
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$confirmInstall$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 160
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 161
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmInstall$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 164
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$error$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 232
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$run$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V
    .registers 13

    .line 177
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->prepare(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v0

    .line 178
    const-string v1, "KernelSelector"

    if-nez v0, :cond_7e

    .line 179
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastPlan()Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    move-result-object v0

    .line 180
    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    iget-object v3, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->cacheNeed:J

    const/16 v6, 0xa

    shr-long/2addr v4, v6

    iget-wide v7, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->dataNeed:J

    shr-long v6, v7, v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "installing "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") through TWRP; lock screen credential: "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "; /cache need "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " KiB, /data need "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " KiB"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-direct {p0, v0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->rebootWithArguments(Ljava/io/File;Z)V

    .line 184
    :try_start_5f
    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/PowerManager;

    const-string v0, "recovery"

    invoke-virtual {p2, v0}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_6c} :catch_6d

    goto :goto_73

    :catch_6d
    move-exception p2

    .line 186
    const-string v0, "reboot to recovery"

    invoke-static {v1, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    :goto_73
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->abortPrepared()V

    .line 190
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->clearRecoveryArguments()V

    .line 192
    const-string v0, "reboot"

    goto :goto_c0

    :cond_7e
    const-string p2, "space"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c0

    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p2

    if-eqz p2, :cond_c0

    .line 193
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p2

    .line 194
    iget-object v2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->where:Ljava/lang/String;

    iget-wide v3, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->free:J

    iget-wide v5, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->need:J

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v7, "not enough space in "

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " free, "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " needed"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    :cond_c0
    :goto_c0
    new-instance p2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$run$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 3

    .line 197
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showList$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 80
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 81
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 82
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$showList$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 85
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 64
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    invoke-static {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->load(Landroid/content/Context;)Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    if-eqz p1, :cond_f

    .line 46
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void

    .line 49
    :cond_f
    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->available()Z

    move-result p1

    if-nez p1, :cond_1e

    goto :goto_22

    .line 53
    :cond_1e
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->showList()V

    return-void

    .line 50
    :cond_22
    :goto_22
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 59
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
