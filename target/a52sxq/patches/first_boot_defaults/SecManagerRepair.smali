.class final Lcom/samsung/android/server/util/SecManagerRepair;
.super Landroid/content/BroadcastReceiver;
.source "SecManagerRepair.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/server/util/SecManagerRepair$Status;
    }
.end annotation


# static fields
.field static final MANAGER:Ljava/lang/String; = "com.resukisu.resukisu"

.field private static final MAX_ATTEMPTS_PER_BOOT:I = 0x2

.field private static final PREINSTALLER_FINISH:Ljava/lang/String; = "com.samsung.intent.action.PREINSTALLER_FINISH"

.field private static final SESSION_FLAG_SKIP_VERIFICATION:I = 0x2000000

.field static final TAG:Ljava/lang/String; = "SecManagerRepair"

.field private static sStarted:Z


# instance fields
.field private mAttempts:I

.field private final mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 56
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    .line 58
    return-void
.end method

.method private check()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    const-string v0, "com.resukisu.resukisu"

    iget-object v1, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 104
    const/4 v2, 0x0

    :try_start_9
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_d} :catch_8f

    .line 107
    nop

    .line 108
    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 109
    invoke-static {v3, v0}, Lcom/samsung/android/server/util/SecManagerPathRule;->needsReinstall(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v4, "SecManagerRepair"

    if-nez v0, :cond_2f

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manager code path is fine: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    return-void

    .line 113
    :cond_2f
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    const/4 v5, 0x2

    if-lt v0, v5, :cond_5d

    .line 114
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manager still at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " after "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reinstalls, giving up until next boot"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    return-void

    .line 117
    :cond_5d
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    .line 118
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "manager at "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " is invisible to KernelSU, installing the same APK again (try "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-direct {p0, v1, v2}, Lcom/samsung/android/server/util/SecManagerRepair;->reinstall(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)V

    .line 121
    return-void

    .line 105
    :catch_8f
    move-exception v0

    .line 106
    return-void
.end method

.method private static copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 185
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 186
    :try_start_5
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v4, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_3b

    .line 187
    const/high16 p1, 0x10000

    :try_start_13
    new-array p1, p1, [B

    .line 188
    :goto_15
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_21

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_15

    .line 189
    :cond_21
    invoke-virtual {v2, p0}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_2d

    .line 190
    if-eqz p0, :cond_29

    :try_start_26
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_3b

    :cond_29
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 191
    return-void

    .line 185
    :catchall_2d
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_3a

    :try_start_31
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_3a

    :catchall_35
    move-exception v0

    move-object p0, v0

    :try_start_37
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw p1
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception v0

    move-object p0, v0

    :try_start_3d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_46

    :catchall_41
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_46
    throw p0
.end method

.method private installer(Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInstaller;
    .registers 9

    .line 172
    :try_start_0
    const-string v0, "android.app.AppGlobals"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getPackageManager"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getPackageInstaller"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 174
    const-class v1, Landroid/content/pm/PackageInstaller;

    const-string v3, "android.content.pm.IPackageInstaller"

    .line 175
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const-string v3, "PrePackageInstaller"

    iget-object v4, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    .line 177
    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v3, v4, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInstaller;
    :try_end_54
    .catchall {:try_start_0 .. :try_end_54} :catchall_55

    .line 174
    return-object v0

    .line 178
    :catchall_55
    move-exception v0

    .line 179
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PrePackageInstaller identity not available ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), using the default installer"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecManagerRepair"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object p1

    return-object p1
.end method

.method private reinstall(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    const-string v0, "SecManagerRepair"

    const-string v1, "com.resukisu.resukisu"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 125
    invoke-direct {p0, p1}, Lcom/samsung/android/server/util/SecManagerRepair;->installer(Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInstaller;

    move-result-object v4

    .line 126
    new-instance v5, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 128
    invoke-virtual {v5, v1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 130
    :try_start_16
    const-class v7, Landroid/content/pm/PackageInstaller$SessionParams;

    const-string v8, "sessionFlags"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 131
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    const/high16 v9, 0x2000000

    or-int/2addr v8, v9

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_28
    .catchall {:try_start_16 .. :try_end_28} :catchall_29

    .line 134
    goto :goto_44

    .line 132
    :catchall_29
    move-exception v7

    .line 133
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sessionFlags not set: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :goto_44
    invoke-virtual {v4, v5}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v5

    .line 136
    nop

    .line 137
    :try_start_49
    invoke-virtual {v4, v5}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v7
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_e0

    .line 138
    :try_start_4d
    const-string v8, "base.apk"

    new-instance v9, Ljava/io/File;

    iget-object v10, p2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v8, v9}, Lcom/samsung/android/server/util/SecManagerRepair;->copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V

    .line 139
    iget-object v8, p2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v8, :cond_74

    .line 140
    iget-object v8, p2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v9, v8

    move v10, v2

    :goto_61
    if-ge v10, v9, :cond_74

    aget-object v11, v8, v10

    .line 141
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11, v12}, Lcom/samsung/android/server/util/SecManagerRepair;->copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V

    .line 140
    add-int/lit8 v10, v10, 0x1

    goto :goto_61

    .line 146
    :cond_74
    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 147
    iget-wide v8, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v10, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v1, v8, v10

    if-nez v1, :cond_c3

    invoke-virtual {p1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v8

    invoke-virtual {v3}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v10

    cmp-long v1, v8, v10

    if-nez v1, :cond_c3

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 148
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_99

    goto :goto_c3

    .line 152
    :cond_99
    const-class p1, Landroid/content/IntentSender;

    const-class p2, Landroid/content/IIntentSender;

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-instance p2, Lcom/samsung/android/server/util/SecManagerRepair$Status;

    invoke-direct {p2}, Lcom/samsung/android/server/util/SecManagerRepair$Status;-><init>()V

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/IntentSender;

    .line 153
    invoke-virtual {v7, p1}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V
    :try_end_b7
    .catchall {:try_start_4d .. :try_end_b7} :catchall_d4

    .line 154
    nop

    .line 155
    if-eqz v7, :cond_c1

    :try_start_ba
    invoke-virtual {v7}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_bd
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    goto :goto_c1

    .line 156
    :catchall_be
    move-exception p1

    move v2, v6

    goto :goto_e1

    :cond_c1
    :goto_c1
    nop

    .line 164
    return-void

    .line 149
    :cond_c3
    :goto_c3
    :try_start_c3
    const-string p1, "manager changed while copying, session dropped"

    invoke-static {v0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c8
    .catchall {:try_start_c3 .. :try_end_c8} :catchall_d4

    .line 155
    if-eqz v7, :cond_cd

    :try_start_ca
    invoke-virtual {v7}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_e0

    .line 156
    :cond_cd
    nop

    .line 158
    :try_start_ce
    invoke-virtual {v4, v5}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    .line 161
    goto :goto_d3

    .line 159
    :catchall_d2
    move-exception p1

    .line 150
    :goto_d3
    return-void

    .line 137
    :catchall_d4
    move-exception p1

    if-eqz v7, :cond_df

    :try_start_d7
    invoke-virtual {v7}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_db

    goto :goto_df

    :catchall_db
    move-exception p2

    :try_start_dc
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_df
    :goto_df
    throw p1
    :try_end_e0
    .catchall {:try_start_dc .. :try_end_e0} :catchall_e0

    .line 156
    :catchall_e0
    move-exception p1

    :goto_e1
    if-nez v2, :cond_e8

    .line 158
    :try_start_e3
    invoke-virtual {v4, v5}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e7

    .line 161
    goto :goto_e8

    .line 159
    :catchall_e7
    move-exception p2

    .line 163
    :cond_e8
    :goto_e8
    throw p1
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 10

    const-class v1, Lcom/samsung/android/server/util/SecManagerRepair;

    monitor-enter v1

    .line 62
    :try_start_3
    sget-boolean v0, Lcom/samsung/android/server/util/SecManagerRepair;->sStarted:Z

    if-nez v0, :cond_77

    if-nez p0, :cond_a

    goto :goto_77

    .line 63
    :cond_a
    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/android/server/util/SecManagerRepair;->sStarted:Z
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_79

    .line 65
    :try_start_d
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "SecManagerRepair"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 67
    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 68
    new-instance v4, Lcom/samsung/android/server/util/SecManagerRepair;

    invoke-direct {v4, p0}, Lcom/samsung/android/server/util/SecManagerRepair;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance v5, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v5, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 70
    const-string v0, "package"

    invoke-virtual {v5, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 71
    const-string v0, "com.resukisu.resukisu"

    const/4 v2, 0x0

    invoke-virtual {v5, v0, v2}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 72
    invoke-virtual {v7, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 74
    const/4 v6, 0x0

    const/4 v8, 0x4

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_40
    .catchall {:try_start_d .. :try_end_40} :catchall_6c

    .line 76
    :try_start_40
    new-instance v5, Landroid/content/IntentFilter;

    const-string p0, "com.samsung.intent.action.PREINSTALLER_FINISH"

    invoke-direct {v5, p0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v8, 0x4

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_4c
    .catchall {:try_start_40 .. :try_end_4c} :catchall_4d

    .line 80
    goto :goto_6b

    .line 78
    :catchall_4d
    move-exception v0

    move-object p0, v0

    .line 79
    :try_start_4f
    const-string v0, "SecManagerRepair"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no PREINSTALLER_FINISH receiver: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6b
    .catchall {:try_start_4f .. :try_end_6b} :catchall_6c

    .line 83
    :goto_6b
    goto :goto_75

    .line 81
    :catchall_6c
    move-exception v0

    move-object p0, v0

    .line 82
    :try_start_6e
    const-string v0, "SecManagerRepair"

    const-string v2, "not started"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_75
    .catchall {:try_start_6e .. :try_end_75} :catchall_79

    .line 84
    :goto_75
    monitor-exit v1

    return-void

    .line 62
    :cond_77
    :goto_77
    monitor-exit v1

    return-void

    .line 61
    :catchall_79
    move-exception v0

    move-object p0, v0

    :try_start_7b
    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_79

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 88
    invoke-virtual {p0}, Lcom/samsung/android/server/util/SecManagerRepair;->run()V

    .line 89
    return-void
.end method

.method public run()V
    .registers 4

    .line 94
    :try_start_0
    invoke-direct {p0}, Lcom/samsung/android/server/util/SecManagerRepair;->check()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 97
    goto :goto_c

    .line 95
    :catchall_4
    move-exception v0

    .line 96
    const-string v1, "SecManagerRepair"

    const-string v2, "check failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :goto_c
    return-void
.end method
