.class public Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;
.super Landroid/app/Activity;
.source "GpuDriverActivity.java"


# static fields
.field static final ACTION_ADD:Ljava/lang/String; = "com.samsung.android.settings.extended.action.GPU_DRIVER_ADD"

.field static final ACTION_REMOVE:Ljava/lang/String; = "com.samsung.android.settings.extended.action.GPU_DRIVER_REMOVE"

.field private static final BASE:Ljava/lang/String; = "/data/gpudrv"

.field private static final REQUEST_PICK:I = 0x1

.field private static final STATE_PICKING:Ljava/lang/String; = "picking"


# instance fields
.field private mBusy:Z

.field private mDialog:Landroid/app/AlertDialog;

.field private mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

.field private mPicking:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private builder()Landroid/app/AlertDialog$Builder;
    .registers 3

    .line 277
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->getResources()Landroid/content/res/Resources;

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

    .line 279
    :goto_13
    new-instance v1, Landroid/app/AlertDialog$Builder;

    if-eqz v0, :cond_1b

    const v0, 0x10302d1

    goto :goto_1e

    :cond_1b
    const v0, 0x10302d2

    .line 280
    :goto_1e
    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v1
.end method

.method private static chmod(Ljava/io/File;I)V
    .registers 2

    .line 317
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_7

    :catch_7
    return-void
.end method

