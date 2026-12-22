.class final Lcom/samsung/android/settings/extended/ui/K4Radio;
.super Ljava/lang/Object;
.source "K4Radio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Radio$Read;
    }
.end annotation


# static fields
.field private static final CAUSE:Ljava/util/regex/Pattern;

.field private static final DOWN:Ljava/util/regex/Pattern;

.field private static final ERRNO:Ljava/util/regex/Pattern;

.field private static final ERROR:Ljava/util/regex/Pattern;

.field private static final LINE:Ljava/util/regex/Pattern;

.field private static final MAX_CHARS:J = 0x1000000L

.field static final MAX_EVENTS:I = 0x12c

.field private static final MODEM:[[Ljava/lang/String;

.field private static final RECOVERY:[[Ljava/lang/String;

.field private static final REQUESTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final RIL:Ljava/util/regex/Pattern;

.field private static final SLOT:Ljava/util/regex/Pattern;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 30
    const-string v0, "\\s*([0-9]{9,11})[.]([0-9]{3})[0-9]*\\s+(?:\\S+\\s+)?[0-9]+\\s+[0-9]+\\s+[VDIWEF]\\s+[^:]{0,60}?\\s*: (.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->LINE:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "\\[(?:[0-9]{1,6}|UNSL)\\]([<>]) ([A-Z][A-Z0-9_]{2,60})\\b(.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RIL:Ljava/util/regex/Pattern;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    const-string v19, "UNSOL_RESPONSE_IMS_NETWORK_STATE_CHANGED"

    const-string v20, "UNSOL_SRVCC_STATE_NOTIFY"

    const-string v1, "SETUP_DATA_CALL"

    const-string v2, "DEACTIVATE_DATA_CALL"

    const-string v3, "RADIO_POWER"

    const-string v4, "ALLOW_DATA"

    const-string v5, "SET_ALLOWED_NETWORK_TYPES_BITMAP"

    const-string v6, "SET_PREFERRED_NETWORK_TYPE"

    const-string v7, "ENABLE_NR_DUAL_CONNECTIVITY"

    const-string v8, "SCREEN_STATE"

    const-string v9, "SEND_DEVICE_STATE"

    const-string v10, "SET_PREFERRED_DATA_MODEM"

    const-string v11, "SET_DATA_THROTTLING"

    const-string v12, "NV_RESET_CONFIG"

    const-string v13, "START_HANDOVER"

    const-string v14, "UNSOL_RESPONSE_RADIO_STATE_CHANGED"

    const-string v15, "UNSOL_RIL_CONNECTED"

    const-string v16, "UNSOL_DATA_CALL_LIST_CHANGED"

    const-string v17, "UNSOL_MODEM_RESTART"

    const-string v18, "UNSOL_RESTRICTED_STATE_CHANGED"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->REQUESTS:Ljava/util/Set;

    .line 40
    const-string v0, "\\[(?:PHONE|SUB)([01])\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT:Ljava/util/regex/Pattern;

    .line 41
    const-string v0, "\\berror:? \\S*CommandException: ([A-Z][A-Z_]{2,40})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERROR:Ljava/util/regex/Pattern;

    .line 42
    const-string v0, "\\bcause=(-?[0-9]{1,6})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAUSE:Ljava/util/regex/Pattern;

    .line 43
    const-string v0, "\\b(?:onTearDown: reason|tearDownReason)=([A-Z][A-Z_]{2,60})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DOWN:Ljava/util/regex/Pattern;

    .line 46
    const-string v0, "ioctl(RESET) error("

    const-string v1, "cp_reset_refused"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "Could not connect to qmi driver"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "MSM IPC not supported"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "ioctl(MDM-CRASH) error("

    const-string v1, "cp_crash_refused"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "CP Force Reset("

    const-string v1, "cp_reset_sent"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "by Disconnect timeout"

    const-string v1, "cp_reset_by_timeout"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "by CP Request"

    const-string v1, "cp_reset_by_modem"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "RESET by MNR"

    const-string v1, "cp_reset_by_network"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "CRASH by MNR"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "by request full"

    const-string v1, "cp_reset_by_queue"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "by big IPC"

    const-string v1, "cp_reset_by_ipc"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "by Big IPC"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "by SVN UPDATE"

    const-string v1, "cp_reset_by_update"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "Force CP RESET"

    const-string v1, "cp_reset_by_user"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "Force CP Crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "MODEM_SILENT_RESET"

    const-string v1, "modem_silent_reset"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "MODEM_STATE_CRASH_"

    const-string v1, "modem_crash"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "Error in Modem SSR state"

    const-string v1, "modem_restart_error"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    filled-new-array/range {v2 .. v19}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->MODEM:[[Ljava/lang/String;

    .line 57
    const-string v0, "\\berrno,? ?=? ?([0-9a-f]{1,8})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERRNO:Ljava/util/regex/Pattern;

    .line 59
    const-string v0, "modem reset"

    const-string v1, "modem_reset"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "restarting radio"

    const-string v2, "radio_restart"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "cleanup all"

    const-string v3, "data_cleanup"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "get data call list"

    const-string v4, "call_list"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RECOVERY:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V
    .registers 4

    .line 131
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    return-void
.end method

.method static event(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 109
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RIL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_83

    .line 111
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->REQUESTS:Ljava/util/Set;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    return-object v3

    .line 112
    :cond_1c
    const/4 p0, 0x3

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 113
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ril_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 114
    const-string v4, " dir="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ">"

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    const-string v2, "sent"

    goto :goto_4d

    :cond_4b
    const-string v2, "got"

    :goto_4d
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 115
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    const-string v4, " slot="

    invoke-static {v2, v4, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 116
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERROR:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    const-string v4, " error="

    invoke-static {v2, v4, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 117
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SETUP_DATA_CALL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAUSE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " cause="

    invoke-static {v2, v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 118
    :cond_7e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :cond_83
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DOWN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_a7

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_teardown reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :cond_a7
    const-string v0, "doRecovery()"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 123
    if-ltz v0, :cond_cf

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Radio;->RECOVERY:[[Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "other"

    invoke-static {v1, p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_recovery step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 124
    :cond_cf
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->MODEM:[[Ljava/lang/String;

    invoke-static {v0, p0, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio;->pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    if-nez v0, :cond_d8

    return-object v3

    .line 126
    :cond_d8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 127
    const-string v2, "_refused"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f0

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERRNO:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " errno="

    invoke-static {v1, v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 128
    :cond_f0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static generation(I)Ljava/lang/String;
    .registers 1

    .line 192
    packed-switch p0, :pswitch_data_18

    .line 199
    const-string p0, "unknown"

    return-object p0

    .line 198
    :pswitch_6
    const-string p0, "5g"

    return-object p0

    .line 197
    :pswitch_9
    const-string p0, "wifi"

    return-object p0

    .line 196
    :pswitch_c
    const-string p0, "4g"

    return-object p0

    .line 195
    :pswitch_f
    const-string p0, "3g"

    return-object p0

    .line 194
    :pswitch_12
    const-string p0, "2g"

    return-object p0

    .line 193
    :pswitch_15
    const-string p0, "none"

    return-object p0

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_15
        :pswitch_12
        :pswitch_12
        :pswitch_f
        :pswitch_12
        :pswitch_f
        :pswitch_f
        :pswitch_12
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_f
        :pswitch_f
        :pswitch_12
        :pswitch_f
        :pswitch_9
        :pswitch_c
        :pswitch_6
    .end packed-switch
.end method

.method static generations(J)Ljava/lang/String;
    .registers 11

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 205
    const-string v1, "4g"

    const-string v2, "5g"

    const-string v3, "2g"

    const-string v4, "3g"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_12
    const/4 v3, 0x4

    if-ge v2, v3, :cond_4c

    aget-object v3, v1, v2

    .line 206
    const/4 v4, 0x1

    :goto_18
    const/16 v5, 0x14

    if-gt v4, v5, :cond_49

    .line 207
    add-int/lit8 v5, v4, -0x1

    const-wide/16 v6, 0x1

    shl-long v5, v6, v5

    and-long/2addr v5, p0

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_46

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generation(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-nez v4, :cond_3c

    const-string v4, ""

    goto :goto_3e

    :cond_3c
    const-string v4, ","

    :goto_3e
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_49

    .line 206
    :cond_46
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 205
    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 208
    :cond_4c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_55

    const-string p0, "none"

    goto :goto_59

    :cond_55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_59
    return-object p0
.end method

.method static synthetic lambda$parse$0(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 103
    const-string v0, "count_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic lambda$snapshot$0(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 148
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "mobile_data_always_on"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->onOff(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$1()Ljava/lang/String;
    .registers 2

    .line 150
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 151
    if-eqz v0, :cond_11

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_11

    :cond_e
    const-string v0, "none"

    goto :goto_15

    :cond_11
    :goto_11
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_15
    return-object v0
.end method

.method static synthetic lambda$snapshot$2(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 2

    .line 167
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->isDataEnabledForReason(I)Z

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->onOff(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$3(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 2

    .line 172
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->getAllowedNetworkTypesForReason(I)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generations(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$4(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    .line 174
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generation(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$5(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    .line 175
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getVoiceNetworkType()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generation(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$6(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2

    .line 177
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDataState()I

    move-result p0

    .line 178
    if-nez p0, :cond_9

    const-string p0, "disconnected"

    goto :goto_1d

    :cond_9
    const/4 v0, 0x1

    if-ne p0, v0, :cond_f

    const-string p0, "connecting"

    goto :goto_1d

    :cond_f
    const/4 v0, 0x2

    if-ne p0, v0, :cond_15

    const-string p0, "connected"

    goto :goto_1d

    .line 179
    :cond_15
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1b

    const-string p0, "suspended"

    goto :goto_1d

    :cond_1b
    const-string p0, "other"

    .line 178
    :goto_1d
    return-object p0
.end method

.method static synthetic lambda$snapshot$7(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 5

    .line 183
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    const-string v1, "isImsRegistered"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->onOff(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_1b} :catch_1c

    return-object p0

    .line 184
    :catch_1c
    move-exception p0

    const-string p0, "unknown"

    return-object p0
.end method

.method private static log(Ljava/lang/StringBuilder;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 75
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v7, "-v"

    const-string v8, "epoch"

    const-string v3, "/system/bin/logcat"

    const-string v4, "-b"

    const-string v5, "radio"

    const-string v6, "-d"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 76
    :try_start_27
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_50

    .line 77
    :try_start_37
    invoke-static {v3, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->parse(Ljava/io/BufferedReader;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_45

    .line 78
    :try_start_3e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_50

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 79
    return-void

    .line 76
    :catchall_45
    move-exception v0

    move-object p0, v0

    :try_start_47
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception v0

    :try_start_4c
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4f
    throw p0
    :try_end_50
    .catchall {:try_start_4c .. :try_end_50} :catchall_50

    .line 78
    :catchall_50
    move-exception v0

    move-object p0, v0

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    throw p0
.end method

.method private static onOff(Z)Ljava/lang/String;
    .registers 1

    .line 189
    if-eqz p0, :cond_5

    const-string p0, "on"

    goto :goto_7

    :cond_5
    const-string p0, "off"

    :goto_7
    return-object p0
.end method

.method static parse(Ljava/io/BufferedReader;J)Ljava/lang/String;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 84
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 85
    nop

    .line 86
    const-wide/16 v2, -0x1

    const-wide/16 v4, 0x0

    move-wide v7, v2

    move-wide v9, v4

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 87
    :goto_13
    invoke-virtual/range {p0 .. p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v13

    const-string v14, "\n"

    if-eqz v13, :cond_b3

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    move-wide/from16 v17, v7

    const/16 v16, 0x0

    int-to-long v6, v15

    add-long/2addr v9, v6

    const-wide/32 v6, 0x1000000

    cmp-long v6, v9, v6

    if-gtz v6, :cond_b5

    .line 88
    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Radio;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 89
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-nez v7, :cond_3b

    move-wide/from16 v7, v17

    goto :goto_13

    .line 90
    :cond_3b
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17

    const-wide/16 v19, 0x3e8

    mul-long v17, v17, v19

    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    move v15, v7

    int-to-long v7, v13

    add-long v17, v17, v7

    sub-long v7, v17, p1

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 91
    add-int/lit8 v11, v11, 0x1

    .line 92
    cmp-long v13, v2, v4

    if-gez v13, :cond_62

    move-wide v2, v7

    .line 93
    :cond_62
    nop

    .line 94
    const/4 v13, 0x3

    invoke-virtual {v6, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/samsung/android/settings/extended/ui/K4Radio;->event(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 95
    if-nez v6, :cond_6f

    goto :goto_13

    .line 96
    :cond_6f
    const-string v13, " "

    const/4 v4, 0x2

    invoke-virtual {v6, v13, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v13, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda0;

    invoke-direct {v13}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v4, v5, v13}, Ljava/util/TreeMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 97
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v4

    const/16 v5, 0x12c

    if-ne v4, v5, :cond_91

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    add-int/lit8 v12, v12, 0x1

    .line 98
    :cond_91
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 99
    const-wide/16 v4, 0x0

    goto/16 :goto_13

    .line 87
    :cond_b3
    move-wide/from16 v17, v7

    .line 100
    :cond_b5
    if-nez v11, :cond_ba

    const-string v0, "radio_log=unavailable\n"

    return-object v0

    .line 101
    :cond_ba
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "radio_log=received\nradio_lines="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\nradio_first_ms="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nradio_last_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v7, v17

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nradio_events_omitted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 103
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda1;

    invoke-direct {v2, v4}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda1;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2}, Ljava/util/TreeMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 104
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_102
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_112

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_102

    .line 105
    :cond_112
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 134
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_16

    aget-object v3, p0, v2

    aget-object v4, v3, v1

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_13

    const/4 p0, 0x1

    aget-object p0, v3, p0

    return-object p0

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 135
    :cond_16
    return-object p2
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V
    .registers 3

    .line 141
    :try_start_0
    invoke-interface {p2}, Lcom/samsung/android/settings/extended/ui/K4Radio$Read;->get()Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    .line 142
    goto :goto_8

    :catch_5
    move-exception p2

    const-string p2, "unknown"

    .line 143
    :goto_8
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 144
    return-void
.end method

.method private static snapshot(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 13

    .line 148
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;)V

    const-string v1, "data_always_on"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 149
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "data_slot"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 153
    const/4 v0, 0x0

    move v1, v0

    :goto_16
    const/4 v2, 0x2

    if-ge v1, v2, :cond_148

    .line 154
    nop

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slot"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 158
    :try_start_33
    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 159
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    if-ge v1, v4, :cond_46

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v4

    goto :goto_47

    :cond_46
    const/4 v4, -0x1

    .line 160
    :goto_47
    if-ltz v4, :cond_130

    const v5, 0x7fffffff

    if-ne v4, v5, :cond_50

    goto/16 :goto_130

    .line 161
    :cond_50
    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3
    :try_end_54
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_54} :catch_13a
    .catch Ljava/lang/LinkageError; {:try_start_33 .. :try_end_54} :catch_13a

    .line 162
    nop

    .line 163
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "sim=active\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    const-string v4, "policy"

    const-string v5, "thermal"

    const-string v6, "user"

    const-string v7, "carrier"

    filled-new-array {v6, v4, v7, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 165
    move v5, v0

    :goto_6b
    const/4 v8, 0x4

    if-ge v5, v8, :cond_93

    .line 166
    nop

    .line 167
    aget-object v8, v4, v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "data_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda4;

    invoke-direct {v9, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda4;-><init>(Landroid/telephony/TelephonyManager;I)V

    invoke-static {p1, v8, v9}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 165
    add-int/lit8 v5, v5, 0x1

    goto :goto_6b

    .line 169
    :cond_93
    const-string v4, "power"

    const-string v5, "2g_switch"

    filled-new-array {v6, v4, v7, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 170
    move v5, v0

    :goto_9c
    if-ge v5, v8, :cond_c3

    .line 171
    nop

    .line 172
    aget-object v6, v4, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "allowed_"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda5;

    invoke-direct {v7, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda5;-><init>(Landroid/telephony/TelephonyManager;I)V

    invoke-static {p1, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 170
    add-int/lit8 v5, v5, 0x1

    goto :goto_9c

    .line 174
    :cond_c3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "data_radio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda6;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda6;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 175
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "voice_radio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda7;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda7;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 176
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "data_state"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda8;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda8;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "ims"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda9;

    invoke-direct {v4, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda9;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v2, v4}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    goto :goto_144

    .line 160
    :cond_130
    :goto_130
    :try_start_130
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "sim=absent\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_139
    .catch Ljava/lang/RuntimeException; {:try_start_130 .. :try_end_139} :catch_13a
    .catch Ljava/lang/LinkageError; {:try_start_130 .. :try_end_139} :catch_13a

    goto :goto_144

    .line 162
    :catch_13a
    move-exception v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "sim=unknown\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :goto_144
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_16

    .line 187
    :cond_148
    return-void
.end method

.method static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 67
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->snapshot(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 68
    :try_start_8
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->log(Ljava/lang/StringBuilder;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_b} :catch_c

    .line 69
    goto :goto_12

    :catch_c
    move-exception p0

    const-string p0, "radio_log=unavailable\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    :goto_12
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
