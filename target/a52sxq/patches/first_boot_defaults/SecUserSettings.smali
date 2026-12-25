.class final Lcom/samsung/android/server/util/SecUserSettings;
.super Landroid/content/BroadcastReceiver;
.source "SecUserSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final SHARED:[[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecUserSettings"

.field private static sStarted:Z


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 23
    const-string v0, "secure"

    const-string v1, "sec_ext_hide_dev_list"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "sec_ext_hide_dev"

    const-string v2, "system"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "sec_ext_lock_shortcut_corners"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/server/util/SecUserSettings;->SHARED:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/samsung/android/server/util/SecUserSettings;->mContext:Landroid/content/Context;

    .line 32
    return-void
.end method

.method private copy(I)V
    .registers 12

    .line 64
    if-gtz p1, :cond_3

    return-void

    .line 65
    :cond_3
    sget-object v0, Lcom/samsung/android/server/util/SecUserSettings;->SHARED:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_67

    aget-object v4, v0, v3

    .line 67
    const/4 v5, 0x1

    :try_start_d
    iget-object v6, p0, Lcom/samsung/android/server/util/SecUserSettings;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 68
    aget-object v7, v4, v2

    aget-object v8, v4, v5

    invoke-static {v6, v7, v8, v2}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 70
    :goto_1b
    if-eqz v7, :cond_44

    aget-object v8, v4, v2

    aget-object v9, v4, v5

    invoke-static {v6, v8, v9, p1}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_44

    .line 71
    aget-object v8, v4, v2

    aget-object v9, v4, v5

    invoke-static {v6, v8, v9, v7, p1}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 72
    aget-object v8, v4, v2

    aget-object v9, v4, v5

    invoke-static {v6, v8, v9, v2}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 73
    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_3e} :catch_45

    if-eqz v7, :cond_41

    goto :goto_44

    .line 74
    :cond_41
    nop

    .line 75
    move-object v7, v8

    goto :goto_1b

    .line 78
    :cond_44
    :goto_44
    goto :goto_64

    .line 76
    :catch_45
    move-exception v6

    .line 77
    aget-object v4, v4, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " not copied to user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SecUserSettings"

    invoke-static {v5, v4, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    :goto_64
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 80
    :cond_67
    return-void
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 9

    const-class v1, Lcom/samsung/android/server/util/SecUserSettings;

    monitor-enter v1

    .line 36
    :try_start_3
    sget-boolean v0, Lcom/samsung/android/server/util/SecUserSettings;->sStarted:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_38

    if-nez v0, :cond_36

    if-nez p0, :cond_a

    goto :goto_36

    .line 38
    :cond_a
    :try_start_a
    new-instance v3, Lcom/samsung/android/server/util/SecUserSettings;

    invoke-direct {v3, p0}, Lcom/samsung/android/server/util/SecUserSettings;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance v4, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_ADDED"

    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v6

    .line 40
    const/4 v5, 0x0

    const/4 v7, 0x4

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 42
    const/4 p0, 0x1

    sput-boolean p0, Lcom/samsung/android/server/util/SecUserSettings;->sStarted:Z

    .line 43
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_2a} :catch_2b
    .catchall {:try_start_a .. :try_end_2a} :catchall_38

    .line 46
    goto :goto_34

    .line 44
    :catch_2b
    move-exception v0

    move-object p0, v0

    .line 45
    :try_start_2d
    const-string v0, "SecUserSettings"

    const-string v2, "shared settings not followed"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_38

    .line 47
    :goto_34
    monitor-exit v1

    return-void

    .line 36
    :cond_36
    :goto_36
    monitor-exit v1

    return-void

    .line 35
    :catchall_38
    move-exception v0

    move-object p0, v0

    :try_start_3a
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_38

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 51
    const-string p1, "android.intent.extra.user_handle"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/server/util/SecUserSettings;->copy(I)V

    .line 52
    return-void
.end method

.method public run()V
    .registers 5

    .line 57
    :try_start_0
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_10

    aget v3, v0, v2

    invoke-direct {p0, v3}, Lcom/samsung/android/server/util/SecUserSettings;->copy(I)V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_d} :catch_11

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 60
    :cond_10
    goto :goto_19

    .line 58
    :catch_11
    move-exception v0

    .line 59
    const-string v1, "SecUserSettings"

    const-string v2, "users unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    :goto_19
    return-void
.end method
