.class final Lcom/samsung/android/settings/extended/ui/K4BoardFacts;
.super Ljava/lang/Object;
.source "K4BoardFacts.java"


# static fields
.field private static final CODE:Ljava/lang/String; = "[A-Z][A-Z0-9]{2}"

.field private static final FW:Ljava/lang/String; = "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z]"

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static collect(Landroid/content/Context;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 24
    const-string p0, "ro.boot.revision"

    const-string v0, "(?:0[xX]0{0,6}[0-9a-fA-F]{1,2}|0{0,6}[0-9]{1,2})"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 25
    const-string v0, "unknown"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    .line 26
    const-string v1, "0x"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "0X"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_23

    :cond_21
    const/4 v1, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v1, 0x1

    .line 27
    :goto_24
    if-eqz v1, :cond_2b

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2b
    const/16 v2, 0xa

    if-eqz v1, :cond_32

    const/16 v1, 0x10

    goto :goto_33

    :cond_32
    move v1, v2

    :goto_33
    invoke-static {p0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    .line 28
    const/16 v1, 0x63

    if-le p0, v1, :cond_3d

    move-object p0, v0

    goto :goto_55

    :cond_3d
    if-ge p0, v2, :cond_42

    const-string v1, "0"

    goto :goto_44

    :cond_42
    const-string v1, ""

    :goto_44
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 30
    :cond_55
    :goto_55
    const-string v1, "board_revision"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    const-string p0, "ro.boot.em.model"

    const-string v1, "SM-A528[BN]"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "model"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    const-string p0, "ro.boot.bootloader"

    const-string v1, "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z]"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7b

    const-string p0, "ro.bootloader"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 34
    :cond_7b
    const-string v2, "bootloader"

    invoke-interface {p1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    move-object v2, v0

    goto :goto_90

    :cond_88
    const/16 v2, 0x8

    const/16 v3, 0x9

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :goto_90
    const-string v3, "bit"

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9c

    goto :goto_a2

    :cond_9c
    const/4 v0, 0x4

    const/4 v2, 0x7

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_a2
    const-string p0, "firmware_family"

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    const-string p0, "gsm.version.baseband"

    const-string v0, "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z](?:,A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z])?"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "baseband"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    const-string p0, "ro.build.expect.baseband"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "baseband_expected"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    const-string p0, "ro.csc.sales_code"

    const-string v0, "[A-Z][A-Z0-9]{2}"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "csc"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    const-string p0, "ro.omc.multi_csc"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "omc"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    const-string p0, "ro.csc.countryiso_code"

    const-string v1, "[A-Z]{2}"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "country"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    const-string p0, "ro.boot.carrierid"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "carrier_id"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    const-string p0, "persist.radio.multisim.config"

    const-string v0, "ss|dsds|dsda"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sim_mode"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    const-string p0, "ro.vendor.multisim.simslotcount"

    const-string v0, "[12]"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "modem_slots"

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    const-string p0, "ro.multisim.simslotcount"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "framework_slots"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    const-string p0, "ro.vendor.multisim.a52s_ss"

    const-string v0, "1"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sim_model_gate"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    return-void
.end method

.method private static property(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 17
    :try_start_0
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 18
    if-eqz p0, :cond_e

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_d
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_a} :catch_d

    if-eqz p1, :cond_e

    return-object p0

    .line 19
    :catch_d
    move-exception p0

    :cond_e
    nop

    .line 20
    const-string p0, "unknown"

    return-object p0
.end method
