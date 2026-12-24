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
.field private static final ACTION_RESTORE:Ljava/lang/String; = "com.samsung.android.server.util.RESTORE_KSU_MANAGER"

.field private static final CHECKED:Ljava/lang/String; = "sys.k4.ksu_manager"

.field private static final KERNEL_UAPI:Ljava/lang/String; = "sys.k4.ksu_uapi"

.field private static final KSUD:Ljava/lang/String; = "lib/arm64-v8a/libksud.so"

.field static final MANAGER:Ljava/lang/String; = "com.resukisu.resukisu"

.field private static final MAX_ATTEMPTS_PER_BOOT:I = 0x2

.field private static final NOTICE:I = 0x6b7375

.field private static final PREINSTALLER_FINISH:Ljava/lang/String; = "com.samsung.intent.action.PREINSTALLER_FINISH"

.field private static final RESTORED:Ljava/lang/String; = "persist.sys.ksu_restored"

.field private static final ROM_APK:Ljava/io/File;

.field private static final SESSION_FLAG_SKIP_VERIFICATION:I = 0x2000000

.field private static final SIGNER:Ljava/lang/String; = "d3469712b6214462764a1d8d3e5cbe1d6819a0b629791b9f4101867821f1df64"

.field static final TAG:Ljava/lang/String; = "SecManagerRepair"

.field private static sStarted:Z


# instance fields
.field private mAttempts:I

.field private final mContext:Landroid/content/Context;

.field private mTried:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 68
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/preload/ReSukiSU/base.apk"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/server/util/SecManagerRepair;->ROM_APK:Ljava/io/File;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 91
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 89
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mTried:J

    .line 92
    iput-object p1, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    .line 93
    return-void
.end method

