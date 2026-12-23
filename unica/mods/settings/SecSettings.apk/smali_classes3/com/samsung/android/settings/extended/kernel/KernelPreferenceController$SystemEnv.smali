.class final Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;
.super Ljava/lang/Object;
.source "KernelPreferenceController.java"

# interfaces
.implements Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SystemEnv"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public installPowerOk()Z
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemupdater/InstallPower;->ok(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public moduleCheck(Ljava/io/File;)I
    .registers 10

    .line 62
    const-string p0, "KernelSelector"

    .line 0
    const-string v0, "a52_bpfcheck "

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 64
    :try_start_6
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "/system/bin/a52_bpfcheck"

    const-string v5, "/apex/com.android.tethering/etc/bpf/mainline"

    .line 65
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v4, v5, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 67
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xa

    invoke-virtual {v2, v4, v5, v3}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_28} :catch_72
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_28} :catch_72
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_28} :catch_72
    .catchall {:try_start_6 .. :try_end_28} :catchall_70

    if-nez v3, :cond_30

    if-eqz v2, :cond_2f

    .line 77
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_2f
    return v1

    :cond_30
    const/16 v3, 0x200

    .line 68
    :try_start_32
    new-array v3, v3, [B

    .line 69
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 70
    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v5

    .line 71
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v6, v3, v7, v4}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_65} :catch_72
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_65} :catch_72
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_65} :catch_72
    .catchall {:try_start_32 .. :try_end_65} :catchall_70

    if-eqz v5, :cond_69

    if-ne v5, p1, :cond_6a

    :cond_69
    move v1, v5

    :cond_6a
    if-eqz v2, :cond_6f

    .line 77
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_6f
    return v1

    :catchall_70
    move-exception p0

    goto :goto_7e

    :catch_72
    move-exception p1

    .line 74
    :try_start_73
    const-string v0, "a52_bpfcheck did not run"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_78
    .catchall {:try_start_73 .. :try_end_78} :catchall_70

    if-eqz v2, :cond_7d

    .line 77
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_7d
    return v1

    :goto_7e
    if-eqz v2, :cond_83

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 78
    :cond_83
    throw p0
.end method

.method public prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 52
    const-string p0, ""

    invoke-static {p1, p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public tetheringVersion()J
    .registers 9

    .line 83
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 85
    const-string v0, "com.google.android.tethering"

    const-string v1, "com.android.tethering"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_f
    const/4 v2, 0x2

    if-ge v1, v2, :cond_40

    aget-object v2, v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    .line 87
    :try_start_16
    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    .line 88
    const-string v5, "KernelSelector"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "active Tethering APEX: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_3c} :catch_3d
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_3c} :catch_3d

    return-wide v3

    :catch_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_40
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public usableSpace(Ljava/io/File;)J
    .registers 2

    .line 98
    invoke-virtual {p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide p0

    return-wide p0
.end method
