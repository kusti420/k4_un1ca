.class final Lorg/ichthys/abyss/WifiSecurity;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/WifiSecurity$Merge;
    }
.end annotation


# static fields
.field static final DPP:I = 0xd

.field static final EAP:I = 0x3

.field static final EAP_SUITE_B:I = 0x5

.field static final EAP_WPA3:I = 0x9

.field static final GROUP_TKIP:I = 0x2

.field static final KM_DPP:I = 0x11

.field static final KM_FILS_SHA256:I = 0xf

.field static final KM_FILS_SHA384:I = 0x10

.field static final KM_FT_EAP:I = 0x7

.field static final KM_FT_PSK:I = 0x6

.field static final KM_IEEE8021X:I = 0x3

.field static final KM_NONE:I = 0x0

.field static final KM_OSEN:I = 0x5

.field static final KM_OWE:I = 0x9

.field static final KM_SAE:I = 0x8

.field static final KM_SUITE_B_192:I = 0xa

.field static final KM_WAPI_CERT:I = 0xe

.field static final KM_WAPI_PSK:I = 0xd

.field static final KM_WPA2_PSK:I = 0x4

.field static final KM_WPA_EAP:I = 0x2

.field static final KM_WPA_EAP_SHA256:I = 0xc

.field static final KM_WPA_PSK:I = 0x1

.field static final KM_WPA_PSK_SHA256:I = 0xb

.field static final OPEN:I = 0x0

.field static final OSEN:I = 0xa

.field static final OWE:I = 0x6

.field static final PAIRWISE_TKIP:I = 0x1

.field static final PASSPOINT_R1_R2:I = 0xb

.field static final PASSPOINT_R3:I = 0xc

.field static final PROTO_RSN:I = 0x1

.field static final PROTO_WPA:I = 0x0

.field static final PSK:I = 0x2

.field static final SAE:I = 0x4

.field static final WAPI_CERT:I = 0x8

.field static final WAPI_PSK:I = 0x7

