.class final Lorg/ichthys/abyss/GoDark;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/GoDark$WakeRetry;
    }
.end annotation


# static fields
.field private static final BT_OFF_WAIT_MS:J = 0x9c4L

.field private static final DT2W:Ljava/lang/String; = "double_tap_to_wake"

.field private static final DT2W_SEM:Ljava/lang/String; = "double_tab_to_wake_up"

.field private static final K_AIRPLANE:Ljava/lang/String; = "airplane"

.field private static final K_BT:Ljava/lang/String; = "bt_forced_off"

.field private static final K_DT2W:Ljava/lang/String; = "dt2w"

.field private static final K_DT2W_SEM:Ljava/lang/String; = "dt2w_sem"

.field private static final K_HANDOFF_BOOT:Ljava/lang/String; = "handoff_boot"

.field private static final K_HANDOFF_START:Ljava/lang/String; = "handoff_start"

.field private static final K_PENDING_BOOT:Ljava/lang/String; = "pending_boot"

.field private static final K_SAVED:Ljava/lang/String; = "saved"

.field private static final K_SECURE_ID:Ljava/lang/String; = "secure_revision"

.field private static final K_SYSTEM_ID:Ljava/lang/String; = "system_revision"

.field private static final K_WIFI:Ljava/lang/String; = "wifi_forced_off"

.field private static final NETWORK_TEARDOWN_MS:J = 0x12cL

.field private static final PREFS:Ljava/lang/String; = "go_dark"

.field private static final RETRY_KEEP_MS:J = 0x927c0L

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"

.field private static final WIFI_AIRPLANE_WAIT_MS:J = 0x5dcL

.field private static final WIFI_APM_STATE:Ljava/lang/String; = "wifi_apm_state"

.field private static final WIFI_OFF_WAIT_MS:J = 0x7d0L