.method private check()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    const-string v0, "com.resukisu.resukisu"

    iget-object v1, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 149
    const/4 v2, 0x0

    :try_start_9
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_d} :catch_93

    .line 152
    nop

    .line 153
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 154
    invoke-static {v4, v0}, Lcom/samsung/android/server/util/SecManagerPathRule;->needsReinstall(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v5, "SecManagerRepair"

    if-nez v0, :cond_32

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manager code path is fine: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-direct {p0, v2}, Lcom/samsung/android/server/util/SecManagerRepair;->fit(Z)V

    .line 157
    return-void

    .line 159
    :cond_32
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    const/4 v2, 0x2

    if-lt v0, v2, :cond_60

    .line 160
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manager still at "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    return-void

    .line 163
    :cond_60
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    .line 164
    iget v0, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mAttempts:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "manager at "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " is invisible to KernelSU, installing the same APK again (try "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    const/4 v0, 0x0

    invoke-direct {p0, v1, v3, v0}, Lcom/samsung/android/server/util/SecManagerRepair;->reinstall(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 167
    return-void

    .line 150
    :catch_93
    move-exception v0

    .line 151
    return-void
.end method

.method private static copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 350
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 351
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

    .line 352
    const/high16 p1, 0x10000

    :try_start_13
    new-array p1, p1, [B

    .line 353
    :goto_15
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_21

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_15

    .line 354
    :cond_21
    invoke-virtual {v2, p0}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_2d

    .line 355
    if-eqz p0, :cond_29

    :try_start_26
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_3b

    :cond_29
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 356
    return-void

    .line 350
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

.method private fit(Z)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    move-object/from16 v0, p0

    const-string v1, "com.resukisu.resukisu"

    iget-object v2, v0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 174
    const/4 v3, 0x0

    :try_start_b
    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_f} :catch_ff

    .line 177
    nop

    .line 178
    invoke-static {}, Ljava/util/HexFormat;->of()Ljava/util/HexFormat;

    move-result-object v5

    const-string v6, "d3469712b6214462764a1d8d3e5cbe1d6819a0b629791b9f4101867821f1df64"

    invoke-virtual {v5, v6}, Ljava/util/HexFormat;->parseHex(Ljava/lang/CharSequence;)[B

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v2, v1, v5, v6}, Landroid/content/pm/PackageManager;->hasSigningCertificate(Ljava/lang/String;[BI)Z

    move-result v1

    const-string v5, "SecManagerRepair"

    if-nez v1, :cond_29

    .line 179
    const-string v0, "manager of another signer, left alone"

    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    return-void

    .line 183
    :cond_29
    iget-object v1, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v1, v1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v1, :cond_30

    return-void

    .line 184
    :cond_30
    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v7

    .line 185
    sget-object v1, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "@"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 186
    const-string v9, "sys.k4.ksu_uapi"

    invoke-static {v9, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 187
    if-lez v9, :cond_6b

    new-instance v10, Ljava/io/File;

    iget-object v11, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v11, v11, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Lcom/samsung/android/server/util/SecManagerRepair;->uapiOf(Ljava/io/File;)I

    move-result v10

    goto :goto_6c

    :cond_6b
    move v10, v3

    .line 188
    :goto_6c
    if-lez v10, :cond_77

    if-eq v10, v9, :cond_77

    sget-object v11, Lcom/samsung/android/server/util/SecManagerRepair;->ROM_APK:Ljava/io/File;

    invoke-static {v11}, Lcom/samsung/android/server/util/SecManagerRepair;->uapiOf(Ljava/io/File;)I

    move-result v11

    goto :goto_78

    :cond_77
    move v11, v3

    .line 189
    :goto_78
    const-string v12, ""

    if-nez p1, :cond_8a

    const-string v13, "persist.sys.ksu_restored"

    invoke-static {v13, v12}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8a

    move v13, v6

    goto :goto_8b

    :cond_8a
    move v13, v3

    .line 190
    :goto_8b
    invoke-static {v9, v10, v11, v13}, Lcom/samsung/android/server/util/SecManagerFitRule;->decide(IIIZ)I

    move-result v14

    .line 191
    nop

    .line 192
    if-eqz v13, :cond_94

    const-string v12, ", restored before"

    :cond_94
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "manager "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, " UAPI "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, ", kernel "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, ", ROM manager "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ": "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 191
    invoke-static {v5, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    if-ne v14, v6, :cond_e9

    .line 194
    iget-wide v5, v0, Lcom/samsung/android/server/util/SecManagerRepair;->mTried:J

    cmp-long v3, v5, v7

    if-nez v3, :cond_e1

    if-nez p1, :cond_e1

    return-void

    .line 195
    :cond_e1
    iput-wide v7, v0, Lcom/samsung/android/server/util/SecManagerRepair;->mTried:J

    .line 196
    iget-object v3, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-direct {v0, v2, v3, v1}, Lcom/samsung/android/server/util/SecManagerRepair;->reinstall(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 197
    return-void

    .line 199
    :cond_e9
    const/4 v1, 0x2

    if-ne v14, v1, :cond_f3

    if-ne v11, v9, :cond_ef

    goto :goto_f0

    :cond_ef
    move v6, v3

    :goto_f0
    invoke-direct {v0, v3, v6}, Lcom/samsung/android/server/util/SecManagerRepair;->tell(ZZ)V

    .line 200
    :cond_f3
    iget-wide v0, v4, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sys.k4.ksu_manager"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    return-void

    .line 175
    :catch_ff
    move-exception v0

    .line 176
    return-void
.end method

.method private installer(Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInstaller;
    .registers 9

    .line 337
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

    .line 338
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getPackageInstaller"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 339
    const-class v1, Landroid/content/pm/PackageInstaller;

    const-string v3, "android.content.pm.IPackageInstaller"

    .line 340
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

    .line 342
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

    .line 339
    return-object v0

    .line 343
    :catchall_55
    move-exception v0

    .line 344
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

    .line 345
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object p1

    return-object p1
.end method

.method private reinstall(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 285
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "SecManagerRepair"

    const-string v5, "com.resukisu.resukisu"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    .line 286
    invoke-direct/range {p0 .. p1}, Lcom/samsung/android/server/util/SecManagerRepair;->installer(Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInstaller;

    move-result-object v8

    .line 287
    new-instance v9, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v10, 0x1

    invoke-direct {v9, v10}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 289
    invoke-virtual {v9, v5}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 291
    :try_start_1c
    const-class v0, Landroid/content/pm/PackageInstaller$SessionParams;

    const-string v11, "sessionFlags"

    invoke-virtual {v0, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 292
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v11

    const/high16 v12, 0x2000000

    or-int/2addr v11, v12

    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_2f

    .line 295
    goto :goto_4a

    .line 293
    :catchall_2f
    move-exception v0

    .line 294
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "sessionFlags not set: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :goto_4a
    if-eqz v3, :cond_65

    .line 298
    const-class v0, Landroid/content/pm/PackageInstaller$SessionParams;

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v11}, [Ljava/lang/Class;

    move-result-object v11

    const-string v12, "setRequestDowngrade"

    invoke-virtual {v0, v12, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :cond_65
    invoke-virtual {v8, v9}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v9

    .line 301
    nop

    .line 302
    :try_start_6a
    invoke-virtual {v8, v9}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v11
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_110

    .line 303
    :try_start_6e
    const-string v0, "base.apk"

    if-eqz v3, :cond_75

    sget-object v12, Lcom/samsung/android/server/util/SecManagerRepair;->ROM_APK:Ljava/io/File;

    goto :goto_7c

    :cond_75
    new-instance v12, Ljava/io/File;

    iget-object v13, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v12, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_7c
    invoke-static {v11, v0, v12}, Lcom/samsung/android/server/util/SecManagerRepair;->copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V

    .line 304
    if-nez v3, :cond_9c

    iget-object v0, v2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v0, :cond_9c

    .line 305
    iget-object v0, v2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v12, v0

    move v13, v6

    :goto_89
    if-ge v13, v12, :cond_9c

    aget-object v14, v0, v13

    .line 306
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v11, v14, v15}, Lcom/samsung/android/server/util/SecManagerRepair;->copy(Landroid/content/pm/PackageInstaller$Session;Ljava/lang/String;Ljava/io/File;)V

    .line 305
    add-int/lit8 v13, v13, 0x1

    goto :goto_89

    .line 311
    :cond_9c
    invoke-virtual {v1, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 312
    iget-wide v12, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v14, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v1, v12, v14

    if-nez v1, :cond_f2

    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v12

    invoke-virtual {v7}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v14

    cmp-long v1, v12, v14

    if-nez v1, :cond_f2

    iget-object v1, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 313
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c1

    goto :goto_f2

    .line 317
    :cond_c1
    const-class v0, Landroid/content/IntentSender;

    const-class v1, Landroid/content/IIntentSender;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/server/util/SecManagerRepair$Status;

    if-eqz v3, :cond_d4

    move-object/from16 v2, p0

    goto :goto_d5

    :cond_d4
    const/4 v2, 0x0

    :goto_d5
    invoke-direct {v1, v2, v3}, Lcom/samsung/android/server/util/SecManagerRepair$Status;-><init>(Lcom/samsung/android/server/util/SecManagerRepair;Ljava/lang/String;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/IntentSender;

    .line 318
    invoke-virtual {v11, v0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V
    :try_end_e5
    .catchall {:try_start_6e .. :try_end_e5} :catchall_103

    .line 319
    nop

    .line 320
    if-eqz v11, :cond_f0

    :try_start_e8
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_ec

    goto :goto_f0

    .line 321
    :catchall_ec
    move-exception v0

    move-object v1, v0

    move v6, v10

    goto :goto_112

    :cond_f0
    :goto_f0
    nop

    .line 329
    return-void

    .line 314
    :cond_f2
    :goto_f2
    :try_start_f2
    const-string v0, "manager changed while copying, session dropped"

    invoke-static {v4, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f7
    .catchall {:try_start_f2 .. :try_end_f7} :catchall_103

    .line 320
    if-eqz v11, :cond_fc

    :try_start_f9
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_110

    .line 321
    :cond_fc
    nop

    .line 323
    :try_start_fd
    invoke-virtual {v8, v9}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V
    :try_end_100
    .catchall {:try_start_fd .. :try_end_100} :catchall_101

    .line 326
    goto :goto_102

    .line 324
    :catchall_101
    move-exception v0

    .line 315
    :goto_102
    return-void

    .line 302
    :catchall_103
    move-exception v0

    move-object v1, v0

    if-eqz v11, :cond_10f

    :try_start_107
    invoke-virtual {v11}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_10f

    :catchall_10b
    move-exception v0

    :try_start_10c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10f
    :goto_10f
    throw v1
    :try_end_110
    .catchall {:try_start_10c .. :try_end_110} :catchall_110

    .line 321
    :catchall_110
    move-exception v0

    move-object v1, v0

    :goto_112
    if-nez v6, :cond_119

    .line 323
    :try_start_114
    invoke-virtual {v8, v9}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V
    :try_end_117
    .catchall {:try_start_114 .. :try_end_117} :catchall_118

    .line 326
    goto :goto_119

    .line 324
    :catchall_118
    move-exception v0

    .line 328
    :cond_119
    :goto_119
    throw v1
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 10

    const-class v1, Lcom/samsung/android/server/util/SecManagerRepair;

    monitor-enter v1

    .line 97
    :try_start_3
    sget-boolean v0, Lcom/samsung/android/server/util/SecManagerRepair;->sStarted:Z

    if-nez v0, :cond_84

    if-nez p0, :cond_b

    goto/16 :goto_84

    .line 98
    :cond_b
    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/android/server/util/SecManagerRepair;->sStarted:Z
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_86

    .line 100
    :try_start_e
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "SecManagerRepair"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 102
    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 103
    new-instance v4, Lcom/samsung/android/server/util/SecManagerRepair;

    invoke-direct {v4, p0}, Lcom/samsung/android/server/util/SecManagerRepair;-><init>(Landroid/content/Context;)V

    .line 104
    new-instance v5, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v5, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 105
    const-string v0, "package"

    invoke-virtual {v5, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 106
    const-string v0, "com.resukisu.resukisu"

    const/4 v2, 0x0

    invoke-virtual {v5, v0, v2}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 107
    invoke-virtual {v7, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 109
    const/4 v6, 0x0

    const/4 v8, 0x4

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_41
    .catchall {:try_start_e .. :try_end_41} :catchall_79

    .line 111
    :try_start_41
    new-instance v5, Landroid/content/IntentFilter;

    const-string p0, "com.samsung.intent.action.PREINSTALLER_FINISH"

    invoke-direct {v5, p0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v8, 0x4

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_4d
    .catchall {:try_start_41 .. :try_end_4d} :catchall_4e

    .line 115
    goto :goto_6c

    .line 113
    :catchall_4e
    move-exception v0

    move-object p0, v0

    .line 114
    :try_start_50
    const-string v0, "SecManagerRepair"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "no PREINSTALLER_FINISH receiver: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_6c
    new-instance v5, Landroid/content/IntentFilter;

    const-string p0, "com.samsung.android.server.util.RESTORE_KSU_MANAGER"

    invoke-direct {v5, p0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v8, 0x4

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_78
    .catchall {:try_start_50 .. :try_end_78} :catchall_79

    .line 120
    goto :goto_82

    .line 118
    :catchall_79
    move-exception v0

    move-object p0, v0

    .line 119
    :try_start_7b
    const-string v0, "SecManagerRepair"

    const-string v2, "not started"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_82
    .catchall {:try_start_7b .. :try_end_82} :catchall_86

    .line 121
    :goto_82
    monitor-exit v1

    return-void

    .line 97
    :cond_84
    :goto_84
    monitor-exit v1

    return-void

    .line 96
    :catchall_86
    move-exception v0

    move-object p0, v0

    :try_start_88
    monitor-exit v1
    :try_end_89
    .catchall {:try_start_88 .. :try_end_89} :catchall_86

    throw p0
.end method

.method private tell(ZZ)V
    .registers 10

    .line 225
    const-string v0, "SecManagerRepair"

    :try_start_2
    invoke-static {}, Lcom/samsung/android/server/util/SecManagerRepair;->text()[Ljava/lang/String;

    move-result-object v1

    .line 226
    iget-object v2, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 227
    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "KernelSU"

    const/4 v5, 0x3

    invoke-direct {v3, v0, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 228
    const/4 v3, 0x1

    if-eqz p1, :cond_21

    aget-object v4, v1, v3

    goto :goto_42

    :cond_21
    const/4 v4, 0x2

    if-eqz p2, :cond_40

    aget-object v4, v1, v4

    aget-object v5, v1, v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_42

    :cond_40
    aget-object v4, v1, v4

    .line 229
    :goto_42
    new-instance v5, Landroid/app/Notification$Builder;

    iget-object v6, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    invoke-direct {v5, v6, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 230
    const v6, 0x108008a

    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v1, v1, v6

    .line 231
    invoke-virtual {v5, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 232
    invoke-virtual {v5, v4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 233
    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 234
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 235
    const v3, 0x6b7375

    if-nez p1, :cond_98

    if-eqz p2, :cond_98

    .line 236
    iget-object p1, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    new-instance p2, Landroid/content/Intent;

    const-string v4, "com.samsung.android.server.util.RESTORE_KSU_MANAGER"

    invoke-direct {p2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/samsung/android/server/util/SecManagerRepair;->mContext:Landroid/content/Context;

    .line 237
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 236
    const/high16 v4, 0x4000000

    invoke-static {p1, v3, p2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 239
    :cond_98
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {v2, v0, v3, p1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    :try_end_9f
    .catchall {:try_start_2 .. :try_end_9f} :catchall_a0

    .line 242
    goto :goto_a6

    .line 240
    :catchall_a0
    move-exception p1

    .line 241
    const-string p2, "notification not shown"

    invoke-static {v0, p2, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    :goto_a6
    return-void
.end method

.method private static text()[Ljava/lang/String;
    .registers 4

    .line 247
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_c2

    :cond_f
    goto :goto_56

    :sswitch_10
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x6

    goto :goto_57

    :sswitch_1a
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x5

    goto :goto_57

    :sswitch_24
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x4

    goto :goto_57

    :sswitch_2e
    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x3

    goto :goto_57

    :sswitch_38
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_57

    :sswitch_42
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_57

    :sswitch_4c
    const-string v1, "ar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_57

    :goto_56
    const/4 v0, -0x1

    :goto_57
    packed-switch v0, :pswitch_data_e0

    .line 276
    const-string v0, "This version does not fit the kernel, so it cannot manage root. Your root grants are kept."

    const-string v1, "Tap to install the matching version."

    const-string v2, "Root manager"

    const-string v3, "The new version does not fit this ROM\'s kernel. The matching version is back and all root grants are kept."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 272
    :pswitch_67
    const-string v0, "Bu s\u00fcr\u00fcm \u00e7ekirdekle uyumlu de\u011fil ve root\'u y\u00f6netemez. Root izinleri korundu."

    const-string v1, "Uyumlu s\u00fcr\u00fcm\u00fc y\u00fcklemek i\u00e7in dokunun."

    const-string v2, "Root y\u00f6neticisi"

    const-string v3, "Yeni s\u00fcr\u00fcm bu ROM\'un \u00e7ekirde\u011fiyle uyumlu de\u011fil. Uyumlu s\u00fcr\u00fcm geri y\u00fcklendi, t\u00fcm root izinleri korundu."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 268
    :pswitch_74
    const-string v0, "\u042d\u0442\u0430 \u0432\u0435\u0440\u0441\u0438\u044f \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442 \u043a \u044f\u0434\u0440\u0443 \u0438 \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c root. \u0412\u044b\u0434\u0430\u043d\u043d\u044b\u0435 \u043f\u0440\u0430\u0432\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b."

    const-string v1, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e."

    const-string v2, "\u041c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 root"

    const-string v3, "\u041d\u043e\u0432\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442 \u043a \u044f\u0434\u0440\u0443 \u044d\u0442\u043e\u0439 \u043f\u0440\u043e\u0448\u0438\u0432\u043a\u0438. \u041f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0435\u043d\u0430, \u0432\u0441\u0435 \u043f\u0440\u0430\u0432\u0430 root \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 264
    :pswitch_81
    const-string v0, "\u3053\u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u306f\u30ab\u30fc\u30cd\u30eb\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u306a\u3044\u305f\u3081\u3001root \u3092\u7ba1\u7406\u3067\u304d\u307e\u305b\u3093\u3002root \u6a29\u9650\u306e\u8a31\u53ef\u306f\u4fdd\u6301\u3055\u308c\u3066\u3044\u307e\u3059\u3002"

    const-string v1, "\u30bf\u30c3\u30d7\u3059\u308b\u3068\u5bfe\u5fdc\u3059\u308b\u30d0\u30fc\u30b8\u30e7\u30f3\u3092\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3057\u307e\u3059\u3002"

    const-string v2, "root \u7ba1\u7406\u30a2\u30d7\u30ea"

    const-string v3, "\u65b0\u3057\u3044\u30d0\u30fc\u30b8\u30e7\u30f3\u306f\u3053\u306e ROM \u306e\u30ab\u30fc\u30cd\u30eb\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u307e\u305b\u3093\u3002\u5bfe\u5fdc\u3059\u308b\u30d0\u30fc\u30b8\u30e7\u30f3\u306b\u623b\u3057\u307e\u3057\u305f\u3002root \u6a29\u9650\u306e\u8a31\u53ef\u306f\u3059\u3079\u3066\u4fdd\u6301\u3055\u308c\u3066\u3044\u307e\u3059\u3002"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 260
    :pswitch_8e
    const-string v0, "Cette version n\'est pas compatible avec le noyau et ne peut pas g\u00e9rer le root. Les autorisations root sont conserv\u00e9es."

    const-string v1, "Appuyez pour installer la version adapt\u00e9e."

    const-string v2, "Gestionnaire root"

    const-string v3, "La nouvelle version n\'est pas compatible avec le noyau de cette ROM. La version adapt\u00e9e a \u00e9t\u00e9 r\u00e9install\u00e9e et toutes les autorisations root sont conserv\u00e9es."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 256
    :pswitch_9b
    const-string v0, "Esta versi\u00f3n no es compatible con el kernel. No puede gestionar el root; los permisos se conservan."

    const-string v1, "Toca para instalar la versi\u00f3n adecuada."

    const-string v2, "Gestor de root"

    const-string v3, "La nueva versi\u00f3n no es compatible con el kernel de esta ROM. Se ha restaurado la versi\u00f3n adecuada y se conservan todos los permisos de root."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 252
    :pswitch_a8
    const-string v0, "Diese Version passt nicht zum Kernel. Root l\u00e4sst sich damit nicht verwalten, die Freigaben sind erhalten."

    const-string v1, "Tippen, um die passende Version zu installieren."

    const-string v2, "Root-Manager"

    const-string v3, "Die neue Version passt nicht zum Kernel dieser ROM. Die passende Version ist wieder installiert, alle Root-Freigaben sind erhalten."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 248
    :pswitch_b5
    const-string v0, "\u0647\u0630\u0627 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0644\u0627 \u064a\u062a\u0648\u0627\u0641\u0642 \u0645\u0639 \u0627\u0644\u0646\u0648\u0627\u0629 \u0648\u0644\u0627 \u064a\u0645\u0643\u0646\u0647 \u0625\u062f\u0627\u0631\u0629 \u0627\u0644\u0631\u0648\u062a. \u062a\u0645 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0623\u0630\u0648\u0646\u0627\u062a \u0627\u0644\u0631\u0648\u062a."

    const-string v1, "\u0627\u0646\u0642\u0631 \u0644\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0645\u062a\u0648\u0627\u0641\u0642."

    const-string v2, "\u0645\u062f\u064a\u0631 \u0627\u0644\u0631\u0648\u062a"

    const-string v3, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062c\u062f\u064a\u062f \u0644\u0627 \u064a\u062a\u0648\u0627\u0641\u0642 \u0645\u0639 \u0646\u0648\u0627\u0629 \u0647\u0630\u0627 \u0627\u0644\u0631\u0648\u0645. \u062a\u0645\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0645\u062a\u0648\u0627\u0641\u0642 \u0645\u0639 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u062c\u0645\u064a\u0639 \u0623\u0630\u0648\u0646\u0627\u062a \u0627\u0644\u0631\u0648\u062a."

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_data_c2
    .sparse-switch
        0xc31 -> :sswitch_4c
        0xc81 -> :sswitch_42
        0xcae -> :sswitch_38
        0xccc -> :sswitch_2e
        0xd37 -> :sswitch_24
        0xe43 -> :sswitch_1a
        0xe7e -> :sswitch_10
    .end sparse-switch

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_b5
        :pswitch_a8
        :pswitch_9b
        :pswitch_8e
        :pswitch_81
        :pswitch_74
        :pswitch_67
    .end packed-switch
.end method

.method private static uapiOf(Ljava/io/File;)I
    .registers 5

    .line 204
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_39

    .line 205
    :try_start_6
    const-string v2, "lib/arm64-v8a/libksud.so"

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_2f

    .line 206
    if-nez v2, :cond_12

    .line 210
    :try_start_e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_39

    .line 206
    return v0

    .line 207
    :cond_12
    :try_start_12
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_2f

    .line 208
    :try_start_16
    invoke-static {v2}, Lcom/samsung/android/server/util/SecManagerFitRule;->uapiOf(Ljava/io/InputStream;)I

    move-result v3
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_23

    .line 209
    if-eqz v2, :cond_1f

    :try_start_1c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_2f

    .line 210
    :cond_1f
    :try_start_1f
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_39

    .line 208
    return v3

    .line 207
    :catchall_23
    move-exception v3

    if-eqz v2, :cond_2e

    :try_start_26
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception v2

    :try_start_2b
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e
    :goto_2e
    throw v3
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_2f

    .line 204
    :catchall_2f
    move-exception v2

    :try_start_30
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_38

    :catchall_34
    move-exception v1

    :try_start_35
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_38
    throw v2
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_39} :catch_39

    .line 210
    :catch_39
    move-exception v1

    .line 211
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UAPI of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " not read: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SecManagerRepair"

    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 125
    const-string p1, "com.samsung.android.server.util.RESTORE_KSU_MANAGER"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 127
    const/4 p1, 0x1

    :try_start_d
    invoke-direct {p0, p1}, Lcom/samsung/android/server/util/SecManagerRepair;->fit(Z)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 130
    goto :goto_19

    .line 128
    :catchall_11
    move-exception p1

    .line 129
    const-string p2, "SecManagerRepair"

    const-string v0, "restore failed"

    invoke-static {p2, v0, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :goto_19
    return-void

    .line 133
    :cond_1a
    invoke-virtual {p0}, Lcom/samsung/android/server/util/SecManagerRepair;->run()V

    .line 134
    return-void
.end method

.method restored(Ljava/lang/String;Z)V
    .registers 4

    .line 218
    if-eqz p2, :cond_7

    const-string v0, "persist.sys.ksu_restored"

    invoke-static {v0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_7
    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/samsung/android/server/util/SecManagerRepair;->tell(ZZ)V

    .line 220
    return-void
.end method

.method public run()V
    .registers 4

    .line 139
    :try_start_0
    invoke-direct {p0}, Lcom/samsung/android/server/util/SecManagerRepair;->check()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 142
    goto :goto_c

    .line 140
    :catchall_4
    move-exception v0

    .line 141
    const-string v1, "SecManagerRepair"

    const-string v2, "check failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 143
    :goto_c
    return-void
.end method
