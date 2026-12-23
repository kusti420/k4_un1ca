.class final Lcom/samsung/android/settings/extended/ui/K4Wifi;
.super Ljava/lang/Object;
.source "K4Wifi.java"


# static fields
.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static reasonWord(ILjava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 82
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "getNetworkSelectionDisableReasonString"

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    .line 83
    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 82
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "NETWORK_SELECTION_"

    const-string v1, ""

    .line 84
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_2d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_2d} :catch_2e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_2d} :catch_2e

    return-object p0

    .line 85
    :catch_2e
    move-exception p1

    .line 86
    if-ltz p0, :cond_49

    const/16 p1, 0x3e7

    if-gt p0, p1, :cond_49

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reason_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4b

    :cond_49
    const-string p0, "unknown"

    :goto_4b
    return-object p0
.end method

.method private static saved(Landroid/net/wifi/WifiManager;ILjava/lang/StringBuilder;)V
    .registers 19

    .line 39
    move/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "getNetworkSelectionStatus"

    .line 40
    nop

    .line 41
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    .line 44
    :try_start_c
    invoke-virtual/range {p0 .. p0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 46
    const-string v5, "wifi_saved="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 47
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_27} :catch_f9
    .catch Ljava/lang/LinkageError; {:try_start_c .. :try_end_27} :catch_f9

    const-string v7, "unknown"

    const/4 v0, 0x0

    move v8, v0

    move v9, v8

    move v10, v9

    move-object v11, v7

    move-object v12, v11

    :goto_2f
    :try_start_2f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_33} :catch_f9
    .catch Ljava/lang/LinkageError; {:try_start_2f .. :try_end_33} :catch_f9

    const-string v13, "none"

    if-eqz v0, :cond_8e

    :try_start_37
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_3d} :catch_f9
    .catch Ljava/lang/LinkageError; {:try_start_37 .. :try_end_3d} :catch_f9

    .line 49
    :try_start_3d
    invoke-static {v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 50
    invoke-static {v14, v3}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 51
    nop

    .line 52
    const/4 v6, 0x1

    if-eq v15, v6, :cond_52

    const/4 v6, 0x2

    if-ne v15, v6, :cond_6d

    .line 53
    :cond_52
    const-string v6, "getNetworkSelectionDisableReason"

    invoke-static {v14, v6}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6, v14}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->reasonWord(ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 54
    const/4 v6, 0x1

    if-ne v15, v6, :cond_68

    add-int/lit8 v8, v8, 0x1

    goto :goto_6a

    :cond_68
    add-int/lit8 v9, v9, 0x1

    .line 55
    :goto_6a
    invoke-virtual {v4, v13}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 57
    :cond_6d
    if-ltz v1, :cond_87

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v0, v1, :cond_87

    .line 58
    if-nez v15, :cond_79

    const-string v0, "no"

    :goto_77
    move-object v11, v0

    goto :goto_86

    :cond_79
    const/4 v6, 0x1

    if-ne v15, v6, :cond_7f

    const-string v0, "temporary"

    goto :goto_77

    :cond_7f
    const/4 v6, 0x2

    if-ne v15, v6, :cond_85

    const-string v0, "permanent"
    :try_end_84
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d .. :try_end_84} :catch_88
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_84} :catch_88
    .catch Ljava/lang/LinkageError; {:try_start_3d .. :try_end_84} :catch_f9

    goto :goto_77

    :cond_85
    move-object v11, v7

    .line 59
    :goto_86
    move-object v12, v13

    .line 61
    :cond_87
    goto :goto_8b

    :catch_88
    move-exception v0

    add-int/lit8 v10, v10, 0x1

    .line 62
    :goto_8b
    const/16 v6, 0xa

    goto :goto_2f

    .line 66
    :cond_8e
    nop

    .line 67
    const-string v0, "wifi_current_disabled="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "no_current_network"

    if-gez v1, :cond_9a

    move-object v11, v3

    :cond_9a
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 68
    const-string v0, "wifi_current_disabled_reason="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v1, :cond_ac

    move-object v12, v3

    :cond_ac
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 69
    const-string v0, "wifi_disabled_temporary="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 70
    const-string v0, "wifi_disabled_permanent="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 71
    const-string v0, "wifi_disabled_reasons="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_da

    goto :goto_e0

    :cond_da
    const-string v1, ","

    invoke-static {v1, v4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v13

    :goto_e0
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 72
    if-lez v10, :cond_f8

    const-string v0, "wifi_saved_unread="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 73
    :cond_f8
    return-void

    .line 63
    :catch_f9
    move-exception v0

    .line 64
    const-string v0, "wifi_saved=unknown\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    return-void
.end method

.method static speed(I)Ljava/lang/String;
    .registers 2

    .line 96
    if-gtz p0, :cond_5

    const-string p0, "unknown"

    goto :goto_1c

    :cond_5
    const/16 v0, 0xa

    if-ge p0, v0, :cond_c

    const-string p0, "below_10"

    goto :goto_1c

    :cond_c
    const/16 v0, 0x32

    if-ge p0, v0, :cond_13

    const-string p0, "10_to_49"

    goto :goto_1c

    :cond_13
    const/16 v0, 0xc8

    if-ge p0, v0, :cond_1a

    const-string p0, "50_to_199"

    goto :goto_1c

    :cond_1a
    const-string p0, "200_or_more"

    :goto_1c
    return-object p0
.end method

.method static summary(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 8

    .line 17
    const-string v0, "unknown"

    .line 18
    :try_start_2
    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_a} :catch_b
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_a} :catch_b

    .line 19
    goto :goto_d

    :catch_b
    move-exception p0

    const/4 p0, 0x0

    .line 20
    :goto_d
    nop

    .line 21
    nop

    .line 23
    :try_start_f
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v1

    .line 24
    if-nez v1, :cond_18

    const-string v1, "disabling"

    goto :goto_2b

    :cond_18
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1e

    const-string v1, "off"

    goto :goto_2b

    :cond_1e
    const/4 v2, 0x2

    if-ne v1, v2, :cond_24

    const-string v1, "enabling"

    goto :goto_2b

    :cond_24
    const/4 v2, 0x3

    if-ne v1, v2, :cond_2a

    const-string v1, "on"
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_29} :catch_2c
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_29} :catch_2c

    goto :goto_2b

    :cond_2a
    move-object v1, v0

    .line 25
    :goto_2b
    goto :goto_2e

    :catch_2c
    move-exception v1

    move-object v1, v0

    .line 27
    :goto_2e
    :try_start_2e
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 28
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_3e} :catch_4f
    .catch Ljava/lang/LinkageError; {:try_start_2e .. :try_end_3e} :catch_4f

    .line 29
    :try_start_3e
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->speed(I)Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_4a} :catch_4b
    .catch Ljava/lang/LinkageError; {:try_start_3e .. :try_end_4a} :catch_4b

    .line 31
    goto :goto_56

    :catch_4b
    move-exception v2

    move-object v2, v0

    move-object v0, v3

    goto :goto_51

    :catch_4f
    move-exception v2

    move-object v2, v0

    :goto_51
    const/4 v3, -0x1

    move v5, v3

    move-object v3, v0

    move-object v0, v2

    move v2, v5

    .line 32
    :goto_56
    const-string v4, "wifi_switch="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 33
    const-string v1, "wifi_supplicant="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    const-string v1, "wifi_link_speed="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    invoke-static {p0, v2, p1}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->saved(Landroid/net/wifi/WifiManager;ILjava/lang/StringBuilder;)V

    .line 36
    return-void
.end method

.method static word(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 92
    if-eqz p0, :cond_11

    const-string v0, "[A-Z][A-Z0-9_]{1,60}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_13

    :cond_11
    const-string p0, "unknown"

    :goto_13
    return-object p0
.end method
