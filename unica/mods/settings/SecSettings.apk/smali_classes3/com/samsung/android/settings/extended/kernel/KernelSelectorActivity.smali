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

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private builder()Landroid/app/AlertDialog$Builder;
    .registers 3

    .line 232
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

    .line 234
    :goto_13
    new-instance v1, Landroid/app/AlertDialog$Builder;

    if-eqz v0, :cond_1b

    const v0, 0x10302d1

    goto :goto_1e

    :cond_1b
    const v0, 0x10302d2

    .line 235
    :goto_1e
    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v1
.end method

.method private clearRecoveryArguments()V
    .registers 5

    .line 222
    const-string v0, "clearBcb"

    :try_start_2
    const-string v1, "recovery"

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 223
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    .line 224
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 225
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_1b} :catch_1c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p0

    .line 227
    const-string v1, "KernelSelector"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 7

    .line 82
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringBlock(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 85
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 86
    const-string v3, "sec_ext_kernel_switch_title"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v2

    .line 87
    const-string v3, "sec_ext_kernel_warn_tethering"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "sec_ext_kernel_switch_anyway"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 88
    invoke-direct {p0, v2, v4}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_cancel"

    new-array v1, v3, [Ljava/lang/Object;

    .line 93
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 94
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 95
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 98
    :cond_5f
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method private confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 9

    .line 102
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v0

    .line 103
    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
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

    .line 106
    :cond_2c
    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3c

    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    :cond_3c
    const-string v3, "sec_ext_kernel_msg_how"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-direct {p0, v3, v6}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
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

    .line 109
    :cond_5f
    iget-boolean v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v3, :cond_72

    .line 110
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "sec_ext_kernel_msg_default"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a0

    .line 112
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

    .line 113
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "sec_ext_kernel_msg_ota"

    invoke-direct {p0, v3, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :goto_a0
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz v1, :cond_a9

    .line 116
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

    .line 117
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_install"

    new-array v2, v5, [Ljava/lang/Object;

    .line 118
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_kernel_cancel"

    new-array v1, v5, [Ljava/lang/Object;

    .line 122
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 123
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 124
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private deviceSecure()Z
    .registers 4

    const/4 v0, 0x1

    .line 190
    :try_start_1
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-eqz p0, :cond_12

    .line 191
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

    .line 193
    const-string v1, "KernelSelector"

    const-string v2, "isDeviceSecure"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private error(Ljava/lang/String;)V
    .registers 6

    .line 181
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

    .line 182
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 183
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 184
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 159
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 160
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_c7

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_c7

    .line 162
    :cond_18
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_c8

    goto :goto_4f

    :sswitch_24
    const-string v1, "damaged"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2d

    goto :goto_4f

    :cond_2d
    const/4 v2, 0x3

    goto :goto_4f

    :sswitch_2f
    const-string v1, "space"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_38

    goto :goto_4f

    :cond_38
    const/4 v2, 0x2

    goto :goto_4f

    :sswitch_3a
    const-string v1, "tethering"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_4f

    :cond_43
    const/4 v2, 0x1

    goto :goto_4f

    :sswitch_45
    const-string v1, "reboot"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4e

    goto :goto_4f

    :cond_4e
    move v2, v0

    :goto_4f
    packed-switch v2, :pswitch_data_da

    .line 175
    const-string p1, "sec_ext_kernel_err_io"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c4

    .line 163
    :pswitch_5b
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "sec_ext_kernel_err_damaged"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c4

    .line 165
    :pswitch_68
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p1

    if-nez p1, :cond_79

    .line 166
    const-string p1, "sec_ext_kernel_err_space"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c4

    .line 167
    :cond_79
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

    goto :goto_c4

    .line 170
    :pswitch_96
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p2

    .line 171
    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastBlockedVersion()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_a9

    .line 172
    iget-object p2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    goto :goto_b1

    :cond_a9
    const-string p2, "sec_ext_kernel_not_built_in"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, p2, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :goto_b1
    filled-new-array {p1, v1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 171
    const-string p2, "sec_ext_kernel_err_tethering"

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c4

    .line 174
    :pswitch_bc
    const-string p1, "sec_ext_kernel_err_reboot"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 177
    :goto_c4
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->error(Ljava/lang/String;)V

    :cond_c7
    :goto_c7
    return-void

    :sswitch_data_c8
    .sparse-switch
        -0x37ba085b -> :sswitch_45
        -0x25977570 -> :sswitch_3a
        0x688f106 -> :sswitch_2f
        0x55a2e2d5 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_bc
        :pswitch_96
        :pswitch_68
        :pswitch_5b
    .end packed-switch
.end method

.method private rebootSkippingDecrypt()V
    .registers 9

    .line 205
    const-string v0, "KernelSelector"

    .line 0
    const-string v1, "restarting with recovery arguments "

    .line 205
    :try_start_4
    const-string v2, "recovery"

    invoke-virtual {p0, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 206
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "rebootRecoveryWithCommand"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 207
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 208
    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->skipDecryptCommand()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->skipDecryptCommand()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x1388

    .line 210
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 211
    const-string p0, "the recovery arguments were not accepted (no restart)"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_4b} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4b} :catch_54
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4b} :catch_4c

    return-void

    .line 215
    :catch_4c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_5a

    :catch_54
    move-exception p0

    .line 213
    const-string v1, "recovery arguments not available"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5a
    return-void
.end method

.method private run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 6

    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    .line 129
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "sec_ext_kernel_preparing"

    invoke-direct {p0, v3, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 130
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 131
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->deviceSecure()Z

    move-result v0

    .line 132
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V

    const-string p0, "kernel-switch"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showList()V
    .registers 11

    .line 60
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choices()Ljava/util/List;

    move-result-object v0

    .line 61
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [Ljava/lang/CharSequence;

    const/4 v4, -0x1

    const/4 v5, 0x0

    move v6, v5

    :goto_15
    if-ge v6, v2, :cond_39

    .line 65
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    .line 66
    iget-object v8, v7, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 67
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

    .line 70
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

    .line 71
    invoke-virtual {v1, v3, v4, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_kernel_cancel"

    new-array v2, v5, [Ljava/lang/Object;

    .line 76
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    .line 77
    new-instance v1, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 78
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private varargs str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 239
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

    .line 89
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 90
    iget-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p3, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->acceptTethering(Ljava/lang/String;)V

    .line 91
    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirmInstall(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirm$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 94
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$confirmInstall$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 119
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 120
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->run(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmInstall$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 123
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$error$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 183
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$run$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V
    .registers 12

    .line 133
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->prepare(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v0

    .line 134
    const-string v1, "KernelSelector"

    if-nez v0, :cond_80

    .line 135
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastPlan()Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    move-result-object v0

    .line 136
    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    iget-object v3, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->cacheNeed:J

    const/16 v6, 0xa

    shr-long/2addr v4, v6

    iget-wide v7, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->dataNeed:J

    shr-long v6, v7, v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "installing "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") through TWRP; lock screen credential: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "; /cache need "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " KiB, /data need "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " KiB"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_5f

    .line 138
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->rebootSkippingDecrypt()V

    .line 140
    :cond_5f
    :try_start_5f
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const-string v2, "recovery"

    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_6c} :catch_6d

    goto :goto_73

    :catch_6d
    move-exception v0

    .line 142
    const-string v2, "reboot to recovery"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 145
    :goto_73
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->abortPrepared()V

    if-eqz p2, :cond_7d

    .line 146
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->clearRecoveryArguments()V

    .line 148
    :cond_7d
    const-string v0, "reboot"

    goto :goto_c2

    :cond_80
    const-string p2, "space"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c2

    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p2

    if-eqz p2, :cond_c2

    .line 149
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    move-result-object p2

    .line 150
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

    .line 153
    :cond_c2
    :goto_c2
    new-instance p2, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$run$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 3

    .line 153
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->failed(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showList$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 72
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 73
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 74
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->confirm(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V

    return-void
.end method

.method synthetic lambda$showList$1$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 77
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 56
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mBusy:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 35
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    invoke-static {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->load(Landroid/content/Context;)Lcom/samsung/android/settings/extended/kernel/KernelModel;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mModel:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    if-eqz p1, :cond_f

    .line 38
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void

    .line 41
    :cond_f
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->available()Z

    move-result p1

    if-nez p1, :cond_19

    .line 42
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->finish()V

    return-void

    .line 45
    :cond_19
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->showList()V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 51
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
