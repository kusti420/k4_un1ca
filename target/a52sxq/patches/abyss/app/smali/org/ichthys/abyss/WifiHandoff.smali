.class final Lorg/ichthys/abyss/WifiHandoff;
.super Ljava/lang/Object;


# static fields
.field static final FILE:Ljava/lang/String; = "/data/misc/abyss/handoff/wifi.json"

.field private static final MAX_NETWORKS:I = 0x20

.field private static final MAX_PMK:I = 0x8

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addLink(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_c

    goto/16 :goto_bd

    :cond_c
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_bd

    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v4

    if-eqz v4, :cond_b9

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v4

    if-nez v4, :cond_25

    goto/16 :goto_b9

    :cond_25
    invoke-virtual {p0, v3}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v3

    if-nez v3, :cond_2d

    goto/16 :goto_b9

    :cond_2d
    invoke-virtual {v3}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_35
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v1, v1, Ljava/net/Inet4Address;

    if-eqz v1, :cond_35

    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ip"

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "prefix"

    invoke-virtual {v0}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v0

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_5f
    invoke-virtual {v3}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_67
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/RouteInfo;

    invoke-virtual {v0}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-virtual {v0}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v1, v1, Ljava/net/Inet4Address;

    if-eqz v1, :cond_67

    invoke-virtual {v0}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    const-string v0, "gateway"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8e
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v3}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9b
    :goto_9b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    instance-of v2, v1, Ljava/net/Inet4Address;

    if-eqz v2, :cond_9b

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9b

    :cond_b3
    const-string v0, "dns"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void

    :cond_b9
    :goto_b9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12

    :cond_bd
    :goto_bd
    return-void
.end method

.method private static addStaticIp(Landroid/net/wifi/WifiConfiguration;Lorg/json/JSONObject;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p0

    if-eqz p0, :cond_92

    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-eq v0, v1, :cond_10

    goto/16 :goto_92

    :cond_10
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_91

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v1

    if-eqz v1, :cond_91

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v1, v1, Ljava/net/Inet4Address;

    if-nez v1, :cond_2a

    goto :goto_91

    :cond_2a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ip"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v2

    const-string v3, "prefix"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getGateway()Ljava/net/InetAddress;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet4Address;

    if-eqz v2, :cond_62

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getGateway()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gateway"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_62
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0}, Landroid/net/StaticIpConfiguration;->getDnsServers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6f
    :goto_6f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/InetAddress;

    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_6f

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6f

    :cond_87
    const-string p0, "dns"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "static_ip"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_91
    :goto_91
    return v0

    :cond_92
    :goto_92
    const/4 p0, 0x0

    return p0
.end method

