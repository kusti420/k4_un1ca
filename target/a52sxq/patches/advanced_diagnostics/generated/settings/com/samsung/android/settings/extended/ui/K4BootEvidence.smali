.class final Lcom/samsung/android/settings/extended/ui/K4BootEvidence;
.super Ljava/lang/Object;
.source "K4BootEvidence.java"


# static fields
.field private static final BUILDS:Ljava/util/regex/Pattern;

.field private static final END_SUSPEND:Ljava/util/regex/Pattern;

.field private static final EVENTS:Ljava/util/regex/Pattern;

.field private static final INPUT_TIMEOUT:Ljava/util/regex/Pattern;

.field private static final RELEASE:Ljava/util/regex/Pattern;

.field private static final SCREEN_ON:Ljava/util/regex/Pattern;

.field private static final VERSION:Ljava/lang/String; = "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?"

.field private static final WLAN:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 12
    const-string v0, "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RELEASE:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "[0-9]{10,11}:(unknown|[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->BUILDS:Ljava/util/regex/Pattern;

    .line 14
    const-string v0, "[0-9]{10,11}:(unknown|user|update|battery|thermal|rescueparty|bootchecker|kernel_panic|watchdog)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->EVENTS:Ljava/util/regex/Pattern;

    .line 95
    const-string v0, "powermanagerservice(: |\\x00)screen on took ([0-9]{1,9}) ms(?=[\\r\\n\\x00]|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    .line 97
    const-string v0, "activitymanager(: |\\x00)(reason: )?input dispatching timed out[ .(]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    .line 99
    const-string v0, "android\\.system\\.suspend-service(: |\\x00)!@systemsuspend: write mem\\+[\\r\\n\\x00]*\\z"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->END_SUSPEND:Ljava/util/regex/Pattern;

    .line 111
    const-string v0, "wlan_forced_stop"

    const-string v1, "wlan driver forced stop"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "wow_refused"

    const-string v1, "fw not ready to wow"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "wmi_tlv_error"

    const-string v1, "wmitlv_check_tlv_params"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "rxdma_ring_error"

    const-string v1, "whal_wmac_rxdma2reo_ring_empty_check"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "wlan_recovering"

    const-string v1, "is_driver_recovering 1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "icnss_shutdown"

    const-string v1, "received shutdown indication"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "wlan_fw_ready"

    const-string v1, "wlan fw is ready"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "wpss_crash"

    const-string v1, "crash detected in 8a00000.remoteproc-wpss"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "remoteproc_crash"

    const-string v1, "crash detected in"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "remoteproc_fatal"

    const-string v1, "fatal error received"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "remoteproc_watchdog"

    const-string v1, "watchdog received"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array/range {v2 .. v12}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WLAN:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static history(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 8

    .line 17
    if-eqz p1, :cond_5

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->BUILDS:Ljava/util/regex/Pattern;

    goto :goto_7

    :cond_5
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->EVENTS:Ljava/util/regex/Pattern;

    .line 18
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    nop

    .line 20
    const-string v1, ","

    const/16 v2, 0x19

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_18
    if-ge v2, v1, :cond_3d

    aget-object v4, p0, v2

    .line 21
    invoke-virtual {p1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_27

    goto :goto_3a

    .line 22
    :cond_27
    add-int/lit8 v5, v3, 0x1

    if-lez v3, :cond_30

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 23
    :cond_30
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    const/16 v3, 0xc

    if-ne v5, v3, :cond_39

    move v3, v5

    goto :goto_3d

    :cond_39
    move v3, v5

    .line 20
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 26
    :cond_3d
    :goto_3d
    if-nez v3, :cond_42

    const-string p0, "none"

    goto :goto_46

    :cond_42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_46
    return-object p0
.end method

.method static synthetic lambda$wlan$0(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 146
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p0, p1

    const/16 p1, 0x270f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static raw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 66
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    .line 67
    :cond_9
    const-string v0, "src=(proc|ap_health|none) rr=([0-9]{1,10}|na) pon=([0-9a-f]{16}|na) fault=([0-9a-f]{16}|na)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 68
    const/16 v0, 0x20

    const/16 v1, 0x2c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_1a
    const-string p0, "invalid"

    .line 67
    :goto_1c
    return-object p0

    .line 66
    :cond_1d
    :goto_1d
    const-string p0, "unavailable"

    return-object p0
.end method

.method static read(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    const v0, 0x40001

    new-array v1, v0, [B

    .line 80
    const/4 v2, 0x0

    move v3, v2

    .line 81
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 82
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 83
    if-gez v4, :cond_12

    goto :goto_1e

    .line 84
    :cond_12
    if-eqz v4, :cond_16

    .line 85
    add-int/2addr v3, v4

    .line 86
    goto :goto_7

    .line 84
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 88
    :cond_23
    new-instance p0, Ljava/lang/String;

    const/high16 v4, 0x40000

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    if-ge v3, v0, :cond_33

    const/4 v2, 0x1

    :cond_33
    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->scan(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    .line 89
    if-ge v3, v0, :cond_3a

    return-object p0

    .line 90
    :cond_3a
    const-string v0, "no_signature"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-string p0, "truncated"

    goto :goto_58

    :cond_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",truncated"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_58
    return-object p0
.end method

.method static varargs reason([Ljava/lang/String;)Ljava/lang/String;
    .registers 17

    .line 36
    move-object/from16 v0, p0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const-string v4, "unknown"

    if-ge v3, v1, :cond_1d5

    aget-object v5, v0, v3

    .line 37
    if-eqz v5, :cond_1ce

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x100

    if-le v6, v7, :cond_17

    goto/16 :goto_1ce

    .line 38
    :cond_17
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x20

    const/16 v7, 0x5f

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2d

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    .line 39
    nop

    .line 40
    const-string v6, ","

    const/16 v7, 0xc

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v8, v2

    move-object v9, v4

    :goto_37
    if-ge v8, v6, :cond_1c7

    aget-object v10, v5, v8

    .line 41
    const-string v11, "pon_uncleared"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    const/16 v12, 0xa

    if-eqz v11, :cond_4e

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v12

    invoke-virtual {v10, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 42
    :cond_4e
    const-string v11, "((rescueparty|rescuehardy)_by_)?(bootchecker|coldchecker)(_r[0-9]{1,2})?"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_59

    .line 43
    const-string v0, "bootchecker"

    return-object v0

    .line 44
    :cond_59
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    const-string v13, "kernel_panic"

    const-string v14, "rescueparty"

    const-string v15, "watchdog"

    const-string v2, "user"

    const-string v7, "battery"

    const-string v12, "update"

    const-string v0, "thermal"

    sparse-switch v11, :sswitch_data_1d6

    :cond_6e
    goto/16 :goto_1ac

    :sswitch_70
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x3

    goto/16 :goto_1ad

    :sswitch_79
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x0

    goto/16 :goto_1ad

    :sswitch_82
    const-string v11, "hw_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xa

    goto/16 :goto_1ad

    :sswitch_8e
    const-string v11, "watchdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x7

    goto/16 :goto_1ad

    :sswitch_99
    const-string v11, "userrequested"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1b

    goto/16 :goto_1ad

    :sswitch_a5
    const-string v11, "wdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xb

    goto/16 :goto_1ad

    :sswitch_b1
    const-string v11, "kernel_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x9

    goto/16 :goto_1ad

    :sswitch_bd
    const-string v11, "low_battery"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x16

    goto/16 :goto_1ad

    :sswitch_c9
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x6

    goto/16 :goto_1ad

    :sswitch_d2
    const-string v11, "rescueparty_warm_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x1

    goto/16 :goto_1ad

    :sswitch_dd
    const-string v11, "wpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xd

    goto/16 :goto_1ad

    :sswitch_e9
    const-string v11, "wdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x5

    goto/16 :goto_1ad

    :sswitch_f4
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1c

    goto/16 :goto_1ad

    :sswitch_fe
    const-string v11, "tpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x14

    goto/16 :goto_1ad

    :sswitch_10a
    const-string v11, "spon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xe

    goto/16 :goto_1ad

    :sswitch_116
    const-string v11, "ppon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x10

    goto/16 :goto_1ad

    :sswitch_122
    const-string v11, "mpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xf

    goto/16 :goto_1ad

    :sswitch_12e
    const-string v11, "kpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x4

    goto/16 :goto_1ad

    :sswitch_139
    const-string v11, "dpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xc

    goto/16 :goto_1ad

    :sswitch_145
    const-string v11, "cpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x11

    goto :goto_1ad

    :sswitch_150
    const-string v11, "ota"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x17

    goto :goto_1ad

    :sswitch_15b
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x15

    goto :goto_1ad

    :sswitch_164
    const-string v11, "ota_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x19

    goto :goto_1ad

    :sswitch_16f
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x18

    goto :goto_1ad

    :sswitch_178
    const-string v11, "thermal_shutdown"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x13

    goto :goto_1ad

    :sswitch_183
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x12

    goto :goto_1ad

    :sswitch_18c
    const-string v11, "rescueparty_hard_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x2

    goto :goto_1ad

    :sswitch_196
    const-string v11, "watchdog_reset"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x8

    goto :goto_1ad

    :sswitch_1a1
    const-string v11, "system_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1a

    goto :goto_1ad

    :goto_1ac
    const/4 v10, -0x1

    :goto_1ad
    packed-switch v10, :pswitch_data_24c

    goto :goto_1be

    .line 56
    :pswitch_1b1
    move-object v9, v2

    goto :goto_1be

    .line 55
    :pswitch_1b3
    move-object v9, v12

    goto :goto_1be

    .line 54
    :pswitch_1b5
    move-object v9, v7

    goto :goto_1be

    .line 53
    :pswitch_1b7
    return-object v0

    .line 52
    :pswitch_1b8
    const-string v0, "hardware_reset"

    return-object v0

    .line 49
    :pswitch_1bb
    return-object v15

    .line 47
    :pswitch_1bc
    return-object v13

    .line 46
    :pswitch_1bd
    return-object v14

    .line 40
    :goto_1be
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    const/16 v7, 0xc

    goto/16 :goto_37

    .line 59
    :cond_1c7
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ce

    return-object v9

    .line 36
    :cond_1ce
    :goto_1ce
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    goto/16 :goto_5

    .line 61
    :cond_1d5
    return-object v4

    :sswitch_data_1d6
    .sparse-switch
        -0x7ad93f27 -> :sswitch_1a1
        -0x6ce9a363 -> :sswitch_196
        -0x53e75793 -> :sswitch_18c
        -0x50706869 -> :sswitch_183
        -0x3a56c602 -> :sswitch_178
        -0x31ffc737 -> :sswitch_16f
        -0x196370b4 -> :sswitch_164
        -0x13be51f3 -> :sswitch_15b
        0x1af1c -> :sswitch_150
        0x2eb30c -> :sswitch_145
        0x2f276b -> :sswitch_139
        0x325604 -> :sswitch_12e
        0x333ec2 -> :sswitch_122
        0x349bdf -> :sswitch_116
        0x35f8fc -> :sswitch_10a
        0x366d5b -> :sswitch_fe
        0x36ebcb -> :sswitch_f4
        0x379d65 -> :sswitch_e9
        0x37ca78 -> :sswitch_dd
        0xc69b593 -> :sswitch_d2
        0x207e5a0d -> :sswitch_c9
        0x20f46422 -> :sswitch_bd
        0x22fdb3cf -> :sswitch_b1
        0x24c4d792 -> :sswitch_a5
        0x26fac003 -> :sswitch_99
        0x2e01c3ea -> :sswitch_8e
        0x30efbf3d -> :sswitch_82
        0x558e1933 -> :sswitch_79
        0x6902d7f5 -> :sswitch_70
    .end sparse-switch

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_1bd
        :pswitch_1bd
        :pswitch_1bd
        :pswitch_1bc
        :pswitch_1bc
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b7
        :pswitch_1b7
        :pswitch_1b7
        :pswitch_1b5
        :pswitch_1b5
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b1
        :pswitch_1b1
    .end packed-switch
.end method

.method static release(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 30
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RELEASE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const-string p0, "unknown"

    :goto_f
    return-object p0
.end method

.method static scan(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 103
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->scan(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static scan(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .line 156
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 158
    const-string v1, "boot_status: !@ infinite reset happened"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 159
    const-string v1, "restarting system with command \'rescueparty_by_bootchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 160
    const-string v1, "restarting system with command \'rescuehardy_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 161
    const-string v1, "restarting system with command \'rescueparty_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_2b
    const-string v1, ",bootchecker"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    :cond_30
    const-string v1, "restarting system with command \'rescueparty warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 163
    const-string v1, "rescueparty: !@ attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 164
    const-string v1, "restarting system with command \'rescueparty_warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 165
    const-string v1, "rescueparty: attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_55

    :cond_50
    const-string v1, ",rescueparty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    :cond_55
    const-string v1, "kernel panic - not syncing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    const-string v1, ",kernel_panic"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :cond_62
    const-string v1, "watchdog: *** watchdog killing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    const-string v1, "watchdog bite"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    .line 168
    const-string v1, "watchdog: bug: soft lockup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7f

    :cond_7a
    const-string v1, ",watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    :cond_7f
    const-string v1, "fatal exception:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8f

    const-string v1, "fatal signal "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_94

    :cond_8f
    const-string v1, ",crash"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :cond_94
    const-string v1, "activitymanager: anr in "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a4

    const-string v1, "am_anr:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a9

    :cond_a4
    const-string v1, ",anr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_a9
    const-string v1, "shutdown,thermal"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b6

    const-string v1, ",thermal"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    :cond_b6
    const-string v1, "shutdown,battery"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c3

    const-string v1, ",battery"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    :cond_c3
    if-eqz p1, :cond_d6

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->END_SUSPEND:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_d6

    const-string p1, ",suspend_unpaired"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_d6
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 177
    :cond_dc
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_f5

    .line 178
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x7d0

    if-le v1, v2, :cond_dc

    .line 179
    const-string p1, ",display_timeout"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    nop

    .line 183
    :cond_f5
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_106

    const-string p0, ",input_timeout"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    :cond_106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_10f

    const-string p0, "no_signature"

    goto :goto_114

    :cond_10f
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_114
    return-object p0
.end method

.method static unexpected(Ljava/lang/String;)Z
    .registers 2

    .line 72
    const-string v0, "bootchecker"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "rescueparty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 73
    const-string v0, "watchdog"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "kernel_panic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 74
    const-string v0, "thermal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "battery"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 75
    const-string v0, "hardware_reset"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p0, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    .line 72
    :goto_3c
    return p0
.end method

.method static wlan(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    const v0, 0x200001

    new-array v1, v0, [B

    .line 128
    const/4 v2, 0x0

    move v3, v2

    .line 129
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 130
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 131
    if-gez v4, :cond_12

    goto :goto_1e

    .line 132
    :cond_12
    if-eqz v4, :cond_16

    .line 133
    add-int/2addr v3, v4

    .line 134
    goto :goto_7

    .line 132
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 135
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 136
    :cond_23
    new-instance p0, Ljava/lang/String;

    const/high16 v4, 0x200000

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 137
    if-ge v3, v0, :cond_37

    goto :goto_4a

    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",truncated"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4a
    return-object p0
.end method

.method static wlan(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 141
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 142
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 143
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WLAN:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_40

    aget-object v5, v1, v4

    .line 144
    move v6, v3

    move v7, v6

    .line 145
    :goto_16
    const/4 v8, 0x1

    aget-object v9, v5, v8

    invoke-virtual {p0, v9, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    if-ltz v6, :cond_2d

    const/16 v9, 0x270f

    if-ge v7, v9, :cond_2d

    add-int/lit8 v7, v7, 0x1

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v6, v8

    goto :goto_16

    .line 146
    :cond_2d
    if-lez v7, :cond_3d

    aget-object v5, v5, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v5, v6, v7}, Ljava/util/LinkedHashMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 143
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 148
    :cond_40
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_49

    const-string p0, "no_signature"

    return-object p0

    .line 149
    :cond_49
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 150
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 151
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_6b

    const-string v2, ""

    goto :goto_6d

    :cond_6b
    const-string v2, ","

    :goto_6d
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_56

    .line 152
    :cond_89
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
