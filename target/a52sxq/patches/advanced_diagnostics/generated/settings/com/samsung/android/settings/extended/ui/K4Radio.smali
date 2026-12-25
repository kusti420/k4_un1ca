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
.field private static final CALL_END:Ljava/util/regex/Pattern;

.field private static final CAPABILITIES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CARD_ERROR:Ljava/util/regex/Pattern;

.field private static final CARD_STATE:Ljava/util/regex/Pattern;

.field private static final CAUSE:Ljava/util/regex/Pattern;

.field private static final DATA_DOWN:Ljava/util/regex/Pattern;

.field private static final DOWN:Ljava/util/regex/Pattern;

.field private static final ERRNO:Ljava/util/regex/Pattern;

.field private static final ERROR:Ljava/util/regex/Pattern;

.field private static final LINE:Ljava/util/regex/Pattern;

.field private static final MAX_CHARS:J = 0x1000000L

.field static final MAX_EVENTS:I = 0x12c

.field private static final MAX_MOMENT:I = 0x28

.field private static final MODEM:[[Ljava/lang/String;

.field private static final MOMENT:Ljava/util/regex/Pattern;

.field private static final NETWORK:Ljava/util/regex/Pattern;

.field private static final NETWORK_KIND:Ljava/util/regex/Pattern;

.field private static final NETWORK_STATE:Ljava/util/regex/Pattern;

.field private static final PHONE:[[Ljava/lang/String;

.field private static final POLICY:[[Ljava/lang/String;

.field private static final POWER_OFF:Ljava/util/regex/Pattern;

.field private static final POWER_SLOT:Ljava/util/regex/Pattern;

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

.field private static final SLOT_COUNT:Ljava/util/regex/Pattern;

.field private static final STATE:Ljava/util/regex/Pattern;

.field private static final TAGGED:Ljava/util/regex/Pattern;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"

.field static momentCommand:[Ljava/lang/String;

.field static momentMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 23

    .line 36
    const-string v0, "\\s*([0-9]{9,11})[.]([0-9]{3})[0-9]*\\s+(?:\\S+\\s+)?[0-9]+\\s+[0-9]+\\s+[VDIWEF]\\s+[^:]{0,60}?\\s*: (.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->LINE:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "\\[(?:[0-9]{1,6}|UNSL)\\]([<>]) ([A-Z][A-Z0-9_]{2,60})\\b(.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RIL:Ljava/util/regex/Pattern;

    .line 39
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

    .line 46
    const-string v0, "\\[(?:PHONE|SUB)([01])\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT:Ljava/util/regex/Pattern;

    .line 47
    const-string v0, "\\berror:? \\S*CommandException: ([A-Z][A-Z_]{2,40})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERROR:Ljava/util/regex/Pattern;

    .line 48
    const-string v0, "\\bcause=(-?[0-9]{1,6})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAUSE:Ljava/util/regex/Pattern;

    .line 49
    const-string v0, "\\b(?:onTearDown: reason|tearDownReason)=([A-Z][A-Z_]{2,60})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DOWN:Ljava/util/regex/Pattern;

    .line 52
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

    const-string v0, "CP reset was already called"

    const-string v1, "cp_reset_blocked"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "<EVENT_CARD_SWAPED>"

    const-string v1, "card_swap"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "getSimCount(): can not open the file"

    const-string v1, "sim_count_unreadable"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    filled-new-array/range {v2 .. v22}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->MODEM:[[Ljava/lang/String;

    .line 65
    const-string v0, "^Data call end reason\\(([0-9]{1,6})/([0-9]{1,6})\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CALL_END:Ljava/util/regex/Pattern;

    .line 66
    const-string v0, "^onDataNetworkDisconnected: .*, cause=([A-Z_]{2,40})\\(0x[0-9a-fA-F]{1,8}\\)\\([0-9]{1,10}\\), tearDownReason=([A-Z_]{2,40})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DATA_DOWN:Ljava/util/regex/Pattern;

    .line 69
    const-string v0, "^SIM CARD ERROR cause : ([0-9]{1,6})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CARD_ERROR:Ljava/util/regex/Pattern;

    .line 70
    const-string v0, "^\\[[0-9]{1,6}\\]< GET_SIM_STATUS\\b.*?\\bCARDSTATE_(PRESENT|ABSENT|ERROR)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CARD_STATE:Ljava/util/regex/Pattern;

    .line 72
    const-string v0, "setRadioPower(?:ForReason - power:| power) false\\b.*?\\breason:? ([0-9]{1,6})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->POWER_OFF:Ljava/util/regex/Pattern;

    .line 74
    const-string v0, "^\\[([01])\\] "

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->POWER_SLOT:Ljava/util/regex/Pattern;

    .line 75
    const-string v0, "radioStateChanged: (ON|OFF|UNAVAILABLE)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->STATE:Ljava/util/regex/Pattern;

    .line 77
    const-string v0, "\\s*([0-9]{9,11})[.]([0-9]{3})[0-9]*\\s+(?:\\S+\\s+)??([0-9]{1,7})\\s+[0-9]+\\s+[VDIWEF]\\s+([^:]{0,60}?)\\s*: (.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->TAGGED:Ljava/util/regex/Pattern;

    .line 79
    const-string v0, "setSimConfig\\(\\) slot count : ([0-9])\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT_COUNT:Ljava/util/regex/Pattern;

    .line 81
    const-string v0, "\\berrno,? ?=? ?([0-9a-f]{1,8})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERRNO:Ljava/util/regex/Pattern;

    .line 83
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

    .line 112
    const-string v0, "^NetworkAgentInfo\\{network\\{([0-9]{1,6})\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK:Ljava/util/regex/Pattern;

    .line 113
    const-string v0, " ni\\{[A-Z_]{2,16}(?:\\[[A-Za-z0-9_+ -]{0,20}\\])? ([A-Z_]{2,16})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK_STATE:Ljava/util/regex/Pattern;

    .line 115
    const-string v0, "Transports: ([A-Z_|]{1,60}) Capabilities: ([A-Z0-9_&]{0,900})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK_KIND:Ljava/util/regex/Pattern;

    .line 117
    const-string v8, "CAPTIVE_PORTAL"

    const-string v9, "PARTIAL_CONNECTIVITY"

    const-string v1, "INTERNET"

    const-string v2, "IMS"

    const-string v3, "NOT_METERED"

    const-string v4, "NOT_RESTRICTED"

    const-string v5, "NOT_SUSPENDED"

    const-string v6, "NOT_VPN"

    const-string v7, "VALIDATED"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAPABILITIES:Ljava/util/List;

    .line 119
    const-string v0, "voice_reg"

    const-string v1, "mVoiceRegState=([0-9])"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "data_reg"

    const-string v1, "mDataRegState=([0-9])"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "manual_network"

    const-string v1, "isManualNetworkSelection=(true|false)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "data_tech"

    const-string v1, "getRilDataRadioTechnology=[0-9]{1,3}\\(([A-Za-z0-9_]{1,16})\\)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "nr_state"

    const-string v1, "nrState=([A-Z_]{1,20})"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "reject_cause"

    const-string v1, "rejectCause=([1-9][0-9]{0,2})\\b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "data_activation"

    const-string v1, "^mDataActivationState= ?([0-9])"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "data_user"

    const-string v1, "^mUserMobileDataState= ?(true|false)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "data_state"

    const-string v1, "^mDataConnectionState=([0-9]{1,2})"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "display"

    const-string v1, "^mTelephonyDisplayInfo=.*?[{ ]network=([A-Za-z0-9_]{1,16})"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "display_override"

    const-string v1, "^mTelephonyDisplayInfo=.*?overrideNetwork=([A-Za-z0-9_]{1,24})"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "roaming"

    const-string v1, "^mTelephonyDisplayInfo=.*?isRoaming=(true|false)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "data_enabled"

    const-string v1, "^mIsDataEnabled=(true|false)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    filled-new-array/range {v2 .. v14}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->PHONE:[[Ljava/lang/String;

    .line 131
    const-string v0, "restrict_background"

    const-string v1, "Restrict background"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "restrict_power"

    const-string v2, "Restrict power"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_idle"

    const-string v3, "Device idle"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "restricted_networking"

    const-string v4, "Restricted networking mode"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "low_power_standby"

    const-string v5, "Low Power Standby mode"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->POLICY:[[Ljava/lang/String;

    .line 218
    const-string v5, "-v"

    const-string v6, "epoch"

    const-string v1, "/system/bin/logcat"

    const-string v2, "-b"

    const-string v3, "radio"

    const-string v4, "-d"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->momentCommand:[Ljava/lang/String;

    .line 219
    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->momentMillis:J

    .line 307
    const-string v0, "(sim_card_error|sim_card_state|radio_power_off|ril_unsol_response_radio_state_changed|ril_unsol_modem_restart|cp_[a-z_]+|card_swap|sim_count_unreadable|sim_slot_count|modem_[a-z_]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->MOMENT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V
    .registers 4

    .line 390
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

.method private static dump(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 101
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "/system/bin/dumpsys"

    const-string v2, "-t"

    const-string v3, "5"

    filled-new-array {v1, v2, v3, p0}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_18} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_18} :catch_42

    .line 102
    :try_start_18
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_3d

    .line 103
    :try_start_28
    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->net(Ljava/lang/String;Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v2
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_33

    .line 104
    :try_start_2c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_3d

    :try_start_2f
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_32} :catch_42

    .line 103
    return-object v2

    .line 102
    :catchall_33
    move-exception v2

    :try_start_34
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v1

    :try_start_39
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3c
    throw v2
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_3d

    .line 104
    :catchall_3d
    move-exception v1

    :try_start_3e
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    throw v1
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_42} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_42} :catch_42

    .line 105
    :catch_42
    move-exception v0

    .line 106
    const/16 v0, 0x2e

    const/16 v1, 0x5f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "net_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "=unavailable\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static event(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 310
    const-string v0, ""

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->event(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static event(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 341
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CALL_END:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 342
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const-string v2, "RILD2"

    const-string v3, "RILD"

    const-string v4, " reason="

    const-string v5, " slot=1"

    const-string v6, " slot=0"

    const-string v7, " cause="

    const-string v8, ""

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v1, :cond_58

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    move-object v5, v6

    goto :goto_2c

    :cond_24
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object v5, v8

    .line 343
    :goto_2c
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_call_end"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 342
    return-object p0

    .line 344
    :cond_58
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DATA_DOWN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 345
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_a4

    const-string p1, "DNC-0"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6e

    move-object v5, v6

    goto :goto_78

    :cond_6e
    const-string p1, "DNC-1"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_77

    goto :goto_78

    :cond_77
    move-object v5, v8

    .line 346
    :goto_78
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data_down"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 345
    return-object p0

    .line 347
    :cond_a4
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CARD_ERROR:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 348
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_e0

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b8

    move-object v5, v6

    goto :goto_c0

    :cond_b8
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_bf

    goto :goto_c0

    :cond_bf
    move-object v5, v8

    .line 349
    :goto_c0
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sim_card_error"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 348
    return-object p0

    .line 350
    :cond_e0
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->CARD_STATE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 351
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const-string v2, " state="

    const-string v3, " slot="

    if-eqz v1, :cond_137

    .line 352
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 353
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_111

    invoke-virtual {p0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 354
    :cond_111
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sim_card_state"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 353
    return-object p0

    .line 356
    :cond_137
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->POWER_OFF:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 357
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v5, 0x0

    if-eqz v1, :cond_19e

    .line 358
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Radio;->POWER_SLOT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 359
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_155

    invoke-virtual {p1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_16a

    :cond_155
    const-string p1, "SST-0"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_160

    const-string v5, "0"

    goto :goto_16a

    :cond_160
    const-string p1, "SST-1"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16a

    const-string v5, "1"

    .line 360
    :cond_16a
    :goto_16a
    if-nez v5, :cond_16d

    goto :goto_17e

    :cond_16d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_17e
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "radio_power_off"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 362
    :cond_19e
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT_COUNT:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 363
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1c2

    invoke-virtual {p0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sim_slot_count state="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 364
    :cond_1c2
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RIL:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 365
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v0

    if-eqz v0, :cond_267

    .line 366
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4Radio;->REQUESTS:Ljava/util/Set;

    invoke-virtual {p0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1db

    return-object v5

    .line 367
    :cond_1db
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ril_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 369
    const-string v1, " dir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">"

    invoke-virtual {p0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20a

    const-string v1, "sent"

    goto :goto_20c

    :cond_20a
    const-string v1, "got"

    :goto_20c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 370
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Radio;->SLOT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 371
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERROR:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const-string v3, " error="

    invoke-static {v0, v3, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 372
    invoke-virtual {p0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "SETUP_DATA_CALL"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_239

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAUSE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-static {v0, v7, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 373
    :cond_239
    invoke-virtual {p0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "UNSOL_RESPONSE_RADIO_STATE_CHANGED"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_262

    .line 374
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->STATE:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 375
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_262

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_262
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 379
    :cond_267
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->DOWN:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 380
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_28b

    invoke-virtual {p0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "data_teardown reason="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 381
    :cond_28b
    const-string p0, "doRecovery()"

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    .line 382
    if-ltz p0, :cond_2b3

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->RECOVERY:[[Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "other"

    invoke-static {v0, p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "data_recovery step="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 383
    :cond_2b3
    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->MODEM:[[Ljava/lang/String;

    invoke-static {p0, p1, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 384
    if-nez p0, :cond_2bc

    return-object v5

    .line 385
    :cond_2bc
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 386
    const-string v1, "_refused"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2d4

    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Radio;->ERRNO:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, " errno="

    invoke-static {v0, p1, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/regex/Matcher;)V

    .line 387
    :cond_2d4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static generation(I)Ljava/lang/String;
    .registers 1

    .line 467
    packed-switch p0, :pswitch_data_18

    .line 474
    const-string p0, "unknown"

    return-object p0

    .line 473
    :pswitch_6
    const-string p0, "5g"

    return-object p0

    .line 472
    :pswitch_9
    const-string p0, "wifi"

    return-object p0

    .line 471
    :pswitch_c
    const-string p0, "4g"

    return-object p0

    .line 470
    :pswitch_f
    const-string p0, "3g"

    return-object p0

    .line 469
    :pswitch_12
    const-string p0, "2g"

    return-object p0

    .line 468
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

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 480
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

    .line 481
    const/4 v4, 0x1

    :goto_18
    const/16 v5, 0x14

    if-gt v4, v5, :cond_49

    .line 482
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

    .line 481
    :cond_46
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 480
    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 483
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

.method static held(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x2

    if-ge v1, v2, :cond_5c

    .line 328
    :try_start_9
    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 329
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v3

    if-ge v1, v3, :cond_1c

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v3

    goto :goto_1d

    :cond_1c
    const/4 v3, -0x1

    .line 330
    :goto_1d
    if-ltz v3, :cond_59

    const v4, 0x7fffffff

    if-ne v3, v4, :cond_25

    goto :goto_59

    .line 331
    :cond_25
    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Radio;->offReasons(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v2

    .line 332
    if-eqz v2, :cond_58

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_58

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\tradio_held slot="

    .line 333
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " reason="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_56} :catch_57
    .catch Ljava/lang/LinkageError; {:try_start_9 .. :try_end_56} :catch_57

    goto :goto_58

    .line 334
    :catch_57
    move-exception v2

    :cond_58
    :goto_58
    nop

    .line 326
    :cond_59
    :goto_59
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 336
    :cond_5c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$moment$0(Ljava/lang/Process;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 5

    .line 237
    :try_start_0
    sget-wide v0, Lcom/samsung/android/settings/extended/ui/K4Radio;->momentMillis:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_13

    .line 238
    :catch_12
    move-exception p0

    :cond_13
    :goto_13
    nop

    .line 239
    return-void
.end method

.method static synthetic lambda$moment$1(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/Long;)V
    .registers 3

    .line 303
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p2, 0x9

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic lambda$net$0(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 177
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic lambda$parse$0(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 212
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

    .line 407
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

.method static synthetic lambda$snapshot$1(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 408
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "airplane_mode_on"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_e

    const/4 v1, 0x1

    :cond_e
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->onOff(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$10(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 5

    .line 458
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

    .line 459
    :catch_1c
    move-exception p0

    const-string p0, "unknown"

    return-object p0
.end method

.method static synthetic lambda$snapshot$2(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 411
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "cell_on"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 412
    const/4 v0, 0x1

    if-ne p0, v0, :cond_11

    const-string p0, "on"

    goto :goto_1e

    :cond_11
    if-nez p0, :cond_16

    const-string p0, "off"

    goto :goto_1e

    :cond_16
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1c

    const-string p0, "airplane"

    goto :goto_1e

    :cond_1c
    const-string p0, "unknown"

    :goto_1e
    return-object p0
.end method

.method static synthetic lambda$snapshot$3()Ljava/lang/String;
    .registers 2

    .line 415
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 416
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

.method static synthetic lambda$snapshot$4(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 8

    .line 430
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->offReasons(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object p0

    .line 431
    if-nez p0, :cond_9

    const-string p0, "unknown"

    return-object p0

    .line 432
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "none"

    return-object p0

    .line 433
    :cond_12
    const-string v0, "nearby"

    const-string v1, "carrier"

    const-string v2, "user"

    const-string v3, "thermal"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 435
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_29
    if-ge v3, v2, :cond_4c

    aget-char v4, p0, v3

    .line 436
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_36

    const-string v5, ""

    goto :goto_38

    :cond_36
    const-string v5, ","

    :goto_38
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v4, v4, -0x30

    const/4 v6, 0x4

    if-ge v4, v6, :cond_44

    aget-object v4, v0, v4

    goto :goto_46

    :cond_44
    const-string v4, "other"

    :goto_46
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 437
    :cond_4c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$5(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 2

    .line 442
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->isDataEnabledForReason(I)Z

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->onOff(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$6(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 2

    .line 447
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->getAllowedNetworkTypesForReason(I)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generations(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$7(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    .line 449
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generation(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$8(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    .line 450
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getVoiceNetworkType()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->generation(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$snapshot$9(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2

    .line 452
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDataState()I

    move-result p0

    .line 453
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

    .line 454
    :cond_15
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1b

    const-string p0, "suspended"

    goto :goto_1d

    :cond_1b
    const-string p0, "other"

    .line 453
    :goto_1d
    return-object p0
.end method

.method private static log(Ljava/lang/StringBuilder;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 183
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

    .line 184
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

    .line 185
    :try_start_37
    invoke-static {v3, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->parse(Ljava/io/BufferedReader;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_45

    .line 186
    :try_start_3e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_50

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 187
    return-void

    .line 184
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

    .line 186
    :catchall_50
    move-exception v0

    move-object p0, v0

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    throw p0
.end method

.method static moment(J)Ljava/lang/String;
    .registers 17

    .line 224
    const-string v1, "status=unavailable\n"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v3, v2, v7

    .line 226
    :try_start_c
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4Radio;->momentCommand:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 227
    const-wide/16 v5, 0x0

    cmp-long v2, p0, v5

    if-lez v2, :cond_45

    .line 228
    add-long v9, v3, p0

    const-wide/16 v11, 0x3e8

    sub-long/2addr v9, v11

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 229
    const-string v2, "-T"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v9, "%d.%03d"

    div-long v13, v5, v11

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    rem-long/2addr v5, v11

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v10, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v9, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_45
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v10

    .line 234
    new-instance v9, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 235
    new-instance v11, Ljava/lang/Thread;

    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda1;

    invoke-direct {v0, v10, v9}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Process;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const-string v2, "k4radio-limit"

    invoke-direct {v11, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 240
    invoke-virtual {v11}, Ljava/lang/Thread;->start()V
    :try_end_67
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_67} :catch_bd
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_67} :catch_bb
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_67} :catch_bb

    .line 241
    :try_start_67
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {v10}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_77
    .catchall {:try_start_67 .. :try_end_77} :catchall_b3

    .line 242
    move-wide v5, p0

    :try_start_78
    invoke-static/range {v2 .. v9}, Lcom/samsung/android/settings/extended/ui/K4Radio;->moment(Ljava/io/BufferedReader;JJJLjava/util/concurrent/atomic/AtomicBoolean;)Ljava/lang/String;

    move-result-object v0

    .line 244
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_9d

    sget-wide v3, Lcom/samsung/android/settings/extended/ui/K4Radio;->momentMillis:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v10, v3, v4, v5}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-eqz v3, :cond_92

    invoke-virtual {v10}, Ljava/lang/Process;->exitValue()I

    move-result v3
    :try_end_90
    .catchall {:try_start_78 .. :try_end_90} :catchall_a8

    if-eqz v3, :cond_9d

    .line 245
    :cond_92
    nop

    .line 247
    :try_start_93
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_b3

    :try_start_96
    invoke-virtual {v11}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {v10}, Ljava/lang/Process;->destroy()V
    :try_end_9c
    .catch Ljava/lang/InterruptedException; {:try_start_96 .. :try_end_9c} :catch_bd
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_9c} :catch_bb
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_9c} :catch_bb

    .line 245
    return-object v1

    .line 246
    :cond_9d
    nop

    .line 247
    :try_start_9e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_b3

    :try_start_a1
    invoke-virtual {v11}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {v10}, Ljava/lang/Process;->destroy()V
    :try_end_a7
    .catch Ljava/lang/InterruptedException; {:try_start_a1 .. :try_end_a7} :catch_bd
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_a7} :catch_bb
    .catch Ljava/lang/RuntimeException; {:try_start_a1 .. :try_end_a7} :catch_bb

    .line 246
    return-object v0

    .line 241
    :catchall_a8
    move-exception v0

    move-object v3, v0

    :try_start_aa
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_ae

    goto :goto_b2

    :catchall_ae
    move-exception v0

    :try_start_af
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b2
    throw v3
    :try_end_b3
    .catchall {:try_start_af .. :try_end_b3} :catchall_b3

    .line 247
    :catchall_b3
    move-exception v0

    :try_start_b4
    invoke-virtual {v11}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {v10}, Ljava/lang/Process;->destroy()V

    throw v0
    :try_end_bb
    .catch Ljava/lang/InterruptedException; {:try_start_b4 .. :try_end_bb} :catch_bd
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_bb} :catch_bb
    .catch Ljava/lang/RuntimeException; {:try_start_b4 .. :try_end_bb} :catch_bb

    .line 251
    :catch_bb
    move-exception v0

    return-object v1

    .line 248
    :catch_bd
    move-exception v0

    .line 249
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 250
    return-object v1
.end method

.method static moment(Ljava/io/BufferedReader;JJJLjava/util/concurrent/atomic/AtomicBoolean;)Ljava/lang/String;
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 260
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 261
    nop

    .line 262
    nop

    .line 263
    nop

    .line 264
    nop

    .line 266
    move-wide/from16 v8, p3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    .line 267
    :goto_14
    nop

    .line 268
    const/4 v11, 0x1

    :try_start_16
    invoke-virtual/range {p0 .. p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1a} :catch_1c

    .line 274
    const/4 v12, 0x0

    goto :goto_26

    .line 269
    :catch_1c
    move-exception v0

    .line 270
    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v12

    if-eqz v12, :cond_154

    .line 272
    nop

    .line 273
    move v12, v11

    const/4 v0, 0x0

    .line 275
    :goto_26
    const-wide/16 v13, 0x0

    if-eqz v5, :cond_d2

    if-nez v0, :cond_34

    if-nez v12, :cond_34

    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v12

    if-nez v12, :cond_d2

    .line 276
    :cond_34
    sget-object v12, Lcom/samsung/android/settings/extended/ui/K4Radio;->TAGGED:Ljava/util/regex/Pattern;

    invoke-virtual {v12, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    .line 277
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-nez v15, :cond_4a

    const-string v12, "---------"

    invoke-virtual {v5, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    xor-int/2addr v5, v11

    or-int/2addr v7, v5

    goto/16 :goto_d2

    .line 279
    :cond_4a
    add-int/lit8 v6, v6, 0x1

    .line 280
    const/4 v5, 0x4

    invoke-virtual {v12, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    .line 281
    const-string v15, "RILD"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_69

    const-string v15, "RILD2"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_69

    const-string v15, "rild"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_71

    :cond_69
    const/4 v10, 0x3

    invoke-virtual {v12, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 282
    :cond_71
    invoke-virtual {v12, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    const-wide/16 v17, 0x3e8

    mul-long v15, v15, v17

    const/4 v11, 0x2

    invoke-virtual {v12, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    int-to-long v3, v11

    add-long/2addr v15, v3

    sub-long v3, v15, p1

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 284
    cmp-long v11, v3, p3

    if-lez v11, :cond_d2

    cmp-long v11, v3, p5

    if-gtz v11, :cond_d2

    .line 285
    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 286
    const/4 v11, 0x5

    invoke-virtual {v12, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v11}, Lcom/samsung/android/settings/extended/ui/K4Radio;->event(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 287
    if-eqz v5, :cond_d2

    sget-object v11, Lcom/samsung/android/settings/extended/ui/K4Radio;->MOMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v11

    if-eqz v11, :cond_d2

    .line 288
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/16 v4, 0x28

    if-le v3, v4, :cond_d2

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    :cond_d2
    :goto_d2
    if-nez v0, :cond_151

    .line 298
    if-nez v6, :cond_e5

    cmp-long v0, p3, v13

    if-eqz v0, :cond_e2

    if-nez v7, :cond_e2

    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_e5

    :cond_e2
    const-string v0, "status=unavailable\n"

    return-object v0

    .line 300
    :cond_e5
    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_f2

    cmp-long v0, v8, p3

    if-lez v0, :cond_f2

    const-wide/16 v3, 0x1

    sub-long/2addr v8, v3

    .line 301
    :cond_f2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual/range {p7 .. p7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_fd

    const-string v3, "status=cut\n"

    goto :goto_ff

    :cond_fd
    const-string v3, "status=ok\n"

    :goto_ff
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "last="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 302
    if-eqz v10, :cond_144

    const-string v3, "rild="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    const/16 v4, 0x3e7

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 303
    :cond_144
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda2;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 304
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 266
    :cond_151
    move-object v5, v0

    goto/16 :goto_14

    .line 270
    :cond_154
    throw v0
.end method

.method static net(Ljava/lang/String;Ljava/io/BufferedReader;)Ljava/lang/String;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 138
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4Radio;->PHONE:[[Ljava/lang/String;

    array-length v2, v2

    new-array v3, v2, [Ljava/util/regex/Pattern;

    .line 139
    const/4 v5, 0x0

    :goto_d
    const/4 v6, 0x1

    if-ge v5, v2, :cond_1f

    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Radio;->PHONE:[[Ljava/lang/String;

    aget-object v7, v7, v5

    aget-object v6, v7, v6

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_d

    .line 140
    :cond_1f
    nop

    .line 141
    nop

    .line 142
    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 143
    :goto_26
    invoke-virtual/range {p1 .. p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_215

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v7, v13

    const-wide/32 v13, 0x1000000

    cmp-long v13, v7, v13

    if-gtz v13, :cond_215

    .line 144
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 145
    const-string v13, "connectivity"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v15, ""

    if-eqz v13, :cond_12d

    .line 146
    const-string v13, "Active default network: "

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_55

    const/16 v10, 0x18

    invoke-virtual {v12, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 147
    :cond_55
    sget-object v13, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    const/16 v16, 0x0

    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK_KIND:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 148
    const/16 v5, 0x8

    if-eq v9, v5, :cond_12a

    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_12a

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_75

    goto/16 :goto_12a

    .line 149
    :cond_75
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_83

    const-string v15, "default,"

    :cond_83
    invoke-direct {v5, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0x7c

    const/16 v14, 0x2c

    invoke-virtual {v13, v15, v14}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    sget-object v13, Lcom/samsung/android/settings/extended/ui/K4Radio;->NETWORK_STATE:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 152
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v15

    if-eqz v15, :cond_b8

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :cond_b8
    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "&"

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 154
    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Radio;->CAPABILITIES:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cd
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_ef

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 155
    invoke-interface {v4, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_ec

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_ec
    const/16 v14, 0x2c

    goto :goto_cd

    .line 157
    :cond_ef
    const-string v4, ".*PrivateDnsServerName: (?!null\\b)[^ }].*"

    invoke-virtual {v12, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_fa

    const-string v4, ",private_dns_named"

    goto :goto_107

    .line 158
    :cond_fa
    const-string v4, "UsePrivateDns: true"

    invoke-virtual {v12, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_105

    const-string v4, ",private_dns_auto"

    goto :goto_107

    :cond_105
    const-string v4, ",private_dns_off"

    .line 157
    :goto_107
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    add-int/lit8 v4, v9, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "net"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    move v9, v4

    const/4 v6, 0x1

    goto/16 :goto_26

    .line 143
    :cond_12a
    :goto_12a
    const/4 v6, 0x1

    goto/16 :goto_26

    .line 161
    :cond_12d
    const/16 v16, 0x0

    const-string v4, "telephony.registry"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19c

    .line 163
    const-string v4, "local logs:"

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_141

    goto/16 :goto_215

    .line 164
    :cond_141
    const-string v4, "Phone Id="

    invoke-virtual {v12, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_161

    const-string v4, "Phone Id=0"

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_155

    const-string v4, "phone0_"

    :goto_153
    move-object v11, v4

    goto :goto_161

    :cond_155
    const-string v4, "Phone Id=1"

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_160

    const-string v4, "phone1_"

    goto :goto_153

    :cond_160
    const/4 v11, 0x0

    .line 165
    :cond_161
    :goto_161
    if-nez v11, :cond_164

    goto :goto_12a

    .line 166
    :cond_164
    move/from16 v4, v16

    :goto_166
    if-ge v4, v2, :cond_12a

    .line 167
    aget-object v5, v3, v4

    invoke-virtual {v5, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 168
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_199

    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Radio;->PHONE:[[Ljava/lang/String;

    aget-object v6, v6, v4

    aget-object v6, v6, v16

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v13, 0x1

    invoke-virtual {v5, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    :cond_199
    add-int/lit8 v4, v4, 0x1

    goto :goto_166

    .line 171
    :cond_19c
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Radio;->POLICY:[[Ljava/lang/String;

    array-length v5, v4

    move/from16 v6, v16

    :goto_1a1
    if-ge v6, v5, :cond_20b

    aget-object v13, v4, v6

    .line 172
    const/16 v18, 0x1

    aget-object v14, v13, v18

    move/from16 v19, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, ": "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d3

    aget-object v2, v13, v18

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v17, 0x2

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v12, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d6

    :cond_1d3
    const/16 v17, 0x2

    move-object v2, v15

    .line 173
    :goto_1d6
    const-string v14, "true"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1ea

    const-string v14, "false"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1e7

    goto :goto_1ea

    :cond_1e7
    move-object/from16 v20, v3

    goto :goto_204

    :cond_1ea
    :goto_1ea
    aget-object v13, v13, v16

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v3

    const-string v3, "policy_"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    :goto_204
    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v19

    move-object/from16 v3, v20

    goto :goto_1a1

    :cond_20b
    move/from16 v19, v2

    move-object/from16 v20, v3

    const/16 v18, 0x1

    move/from16 v6, v18

    goto/16 :goto_26

    .line 176
    :cond_215
    :goto_215
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x2e

    const/16 v4, 0x5f

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_228

    const-string v3, "=unavailable\n"

    goto :goto_22a

    :cond_228
    const-string v3, "=received\n"

    :goto_22a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "net_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 177
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda0;

    invoke-direct {v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 178
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static offReasons(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 5

    .line 316
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    const-string v1, "getRadioPowerOffReasons"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 318
    nop

    :goto_19
    const/4 v1, 0x6

    if-ge v2, v1, :cond_2c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 319
    :cond_2c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_30
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_30} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_30} :catch_31

    return-object p0

    .line 320
    :catch_31
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static onOff(Z)Ljava/lang/String;
    .registers 1

    .line 464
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

    .line 191
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 192
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 193
    nop

    .line 194
    const-wide/16 v2, -0x1

    const-wide/16 v4, 0x0

    move-wide v7, v2

    move-wide v9, v4

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 195
    :goto_13
    invoke-virtual/range {p0 .. p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v13

    const-string v14, "\n"

    if-eqz v13, :cond_c8

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    move-wide/from16 v17, v7

    const/16 v16, 0x0

    int-to-long v6, v15

    add-long/2addr v9, v6

    const-wide/32 v6, 0x1000000

    cmp-long v6, v9, v6

    if-gtz v6, :cond_ca

    .line 196
    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Radio;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 197
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-nez v7, :cond_3b

    move-wide/from16 v7, v17

    goto :goto_13

    .line 198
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

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    move/from16 v19, v7

    int-to-long v7, v15

    add-long v17, v17, v7

    sub-long v7, v17, p1

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 199
    add-int/lit8 v11, v11, 0x1

    .line 200
    cmp-long v15, v2, v4

    if-gez v15, :cond_63

    move-wide v2, v7

    .line 201
    :cond_63
    nop

    .line 202
    sget-object v15, Lcom/samsung/android/settings/extended/ui/K4Radio;->TAGGED:Ljava/util/regex/Pattern;

    invoke-virtual {v15, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 203
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-eqz v15, :cond_76

    const/4 v15, 0x4

    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_78

    :cond_76
    const-string v13, ""

    :goto_78
    const/4 v15, 0x3

    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Lcom/samsung/android/settings/extended/ui/K4Radio;->event(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 204
    if-nez v6, :cond_84

    goto :goto_13

    .line 205
    :cond_84
    const-string v13, " "

    const/4 v15, 0x2

    invoke-virtual {v6, v13, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v13

    aget-object v13, v13, v16

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v13, v15, v4}, Ljava/util/TreeMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 206
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v4

    const/16 v5, 0x12c

    if-ne v4, v5, :cond_a6

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    add-int/lit8 v12, v12, 0x1

    .line 207
    :cond_a6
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

    .line 208
    const-wide/16 v4, 0x0

    goto/16 :goto_13

    .line 195
    :cond_c8
    move-wide/from16 v17, v7

    .line 209
    :cond_ca
    if-nez v11, :cond_cf

    const-string v0, "radio_log=unavailable\n"

    return-object v0

    .line 210
    :cond_cf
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

    .line 212
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda3;

    invoke-direct {v2, v4}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda3;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2}, Ljava/util/TreeMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 213
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_117
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_127

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_117

    .line 214
    :cond_127
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static pick([[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 393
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

    .line 394
    :cond_16
    return-object p2
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V
    .registers 3

    .line 400
    :try_start_0
    invoke-interface {p2}, Lcom/samsung/android/settings/extended/ui/K4Radio$Read;->get()Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    .line 401
    goto :goto_8

    :catch_5
    move-exception p2

    const-string p2, "unknown"

    .line 402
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

    .line 403
    return-void
.end method

.method private static snapshot(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 13

    .line 407
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;)V

    const-string v1, "data_always_on"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 408
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;)V

    const-string v1, "airplane"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 410
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;)V

    const-string v1, "radio_wanted"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 414
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "data_slot"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 418
    const/4 v0, 0x0

    move v1, v0

    :goto_2a
    const/4 v2, 0x2

    if-ge v1, v2, :cond_177

    .line 419
    nop

    .line 420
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

    .line 423
    :try_start_47
    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 424
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    if-ge v1, v4, :cond_5a

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v4

    goto :goto_5b

    :cond_5a
    const/4 v4, -0x1

    .line 425
    :goto_5b
    if-ltz v4, :cond_15f

    const v5, 0x7fffffff

    if-ne v4, v5, :cond_64

    goto/16 :goto_15f

    .line 426
    :cond_64
    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_68} :catch_169
    .catch Ljava/lang/LinkageError; {:try_start_47 .. :try_end_68} :catch_169

    .line 427
    nop

    .line 428
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "sim=active\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 429
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "radio_off_reasons"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda9;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda9;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 439
    const-string v4, "policy"

    const-string v5, "thermal"

    const-string v6, "user"

    const-string v7, "carrier"

    filled-new-array {v6, v4, v7, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 440
    move v5, v0

    :goto_9a
    const/4 v8, 0x4

    if-ge v5, v8, :cond_c2

    .line 441
    nop

    .line 442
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

    new-instance v9, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda10;

    invoke-direct {v9, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda10;-><init>(Landroid/telephony/TelephonyManager;I)V

    invoke-static {p1, v8, v9}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 440
    add-int/lit8 v5, v5, 0x1

    goto :goto_9a

    .line 444
    :cond_c2
    const-string v4, "power"

    const-string v5, "2g_switch"

    filled-new-array {v6, v4, v7, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 445
    move v5, v0

    :goto_cb
    if-ge v5, v8, :cond_f2

    .line 446
    nop

    .line 447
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

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;

    invoke-direct {v7, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;-><init>(Landroid/telephony/TelephonyManager;I)V

    invoke-static {p1, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 445
    add-int/lit8 v5, v5, 0x1

    goto :goto_cb

    .line 449
    :cond_f2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "data_radio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda12;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda12;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 450
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "voice_radio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda13;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda13;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 451
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "data_state"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda14;

    invoke-direct {v5, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda14;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    .line 456
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "ims"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda5;

    invoke-direct {v4, v3}, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda5;-><init>(Landroid/telephony/TelephonyManager;)V

    invoke-static {p1, v2, v4}, Lcom/samsung/android/settings/extended/ui/K4Radio;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Radio$Read;)V

    goto :goto_173

    .line 425
    :cond_15f
    :goto_15f
    :try_start_15f
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "sim=absent\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_168
    .catch Ljava/lang/RuntimeException; {:try_start_15f .. :try_end_168} :catch_169
    .catch Ljava/lang/LinkageError; {:try_start_15f .. :try_end_168} :catch_169

    goto :goto_173

    .line 427
    :catch_169
    move-exception v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "sim=unknown\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    :goto_173
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2a

    .line 462
    :cond_177
    return-void
.end method

.method static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->snapshot(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 92
    :try_start_8
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->log(Ljava/lang/StringBuilder;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_b} :catch_c

    .line 93
    goto :goto_12

    :catch_c
    move-exception p0

    const-string p0, "radio_log=unavailable\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    :goto_12
    const-string p0, "telephony.registry"

    const-string v1, "netpolicy"

    const-string v2, "connectivity"

    filled-new-array {v2, p0, v1}, [Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :goto_1d
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2c

    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Radio;->dump(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 95
    :cond_2c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