.field static final WEP:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static caCertField([Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x0

    if-eqz p0, :cond_7f

    array-length v1, p0

    if-nez v1, :cond_8

    goto/16 :goto_7f

    :cond_8
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_31

    aget-object p0, p0, v2

    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_30

    :cond_18
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    return-object p0

    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "keystore://CACERT_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_30
    :goto_30
    return-object v0

    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "keystores://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v1, v2

    :goto_39
    array-length v3, p0

    if-ge v1, v3, :cond_7a

    if-lez v1, :cond_43

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_43
    aget-object v3, p0, v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CACERT_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_5b
    if-ge v5, v4, :cond_77

    aget-byte v6, v3, v5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v8, "%02x"

    invoke-static {v7, v8, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_5b

    :cond_77
    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_7a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7f
    :goto_7f
    return-object v0
.end method

.method static eapMethod(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_20

    const/4 p0, 0x0

    return-object p0

    :pswitch_5
    const-string p0, "WAPI-CERT"

    return-object p0

    :pswitch_8
    const-string p0, "WFA-UNAUTH-TLS"

    return-object p0

    :pswitch_b
    const-string p0, "AKA\'"

    return-object p0

    :pswitch_e
    const-string p0, "AKA"

    return-object p0

    :pswitch_11
    const-string p0, "SIM"

    return-object p0

    :pswitch_14
    const-string p0, "PWD"

    return-object p0

    :pswitch_17
    const-string p0, "TTLS"

    return-object p0

    :pswitch_1a
    const-string p0, "TLS"

    return-object p0

    :pswitch_1d
    const-string p0, "PEAP"

    return-object p0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method static fromLegacy(Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;ZZ)I
    .registers 13

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_b

    return v1

    :cond_b
    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_15

    return v3

    :cond_15
    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    const/4 v5, 0x5

    if-eqz v4, :cond_1f

    return v5

    :cond_1f
    const/16 v4, 0x11

    invoke-virtual {p0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    if-eqz v4, :cond_28

    return v0

    :cond_28
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    const/4 v6, 0x6

    if-eqz v4, :cond_32

    return v6

    :cond_32
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    const/4 v4, 0x4

    if-eqz v1, :cond_3a

    return v4

    :cond_3a
    invoke-virtual {p0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_41

    return v2

    :cond_41
    invoke-virtual {p0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_b2

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_b2

    invoke-virtual {p0, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_57

    goto :goto_b2

    :cond_57
    invoke-virtual {p0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-nez v1, :cond_96

    invoke-virtual {p0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_96

    invoke-virtual {p0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_96

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_96

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_96

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_84

    goto :goto_96

    :cond_84
    invoke-virtual {p0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_8b

    return v2

    :cond_8b
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_95

    if-eqz p5, :cond_95

    return v5

    :cond_95
    return p1

    :cond_96
    :goto_96
    if-eqz p4, :cond_b1

    invoke-virtual {p1}, Ljava/util/BitSet;->cardinality()I

    move-result p0

    if-ne p0, v5, :cond_b1

    invoke-virtual {p1, v5}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_b1

    invoke-virtual {p2, v5}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-nez p0, :cond_b1

    invoke-virtual {p3, v2}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-nez p0, :cond_b1

    return v0

    :cond_b1
    return v4

    :cond_b2
    :goto_b2
    return v2
.end method

.method static macPolicy(IZZZZZZ)Ljava/lang/String;
    .registers 9

    if-nez p0, :cond_5

    const-string p0, "factory"

    return-object p0

    :cond_5
    const-string v0, "non_persistent"

    if-nez p6, :cond_20

    const/4 p6, 0x2

    if-ne p0, p6, :cond_d

    goto :goto_20

    :cond_d
    const/4 p6, 0x1

    const-string v1, "persistent"

    if-ne p0, p6, :cond_13

    return-object v1

    :cond_13
    if-eqz p2, :cond_16

    return-object v1

    :cond_16
    if-eqz p1, :cond_1f

    if-eqz p5, :cond_1f

    if-eqz p3, :cond_1f

    if-eqz p4, :cond_1f

    return-object v0

    :cond_1f
    return-object v1

    :cond_20
    :goto_20
    return-object v0
.end method

.method static merge(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/WifiSecurity$Merge<",
            "TT;>;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_48

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/WifiSecurity$Merge;

    if-nez v2, :cond_2a

    new-instance v2, Lorg/ichthys/abyss/WifiSecurity$Merge;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/ichthys/abyss/WifiSecurity$Merge;-><init>(Ljava/lang/Object;)V

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v2, v3, v4, v5}, Lorg/ichthys/abyss/WifiSecurity$Merge;->add(Ljava/lang/Object;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_48
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method static name(I)Ljava/lang/String;
    .registers 3

    const-string v0, "eap_wpa3"

    const-string v1, "eap"

    packed-switch p0, :pswitch_data_2c

    const/4 p0, 0x0

    return-object p0

    :pswitch_9
    const-string p0, "dpp"

    return-object p0

    :pswitch_c
    return-object v0

    :pswitch_d
    return-object v1

    :pswitch_e
    const-string p0, "osen"

    return-object p0

    :pswitch_11
    return-object v0

    :pswitch_12
    const-string p0, "wapi_cert"

    return-object p0

    :pswitch_15
    const-string p0, "wapi_psk"

    return-object p0

    :pswitch_18
    const-string p0, "owe"

    return-object p0

    :pswitch_1b
    const-string p0, "eap_suiteb"

    return-object p0

    :pswitch_1e
    const-string p0, "sae"

    return-object p0

    :pswitch_21
    return-object v1

    :pswitch_22
    const-string p0, "psk"

    return-object p0

    :pswitch_25
    const-string p0, "wep"

    return-object p0

    :pswitch_28
    const-string p0, "open"

    return-object p0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_11
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method

.method static phase2(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_1c

    const-string p0, ""

    return-object p0

    :pswitch_6
    const-string p0, "AKA\'"

    return-object p0

    :pswitch_9
    const-string p0, "AKA"

    return-object p0

    :pswitch_c
    const-string p0, "SIM"

    return-object p0

    :pswitch_f
    const-string p0, "GTC"

    return-object p0

    :pswitch_12
    const-string p0, "MSCHAPV2"

    return-object p0

    :pswitch_15
    const-string p0, "MSCHAP"

    return-object p0

    :pswitch_18
    const-string p0, "PAP"

    return-object p0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method