.field private static volatile sSession:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetsSession()J
    .registers 2

    sget-wide v0, Lorg/ichthys/abyss/GoDark;->sSession:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$smdiscard(Landroid/content/SharedPreferences;)V
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smreadWake(Landroid/content/Context;Ljava/lang/String;Z)I
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/ichthys/abyss/GoDark;->readWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adapter(Landroid/content/Context;)Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    const-class v0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized apply(Landroid/content/Context;)Z
    .registers 31

    move-object/from16 v1, p0

    const-class v2, Lorg/ichthys/abyss/GoDark;

    monitor-enter v2

    :try_start_5
    sget-wide v3, Lorg/ichthys/abyss/GoDark;->sSession:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lorg/ichthys/abyss/GoDark;->sSession:J
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_2e5

    const/4 v5, 0x0

    :try_start_d
    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v0, "saved"

    invoke-interface {v6, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_17} :catch_2c8
    .catchall {:try_start_d .. :try_end_17} :catchall_2e5

    if-eqz v7, :cond_30

    :try_start_19
    const-string v0, "airplane"

    invoke-interface {v6, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, "AbyssEntry"

    const-string v6, "go dark: missing saved airplane mode"

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_28} :catch_2a
    .catchall {:try_start_19 .. :try_end_28} :catchall_2e5

    monitor-exit v2

    return v5

    :catch_2a
    move-exception v0

    move v6, v5

    const-wide/16 v3, 0x0

    goto/16 :goto_2cf

    :cond_30
    :try_start_30
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v8, "airplane_mode_on"

    const/4 v9, -0x1

    invoke-static {v0, v8, v9}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_3b} :catch_2c8
    .catchall {:try_start_30 .. :try_end_3b} :catchall_2e5

    const/4 v8, 0x1

    if-eqz v0, :cond_49

    if-eq v0, v8, :cond_49

    :try_start_40
    const-string v0, "AbyssEntry"

    const-string v6, "go dark: airplane mode unavailable"

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_47} :catch_2a
    .catchall {:try_start_40 .. :try_end_47} :catchall_2e5

    monitor-exit v2

    return v5

    :cond_49
    if-ne v0, v8, :cond_4d

    move v0, v8

    goto :goto_4e

    :cond_4d
    move v0, v5

    :goto_4e
    if-eqz v7, :cond_57

    :try_start_50
    const-string v10, "airplane"

    invoke-interface {v6, v10, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_50 .. :try_end_56} :catch_2a
    .catchall {:try_start_50 .. :try_end_56} :catchall_2e5

    goto :goto_58

    :cond_57
    move v10, v0

    :goto_58
    :try_start_58
    const-string v11, "double_tap_to_wake"

    invoke-static {v1, v11, v5}, Lorg/ichthys/abyss/GoDark;->initialWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v11

    const-string v12, "double_tab_to_wake_up"

    invoke-static {v1, v12, v8}, Lorg/ichthys/abyss/GoDark;->initialWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v12

    if-eqz v7, :cond_68

    const/4 v13, 0x0

    goto :goto_6f

    :cond_68
    new-instance v13, Lorg/ichthys/abyss/GoDark$WakeRetry;

    sget-wide v14, Lorg/ichthys/abyss/GoDark;->sSession:J

    invoke-direct {v13, v1, v14, v15}, Lorg/ichthys/abyss/GoDark$WakeRetry;-><init>(Landroid/content/Context;J)V
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_6f} :catch_2c8
    .catchall {:try_start_58 .. :try_end_6f} :catchall_2e5

    :goto_6f
    if-eqz v7, :cond_78

    :try_start_71
    const-string v14, "dt2w"

    invoke-interface {v6, v14, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v14
    :try_end_77
    .catch Ljava/lang/RuntimeException; {:try_start_71 .. :try_end_77} :catch_2a
    .catchall {:try_start_71 .. :try_end_77} :catchall_2e5

    goto :goto_7c

    :cond_78
    :try_start_78
    invoke-virtual {v13, v6, v5}, Lorg/ichthys/abyss/GoDark$WakeRetry;->carry(Landroid/content/SharedPreferences;Z)I

    move-result v14
    :try_end_7c
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7c} :catch_2c8
    .catchall {:try_start_78 .. :try_end_7c} :catchall_2e5

    :goto_7c
    if-eqz v7, :cond_85

    :try_start_7e
    const-string v13, "dt2w_sem"

    invoke-interface {v6, v13, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13
    :try_end_84
    .catch Ljava/lang/RuntimeException; {:try_start_7e .. :try_end_84} :catch_2a
    .catchall {:try_start_7e .. :try_end_84} :catchall_2e5

    goto :goto_89

    :cond_85
    :try_start_85
    invoke-virtual {v13, v6, v8}, Lorg/ichthys/abyss/GoDark$WakeRetry;->carry(Landroid/content/SharedPreferences;Z)I

    move-result v13
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_85 .. :try_end_89} :catch_2c8
    .catchall {:try_start_85 .. :try_end_89} :catchall_2e5

    :goto_89
    if-eqz v7, :cond_95

    :try_start_8b
    const-string v15, "wifi_forced_off"

    invoke-interface {v6, v15, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15
    :try_end_91
    .catch Ljava/lang/RuntimeException; {:try_start_8b .. :try_end_91} :catch_2a
    .catchall {:try_start_8b .. :try_end_91} :catchall_2e5

    if-eqz v15, :cond_95

    move v15, v8

    goto :goto_96

    :cond_95
    move v15, v5

    :goto_96
    if-eqz v7, :cond_aa

    const-wide/16 v16, 0x0

    :try_start_9a
    const-string v3, "bt_forced_off"

    invoke-interface {v6, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_a0
    .catch Ljava/lang/RuntimeException; {:try_start_9a .. :try_end_a0} :catch_a4
    .catchall {:try_start_9a .. :try_end_a0} :catchall_2e5

    if-eqz v3, :cond_ac

    move v3, v8

    goto :goto_ad

    :catch_a4
    move-exception v0

    move v6, v5

    move-wide/from16 v3, v16

    goto/16 :goto_2cf

    :cond_aa
    const-wide/16 v16, 0x0

    :cond_ac
    move v3, v5

    :goto_ad
    :try_start_ad
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4
    :try_end_b1
    .catch Ljava/lang/RuntimeException; {:try_start_ad .. :try_end_b1} :catch_ba
    .catchall {:try_start_ad .. :try_end_b1} :catchall_2e5

    move/from16 v18, v5

    :try_start_b3
    const-string v5, "boot_count"

    invoke-static {v4, v5, v9}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4
    :try_end_b9
    .catch Ljava/lang/RuntimeException; {:try_start_b3 .. :try_end_b9} :catch_bc
    .catchall {:try_start_b3 .. :try_end_b9} :catchall_2e5

    goto :goto_bd

    :catch_ba
    move/from16 v18, v5

    :catch_bc
    move v4, v9

    :goto_bd
    :try_start_bd
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v19

    const-string v5, "handoff_start"

    const-wide/16 v8, -0x1

    invoke-interface {v6, v5, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    const-string v5, "handoff_boot"

    move/from16 v23, v7

    const/4 v7, -0x1

    invoke-interface {v6, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_d2
    .catch Ljava/lang/RuntimeException; {:try_start_bd .. :try_end_d2} :catch_2c6
    .catchall {:try_start_bd .. :try_end_d2} :catchall_2e5

    if-ltz v4, :cond_da

    if-gez v5, :cond_d7

    goto :goto_da

    :cond_d7
    move/from16 v7, v18

    goto :goto_db

    :cond_da
    :goto_da
    const/4 v7, 0x1

    :goto_db
    if-eqz v23, :cond_f6

    if-nez v7, :cond_f6

    if-ne v4, v5, :cond_f6

    cmp-long v21, v8, v16

    if-ltz v21, :cond_f6

    cmp-long v21, v8, v19

    if-gtz v21, :cond_f6

    sub-long v24, v19, v8

    const-wide/32 v26, 0x927c0

    cmp-long v21, v24, v26

    if-gez v21, :cond_f6

    move/from16 v21, v4

    const/4 v4, 0x1

    goto :goto_fa

    :cond_f6
    move/from16 v21, v4

    move/from16 v4, v18

    :goto_fa
    if-eqz v23, :cond_100

    if-eqz v7, :cond_100

    const/4 v7, 0x1

    goto :goto_102

    :cond_100
    move/from16 v7, v18

    :goto_102
    if-nez v4, :cond_13d

    if-nez v7, :cond_13d

    move/from16 v24, v5

    :try_start_108
    const-string v5, "/data/misc/abyss/handoff/bluetooth.json"

    move-wide/from16 v25, v8

    const-string v8, "/data/misc/abyss/handoff/wifi.json"

    const-string v9, "/data/misc/abyss/handoff/mobile.json"

    filled-new-array {v5, v8, v9}, [Ljava/lang/String;

    move-result-object v5

    move/from16 v8, v18

    :goto_116
    const/4 v9, 0x3

    if-ge v8, v9, :cond_141

    aget-object v9, v5, v8

    move-object/from16 v27, v5

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_130

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5
    :try_end_12c
    .catch Ljava/lang/RuntimeException; {:try_start_108 .. :try_end_12c} :catch_135
    .catchall {:try_start_108 .. :try_end_12c} :catchall_2e5

    if-nez v5, :cond_130

    monitor-exit v2

    return v18

    :cond_130
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, v27

    goto :goto_116

    :catch_135
    move-exception v0

    move-wide/from16 v3, v16

    move/from16 v5, v18

    move v6, v5

    goto/16 :goto_2cf

    :cond_13d
    move/from16 v24, v5

    move-wide/from16 v25, v8

    :cond_141
    :try_start_141
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "saved"

    const/4 v9, 0x1

    invoke-interface {v5, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "handoff_boot"

    if-eqz v7, :cond_157

    move/from16 v9, v24

    goto :goto_159

    :cond_157
    move/from16 v9, v21

    :goto_159
    invoke-interface {v5, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "handoff_start"

    if-nez v4, :cond_16c

    if-eqz v7, :cond_164

    goto :goto_16c

    :cond_164
    move v9, v14

    move-wide/from16 v28, v19

    move/from16 v19, v13

    move-wide/from16 v13, v28

    goto :goto_171

    :cond_16c
    :goto_16c
    move/from16 v19, v13

    move v9, v14

    move-wide/from16 v13, v25

    :goto_171
    invoke-interface {v5, v8, v13, v14}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "airplane"

    invoke-interface {v5, v8, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "dt2w"

    if-eqz v9, :cond_181

    move v14, v9

    goto :goto_182

    :cond_181
    move v14, v11

    :goto_182
    invoke-interface {v5, v8, v14}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "dt2w_sem"

    if-eqz v19, :cond_18d

    move/from16 v13, v19

    goto :goto_18e

    :cond_18d
    move v13, v12

    :goto_18e
    invoke-interface {v5, v8, v13}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "wifi_forced_off"

    invoke-interface {v5, v8, v15}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v8, "bt_forced_off"

    invoke-interface {v5, v8, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3
    :try_end_1a2
    .catchall {:try_start_141 .. :try_end_1a2} :catchall_2bf

    if-nez v3, :cond_1a9

    if-nez v23, :cond_1a9

    :try_start_1a6
    invoke-static {v6}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    :cond_1a9
    if-nez v3, :cond_1b4

    const-string v0, "AbyssEntry"

    const-string v3, "go dark: cannot persist restore state"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b2
    .catch Ljava/lang/RuntimeException; {:try_start_1a6 .. :try_end_1b2} :catch_135
    .catchall {:try_start_1a6 .. :try_end_1b2} :catchall_2e5

    monitor-exit v2

    return v18

    :cond_1b4
    const/16 v22, 0x1

    xor-int/lit8 v3, v23, 0x1

    :try_start_1b8
    const-string v5, "/data/misc/abyss/handoff/bluetooth.json"

    invoke-static {v5, v4, v7}, Lorg/ichthys/abyss/GoDark;->fresh(Ljava/lang/String;ZZ)Z

    move-result v5
    :try_end_1be
    .catch Ljava/lang/RuntimeException; {:try_start_1b8 .. :try_end_1be} :catch_2ba
    .catchall {:try_start_1b8 .. :try_end_1be} :catchall_2e5

    if-nez v5, :cond_1cc

    :try_start_1c0
    invoke-static {v1}, Lorg/ichthys/abyss/BtHandoff;->write(Landroid/content/Context;)V
    :try_end_1c3
    .catch Ljava/lang/RuntimeException; {:try_start_1c0 .. :try_end_1c3} :catch_1c4
    .catchall {:try_start_1c0 .. :try_end_1c3} :catchall_2e5

    goto :goto_1cc

    :catch_1c4
    move-exception v0

    move v5, v3

    move-wide/from16 v3, v16

    :goto_1c8
    move/from16 v6, v18

    goto/16 :goto_2cf

    :cond_1cc
    :goto_1cc
    :try_start_1cc
    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->bluetoothOn(Landroid/content/Context;)Z

    move-result v5
    :try_end_1d0
    .catch Ljava/lang/RuntimeException; {:try_start_1cc .. :try_end_1d0} :catch_2ba
    .catchall {:try_start_1cc .. :try_end_1d0} :catchall_2e5

    if-eqz v5, :cond_1d7

    :try_start_1d2
    const-string v8, "bt_forced_off"

    invoke-static {v1, v6, v8}, Lorg/ichthys/abyss/GoDark;->remember(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    :try_end_1d7
    .catch Ljava/lang/RuntimeException; {:try_start_1d2 .. :try_end_1d7} :catch_1c4
    .catchall {:try_start_1d2 .. :try_end_1d7} :catchall_2e5

    :cond_1d7
    :try_start_1d7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8
    :try_end_1db
    .catch Ljava/lang/RuntimeException; {:try_start_1d7 .. :try_end_1db} :catch_2ba
    .catchall {:try_start_1d7 .. :try_end_1db} :catchall_2e5

    if-eqz v5, :cond_1e9

    :try_start_1dd
    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->btOff(Landroid/content/Context;)Z

    move-result v5
    :try_end_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_1dd .. :try_end_1e1} :catch_1e5
    .catchall {:try_start_1dd .. :try_end_1e1} :catchall_2e5

    if-eqz v5, :cond_1e9

    const/4 v5, 0x1

    goto :goto_1eb

    :catch_1e5
    move-exception v0

    move v5, v3

    move-wide v3, v8

    goto :goto_1c8

    :cond_1e9
    move/from16 v5, v18

    :goto_1eb
    :try_start_1eb
    const-string v13, "/data/misc/abyss/handoff/wifi.json"

    invoke-static {v13, v4, v7}, Lorg/ichthys/abyss/GoDark;->fresh(Ljava/lang/String;ZZ)Z

    move-result v13

    if-nez v13, :cond_1f6

    invoke-static {v1}, Lorg/ichthys/abyss/WifiHandoff;->write(Landroid/content/Context;)V

    :cond_1f6
    if-nez v0, :cond_202

    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->wifiStaysOnInAirplane(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_1ff

    goto :goto_202

    :cond_1ff
    move/from16 v13, v18

    goto :goto_203

    :cond_202
    :goto_202
    const/4 v13, 0x1

    :goto_203
    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->wifiOn(Landroid/content/Context;)Z

    move-result v14

    if-eqz v13, :cond_210

    if-eqz v14, :cond_210

    const-string v15, "wifi_forced_off"

    invoke-static {v1, v6, v15}, Lorg/ichthys/abyss/GoDark;->remember(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    :cond_210
    if-eqz v13, :cond_21c

    if-eqz v14, :cond_21c

    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->wifiOffAsk(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_21c

    const/4 v13, 0x1

    goto :goto_21e

    :cond_21c
    move/from16 v13, v18

    :goto_21e
    const-string v15, "/data/misc/abyss/handoff/mobile.json"

    invoke-static {v15, v4, v7}, Lorg/ichthys/abyss/GoDark;->fresh(Ljava/lang/String;ZZ)Z

    move-result v4

    if-nez v4, :cond_229

    invoke-static {v1, v10}, Lorg/ichthys/abyss/MobileHandoff;->write(Landroid/content/Context;Z)V

    :cond_229
    invoke-static {v1}, Lorg/ichthys/abyss/GoDark;->requireEntry(Landroid/content/Context;)V
    :try_end_22c
    .catch Ljava/lang/RuntimeException; {:try_start_1eb .. :try_end_22c} :catch_2b5
    .catchall {:try_start_1eb .. :try_end_22c} :catchall_2e5

    if-nez v0, :cond_242

    :try_start_22e
    const-class v3, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/net/ConnectivityManager;->setAirplaneMode(Z)V
    :try_end_23a
    .catch Ljava/lang/RuntimeException; {:try_start_22e .. :try_end_23a} :catch_23b
    .catchall {:try_start_22e .. :try_end_23a} :catchall_2e5

    goto :goto_242

    :catch_23b
    move-exception v0

    move v6, v5

    move-wide v3, v8

    move/from16 v5, v18

    goto/16 :goto_2cf

    :cond_242
    :goto_242
    if-eqz v11, :cond_250

    move/from16 v3, v18

    :try_start_246
    invoke-static {v1, v3}, Lorg/ichthys/abyss/GoDark;->disableWake(Landroid/content/Context;Z)V

    goto :goto_250

    :catch_24a
    move-exception v0

    move v6, v5

    move-wide v3, v8

    const/4 v5, 0x0

    goto/16 :goto_2cf

    :cond_250
    :goto_250
    if-eqz v12, :cond_256

    const/4 v4, 0x1

    invoke-static {v1, v4}, Lorg/ichthys/abyss/GoDark;->disableWake(Landroid/content/Context;Z)V

    :cond_256
    invoke-static {v1, v6, v13, v14}, Lorg/ichthys/abyss/GoDark;->wifiOff(Landroid/content/Context;Landroid/content/SharedPreferences;ZZ)Z

    move-result v3

    if-eqz v3, :cond_25d

    const/4 v13, 0x1

    :cond_25d
    if-eqz v5, :cond_264

    invoke-static {v1, v8, v9}, Lorg/ichthys/abyss/GoDark;->btWaitOff(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v3

    goto :goto_266

    :cond_264
    const-string v3, "not on"

    :goto_266
    const-string v4, "AbyssEntry"

    if-eqz v23, :cond_26d

    const-string v6, " (retry)"

    goto :goto_26f

    :cond_26d
    const-string v6, ""

    :goto_26f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "go dark: airplane on (was "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", user\'s "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "), double-tap wake off (was "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", One UI "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), wifi switched off by us: "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", bluetooth: "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1, v5}, Lorg/ichthys/abyss/GoDarkHandoff;->write(Landroid/content/Context;Z)V
    :try_end_2b1
    .catch Ljava/lang/RuntimeException; {:try_start_246 .. :try_end_2b1} :catch_24a
    .catchall {:try_start_246 .. :try_end_2b1} :catchall_2e5

    monitor-exit v2

    const/16 v22, 0x1

    return v22

    :catch_2b5
    move-exception v0

    move v6, v5

    move v5, v3

    move-wide v3, v8

    goto :goto_2cf

    :catch_2ba
    move-exception v0

    move v5, v3

    move-wide/from16 v3, v16

    goto :goto_2ce

    :catchall_2bf
    move-exception v0

    if-nez v23, :cond_2c5

    :try_start_2c2
    invoke-static {v6}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    :cond_2c5
    throw v0
    :try_end_2c6
    .catch Ljava/lang/RuntimeException; {:try_start_2c2 .. :try_end_2c6} :catch_2c6
    .catchall {:try_start_2c2 .. :try_end_2c6} :catchall_2e5

    :catch_2c6
    move-exception v0

    goto :goto_2cb

    :catch_2c8
    move-exception v0

    const-wide/16 v16, 0x0

    :goto_2cb
    move-wide/from16 v3, v16

    const/4 v5, 0x0

    :goto_2ce
    const/4 v6, 0x0

    :goto_2cf
    :try_start_2cf
    const-string v7, "AbyssEntry"

    const-string v8, "go dark failed; cancelling entry"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v6, :cond_2db

    invoke-static {v1, v3, v4}, Lorg/ichthys/abyss/GoDark;->btWaitOff(Landroid/content/Context;J)Ljava/lang/String;

    :cond_2db
    if-eqz v5, :cond_2e2

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;Z)V
    :try_end_2e1
    .catchall {:try_start_2cf .. :try_end_2e1} :catchall_2e5

    goto :goto_2e3

    :cond_2e2
    const/4 v3, 0x0

    :goto_2e3
    monitor-exit v2

    return v3

    :catchall_2e5
    move-exception v0

    :try_start_2e6
    monitor-exit v2
    :try_end_2e7
    .catchall {:try_start_2e6 .. :try_end_2e7} :catchall_2e5

    throw v0
.end method

.method private static bluetoothOn(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->adapter(Landroid/content/Context;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p0
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_b} :catch_10

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    return v0

    :catch_10
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "go dark: Bluetooth state unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static btOff(Landroid/content/Context;)Z
    .registers 5

    const-string v0, "AbyssEntry"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->adapter(Landroid/content/Context;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_d} :catch_21

    if-nez v2, :cond_10

    goto :goto_20

    :cond_10
    :try_start_10
    invoke-virtual {p0, v1}, Landroid/bluetooth/BluetoothAdapter;->disable(Z)Z

    move-result p0
    :try_end_14
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_14} :catch_15
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_14} :catch_21

    return p0

    :catch_15
    move-exception v2

    :try_start_16
    const-string v3, "go dark: bluetooth disable(false)"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result p0
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_1f} :catch_21

    return p0

    :cond_20
    :goto_20
    return v1

    :catch_21
    move-exception p0

    const-string v2, "go dark: bluetooth off"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private static btWaitOff(Landroid/content/Context;J)Ljava/lang/String;
    .registers 8

    :try_start_0
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->adapter(Landroid/content/Context;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    const-wide/16 v0, 0x9c4

    add-long/2addr v0, p1

    :goto_7
    const/16 v2, 0xa

    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v3

    if-eq v3, v2, :cond_1f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-gez v3, :cond_1f

    const-wide/16 v2, 0x32

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    :cond_1f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_23} :catch_51

    sub-long/2addr v0, p1

    const-string p1, " ms"

    if-eqz p0, :cond_3c

    :try_start_28
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result p0

    if-ne p0, v2, :cond_3c

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "off after "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_49

    :cond_3c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "still turning off after "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :goto_49
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_50} :catch_51

    return-object p0

    :catch_51
    move-exception p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "state unknown ("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static canRetryWifi(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/net/wifi/WifiManager;)Z
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "saved"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_48

    const-string v1, "wifi_forced_off"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_48

    const-string v1, "airplane"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_48

    invoke-virtual {p2}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p1

    if-ne p1, v2, :cond_48

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "wifi_on"

    const/4 v1, -0x1

    invoke-static {p1, p2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_48

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "airplane_mode_on"

    invoke-static {p1, p2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_48

    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0
    :try_end_45
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_45} :catch_48

    if-nez p0, :cond_48

    return v2

    :catch_48
    :cond_48
    return v0
.end method

.method private static disableWake(Landroid/content/Context;Z)V
    .registers 5

    if-eqz p1, :cond_5

    const-string v0, "double_tab_to_wake_up"

    goto :goto_7

    :cond_5
    const-string v0, "double_tap_to_wake"

    :goto_7
    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    if-eqz p1, :cond_13

    invoke-static {v2, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v1

    goto :goto_17

    :cond_13
    invoke-static {v2, v0, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v1

    :goto_17
    if-eqz v1, :cond_20

    invoke-static {p0, v0, p1}, Lorg/ichthys/abyss/GoDark;->readWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p0

    if-nez p0, :cond_20

    return-void

    :cond_20
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "cannot disable "

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static discard(Landroid/content/SharedPreferences;)V
    .registers 4

    const-string v0, "AbyssEntry"

    :try_start_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_e} :catch_11

    if-eqz v1, :cond_17

    goto :goto_38

    :catch_11
    move-exception v1

    const-string v2, "restore state clear failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_17
    :try_start_17
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "saved"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_38

    const-string p0, "could not invalidate restore state on disk"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_31} :catch_32

    goto :goto_38

    :catch_32
    move-exception p0

    const-string v1, "restore state invalidation failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_38
    :goto_38
    return-void
.end method

.method private static fresh(Ljava/lang/String;ZZ)Z
    .registers 7

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_13

    if-eqz p1, :cond_12

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_12

    return p0

    :cond_12
    return v1

    :cond_13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    sub-long/2addr p1, v2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_30

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-ltz v0, :cond_30

    const-wide/32 v2, 0x927c0

    cmp-long p1, p1, v2

    if-gez p1, :cond_30

    return p0

    :cond_30
    return v1
.end method

.method private static initialWake(Landroid/content/Context;Ljava/lang/String;Z)I
    .registers 13

    const-string v0, "invalid wake setting: "

    const-string v1, "wake setting unreadable: "

    const-string v2, "wake setting unavailable: "

    invoke-static {p0, p1, p2}, Lorg/ichthys/abyss/GoDark;->readWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v3

    if-ltz v3, :cond_d

    return v3

    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    if-eqz p2, :cond_18

    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    goto :goto_1c

    :cond_18
    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    :goto_1c
    move-object v5, p0

    const-string p0, "value"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_76

    :try_start_2c
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_73

    const/4 v2, 0x0

    if-nez p2, :cond_39

    if-eqz p0, :cond_38

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_38
    return v2

    :cond_39
    :try_start_39
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_61

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_47
    .catchall {:try_start_39 .. :try_end_47} :catchall_73

    if-ltz p2, :cond_4f

    if-eqz p0, :cond_4e

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_4e
    return p2

    :cond_4f
    :try_start_4f
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_61
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_73
    move-exception v0

    move-object p1, v0

    goto :goto_88

    :cond_76
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_88
    .catchall {:try_start_4f .. :try_end_88} :catchall_73

    :goto_88
    if-eqz p0, :cond_93

    :try_start_8a
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    goto :goto_93

    :catchall_8e
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p1
.end method

.method private static isWifiOn(I)Z
    .registers 2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_9

    const/4 v0, 0x2

    if-ne p0, v0, :cond_7

    goto :goto_9

    :cond_7
    const/4 p0, 0x0

    return p0

    :cond_9
    :goto_9
    const/4 p0, 0x1

    return p0
.end method

.method private static leaveAirplaneMode(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v1}, Landroid/net/ConnectivityManager;->setAirplaneMode(Z)V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_d} :catch_e

    return v0

    :catch_e
    move-exception v2

    const-string v3, "AbyssEntry"

    const-string v4, "back from Abyss: airplane mode restore failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_16
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "airplane_mode_on"

    const/4 v3, -0x1

    invoke-static {p0, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_21} :catch_26

    if-nez p0, :cond_24

    goto :goto_25

    :cond_24
    move v0, v1

    :goto_25
    return v0

    :catch_26
    return v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "go_dark"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static readWake(Landroid/content/Context;Ljava/lang/String;Z)I
    .registers 4

    const/4 v0, -0x1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    if-eqz p2, :cond_c

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_c
    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static remember(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 7

    const-string v0, "Cannot persist restore flag: "

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->requireEntry(Landroid/content/Context;)V

    return-void

    :cond_d
    :try_start_d
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, p2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->requireEntry(Landroid/content/Context;)V

    return-void

    :cond_20
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_32

    :catchall_32
    move-exception p0

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-nez p1, :cond_54

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "could not undo failed restore flag on disk: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AbyssEntry"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_54
    throw p0
.end method

.method private static requireEntry(Landroid/content/Context;)V
    .registers 2

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->inCall(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_d

    return-void

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Abyss entry interrupted by user switch or call"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static declared-synchronized restore(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lorg/ichthys/abyss/GoDark;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    invoke-static {p0, v1}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;Z)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p0
.end method

.method private static restore(Landroid/content/Context;Z)V
    .registers 6

    sget-wide v0, Lorg/ichthys/abyss/GoDark;->sSession:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lorg/ichthys/abyss/GoDark;->sSession:J

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;ZLorg/ichthys/abyss/GoDark$WakeRetry;)V

    return-void
.end method

.method private static restore(Landroid/content/Context;ZLorg/ichthys/abyss/GoDark$WakeRetry;)V
    .registers 15

    const-string v0, "airplane"

    const-string v1, "AbyssEntry"

    const-string v2, "back from Abyss: turning Bluetooth on again: "

    :try_start_6
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v3, "saved"

    const/4 v10, 0x0

    invoke-interface {v4, v3, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_36

    const-string v0, "pending_boot"

    const/4 v2, -0x1

    invoke-interface {v4, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_ef

    invoke-static {}, Lorg/ichthys/abyss/Enter;->inFlight()Z

    move-result v0

    if-nez v0, :cond_32

    if-nez p1, :cond_25

    goto :goto_32

    :cond_25
    if-nez p2, :cond_ef

    new-instance p1, Lorg/ichthys/abyss/GoDark$WakeRetry;

    sget-wide v2, Lorg/ichthys/abyss/GoDark;->sSession:J

    invoke-direct {p1, p0, v2, v3}, Lorg/ichthys/abyss/GoDark$WakeRetry;-><init>(Landroid/content/Context;J)V

    invoke-virtual {p1, v4}, Lorg/ichthys/abyss/GoDark$WakeRetry;->resume(Landroid/content/SharedPreferences;)V

    return-void

    :cond_32
    :goto_32
    invoke-static {v4}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_35} :catch_fc

    return-void

    :cond_36
    const/4 v11, 0x1

    if-eqz p1, :cond_56

    :try_start_39
    invoke-interface {v4, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_61

    invoke-interface {v4, v0, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_56

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->leaveAirplaneMode(Landroid/content/Context;)Z

    move-result v0
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_39 .. :try_end_49} :catch_51
    .catchall {:try_start_39 .. :try_end_49} :catchall_4c

    if-eqz v0, :cond_61

    goto :goto_56

    :catchall_4c
    move-exception v0

    move-object p0, v0

    move-object v9, p2

    goto/16 :goto_f2

    :catch_51
    move-exception v0

    move-object p0, v0

    move-object v9, p2

    goto/16 :goto_e1

    :cond_56
    :goto_56
    :try_start_56
    const-string v0, "wifi_forced_off"

    invoke-interface {v4, v0, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_5c} :catch_de
    .catchall {:try_start_56 .. :try_end_5c} :catchall_da

    if-eqz v0, :cond_61

    :try_start_5e
    invoke-static {p0, v4}, Lorg/ichthys/abyss/GoDark;->restoreWifi(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_61} :catch_51
    .catchall {:try_start_5e .. :try_end_61} :catchall_4c

    :cond_61
    :try_start_61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6
    :try_end_65
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_65} :catch_de
    .catchall {:try_start_61 .. :try_end_65} :catchall_da

    if-eqz p1, :cond_76

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v9, p2

    :try_start_6b
    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    move-result p0

    if-eqz p0, :cond_78

    move p0, v11

    goto :goto_79

    :catch_73
    move-exception v0

    goto/16 :goto_e0

    :cond_76
    move-object v3, p0

    move-object v9, p2

    :cond_78
    move p0, v10

    :goto_79
    if-eqz p1, :cond_84

    const/4 v5, 0x1

    const/4 v8, 0x0

    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    move-result p1
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_81} :catch_73
    .catchall {:try_start_6b .. :try_end_81} :catchall_f0

    if-eqz p1, :cond_84

    goto :goto_85

    :cond_84
    move v11, v10

    :goto_85
    :try_start_85
    const-string p1, "bt_forced_off"

    invoke-interface {v4, p1, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_ac

    invoke-static {v3}, Lorg/ichthys/abyss/GoDark;->adapter(Landroid/content/Context;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-eqz p1, :cond_ac

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p2

    if-nez p2, :cond_ac

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ac
    .catchall {:try_start_85 .. :try_end_ac} :catchall_c9

    :cond_ac
    if-eqz p0, :cond_b3

    const/4 v5, 0x0

    const/4 v8, 0x1

    :try_start_b0
    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    :cond_b3
    if-eqz v11, :cond_ba

    const/4 v5, 0x1

    const/4 v8, 0x1

    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    :cond_ba
    const-string p0, "back from Abyss: initial restore pass finished"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bf
    .catch Ljava/lang/RuntimeException; {:try_start_b0 .. :try_end_bf} :catch_73
    .catchall {:try_start_b0 .. :try_end_bf} :catchall_f0

    if-nez v9, :cond_c5

    invoke-static {v4}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    return-void

    :cond_c5
    invoke-virtual {v9, v4}, Lorg/ichthys/abyss/GoDark$WakeRetry;->checkpoint(Landroid/content/SharedPreferences;)V

    return-void

    :catchall_c9
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_d2

    const/4 v5, 0x0

    const/4 v8, 0x1

    :try_start_cf
    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    :cond_d2
    if-eqz v11, :cond_d9

    const/4 v5, 0x1

    const/4 v8, 0x1

    invoke-static/range {v3 .. v9}, Lorg/ichthys/abyss/GoDark;->restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z

    :cond_d9
    throw p1
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_cf .. :try_end_da} :catch_73
    .catchall {:try_start_cf .. :try_end_da} :catchall_f0

    :catchall_da
    move-exception v0

    move-object v9, p2

    :goto_dc
    move-object p0, v0

    goto :goto_f2

    :catch_de
    move-exception v0

    move-object v9, p2

    :goto_e0
    move-object p0, v0

    :goto_e1
    :try_start_e1
    const-string p1, "restore after Abyss failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e6
    .catchall {:try_start_e1 .. :try_end_e6} :catchall_f0

    if-nez v9, :cond_ec

    invoke-static {v4}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    goto :goto_ef

    :cond_ec
    invoke-virtual {v9, v4}, Lorg/ichthys/abyss/GoDark$WakeRetry;->checkpoint(Landroid/content/SharedPreferences;)V

    :cond_ef
    :goto_ef
    return-void

    :catchall_f0
    move-exception v0

    goto :goto_dc

    :goto_f2
    if-nez v9, :cond_f8

    invoke-static {v4}, Lorg/ichthys/abyss/GoDark;->discard(Landroid/content/SharedPreferences;)V

    goto :goto_fb

    :cond_f8
    invoke-virtual {v9, v4}, Lorg/ichthys/abyss/GoDark$WakeRetry;->checkpoint(Landroid/content/SharedPreferences;)V

    :goto_fb
    throw p0

    :catch_fc
    move-exception v0

    move-object p0, v0

    const-string p1, "restore state unavailable"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static declared-synchronized restoreLocked(Landroid/content/Context;)Ljava/lang/Runnable;
    .registers 7

    const-class v0, Lorg/ichthys/abyss/GoDark;

    monitor-enter v0

    :try_start_3
    new-instance v1, Lorg/ichthys/abyss/GoDark$WakeRetry;

    sget-wide v2, Lorg/ichthys/abyss/GoDark;->sSession:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lorg/ichthys/abyss/GoDark;->sSession:J

    invoke-direct {v1, p0, v2, v3}, Lorg/ichthys/abyss/GoDark$WakeRetry;-><init>(Landroid/content/Context;J)V

    const/4 v2, 0x1

    invoke-static {p0, v2, v1}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;ZLorg/ichthys/abyss/GoDark$WakeRetry;)V

    invoke-virtual {v1}, Lorg/ichthys/abyss/GoDark$WakeRetry;->hasWork()Z

    move-result p0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1d

    if-eqz p0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    monitor-exit v0

    return-object v1

    :catchall_1d
    move-exception p0

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method private static restoreWake(Landroid/content/Context;Landroid/content/SharedPreferences;ZJZLorg/ichthys/abyss/GoDark$WakeRetry;)Z
    .registers 16

    if-eqz p2, :cond_5

    const-string v0, "double_tab_to_wake_up"

    goto :goto_7

    :cond_5
    const-string v0, "double_tap_to_wake"

    :goto_7
    const-string v1, "AbyssEntry"

    const/4 v2, 0x0

    if-eqz p2, :cond_f

    :try_start_c
    const-string v3, "dt2w_sem"

    goto :goto_11

    :cond_f
    const-string v3, "dt2w"

    :goto_11
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    if-eqz p5, :cond_1c

    const/4 v4, 0x2

    goto :goto_1d

    :cond_1c
    move v4, v2

    :goto_1d
    const/4 v5, 0x3

    if-ge v4, v5, :cond_6c

    if-eqz v4, :cond_45

    invoke-static {p0, v0, p2}, Lorg/ichthys/abyss/GoDark;->readWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v5

    if-ne v5, v3, :cond_29

    return v2

    :cond_29
    if-nez v5, :cond_6c

    const-class v5, Landroid/os/UserManager;

    invoke-virtual {p0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserManager;

    invoke-virtual {v5}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v5

    if-nez v5, :cond_6c

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_3d} :catch_81

    sub-long/2addr v5, p3

    const-wide/16 v7, 0x1f4

    cmp-long v5, v5, v7

    if-ltz v5, :cond_45

    goto :goto_6c

    :cond_45
    if-eqz p2, :cond_50

    :try_start_47
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v0, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v5

    goto :goto_58

    :cond_50
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v0, v3}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v5

    :goto_58
    if-eqz v5, :cond_64

    invoke-static {p0, v0, p2}, Lorg/ichthys/abyss/GoDark;->readWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v5
    :try_end_5e
    .catch Ljava/lang/IllegalStateException; {:try_start_47 .. :try_end_5e} :catch_61
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_5e} :catch_81

    if-ne v5, v3, :cond_64

    return v2

    :catch_61
    move-exception v5

    if-nez p5, :cond_6b

    :cond_64
    const/4 v5, 0x1

    if-ne v4, v5, :cond_68

    return v5

    :cond_68
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_6b
    :try_start_6b
    throw v5

    :cond_6c
    :goto_6c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "back from Abyss: wake restore rejected for "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_80
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_80} :catch_81

    goto :goto_8b

    :catch_81
    move-exception p0

    const-string p3, "back from Abyss: wake restore failed for "

    invoke-virtual {p3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_8b
    if-eqz p6, :cond_90

    invoke-virtual {p6, p1, p2}, Lorg/ichthys/abyss/GoDark$WakeRetry;->remember(Landroid/content/SharedPreferences;Z)V

    :cond_90
    return v2
.end method

.method private static restoreWifi(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 9

    const-string v0, "AbyssEntry"

    :try_start_2
    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {p0, p1, v1}, Lorg/ichthys/abyss/GoDark;->canRetryWifi(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/net/wifi/WifiManager;)Z

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v6

    if-eqz v6, :cond_1a

    goto :goto_40

    :cond_1a
    if-eqz v4, :cond_34

    invoke-static {p0, p1, v1}, Lorg/ichthys/abyss/GoDark;->canRetryWifi(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/net/wifi/WifiManager;)Z

    move-result p0

    if-eqz p0, :cond_34

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sub-long/2addr p0, v2

    const-wide/16 v2, 0x1f4

    cmp-long p0, p0, v2

    if-gez p0, :cond_34

    invoke-virtual {v1, v5}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result p0

    if-eqz p0, :cond_34

    goto :goto_40

    :cond_34
    const-string p0, "back from Abyss: Wi-Fi restore rejected"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    const-string p1, "back from Abyss: Wi-Fi restore failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_40
    return-void
.end method

.method private static waitDisabled(Landroid/net/wifi/WifiManager;J)Z
    .registers 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    :goto_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    const/4 p2, 0x1

    if-gez p1, :cond_1b

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p1

    if-ne p1, p2, :cond_15

    return p2

    :cond_15
    const-wide/16 p1, 0x64

    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_5

    :cond_1b
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p0

    if-ne p0, p2, :cond_22

    return p2

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method private static wifiOff(Landroid/content/Context;Landroid/content/SharedPreferences;ZZ)Z
    .registers 13

    const-class v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_14

    return v1

    :cond_14
    const-string v4, "); entering anyway"

    const-string v5, "go dark: Wi-Fi still not off (state "

    const-string v6, "AbyssEntry"

    if-eqz p2, :cond_3b

    const-wide/16 p0, 0xdac

    invoke-static {v0, p0, p1}, Lorg/ichthys/abyss/GoDark;->waitDisabled(Landroid/net/wifi/WifiManager;J)Z

    move-result p0

    if-nez p0, :cond_8e

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3b
    const-wide/16 v7, 0x5dc

    invoke-static {v0, v7, v8}, Lorg/ichthys/abyss/GoDark;->waitDisabled(Landroid/net/wifi/WifiManager;J)Z

    move-result p2

    if-nez p2, :cond_8e

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p2

    if-eq p2, v3, :cond_6f

    if-nez p3, :cond_5a

    invoke-static {v2}, Lorg/ichthys/abyss/GoDark;->isWifiOn(I)Z

    move-result p3

    if-nez p3, :cond_5a

    invoke-static {p2}, Lorg/ichthys/abyss/GoDark;->isWifiOn(I)Z

    move-result p2

    if-eqz p2, :cond_58

    goto :goto_5a

    :cond_58
    move p2, v1

    goto :goto_5b

    :cond_5a
    :goto_5a
    move p2, v3

    :goto_5b
    if-eqz p2, :cond_63

    const-string p3, "wifi_forced_off"

    invoke-static {p0, p1, p3}, Lorg/ichthys/abyss/GoDark;->remember(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_66

    :cond_63
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->requireEntry(Landroid/content/Context;)V

    :goto_66
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result p0

    if-eqz p0, :cond_6f

    if-eqz p2, :cond_6f

    move v1, v3

    :cond_6f
    const-wide/16 p0, 0x7d0

    invoke-static {v0, p0, p1}, Lorg/ichthys/abyss/GoDark;->waitDisabled(Landroid/net/wifi/WifiManager;J)Z

    move-result p0

    if-nez p0, :cond_8e

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_8e
    const-wide/16 p0, 0x12c

    invoke-static {p0, p1}, Landroid/os/SystemClock;->sleep(J)V

    return v1
.end method

.method private static wifiOffAsk(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_13

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_f} :catch_14

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v0

    :catch_14
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "go dark: wifi off"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static wifiOn(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_17

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p0

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->isWifiOn(I)Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_13} :catch_18

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    return v0

    :catch_18
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "go dark: wifi state unknown"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static wifiStaysOnInAirplane(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_radios"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    const-string v3, "wifi"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "wifi_apm_state"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_21} :catch_25

    if-ne p0, v2, :cond_24

    return v2

    :cond_24
    return v0

    :catch_25
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "go dark: wifi airplane-mode setting"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