.method private confirmRemove(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V
    .registers 10

    .line 242
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    const-string v0, "sec_ext_gpu_driver_root_unknown"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_16
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object v0

    .line 243
    :goto_1c
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "sec_ext_gpu_driver_remove_title"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-direct {p0, v3, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 244
    iget-boolean v3, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->external:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_59

    .line 245
    iget-object v3, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    iget-object p1, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v5, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v3, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "sec_ext_gpu_driver_remove_external_msg"

    invoke-direct {p0, v0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "sec_ext_gpu_driver_failed_button"

    new-array v1, v1, [Ljava/lang/Object;

    .line 246
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_cd

    .line 247
    :cond_59
    iget v3, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    const/4 v5, 0x1

    const-string v6, "sec_ext_gpu_driver_cancel"

    if-ne v3, v5, :cond_97

    .line 248
    iget-object v3, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    iget-object v7, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v0, v5}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "sec_ext_gpu_driver_remove_module_msg"

    invoke-direct {p0, v3, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "sec_ext_gpu_driver_remove_hide"

    new-array v5, v1, [Ljava/lang/Object;

    .line 249
    invoke-direct {p0, v3, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V

    invoke-virtual {v0, v3, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    .line 250
    invoke-direct {p0, v6, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_cd

    .line 252
    :cond_97
    iget v0, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_9f

    const-string v0, "sec_ext_gpu_driver_remove_staged_msg"

    goto :goto_a1

    .line 253
    :cond_9f
    const-string v0, "sec_ext_gpu_driver_remove_added_msg"

    :goto_a1
    iget-object v3, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 252
    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "sec_ext_gpu_driver_remove_delete"

    new-array v5, v1, [Ljava/lang/Object;

    .line 254
    invoke-direct {p0, v3, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V

    invoke-virtual {v0, v3, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    .line 255
    invoke-direct {p0, v6, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 257
    :goto_cd
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    .line 258
    new-instance v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 259
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/File;J)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_4d

    .line 326
    :try_start_2
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_41

    const/high16 v1, 0x10000

    .line 327
    :try_start_9
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 329
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_37

    if-lez v4, :cond_29

    int-to-long v5, v4

    add-long/2addr v2, v5

    cmp-long v5, v2, p2

    if-lez v5, :cond_24

    .line 334
    :try_start_19
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_41

    const-wide/16 p1, -0x1

    if-eqz p0, :cond_23

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_23
    return-wide p1

    :cond_24
    const/4 v5, 0x0

    .line 332
    :try_start_25
    invoke-virtual {v0, v1, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_37

    goto :goto_d

    .line 334
    :cond_29
    :try_start_29
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_41

    if-eqz p0, :cond_31

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_31
    const/16 p0, 0x1b0

    .line 335
    invoke-static {p1, p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->chmod(Ljava/io/File;I)V

    return-wide v2

    :catchall_37
    move-exception p1

    .line 326
    :try_start_38
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_40

    :catchall_3c
    move-exception p2

    :try_start_3d
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_40
    throw p1
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_41

    :catchall_41
    move-exception p1

    if-eqz p0, :cond_4c

    :try_start_44
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw p1

    .line 324
    :cond_4d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "no input"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 11

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 293
    :try_start_2
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v5
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_35

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    :try_start_10
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_14} :catch_36

    if-eqz p0, :cond_2f

    .line 294
    :try_start_16
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2f

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_21

    goto :goto_2f

    :catchall_21
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_2e

    .line 293
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2e

    :catchall_29
    move-exception v0

    move-object p0, v0

    :try_start_2b
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e
    :goto_2e
    throw p1

    :cond_2f
    :goto_2f
    if-eqz p0, :cond_36

    .line 295
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_34} :catch_36

    goto :goto_36

    :catch_35
    move-object v4, p1

    :catch_36
    :cond_36
    :goto_36
    if-nez v2, :cond_3c

    .line 297
    invoke-virtual {v4}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    :cond_3c
    if-nez v2, :cond_40

    .line 298
    const-string v2, "zip"

    .line 299
    :cond_40
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p1, ".zip"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_58

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x4

    invoke-virtual {v2, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 300
    :cond_58
    invoke-static {v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private doRemove(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V
    .registers 3

    .line 263
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    iget-object p1, p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->remove(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_19

    const-string p1, ""

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "sec_ext_gpu_driver_err_io"

    invoke-direct {p0, v0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->toast(Ljava/lang/String;)V

    :cond_19
    return-void
.end method

.method private fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sec_ext_gpu_driver_err_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 273
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->label(Landroid/content/Context;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private lockedMessage()Ljava/lang/String;
    .registers 5

    .line 267
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->external()Ljava/lang/String;

    move-result-object v0

    .line 268
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "sec_ext_gpu_driver_root_unknown"

    invoke-direct {p0, v2, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_22

    :cond_1c
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->root()Ljava/lang/String;

    move-result-object v1

    .line 269
    :goto_22
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v3, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "sec_ext_gpu_driver_locked"

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mkdir(Ljava/io/File;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 309
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    return v2

    .line 310
    :cond_c
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mkdir(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-nez v1, :cond_23

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_29

    :cond_23
    const/16 v0, 0x1f8

    .line 311
    invoke-static {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->chmod(Ljava/io/File;I)V

    return v2

    :cond_29
    :goto_29
    return v0
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 341
    new-array v1, v1, [B

    .line 343
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1a

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    if-ge v3, p1, :cond_1a

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 344
    :cond_1a
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private showRemoveList()V
    .registers 7

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 224
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget v3, v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    if-eqz v3, :cond_f

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 225
    :cond_23
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 226
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void

    .line 229
    :cond_2d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/CharSequence;

    const/4 v3, 0x0

    move v4, v3

    :goto_35
    if-ge v4, v1, :cond_48

    .line 230
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget-object v5, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 231
    :cond_48
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v4, "sec_ext_gpu_driver_remove_title"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-direct {p0, v4, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v4, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Ljava/util/List;)V

    .line 232
    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "sec_ext_gpu_driver_cancel"

    new-array v2, v3, [Ljava/lang/Object;

    .line 236
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    .line 237
    new-instance v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 238
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showResult([Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mBusy:Z

    .line 203
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 204
    :cond_a
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_aa

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_aa

    .line 205
    :cond_18
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->reload()V

    .line 206
    aget-object v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_4c

    .line 207
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v4, "sec_ext_gpu_driver_add_failed_title"

    new-array v5, v0, [Ljava/lang/Object;

    invoke-direct {p0, v4, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    aget-object p1, p1, v3

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "sec_ext_gpu_driver_failed_button"

    new-array v0, v0, [Ljava/lang/Object;

    .line 208
    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    goto :goto_9b

    .line 211
    :cond_4c
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v4

    aget-object p1, p1, v3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v3, "sec_ext_gpu_driver_add_done_title"

    invoke-direct {p0, v3, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    .line 212
    invoke-virtual {v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "sec_ext_gpu_driver_add_done_msg"

    invoke-direct {p0, v4, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v3, "sec_ext_gpu_driver_add_use"

    new-array v4, v0, [Ljava/lang/Object;

    .line 213
    invoke-direct {p0, v3, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "sec_ext_gpu_driver_add_later"

    new-array v0, v0, [Ljava/lang/Object;

    .line 216
    invoke-direct {p0, v1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    .line 218
    :goto_9b
    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    new-instance v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 219
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    :cond_aa
    :goto_aa
    return-void
.end method

.method private stage(Landroid/net/Uri;)[Ljava/lang/String;
    .registers 4

    .line 355
    const-class v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

    monitor-enter v0

    .line 356
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->reload()V

    .line 357
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->stageLocked(Landroid/net/Uri;)[Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    .line 358
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method private stageLocked(Landroid/net/Uri;)[Ljava/lang/String;
    .registers 22

    move-object/from16 v1, p0

    .line 122
    const-string v2, "io"

    const-string v3, ""

    iget-object v0, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->incoming()Ljava/io/File;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    .line 124
    const-string v5, ".tmp-"

    if-eqz v4, :cond_2b

    array-length v6, v4

    const/4 v7, 0x0

    :goto_16
    if-ge v7, v6, :cond_2b

    aget-object v8, v4, v7

    invoke-virtual {v8, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    :cond_28
    add-int/lit8 v7, v7, 0x1

    goto :goto_16

    .line 125
    :cond_2b
    new-instance v4, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/16 v8, 0x24

    invoke-static {v6, v7, v8}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    :try_start_46
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mkdir(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_54

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_50} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_46 .. :try_end_50} :catch_26a
    .catchall {:try_start_46 .. :try_end_50} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 128
    :cond_54
    :try_start_54
    new-instance v5, Ljava/io/File;

    const-string v6, "src.zip"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    move-object/from16 v7, p1

    invoke-virtual {v6, v7}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v6

    const-wide/32 v9, 0x25800000

    invoke-static {v6, v5, v9, v10}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->copy(Ljava/io/InputStream;Ljava/io/File;J)J

    move-result-wide v9
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_6c} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_6c} :catch_26a
    .catchall {:try_start_54 .. :try_end_6c} :catchall_268

    const-wide/16 v11, 0x0

    cmp-long v6, v9, v11

    .line 130
    const-string v13, "too_large"

    if-gez v6, :cond_82

    const-wide/16 v5, 0x258

    :try_start_76
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v13, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_7e
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_7e} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_7e} :catch_26a
    .catchall {:try_start_76 .. :try_end_7e} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 131
    :cond_82
    :try_start_82
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v14

    const-wide/16 v16, 0x3

    mul-long v9, v9, v16

    cmp-long v6, v14, v9

    if-gez v6, :cond_98

    const-string v0, "space"

    invoke-direct {v1, v0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_82 .. :try_end_94} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_94} :catch_26a
    .catchall {:try_start_82 .. :try_end_94} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 132
    :cond_98
    :try_start_98
    invoke-direct/range {p0 .. p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_9c} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_98 .. :try_end_9c} :catch_26a
    .catchall {:try_start_98 .. :try_end_9c} :catchall_268

    .line 135
    :try_start_9c
    new-instance v7, Ljava/util/zip/ZipFile;

    invoke-direct {v7, v5}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_a1
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_a1} :catch_25e
    .catch Ljava/lang/RuntimeException; {:try_start_9c .. :try_end_a1} :catch_26a
    .catchall {:try_start_9c .. :try_end_a1} :catchall_268

    .line 140
    :try_start_a1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 141
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    .line 142
    :cond_aa
    :goto_aa
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v14

    if-eqz v14, :cond_c4

    .line 143
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/zip/ZipEntry;

    .line 144
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v15

    if-nez v15, :cond_aa

    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_aa

    .line 146
    :cond_c4
    const-string v10, "module.prop"

    invoke-virtual {v7, v10}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v10

    if-eqz v10, :cond_fb

    .line 147
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    const-wide/32 v16, 0x10000

    cmp-long v14, v14, v16

    if-gez v14, :cond_fb

    .line 148
    invoke-virtual {v7, v10}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v10
    :try_end_db
    .catchall {:try_start_a1 .. :try_end_db} :catchall_259

    const/high16 v14, 0x10000

    .line 149
    :try_start_dd
    invoke-static {v10, v14}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v14

    invoke-static {v14}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage;->moduleId([B)Ljava/lang/String;

    move-result-object v14
    :try_end_e5
    .catchall {:try_start_dd .. :try_end_e5} :catchall_ee

    if-eqz v14, :cond_e8

    move-object v6, v14

    :cond_e8
    if-eqz v10, :cond_fb

    .line 151
    :try_start_ea
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_ed
    .catchall {:try_start_ea .. :try_end_ed} :catchall_259

    goto :goto_fb

    :catchall_ee
    move-exception v0

    move-object v5, v0

    if-eqz v10, :cond_fa

    .line 148
    :try_start_f2
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_f5
    .catchall {:try_start_f2 .. :try_end_f5} :catchall_f6

    goto :goto_fa

    :catchall_f6
    move-exception v0

    :try_start_f7
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_fa
    :goto_fa
    throw v5

    .line 153
    :cond_fb
    :goto_fb
    invoke-static {v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage;->plan(Ljava/util/List;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Plan;

    move-result-object v9

    .line 154
    iget-object v10, v9, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Plan;->error:Ljava/lang/String;

    if-eqz v10, :cond_112

    iget-object v0, v9, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Plan;->error:Ljava/lang/String;

    iget-object v5, v9, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Plan;->detail:Ljava/lang/String;

    invoke-direct {v1, v0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_10b
    .catchall {:try_start_f7 .. :try_end_10b} :catchall_259

    .line 164
    :try_start_10b
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_10e
    .catch Ljava/io/IOException; {:try_start_10b .. :try_end_10e} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_10b .. :try_end_10e} :catch_26a
    .catchall {:try_start_10b .. :try_end_10e} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 156
    :cond_112
    :try_start_112
    iget-object v9, v9, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Plan;->files:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-wide v14, v11

    :goto_11d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_181

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    move-wide/from16 v16, v11

    .line 157
    new-instance v11, Ljava/io/File;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-direct {v11, v4, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 158
    invoke-virtual {v11}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v12

    invoke-static {v12}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mkdir(Ljava/io/File;)Z

    move-result v12

    if-nez v12, :cond_14b

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_144
    .catchall {:try_start_112 .. :try_end_144} :catchall_259

    .line 164
    :try_start_144
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_147
    .catch Ljava/io/IOException; {:try_start_144 .. :try_end_147} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_144 .. :try_end_147} :catch_26a
    .catchall {:try_start_144 .. :try_end_147} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 159
    :cond_14b
    :try_start_14b
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v10

    const-wide/32 v18, 0x12c00000

    move-object/from16 p1, v9

    sub-long v8, v18, v14

    invoke-static {v10, v11, v8, v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->copy(Ljava/io/InputStream;Ljava/io/File;J)J

    move-result-wide v8

    cmp-long v10, v8, v16

    if-gez v10, :cond_179

    const-wide/16 v5, 0x12c

    .line 160
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v13, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_172
    .catchall {:try_start_14b .. :try_end_172} :catchall_259

    .line 164
    :try_start_172
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_175
    .catch Ljava/io/IOException; {:try_start_172 .. :try_end_175} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_172 .. :try_end_175} :catch_26a
    .catchall {:try_start_172 .. :try_end_175} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    :cond_179
    add-long/2addr v14, v8

    move-object/from16 v9, p1

    move-wide/from16 v11, v16

    const/16 v8, 0x24

    goto :goto_11d

    .line 164
    :cond_181
    :try_start_181
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V

    .line 166
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 167
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage;->check(Ljava/io/File;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;

    move-result-object v5

    .line 168
    iget-object v7, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->error:Ljava/lang/String;

    if-eqz v7, :cond_19b

    iget-object v0, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->error:Ljava/lang/String;

    iget-object v5, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->detail:Ljava/lang/String;

    invoke-direct {v1, v0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_197
    .catch Ljava/io/IOException; {:try_start_181 .. :try_end_197} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_181 .. :try_end_197} :catch_26a
    .catchall {:try_start_181 .. :try_end_197} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 169
    :cond_19b
    :try_start_19b
    iget-object v7, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    iget-object v8, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->version:Ljava/lang/String;

    invoke-virtual {v7, v8, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->duplicateOf(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v7

    if-eqz v7, :cond_1ba

    .line 170
    const-string v0, "duplicate"

    iget-object v5, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->version:Ljava/lang/String;

    .line 171
    invoke-static {v5, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->addedLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    .line 170
    invoke-static {v1, v6, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->display(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_1b6
    .catch Ljava/io/IOException; {:try_start_19b .. :try_end_1b6} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_19b .. :try_end_1b6} :catch_26a
    .catchall {:try_start_19b .. :try_end_1b6} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    .line 173
    :cond_1ba
    :try_start_1ba
    iget-object v7, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->version:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/32 v10, 0x19a100

    rem-long/2addr v8, v10

    const/16 v12, 0x24

    invoke-static {v8, v9, v12}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage;->slotFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 174
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 175
    new-instance v0, Ljava/io/File;

    const-string v9, "info"

    invoke-direct {v0, v4, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 176
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1df
    .catch Ljava/io/IOException; {:try_start_1ba .. :try_end_1df} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_1ba .. :try_end_1df} :catch_26a
    .catchall {:try_start_1ba .. :try_end_1df} :catchall_268

    .line 177
    :try_start_1df
    iget-object v10, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->version:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "version="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\nname="

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\n"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/OutputStream;->write([B)V
    :try_end_208
    .catchall {:try_start_1df .. :try_end_208} :catchall_24e

    .line 178
    :try_start_208
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    const/16 v9, 0x1b0

    .line 179
    invoke-static {v0, v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->chmod(Ljava/io/File;I)V

    .line 180
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_246

    invoke-virtual {v4, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_21d

    goto :goto_246

    :cond_21d
    const/4 v4, 0x0

    .line 182
    new-instance v0, Ljava/io/File;

    const-string v10, "ready"

    invoke-direct {v0, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 183
    invoke-static {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->touch(Ljava/io/File;)Z

    move-result v10

    if-nez v10, :cond_233

    .line 184
    invoke-static {v8}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    .line 185
    invoke-direct {v1, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 187
    :cond_233
    invoke-static {v0, v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->chmod(Ljava/io/File;I)V

    .line 188
    iget-object v0, v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPackage$Result;->version:Ljava/lang/String;

    .line 189
    invoke-static {v0, v6}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->addedLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    .line 188
    invoke-static {v1, v5, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController;->display(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 180
    :cond_246
    :goto_246
    invoke-direct {v1, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_24a
    .catch Ljava/io/IOException; {:try_start_208 .. :try_end_24a} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_208 .. :try_end_24a} :catch_26a
    .catchall {:try_start_208 .. :try_end_24a} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    :catchall_24e
    move-exception v0

    move-object v5, v0

    .line 176
    :try_start_250
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_253
    .catchall {:try_start_250 .. :try_end_253} :catchall_254

    goto :goto_258

    :catchall_254
    move-exception v0

    :try_start_255
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_258
    throw v5

    :catchall_259
    move-exception v0

    .line 164
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V

    .line 165
    throw v0

    .line 137
    :catch_25e
    const-string v0, "not_zip"

    invoke-direct {v1, v0, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_264
    .catch Ljava/io/IOException; {:try_start_255 .. :try_end_264} :catch_26a
    .catch Ljava/lang/RuntimeException; {:try_start_255 .. :try_end_264} :catch_26a
    .catchall {:try_start_255 .. :try_end_264} :catchall_268

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    return-object v0

    :catchall_268
    move-exception v0

    goto :goto_274

    .line 191
    :catch_26a
    :try_start_26a
    invoke-direct {v1, v2, v3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->fail(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_26e
    .catchall {:try_start_26a .. :try_end_26e} :catchall_268

    if-eqz v4, :cond_273

    .line 193
    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    :cond_273
    return-object v0

    :goto_274
    if-eqz v4, :cond_279

    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    .line 194
    :cond_279
    throw v0
.end method

.method private varargs str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 288
    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 284
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$confirmRemove$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 249
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->doRemove(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmRemove$1$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 254
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->doRemove(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V

    return-void
.end method

.method synthetic lambda$confirmRemove$2$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 258
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onActivityResult$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Landroid/net/Uri;)V
    .registers 3

    .line 103
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->stage(Landroid/net/Uri;)[Ljava/lang/String;

    move-result-object p1

    .line 104
    new-instance v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda8;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$1$com-samsung-android-settings-display-gpudriver-GpuDriverActivity([Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->showResult([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showRemoveList$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 233
    iget-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 234
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->confirmRemove(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V

    return-void
.end method

.method synthetic lambda$showRemoveList$1$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 237
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void
.end method

.method synthetic lambda$showResult$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 214
    iget-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {p2, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->select(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f

    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->lockedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->toast(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method synthetic lambda$showResult$1$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 218
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 88
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5b

    .line 89
    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_5b

    :cond_d
    const/4 p1, 0x0

    .line 90
    iput-boolean p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mPicking:Z

    if-eqz p3, :cond_17

    .line 91
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    goto :goto_18

    :cond_17
    const/4 p3, 0x0

    .line 92
    :goto_18
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->rootFree()Z

    move-result v1

    if-nez v1, :cond_58

    const/4 v1, -0x1

    if-ne p2, v1, :cond_58

    if-nez p3, :cond_26

    goto :goto_58

    .line 96
    :cond_26
    iput-boolean v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mBusy:Z

    .line 97
    new-instance p2, Landroid/app/ProgressDialog;

    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 98
    const-string v0, "sec_ext_gpu_driver_add_checking"

    new-array v1, p1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->str(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 99
    invoke-virtual {p2, p1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 100
    iput-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    .line 101
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 102
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p3}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Landroid/net/Uri;)V

    const-string p0, "gpudrv-add"

    invoke-direct {p1, p2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 93
    :cond_58
    :goto_58
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    :cond_5b
    :goto_5b
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 349
    iget-boolean v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mBusy:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    new-instance v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    new-instance v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$SystemProps;

    invoke-direct {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverPreferenceController$SystemProps;-><init>()V

    new-instance v2, Ljava/io/File;

    const-string v3, "/data/gpudrv"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;-><init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;Ljava/io/File;)V

    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    .line 55
    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->rootFree()Z

    move-result v0

    if-nez v0, :cond_87

    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mModel:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->available()Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_87

    :cond_2d
    if-eqz p1, :cond_3d

    .line 62
    const-string v0, "picking"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mPicking:Z

    if-nez p1, :cond_86

    .line 63
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void

    .line 66
    :cond_3d
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.samsung.android.settings.extended.action.GPU_DRIVER_REMOVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    .line 67
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->showRemoveList()V

    return-void

    .line 70
    :cond_51
    const-string p1, "application/x-zip-compressed"

    const-string v0, "application/octet-stream"

    const-string v1, "application/zip"

    filled-new-array {v1, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    const-string v0, "zip"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/samsung/android/settings/extended/utils/Utils;->getFilePickerOpenIntent(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    .line 74
    :try_start_66
    iput-boolean v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mPicking:Z

    .line 75
    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_6b
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_6b} :catch_6c

    return-void

    .line 77
    :catch_6c
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "*/*"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 79
    :try_start_7f
    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_82
    .catch Ljava/lang/RuntimeException; {:try_start_7f .. :try_end_82} :catch_83

    goto :goto_86

    .line 81
    :catch_83
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    :cond_86
    :goto_86
    return-void

    .line 56
    :cond_87
    :goto_87
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 116
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 117
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    .line 110
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 111
    const-string v0, "picking"

    iget-boolean p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->mPicking:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
