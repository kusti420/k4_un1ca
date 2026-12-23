.class final Lcom/android/systemui/k4/K4Events$Allowed;
.super Ljava/lang/Object;
.source "K4Events.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Events;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Allowed"
.end annotation


# static fields
.field static final COUNT:Ljava/util/regex/Pattern;

.field static final KEY:Ljava/util/regex/Pattern;

.field static final VALUE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 162
    const-string v0, "standby_wifi|standby_why|standby|display|wifi_fw|wifi_dp|wifi_valid|wifi_restart|default_net|wifi_loss|data_loss|data_cause|data_flow|sim[01]?_loss|mo_(sim|svc|radio|rej|sig)[01]|mo_(data|cause)[01]?|mo_more_(data[01]?|(sim|svc|radio|rej)[01])|log_(sim_error[01]|card[01]|radio[01]|radio_off[01]?|held[01]|sim_slots|modem|rild|read)|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|wifi_network|data|sim[01]?|(radio|svc|ps|rej|pdn|rat|vrat)[01]|data_slot|data_on|screen|wake|call|battery|sim_boot|wifi_off|wifi_rx|drain|charging|thermal|font_scale|rotation|tuning|touch_sensitivity|property|default_home|default_dialer|doze|permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons|baseline|reboot|recorder"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->KEY:Ljava/util/regex/Pattern;

    .line 163
    const-string v0, "on|off|connected|disconnected|present|absent|interactive|active|idle|yes|no|partial|captive|cellular|vpn|other|restarting|recovered|failed|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|after_call|skipped|cut|in|out|emergency|suspended|unavailable|none|charging|hotspot|call|audio|denied|(cause|reason|count)_[0-9]{1,6}(_ago_[0-9]{1,7})?|(present|absent|error|on|off|unavailable|card_swap|sim_count_unreadable|cp_[a-z_]+|modem_[a-z_]+)_ago_[0-9]{1,7}|no_rx|unvalidated|level_([0-4]_ago_[0-9]{1,7}|unknown)_rat_([2-5]g|unknown)|[2-5]g|wifi|unknown|[0-6]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->VALUE:Ljava/util/regex/Pattern;

    .line 164
    const-string v0, "[0-9]{1,10}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->COUNT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
