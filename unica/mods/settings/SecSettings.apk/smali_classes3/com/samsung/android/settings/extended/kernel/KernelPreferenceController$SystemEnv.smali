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

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public installPowerOk()Z
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemupdater/InstallPower;->ok(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 50
    const-string p0, ""

    invoke-static {p1, p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public tetheringVersion()J
    .registers 9

    .line 60
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$SystemEnv;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 62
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

    .line 64
    :try_start_16
    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    .line 65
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

    .line 75
    invoke-virtual {p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide p0

    return-wide p0
.end method