.method private static build(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-class v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/wifi/WifiManager;

    const/4 v3, 0x0

    if-nez v2, :cond_f

    return-object v3

    :cond_f
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getPrivilegedConfiguredNetworks()Ljava/util/List;

    move-result-object v4

    const-string v5, "AbyssEntry"

    if-nez v4, :cond_1d

    const-string v0, "wifi hand-over: no access to the saved networks"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :cond_1d
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_59

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    invoke-virtual {v7}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v8

    if-nez v8, :cond_3f

    goto :goto_2c

    :cond_3f
    invoke-virtual {v8}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v8

    invoke-static {v8}, Lorg/ichthys/abyss/WifiHandoff;->hex([B)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/ScanResult;

    if-eqz v9, :cond_55

    iget v10, v7, Landroid/net/wifi/ScanResult;->level:I

    iget v9, v9, Landroid/net/wifi/ScanResult;->level:I

    if-le v10, v9, :cond_2c

    :cond_55
    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2c

    :cond_59
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "v"

    const/4 v8, 0x2

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "written_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v7, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "android-dhcp-"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v9, "dhcp_vendor_class"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :try_start_82
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9a

    const-string v9, "country"

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_93
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_93} :catch_94

    goto :goto_9a

    :catch_94
    move-exception v0

    const-string v9, "wifi hand-over: no country code"

    invoke-static {v5, v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9a
    :goto_9a
    const-string v0, "wep_allowed"

    invoke-static {v2}, Lorg/ichthys/abyss/WifiHandoff;->wepAllowed(Landroid/net/wifi/WifiManager;)Z

    move-result v9

    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const/4 v9, 0x1

    const/4 v10, 0x0

    :try_start_a5
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v11, "non_persistent_mac_randomization_force_enabled"

    invoke-static {v0, v11, v10}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_af
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_af} :catch_b7

    if-ne v0, v9, :cond_b3

    move v0, v9

    goto :goto_b4

    :cond_b3
    move v0, v10

    :goto_b4
    move/from16 v17, v0

    goto :goto_b9

    :catch_b7
    move/from16 v17, v10

    :goto_b9
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v18

    if-eqz v18, :cond_c4

    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    goto :goto_c5

    :cond_c4
    const/4 v0, -0x1

    :goto_c5
    move v11, v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_de
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_12a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    move/from16 v20, v9

    iget-boolean v9, v3, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-nez v9, :cond_fb

    iget v9, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_fb
    iget v9, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lorg/ichthys/abyss/WifiHandoff;->securityType(Landroid/net/wifi/WifiConfiguration;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v12, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReason()I

    move-result v3

    const/16 v9, 0xd

    if-eq v3, v9, :cond_11e

    move/from16 v3, v20

    goto :goto_11f

    :cond_11e
    move v3, v10

    :goto_11f
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v9, v20

    const/4 v3, 0x0

    goto :goto_de

    :cond_12a
    move/from16 v20, v9

    invoke-static {v4, v0, v12, v13}, Lorg/ichthys/abyss/WifiSecurity;->merge(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_139
    :goto_139
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_165

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/ichthys/abyss/WifiSecurity$Merge;

    iget-object v12, v9, Lorg/ichthys/abyss/WifiSecurity$Merge;->first:Ljava/lang/Object;

    check-cast v12, Landroid/net/wifi/WifiConfiguration;

    iget v12, v12, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v12, v11, :cond_151

    invoke-interface {v3, v10, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_139

    :cond_151
    iget-object v12, v9, Lorg/ichthys/abyss/WifiSecurity$Merge;->first:Ljava/lang/Object;

    check-cast v12, Landroid/net/wifi/WifiConfiguration;

    iget v12, v12, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_139

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_139

    :cond_165
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v12, v10

    const/16 v19, 0x0

    :goto_171
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3ca

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lorg/ichthys/abyss/WifiSecurity$Merge;

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v14, 0x20

    if-lt v0, v14, :cond_188

    goto/16 :goto_3ca

    :cond_188
    iget-object v0, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->first:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v15, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Lorg/ichthys/abyss/WifiHandoff;->ssidBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v13, v0}, Lorg/ichthys/abyss/WifiHandoff;->networkHeader(Lorg/ichthys/abyss/WifiSecurity$Merge;[B)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_1a0

    const-string v0, "wifi hand-over: skipped network with invalid SSID or unreadable SAE restrictions"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v10, 0x0

    goto :goto_171

    :cond_1a0
    const-string v14, "ssid_hex"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v23, v3

    iget-object v3, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->on:Ljava/util/List;

    move/from16 v24, v11

    const-string v11, "psk"

    invoke-interface {v3, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    move/from16 v25, v3

    iget-object v3, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    invoke-interface {v3, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    if-eqz v3, :cond_1c5

    iget-object v11, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v11, :cond_1c5

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_1c7

    :cond_1c5
    iget-object v3, v15, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    :goto_1c7
    const-string v11, "pmk"

    if-eqz v3, :cond_228

    move-object/from16 v26, v14

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v14

    move-object/from16 v27, v2

    const/4 v2, 0x2

    if-le v14, v2, :cond_22c

    const-string v14, "\""

    invoke-virtual {v3, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_22c

    invoke-virtual {v3, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_22c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v14

    add-int/lit8 v14, v14, -0x1

    move/from16 v2, v20

    invoke-virtual {v3, v2, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v2, "passphrase"

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v25, :cond_23f

    const/16 v2, 0x8

    if-ge v12, v2, :cond_23f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v14

    if-lt v14, v2, :cond_23f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v14, 0x3f

    if-gt v2, v14, :cond_23f

    :try_start_209
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const/16 v3, 0x1000

    const/16 v14, 0x20

    invoke-static {v2, v0, v3, v14}, Lorg/ichthys/abyss/WifiHandoff;->pbkdf2Sha1([B[BII)[B

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/WifiHandoff;->hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_21e
    .catch Ljava/security/GeneralSecurityException; {:try_start_209 .. :try_end_21e} :catch_221
    .catch Ljava/lang/RuntimeException; {:try_start_209 .. :try_end_21e} :catch_221

    add-int/lit8 v12, v12, 0x1

    goto :goto_23f

    :catch_221
    move-exception v0

    const-string v2, "wifi hand-over: PMK"

    invoke-static {v5, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_23f

    :cond_228
    move-object/from16 v27, v2

    move-object/from16 v26, v14

    :cond_22c
    if-eqz v3, :cond_23f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x40

    if-ne v0, v2, :cond_23f

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_23f
    :goto_23f
    move v0, v12

    iget-object v2, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    const-string v3, "eap_suiteb"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    if-nez v2, :cond_256

    iget-object v2, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    const-string v11, "eap_wpa3"

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    :cond_256
    const-string v11, "eap"

    if-nez v2, :cond_262

    iget-object v2, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    :cond_262
    if-eqz v2, :cond_299

    iget-object v12, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v12, :cond_299

    iget-object v12, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {v12}, Lorg/ichthys/abyss/WifiHandoff;->eap(Landroid/net/wifi/WifiEnterpriseConfig;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    iget-object v12, v2, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v14, 0xf

    invoke-virtual {v12, v14}, Ljava/util/BitSet;->get(I)Z

    move-result v12

    if-eqz v12, :cond_285

    const-string v12, "sha256"

    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_285
    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v12, 0x10

    invoke-virtual {v2, v12}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_294

    const-string v2, "sha384"

    invoke-virtual {v11, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_294
    const-string v2, "fils"

    invoke-virtual {v10, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_299
    iget-object v2, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    if-eqz v2, :cond_2ca

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    iget-object v11, v2, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Ljava/util/BitSet;->get(I)Z

    move-result v11

    if-eqz v11, :cond_2b6

    const-string v11, "rsa"

    invoke-virtual {v3, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2b6
    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_2c4

    const-string v2, "ecdsa"

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2c4
    const-string v2, "suiteb"

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2cc

    :cond_2ca
    const/4 v11, 0x0

    const/4 v12, 0x1

    :goto_2cc
    iget-object v2, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    const-string v3, "dpp"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_308

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    new-instance v14, Ljava/lang/String;

    invoke-virtual {v15}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v11

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v14, v11, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v11, "connector"

    invoke-virtual {v2, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v11

    invoke-static {v11}, Lorg/ichthys/abyss/WifiHandoff;->hex([B)Ljava/lang/String;

    move-result-object v11

    const-string v12, "csign_hex"

    invoke-virtual {v2, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object v11

    invoke-static {v11}, Lorg/ichthys/abyss/WifiHandoff;->hex([B)Ljava/lang/String;

    move-result-object v11

    const-string v12, "netaccesskey_hex"

    invoke-virtual {v2, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v10, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_308
    invoke-static {v15, v10}, Lorg/ichthys/abyss/WifiHandoff;->addStaticIp(Landroid/net/wifi/WifiConfiguration;Lorg/json/JSONObject;)Z

    move-result v2

    iget-object v3, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->on:Ljava/util/List;

    const-string v11, "open"

    invoke-interface {v3, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_323

    iget-object v3, v13, Lorg/ichthys/abyss/WifiSecurity$Merge;->on:Ljava/util/List;

    const-string v11, "owe"

    invoke-interface {v3, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_321

    goto :goto_323

    :cond_321
    const/4 v12, 0x0

    goto :goto_324

    :cond_323
    :goto_323
    const/4 v12, 0x1

    :goto_324
    invoke-virtual {v15}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    iget v11, v15, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v14

    invoke-static {v3}, Lorg/ichthys/abyss/WifiHandoff;->neverCaptive(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)Z

    move-result v3

    const/16 v16, 0x1

    move-object v13, v15

    move v15, v3

    move-object v3, v13

    move v13, v2

    move-object/from16 v20, v5

    move/from16 v2, v24

    move-object/from16 v5, v26

    const/16 v21, 0x1

    const/16 v24, 0x0

    invoke-static/range {v11 .. v17}, Lorg/ichthys/abyss/WifiSecurity;->macPolicy(IZZZZZZ)Ljava/lang/String;

    move-result-object v11

    const-string v12, "mac_policy"

    invoke-virtual {v10, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "factory"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "mac"

    if-nez v11, :cond_360

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v11

    invoke-virtual {v11}, Landroid/net/MacAddress;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_360
    const-string v11, "last_connected_ms"

    iget-wide v13, v3, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    invoke-virtual {v10, v11, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/net/wifi/ScanResult;

    const-string v13, "freq"

    const-string v14, "bssid"

    if-eqz v11, :cond_384

    iget-object v15, v11, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v10, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget v15, v11, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v10, v13, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v15, "rssi"

    iget v11, v11, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v10, v15, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_384
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v3, v2, :cond_3bb

    if-eqz v18, :cond_3bb

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3a2

    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v14, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3a2
    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v5

    invoke-virtual {v3, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3b6

    invoke-virtual/range {v18 .. v18}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v12, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3b6
    invoke-static {v1, v3}, Lorg/ichthys/abyss/WifiHandoff;->addLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    move-object/from16 v19, v3

    :cond_3bb
    move v12, v0

    move v11, v2

    move-object/from16 v5, v20

    move/from16 v20, v21

    move-object/from16 v3, v23

    move/from16 v10, v24

    move-object/from16 v2, v27

    const/4 v8, 0x2

    goto/16 :goto_171

    :cond_3ca
    :goto_3ca
    move-object/from16 v27, v2

    const-string v0, "networks"

    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "passpoint_profiles"

    move-object/from16 v1, v27

    invoke-static {v1, v4}, Lorg/ichthys/abyss/WifiHandoff;->passpointProfiles(Landroid/net/wifi/WifiManager;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v19, :cond_3df

    goto :goto_3e1

    :cond_3df
    sget-object v19, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_3e1
    move-object/from16 v0, v19

    const-string v1, "current"

    invoke-virtual {v7, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v7
.end method

.method static clear()V
    .registers 5

    const-string v0, "/data/misc/abyss/handoff/wifi.json"

    const-string v1, "/data/misc/abyss/handoff/wifi.json.tmp"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x2

    if-ge v1, v2, :cond_35

    aget-object v2, v0, v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_32

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "could not delete "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AbyssEntry"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_35
    return-void
.end method

.method private static defaultParams(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/net/wifi/WifiConfiguration;

    const-string v2, "getDefaultSecurityParams"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_d} :catch_e
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    return-object v0
.end method

.method private static eap(Landroid/net/wifi/WifiEnterpriseConfig;)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    invoke-static {v1}, Lorg/ichthys/abyss/WifiSecurity;->eapMethod(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "method"

    invoke-static {v0, v2, v1}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v1

    invoke-static {v1}, Lorg/ichthys/abyss/WifiSecurity;->phase2(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "phase2"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "identity"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getDecoratedIdentityPrefix()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_49

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_49

    if-eqz v2, :cond_49

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_49
    const-string v2, "anonymous_identity"

    invoke-static {v0, v2, v1}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "password"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ca_cert"

    invoke-static {p0, v1}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_6a

    :try_start_60
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WifiSecurity;->caCertField([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_68} :catch_69

    goto :goto_6a

    :catch_69
    move-object v2, v3

    :cond_6a
    :goto_6a
    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ca_path"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_84

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_84

    const/4 v2, 0x1

    goto :goto_85

    :cond_84
    const/4 v2, 0x0

    :goto_85
    const-string v4, "client_cert"

    invoke-static {p0, v4}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_8e

    goto :goto_a0

    :cond_8e
    if-eqz v2, :cond_9f

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "keystore://USRCERT_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_a0

    :cond_9f
    move-object v5, v3

    :goto_a0
    invoke-static {v0, v4, v5}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "key_id"

    invoke-static {p0, v4}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_ac

    goto :goto_be

    :cond_ac
    if-eqz v2, :cond_bd

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "USRPKEY_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_be

    :cond_bd
    move-object v5, v3

    :goto_be
    invoke-static {v0, v4, v5}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "engine"

    invoke-static {p0, v1}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    if-eqz v4, :cond_d0

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    goto :goto_d1

    :cond_d0
    move v4, v2

    :goto_d1
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "engine_id"

    invoke-static {p0, v1}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_de

    move-object v3, v4

    goto :goto_e2

    :cond_de
    if-eqz v2, :cond_e2

    const-string v3, "keystore"

    :cond_e2
    :goto_e2
    invoke-static {v0, v1, v3}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "domain_suffix_match"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getDomainSuffixMatch()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "altsubject_match"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAltSubjectMatch()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "subject_match"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getSubjectMatch()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/WifiHandoff;->putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ocsp"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "eap_erp"

    invoke-static {p0, v1}, Lorg/ichthys/abyss/WifiHandoff;->field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "erp"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "min_tls"

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getMinimumTlsVersion()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static field(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v2, "getFieldValue"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_27

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_27

    check-cast p0, Ljava/lang/String;
    :try_end_26
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_26} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_26} :catch_27

    return-object p0

    :catch_27
    :cond_27
    return-object v0
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_26

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$wepAllowed$0(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Boolean;)V
    .registers 3

    invoke-virtual {p0, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private static networkHeader(Lorg/ichthys/abyss/WifiSecurity$Merge;[B)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/WifiSecurity$Merge<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;[B)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_c2

    array-length v1, p1

    if-lez v1, :cond_c2

    array-length v1, p1

    const/16 v2, 0x20

    if-gt v1, v2, :cond_c2

    iget-object v1, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget v3, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "key"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v4, "ssid"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "ssid_hex"

    invoke-static {p1}, Lorg/ichthys/abyss/WifiHandoff;->hex([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "hidden"

    iget-boolean v3, v1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {v2, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONArray;

    iget-object v3, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->on:Ljava/util/List;

    invoke-direct {p1, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v3, "security"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONArray;

    iget-object v3, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->off:Ljava/util/List;

    invoke-direct {p1, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v3, "security_off"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    const-string v3, "sae"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    if-eqz p1, :cond_88

    invoke-static {p1}, Lorg/ichthys/abyss/WifiHandoff;->saeParams(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Object;

    move-result-object p1

    const-string v4, "isSaeH2eOnlyMode"

    invoke-static {p1, v4}, Lorg/ichthys/abyss/WifiHandoff;->paramFlag(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    const-string v5, "isSaePkOnlyMode"

    invoke-static {p1, v5}, Lorg/ichthys/abyss/WifiHandoff;->paramFlag(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz v4, :cond_7f

    if-nez p1, :cond_74

    goto :goto_7f

    :cond_74
    const-string v3, "sae_h2e_only"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sae_pk_only"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_88

    :cond_7f
    :goto_7f
    iget-object p1, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->on:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_88

    return-object v0

    :cond_88
    :goto_88
    iget-object p0, p0, Lorg/ichthys/abyss/WifiSecurity$Merge;->byType:Ljava/util/Map;

    const-string p1, "wep"

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c1

    iget-object p0, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz p0, :cond_c1

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    const/4 p1, 0x0

    :goto_9c
    const/4 v3, 0x4

    if-ge p1, v3, :cond_b5

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v3, v3

    if-ge p1, v3, :cond_a9

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object v3, v3, p1

    goto :goto_aa

    :cond_a9
    move-object v3, v0

    :goto_aa
    if-eqz v3, :cond_ad

    goto :goto_af

    :cond_ad
    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_af
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 p1, p1, 0x1

    goto :goto_9c

    :cond_b5
    const-string p1, "wep_keys"

    invoke-virtual {v2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "wep_tx_keyidx"

    iget p1, v1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_c1
    return-object v2

    :cond_c2
    return-object v0
.end method

.method private static neverCaptive(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)Z
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "hasNeverDetectedCaptivePortal"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_15
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_15} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_15} :catch_16

    return p0

    :catch_16
    const/4 p0, 0x0

    return p0
.end method

.method private static paramFlag(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;
    :try_end_12
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_12} :catch_13
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    return-object v0
.end method

.method private static passpointProfiles(Landroid/net/wifi/WifiManager;Ljava/util/List;)Lorg/json/JSONArray;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/WifiManager;",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_5
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getPasspointConfigurations()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_c

    goto :goto_6d

    :cond_c
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    if-nez v2, :cond_23

    goto :goto_10

    :cond_23
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v5

    if-eqz v5, :cond_2f

    if-eqz v2, :cond_2f

    iget-object v4, v4, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    goto :goto_10

    :cond_4c
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFriendlyName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5d

    goto :goto_61

    :cond_5d
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_61
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_64
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_64} :catch_65

    goto :goto_10

    :catch_65
    move-exception p0

    const-string p1, "AbyssEntry"

    const-string v1, "wifi hand-over: no Passpoint profiles"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6d
    :goto_6d
    return-object v0
.end method

.method static pbkdf2Sha1([B[BII)[B
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "HmacSHA1"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p0, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    new-array p0, p3, [B

    const/4 v0, 0x0

    const/4 v2, 0x1

    move v3, v0

    move v4, v2

    :goto_14
    if-ge v3, p3, :cond_64

    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->update([B)V

    ushr-int/lit8 v5, v4, 0x18

    int-to-byte v5, v5

    ushr-int/lit8 v6, v4, 0x10

    int-to-byte v6, v6

    ushr-int/lit8 v7, v4, 0x8

    int-to-byte v7, v7

    int-to-byte v8, v4

    const/4 v9, 0x4

    new-array v9, v9, [B

    aput-byte v5, v9, v0

    aput-byte v6, v9, v2

    const/4 v5, 0x2

    aput-byte v7, v9, v5

    const/4 v5, 0x3

    aput-byte v8, v9, v5

    invoke-virtual {v1, v9}, Ljavax/crypto/Mac;->update([B)V

    invoke-virtual {v1}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v5

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    move v7, v2

    :goto_3e
    if-ge v7, p2, :cond_56

    invoke-virtual {v1, v5}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v5

    move v8, v0

    :goto_45
    array-length v9, v6

    if-ge v8, v9, :cond_53

    aget-byte v9, v6, v8

    aget-byte v10, v5, v8

    xor-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_45

    :cond_53
    add-int/lit8 v7, v7, 0x1

    goto :goto_3e

    :cond_56
    array-length v5, v6

    sub-int v7, p3, v3

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v6, v0, p0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_64
    return-object p0
.end method

.method private static putIf(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_b
    return-void
.end method

.method private static saeParams(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Object;
    .registers 4

    invoke-static {p0}, Lorg/ichthys/abyss/WifiHandoff;->defaultParams(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    :try_start_7
    const-class v0, Landroid/net/wifi/WifiConfiguration;

    const-string v1, "getSecurityParams"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_7 .. :try_end_22} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_22} :catch_23

    return-object p0

    :catch_23
    const/4 p0, 0x0

    return-object p0
.end method

.method private static securityType(Landroid/net/wifi/WifiConfiguration;)I
    .registers 8

    invoke-static {p0}, Lorg/ichthys/abyss/WifiHandoff;->defaultParams(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_20

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getSecurityType"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_20

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_6 .. :try_end_1f} :catch_20
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_1f} :catch_20

    return p0

    :catch_20
    :cond_20
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    iget-boolean v4, p0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    iget-object v5, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_36

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object p0, p0, v6

    if-eqz p0, :cond_36

    const/4 v6, 0x1

    :cond_36
    move v5, v6

    invoke-static/range {v0 .. v5}, Lorg/ichthys/abyss/WifiSecurity;->fromLegacy(Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;ZZ)I

    move-result p0

    return p0
.end method

.method private static ssidBytes(Ljava/lang/String;)[B
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2a

    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0

    :cond_2a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/2addr v1, v2

    if-nez v1, :cond_59

    const-string v1, "[0-9a-fA-F]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3a

    goto :goto_59

    :cond_3a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/2addr v0, v2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_42
    if-ge v2, v0, :cond_58

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    :cond_58
    return-object v1

    :cond_59
    :goto_59
    return-object v0
.end method

.method private static wepAllowed(Landroid/net/wifi/WifiManager;)Z
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    const-class v1, Landroid/net/wifi/WifiManager;

    const-string v2, "queryWepAllowed"

    const-class v3, Ljava/util/concurrent/Executor;

    const-class v4, Ljava/util/function/Consumer;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v3, v4}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v4, Lorg/ichthys/abyss/WifiHandoff$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3, v2}, Lorg/ichthys/abyss/WifiHandoff$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    new-instance v5, Lorg/ichthys/abyss/WifiHandoff$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lorg/ichthys/abyss/WifiHandoff$$ExternalSyntheticLambda1;-><init>()V

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v2, v4, v5, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_3f} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_3f} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_3f} :catch_41

    xor-int/2addr p0, v0

    return p0

    :catch_41
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_48
    return v0
.end method

.method static write(Landroid/content/Context;)V
    .registers 9

    const-string v0, "AbyssEntry"

    const-string v1, "wifi hand-over: "

    const-string v2, "rename "

    :try_start_6
    invoke-static {p0}, Lorg/ichthys/abyss/WifiHandoff;->build(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_10

    invoke-static {}, Lorg/ichthys/abyss/WifiHandoff;->clear()V

    return-void

    :cond_10
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss/handoff/wifi.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string v5, "/data/misc/abyss/handoff/wifi.json.tmp"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_23} :catch_94
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_23} :catch_94
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_23} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_23} :catch_94

    :try_start_23
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_37
    .catchall {:try_start_23 .. :try_end_37} :catchall_8a

    :try_start_37
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x1a0

    invoke-static {v5, v6}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_68

    const-string v2, "networks"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " networks"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_68
    new-instance p0, Ljava/io/IOException;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_8a} :catch_94
    .catch Lorg/json/JSONException; {:try_start_37 .. :try_end_8a} :catch_94
    .catch Landroid/system/ErrnoException; {:try_start_37 .. :try_end_8a} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_8a} :catch_94

    :catchall_8a
    move-exception p0

    :try_start_8b
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception v1

    :try_start_90
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_93
    throw p0
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_94} :catch_94
    .catch Lorg/json/JSONException; {:try_start_90 .. :try_end_94} :catch_94
    .catch Landroid/system/ErrnoException; {:try_start_90 .. :try_end_94} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_90 .. :try_end_94} :catch_94

    :catch_94
    move-exception p0

    const-string v1, "wifi hand-over failed; Abyss will have no Wi-Fi"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Lorg/ichthys/abyss/WifiHandoff;->clear()V

    return-void
.end method
