.class public final Lcom/samsung/android/settings/extended/ui/K4Failures;
.super Ljava/lang/Object;
.source "K4Failures.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Failures$Count;
    }
.end annotation


# static fields
.field private static final DAY:J = 0x5265c00L

.field static final ENTRIES:I = 0x7d0

.field private static final EXITS:[[Ljava/lang/String;

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final TAGS:[[Ljava/lang/String;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"

.field private static final WEEK:J = 0x240c8400L

.field static waitMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 17
    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Failures;->waitMillis:J

    .line 20
    const-string v0, "server_crash"

    const-string v1, "system_server_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "server_native"

    const-string v1, "system_server_native_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "server_watchdog"

    const-string v1, "system_server_watchdog"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "server_pre_watchdog"

    const-string v1, "system_server_pre_watchdog"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "server_anr"

    const-string v1, "system_server_anr"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "server_lowmem"

    const-string v1, "system_server_lowmem"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "server_restart"

    const-string v1, "SYSTEM_RESTART"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "tombstone"

    const-string v1, "SYSTEM_TOMBSTONE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "system_app_crash"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "system_app_native"

    const-string v1, "system_app_native_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "system_app_anr"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "other_app_crash"

    const-string v1, "data_app_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "other_app_native"

    const-string v1, "data_app_native_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "other_app_anr"

    const-string v1, "data_app_anr"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    filled-new-array/range {v2 .. v15}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Failures;->TAGS:[[Ljava/lang/String;

    .line 30
    const-string v0, "phone"

    const-string v1, "com.android.phone"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "ims"

    const-string v1, "com.sec.imsservice"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "bluetooth"

    const-string v1, "com.android.bluetooth"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "com.android.nfc"

    const-string v1, "com.samsung.android.nfc"

    const-string v5, "nfc"

    filled-new-array {v5, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "com.samsung.android.net.wifi.wifiguider"

    const-string v1, "com.samsung.android.wifi.intelligence"

    const-string v6, "wifi_app"

    filled-new-array {v6, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "com.google.android.permissioncontroller"

    const-string v1, "com.samsung.android.permissioncontroller"

    const-string v7, "permission"

    filled-new-array {v7, v0, v1}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Failures;->EXITS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dropBox(Landroid/content/Context;J)Ljava/lang/String;
    .registers 24

    .line 86
    const-string v1, "fail_"

    const-string v2, "fail_box"

    const-string v3, "unavailable"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    :try_start_b
    const-class v0, Landroid/os/DropBoxManager;

    move-object/from16 v6, p0

    invoke-virtual {v6, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/os/DropBoxManager;

    .line 91
    const/4 v0, 0x0

    const-wide/16 v7, 0x0

    invoke-virtual {v6, v0, v7, v8}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object v9
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_1d} :catch_ff
    .catch Ljava/lang/LinkageError; {:try_start_b .. :try_end_1d} :catch_ff

    .line 92
    if-nez v9, :cond_22

    const-wide/16 v10, -0x1

    goto :goto_26

    :cond_22
    :try_start_22
    invoke-virtual {v9}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v10
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_ee

    .line 93
    :goto_26
    if-eqz v9, :cond_2b

    :try_start_28
    invoke-virtual {v9}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2b} :catch_ff
    .catch Ljava/lang/LinkageError; {:try_start_28 .. :try_end_2b} :catch_ff

    .line 98
    :cond_2b
    nop

    .line 100
    cmp-long v9, v10, v7

    if-gez v9, :cond_33

    const-string v0, "empty"

    goto :goto_35

    :cond_33
    const-string v0, "read"

    :goto_35
    invoke-static {v4, v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string v2, "unknown"

    if-gez v9, :cond_3e

    move-object v0, v2

    goto :goto_42

    :cond_3e
    invoke-static {v10, v11}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v0

    :goto_42
    const-string v10, "fail_box_since"

    invoke-static {v4, v10, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    nop

    .line 103
    sget-object v10, Lcom/samsung/android/settings/extended/ui/K4Failures;->TAGS:[[Ljava/lang/String;

    array-length v11, v10

    const/16 v0, 0x7d0

    move v12, v0

    const/4 v13, 0x0

    :goto_4f
    if-ge v13, v11, :cond_e9

    aget-object v14, v10, v13

    .line 104
    nop

    .line 105
    if-ltz v9, :cond_ca

    .line 107
    :try_start_56
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_58} :catch_c4
    .catch Ljava/lang/LinkageError; {:try_start_56 .. :try_end_58} :catch_c4

    move-wide v15, v7

    move-wide/from16 v7, p1

    :try_start_5b
    invoke-direct {v0, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;-><init>(J)V
    :try_end_5e
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_5e} :catch_c2
    .catch Ljava/lang/LinkageError; {:try_start_5b .. :try_end_5e} :catch_c2

    .line 108
    nop

    .line 109
    move-wide v7, v15

    .line 110
    :goto_60
    const/16 v17, 0x1

    if-lez v12, :cond_a4

    .line 111
    const/16 v18, 0x0

    :try_start_66
    aget-object v5, v14, v17

    invoke-virtual {v6, v5, v7, v8}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object v5

    .line 112
    if-nez v5, :cond_76

    .line 117
    if-eqz v5, :cond_73

    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_73} :catch_a2
    .catch Ljava/lang/LinkageError; {:try_start_66 .. :try_end_73} :catch_a2

    .line 120
    :cond_73
    move/from16 v5, v17

    goto :goto_a8

    .line 113
    :cond_76
    add-int/lit8 v12, v12, -0x1

    .line 114
    :try_start_78
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v19
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_95

    cmp-long v7, v19, v7

    if-gtz v7, :cond_88

    .line 117
    if-eqz v5, :cond_85

    :try_start_82
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_85
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_85} :catch_a2
    .catch Ljava/lang/LinkageError; {:try_start_82 .. :try_end_85} :catch_a2

    .line 120
    :cond_85
    move/from16 v5, v18

    goto :goto_a8

    .line 115
    :cond_88
    :try_start_88
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v7

    .line 116
    invoke-virtual {v0, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->add(J)V
    :try_end_8f
    .catchall {:try_start_88 .. :try_end_8f} :catchall_95

    .line 117
    if-eqz v5, :cond_94

    :try_start_91
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_94
    .catch Ljava/lang/RuntimeException; {:try_start_91 .. :try_end_94} :catch_a2
    .catch Ljava/lang/LinkageError; {:try_start_91 .. :try_end_94} :catch_a2

    .line 111
    :cond_94
    goto :goto_60

    :catchall_95
    move-exception v0

    move-object v7, v0

    if-eqz v5, :cond_a1

    :try_start_99
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a1

    :catchall_9d
    move-exception v0

    :try_start_9e
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a1
    :goto_a1
    throw v7

    .line 123
    :catch_a2
    move-exception v0

    goto :goto_c8

    .line 110
    :cond_a4
    const/16 v18, 0x0

    move/from16 v5, v18

    .line 120
    :goto_a8
    if-nez v5, :cond_ac

    move-object v0, v3

    goto :goto_c1

    .line 121
    :cond_ac
    iget-wide v7, v0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    cmp-long v5, v7, v15

    if-gez v5, :cond_bd

    aget-object v5, v14, v17

    invoke-virtual {v6, v5}, Landroid/os/DropBoxManager;->isTagEnabled(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_bd

    const-string v0, "off"

    goto :goto_c1

    .line 122
    :cond_bd
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->words()Ljava/lang/String;

    move-result-object v0
    :try_end_c1
    .catch Ljava/lang/RuntimeException; {:try_start_9e .. :try_end_c1} :catch_a2
    .catch Ljava/lang/LinkageError; {:try_start_9e .. :try_end_c1} :catch_a2

    .line 125
    :goto_c1
    goto :goto_ce

    .line 123
    :catch_c2
    move-exception v0

    goto :goto_c6

    :catch_c4
    move-exception v0

    move-wide v15, v7

    :goto_c6
    const/16 v18, 0x0

    .line 124
    :goto_c8
    move-object v0, v3

    goto :goto_ce

    .line 105
    :cond_ca
    move-wide v15, v7

    const/16 v18, 0x0

    move-object v0, v2

    .line 127
    :goto_ce
    aget-object v5, v14, v18

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    add-int/lit8 v13, v13, 0x1

    move-wide v7, v15

    goto/16 :goto_4f

    .line 129
    :cond_e9
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 91
    :catchall_ee
    move-exception v0

    const/16 v18, 0x0

    move-object v5, v0

    if-eqz v9, :cond_fc

    :try_start_f4
    invoke-virtual {v9}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    goto :goto_fc

    :catchall_f8
    move-exception v0

    :try_start_f9
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_fc
    :goto_fc
    throw v5
    :try_end_fd
    .catch Ljava/lang/RuntimeException; {:try_start_f9 .. :try_end_fd} :catch_fd
    .catch Ljava/lang/LinkageError; {:try_start_f9 .. :try_end_fd} :catch_fd

    .line 94
    :catch_fd
    move-exception v0

    goto :goto_102

    :catch_ff
    move-exception v0

    const/16 v18, 0x0

    .line 95
    :goto_102
    invoke-static {v4, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Failures;->TAGS:[[Ljava/lang/String;

    array-length v2, v0

    move/from16 v5, v18

    :goto_10a
    if-ge v5, v2, :cond_127

    aget-object v6, v0, v5

    aget-object v6, v6, v18

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v3}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_10a

    .line 97
    :cond_127
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static exits(Landroid/content/Context;J)Ljava/lang/String;
    .registers 26

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 135
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4Failures;->EXITS:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_a
    if-ge v5, v3, :cond_f3

    aget-object v6, v2, v5

    .line 138
    :try_start_e
    const-class v0, Landroid/app/ActivityManager;
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_10} :catch_c6
    .catch Ljava/lang/LinkageError; {:try_start_e .. :try_end_10} :catch_c6

    move-object/from16 v7, p0

    :try_start_12
    invoke-virtual {v7, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 139
    new-instance v8, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_1a} :catch_c4
    .catch Ljava/lang/LinkageError; {:try_start_12 .. :try_end_1a} :catch_c4

    move-wide/from16 v9, p1

    :try_start_1c
    invoke-direct {v8, v9, v10}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;-><init>(J)V

    .line 140
    nop

    .line 141
    const/4 v13, 0x1

    const-wide/16 v14, -0x1

    :goto_23
    array-length v11, v6

    const-wide/16 v16, 0x0

    if-ge v13, v11, :cond_93

    .line 142
    nop

    .line 143
    aget-object v11, v6, v13

    invoke-virtual {v0, v11, v4, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_33} :catch_c2
    .catch Ljava/lang/LinkageError; {:try_start_1c .. :try_end_33} :catch_c2

    move v12, v4

    move/from16 v18, v5

    const-wide/16 v4, -0x1

    :goto_38
    :try_start_38
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_76

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Landroid/app/ApplicationExitInfo;
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_44} :catch_8d
    .catch Ljava/lang/LinkageError; {:try_start_38 .. :try_end_44} :catch_8d

    .line 144
    move/from16 v21, v12

    move/from16 v20, v13

    :try_start_48
    invoke-virtual/range {v19 .. v19}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v12

    .line 145
    cmp-long v22, v4, v16

    if-ltz v22, :cond_54

    cmp-long v22, v12, v4

    if-gez v22, :cond_55

    :cond_54
    move-wide v4, v12

    .line 146
    :cond_55
    move-object/from16 v22, v0

    invoke-virtual/range {v19 .. v19}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v0
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_48 .. :try_end_5b} :catch_72
    .catch Ljava/lang/LinkageError; {:try_start_48 .. :try_end_5b} :catch_72

    .line 147
    move-object/from16 v19, v2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_66

    const/4 v2, 0x5

    if-eq v0, v2, :cond_66

    const/4 v2, 0x6

    if-ne v0, v2, :cond_69

    .line 149
    :cond_66
    :try_start_66
    invoke-virtual {v8, v12, v13}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->add(J)V

    .line 150
    :cond_69
    move-object/from16 v2, v19

    move/from16 v13, v20

    move/from16 v12, v21

    move-object/from16 v0, v22

    goto :goto_38

    .line 154
    :catch_72
    move-exception v0

    move-object/from16 v19, v2

    goto :goto_d1

    .line 151
    :cond_76
    move-object/from16 v22, v0

    move-object/from16 v19, v2

    move/from16 v21, v12

    move/from16 v20, v13

    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    .line 141
    add-int/lit8 v13, v20, 0x1

    move/from16 v5, v18

    move-object/from16 v2, v19

    move/from16 v4, v21

    move-object/from16 v0, v22

    goto :goto_23

    .line 154
    :catch_8d
    move-exception v0

    move-object/from16 v19, v2

    move/from16 v21, v12

    goto :goto_d1

    .line 153
    :cond_93
    move-object/from16 v19, v2

    move/from16 v21, v4

    move/from16 v18, v5

    cmp-long v0, v14, v16

    if-gez v0, :cond_a0

    const-string v0, "no_records"

    goto :goto_bf

    :cond_a0
    invoke-virtual {v8}, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->words()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v15}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ",since:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_bf
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_bf} :catch_c0
    .catch Ljava/lang/LinkageError; {:try_start_66 .. :try_end_bf} :catch_c0

    .line 156
    :goto_bf
    goto :goto_d3

    .line 154
    :catch_c0
    move-exception v0

    goto :goto_d1

    :catch_c2
    move-exception v0

    goto :goto_cb

    :catch_c4
    move-exception v0

    goto :goto_c9

    :catch_c6
    move-exception v0

    move-object/from16 v7, p0

    :goto_c9
    move-wide/from16 v9, p1

    :goto_cb
    move-object/from16 v19, v2

    move/from16 v21, v4

    move/from16 v18, v5

    .line 155
    :goto_d1
    const-string v0, "unavailable"

    .line 157
    :goto_d3
    aget-object v2, v6, v21

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fail_exit_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    add-int/lit8 v5, v18, 0x1

    move-object/from16 v2, v19

    move/from16 v4, v21

    goto/16 :goto_a

    .line 159
    :cond_f3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$summary$0(Ljava/lang/StringBuffer;Landroid/content/Context;J)V
    .registers 5

    .line 66
    invoke-static {p1, p2, p3}, Lcom/samsung/android/settings/extended/ui/K4Failures;->dropBox(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 67
    invoke-static {p1, p2, p3}, Lcom/samsung/android/settings/extended/ui/K4Failures;->exits(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 68
    return-void
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    return-void
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Failures;->summary(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static summary(Landroid/content/Context;J)Ljava/lang/String;
    .registers 7

    .line 64
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 65
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuffer;Landroid/content/Context;J)V

    const-string p0, "k4-failures"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 69
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 71
    :try_start_15
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 72
    sget-wide v2, Lcom/samsung/android/settings/extended/ui/K4Failures;->waitMillis:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_15 .. :try_end_1d} :catch_1e

    .line 75
    goto :goto_26

    .line 73
    :catch_1e
    move-exception p0

    .line 74
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 77
    :goto_26
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fail_time="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 79
    const-string p2, "fail_box="

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const-string v0, "unavailable"

    if-nez p2, :cond_4e

    const-string p2, "fail_box"

    invoke-static {p1, p2, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_4e
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    const-string p2, "fail_exit_"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5e

    const-string p0, "fail_exits"

    invoke-static {p1, p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    :cond_5e
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
