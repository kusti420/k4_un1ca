.class public Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;
.super Landroid/app/Activity;
.source "KernelSelectorActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "KernelSelector"


# instance fields
.field private mBusy:Z

.field private mDialog:Landroid/app/AlertDialog;

.field private mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private builder()Landroid/app/AlertDialog$Builder;
    .registers 3

    .line 245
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

    .line 247
    :goto_13
    new-instance v1, Landroid/app/AlertDialog$Builder;

    if-eqz v0, :cond_1b

    const v0, 0x10302d1

    goto :goto_1e

    :cond_1b
    const v0, 0x10302d2

    .line 248
    :goto_1e
    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v1
.end method

.method private clearRecoveryArguments()V
    .registers 5

    .line 235
    const-string v0, "clearBcb"

    :try_start_2
    const-string v1, "recovery"

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 236
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    .line 237
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 238
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_18
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_18} :catch_19
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 240
    const-string v1, "KernelSelector"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 7

    .line 87
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringBlock(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 90
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 91
    const-string v3, "sec_ext_kernel_switch_title"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v2

    .line 92
    const-string v3, "sec_ext_kernel_warn_tethering"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "sec_ext_kernel_switch_anyway"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 93
    invoke-direct {p0, v2, v4}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_cancel"

    new-array v1, v3, [Ljava/lang/Object;

    .line 98
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 99
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 100
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 103
    :cond_5f
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method private confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 9

    .line 107
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v0

    .line 108
    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 110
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

    .line 111
    :cond_2c
    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3c

    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    :cond_3c
    const-string v3, "sec_ext_kernel_msg_how"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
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

    .line 114
    :cond_5f
    iget-boolean v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v3, :cond_72

    .line 115
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "sec_ext_kernel_msg_default"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a0

    .line 117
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

    .line 118
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "sec_ext_kernel_msg_ota"

    invoke-direct {p0, v3, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    :goto_a0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz v1, :cond_a9

    .line 121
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

    .line 122
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_install"

    new-array v2, v5, [Ljava/lang/Object;

    .line 123
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_cancel"

    new-array v1, v5, [Ljava/lang/Object;

    .line 127
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 128
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 129
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private deviceSecure()Z
    .registers 4

    const/4 v0, 0x1

    .line 201
    :try_start_1
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-eqz p0, :cond_12

    .line 202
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

    .line 204
    const-string v1, "KernelSelector"

    const-string v2, "isDeviceSecure"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private error(Ljava/lang/String;)V
    .registers 6

    .line 192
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

    .line 193
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 194
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 195
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 166
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 167
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 168
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_eb

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_eb

    .line 170
    :cond_18
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_ec

    goto :goto_5a

    :sswitch_24
    const-string v1, "damaged"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2d

    goto :goto_5a

    :cond_2d
    const/4 v2, 0x4

    goto :goto_5a

    :sswitch_2f
    const-string v1, "space"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_38

    goto :goto_5a

    :cond_38
    const/4 v2, 0x3

    goto :goto_5a

    :sswitch_3a
    const-string v1, "battery"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_5a

    :cond_43
    const/4 v2, 0x2

    goto :goto_5a

    :sswitch_45
    const-string v1, "tethering"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4e

    goto :goto_5a

    :cond_4e
    const/4 v2, 0x1

    goto :goto_5a

    :sswitch_50
    const-string v1, "reboot"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_59

    goto :goto_5a

    :cond_59
    move v2, v0

    :goto_5a
    packed-switch v2, :pswitch_data_102

    .line 186
    const-string p1, "sec_ext_kernel_err_io"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_e8

    .line 174
    :pswitch_67
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_kernel_err_damaged"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_e8

    .line 176
    :pswitch_75
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p1

    if-nez p1, :cond_86

    .line 177
    const-string p1, "sec_ext_kernel_err_space"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_e8

    .line 178
    :cond_86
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

    goto :goto_e8

    .line 172
    :pswitch_a3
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

    goto :goto_e8

    .line 181
    :pswitch_ba
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p2

    .line 182
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastBlockedVersion()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_cd

    .line 183
    iget-object p2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    goto :goto_d5

    :cond_cd
    const-string p2, "sec_ext_kernel_not_built_in"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :goto_d5
    filled-new-array {p1, v1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 182
    const-string p2, "sec_ext_kernel_err_tethering"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_e8

    .line 185
    :pswitch_e0
    const-string p1, "sec_ext_kernel_err_reboot"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 188
    :goto_e8
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->error(Ljava/lang/String;)V

    :cond_eb
    :goto_eb
    return-void

    :sswitch_data_ec
    .sparse-switch
        -0x37ba085b -> :sswitch_50
        -0x25977570 -> :sswitch_45
        -0x13be51f3 -> :sswitch_3a
        0x688f106 -> :sswitch_2f
        0x55a2e2d5 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_102
    .packed-switch 0x0
        :pswitch_e0
        :pswitch_ba
        :pswitch_a3
        :pswitch_75
        :pswitch_67
    .end packed-switch
.end method

.method private rebootWithArguments(Ljava/io/File;Z)V
    .registers 8

    .line 217
    const-string v0, "KernelSelector"

    .line 0
    const-string v1, "restarting with recovery arguments "

    .line 217
    :try_start_4
    const-string v2, "recovery"

    invoke-virtual {p0, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 218
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "rebootRecoveryWithCommand"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    .line 219
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 220
    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->recoveryArguments(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object p1

    .line 221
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

    .line 222
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 p0, 0x1388

    .line 223
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    .line 224
    const-string p0, "the recovery arguments were not accepted (no restart)"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_4e} :catch_57
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4e} :catch_57
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4e} :catch_4f

    return-void

    .line 228
    :catch_4f
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_5d

    :catch_57
    move-exception p0

    .line 226
    const-string p1, "recovery arguments not available"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5d
    return-void
.end method

.method private run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 6

    const/4 v0, 0x1

    .line 133
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 134
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 135
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "sec_ext_kernel_preparing"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 136
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 137
    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 138
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 139
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->deviceSecure()Z

    move-result v0

    .line 140
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V

    const-string p0, "kernel-switch"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showList()V
    .registers 11

    .line 65
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choices()Ljava/util/List;

    move-result-object v0

    .line 66
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v1

    .line 67
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [Ljava/lang/CharSequence;

    const/4 v4, -0x1

    const/4 v5, 0x0

    move v6, v5

    :goto_15
    if-ge v6, v2, :cond_39

    .line 70
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    .line 71
    iget-object v8, v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 72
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

    .line 75
    :cond_39
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "sec_ext_kernel_list_title"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v2, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/util/List;)V

    .line 76
    invoke-virtual {v1, v3, v4, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_cancel"

    new-array v2, v5, [Ljava/lang/Object;

    .line 81
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 82
    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 83
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private varargs str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 252
    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$confirm$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 94
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 95
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p3, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->acceptTethering(Ljava/lang/String;)V

    .line 96
    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirm$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 99
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$confirmInstall$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 124
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 125
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmInstall$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 128
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$error$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 194
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$run$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V
    .registers 13

    .line 141
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->prepare(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v0

    .line 142
    const-string v1, "KernelSelector"

    if-nez v0, :cond_7e

    .line 143
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastPlan()Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    move-result-object v0

    .line 144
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

    .line 146
    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-direct {p0, v0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->rebootWithArguments(Ljava/io/File;Z)V

    .line 148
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

    .line 150
    const-string v0, "reboot to recovery"

    invoke-static {v1, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    :goto_73
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->abortPrepared()V

    .line 154
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->clearRecoveryArguments()V

    .line 156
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

    .line 157
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p2

    .line 158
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

    .line 161
    :cond_c0
    :goto_c0
    new-instance p2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$run$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 3

    .line 161
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showList$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 77
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 78
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 79
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$showList$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 82
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 61
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 41
    invoke-static {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->load(Landroid/content/Context;)Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    if-eqz p1, :cond_f

    .line 43
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void

    .line 46
    :cond_f
    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->available()Z

    move-result p1

    if-nez p1, :cond_1e

    goto :goto_22

    .line 50
    :cond_1e
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->showList()V

    return-void

    .line 47
    :cond_22
    :goto_22
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 56
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
